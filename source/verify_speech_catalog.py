#!/usr/bin/env python3
"""Verify fixed Speech metadata against the delivered Mac/Windows payloads."""
from pathlib import Path
import hashlib,json,struct,subprocess
ROOT=Path(__file__).resolve().parents[1]
catalog=json.loads((ROOT/'source/speech_catalog.json').read_text())
sha=lambda b:hashlib.sha256(b).hexdigest()
assert catalog['format']=='plaits-speech-catalog/1' and catalog['word_count']==92
names=sha(json.dumps([[w['name'] for w in b['words']] for b in catalog['banks']],separators=(',',':')).encode())
assert names==catalog['provenance']['names_in_bank_order_sha256']=='1a84265e26aa1c8d871e9c8f9afa54cae479eb13bea12646069882bc92dfac31'
assert [len(b['words']) for b in catalog['banks']]==[7,11,26,26,22]
assert [b['frames'] for b in catalog['banks']]==[229,229,524,604,926]
assert all(b['index']==i and all(w['index']==j and w['name'] and w['label'] for j,w in enumerate(b['words'])) for i,b in enumerate(catalog['banks']))
class Bits:
    def __init__(self,data):self.data=data;self.position=0
    def get(self,n):
        value=0
        for _ in range(n):
            value=value*2+((self.data[self.position//8]>>(self.position%8))&1);self.position+=1
        return value

def decode(data):
    position=frames=0;words=[]
    while position<len(data):
        bits=Bits(data[position:]);start=frames
        while True:
            energy=bits.get(4)
            if energy==15:break
            if energy:
                repeat=bits.get(1);period=bits.get(6)
                if not repeat:
                    for width in (5,5,4,4):bits.get(width)
                    if period:
                        for width in (4,4,4,3,3,3):bits.get(width)
            frames+=1;assert frames<=1024
        consumed=(bits.position+7)//8;assert consumed>0
        words.append((start,frames));position+=consumed
    assert position==len(data)
    return words,frames

mac=(ROOT/'vb.mi.plts~.mxo/Contents/MacOS/vb.mi.plts~').read_bytes()
assert sha(mac)==catalog['provenance']['binary_sha256']['macos_universal']
magic,count=struct.unpack_from('>II',mac);assert magic==0xcafebabe and count==2
architectures=[];bank_payloads=[]
for n in range(count):
    cpu,_,base,size,_=struct.unpack_from('>iiIII',mac,8+20*n);thin=mac[base:base+size]
    _,_,_,_,commands,_,_,_=struct.unpack_from('<IiiIIIII',thin);at=32;segments=[];symtab=None
    for _ in range(commands):
        command,length=struct.unpack_from('<II',thin,at)
        if command==0x19:
            _,vm,vmsize,fileoff,filesize=struct.unpack_from('<16sQQQQ',thin,at+8);segments.append((vm,vmsize,fileoff,filesize))
        elif command==2:symtab=struct.unpack_from('<IIII',thin,at+8)
        at+=length
    assert symtab
    symboloff,nsyms,stroff,strsize=symtab;symbols={}
    for i in range(nsyms):
        index,_,_,_,value=struct.unpack_from('<IBBHQ',thin,symboloff+16*i)
        name=thin[stroff+index:thin.find(b'\0',stroff+index)].decode('ascii',errors='replace')
        if name=='__ZN6plaits11word_banks_E' or name.startswith('__ZN6plaits6bank_'):symbols[name]=value
    def address_to_offset(address):
        vm,vs,fo,fs=next(s for s in segments if s[0]<=address<s[0]+s[1]);return fo+address-vm
    table=address_to_offset(symbols['__ZN6plaits11word_banks_E']);payloads=[]
    for bank in catalog['banks']:
        pointer,length=struct.unpack_from('<QQ',thin,table+16*bank['index']);assert pointer==symbols['__ZN6plaits6bank_'+str(bank['index'])+'E']
        at=address_to_offset(pointer);data=thin[at:at+length]
        assert length==bank['encoded_bytes'] and sha(data)==bank['payload_sha256']
        words,frames=decode(data);assert frames==bank['frames']
        assert words==[(w['start_frame'],w['end_frame_exclusive']) for w in bank['words']]
        payloads.append(data)
    if bank_payloads:assert payloads==bank_payloads
    bank_payloads=payloads;architectures.append('macos-arm64' if cpu==0x100000c else 'macos-x86_64')
win=(ROOT/'vb.mi.plts~.mxe64').read_bytes();assert sha(win)==catalog['provenance']['binary_sha256']['windows_x86_64']
pe=struct.unpack_from('<I',win,0x3c)[0];assert win[:2]==b'MZ' and win[pe:pe+4]==b'PE\0\0';cpu,nsec,_,_,_,optsize,_=struct.unpack_from('<HHIIIHH',win,pe+4);assert cpu==0x8664
opt=pe+24;imagebase=struct.unpack_from('<Q',win,opt+24)[0];sections=[]
for i in range(nsec):
    _,_,rva,length,offset=struct.unpack_from('<8sIIII',win,opt+optsize+40*i);sections.append((rva,length,offset))
def windows_va(offset):
    rva,length,base=next(s for s in sections if s[2]<=offset<s[2]+s[1]);return imagebase+rva+offset-base
records=[]
for data in bank_payloads:
    offset=win.find(data);assert offset>=0 and win.find(data,offset+1)<0
    records.append(struct.pack('<QQ',windows_va(offset),len(data)))
table=b''.join(records);offset=win.find(table);assert offset>=0 and win.find(table,offset+1)<0
architectures.append('windows-x86_64')
completed=subprocess.run(['node','source/verify_speech_catalog.cjs'],cwd=ROOT,text=True,capture_output=True,check=True)
math=json.loads(completed.stdout)
report={'version':catalog['version'],'status':'passed','word_count':92,'banks':5,'compiled_architectures_verified':architectures,'all_payloads_and_order_match':True,'decoded_frame_boundaries_verified':92,'math_and_modes':math,'native_audio_executed':False,'catalog_sha256':sha((ROOT/'source/speech_catalog.json').read_bytes()),'generated_js_sha256':sha((ROOT/'speech_catalog.js').read_bytes())}
(ROOT/'verification_speech_catalog.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report))
