#!/usr/bin/env python3
"""Build an isolated muted Speech browser/reference fixture; never launch Max."""
from pathlib import Path
import argparse,hashlib,json,subprocess,sys
ROOT=Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser(description=__doc__);p.add_argument('--directory',required=True,type=Path);p.add_argument('--revision',required=True);p.add_argument('--word-limit',type=int,default=92,help='Pilot prefix only; full acceptance uses92.');args=p.parse_args();assert 1<=args.word_limit<=92
spec=json.loads((ROOT/'instrument_spec.json').read_text());assert spec['version']=='0.10.0' and spec['format']=='dual-oscillator/7','Build0.10.0 runtime first.'
dest=args.directory.resolve();assert not dest.exists(),'Use a fresh fixture directory.'
subprocess.run([sys.executable,str(ROOT/'source/native_voice_fixture.py'),'--directory',str(dest),'--revision',args.revision,'--mode','keys'],check=True,capture_output=True,text=True)
manifest_path=dest/'provenance.json';manifest=json.loads(manifest_path.read_text())
# A distinct0.10 alias family prevents Max reusing a prior0.9 fixture cache.
def alias(text):return text.replace('Voice_Check_090_','Speech_Check_010_').replace('voicecheck090','speechcheck010')
for copied in list(dest.iterdir()):
 if copied.is_file() and copied.suffix in {'.js','.cjs','.maxpat','.gendsp','.genexpr'}:
  text=alias(copied.read_text());target=copied.with_name(alias(copied.name));target.write_text(text)
  if target!=copied:copied.unlink()
manifest['fixture']=alias(manifest['fixture']);manifest['namespace']=alias(manifest['namespace'])
fixture=Path(manifest['fixture']);doc=json.loads(fixture.read_text());patch=doc['patcher'];boxes,lines=patch['boxes'],patch['lines'];named={e['box'].get('varname'):e['box'] for e in boxes};byid={e['box']['id']:e['box'] for e in boxes};namespace=manifest['namespace'];suite=named['voicecheck_suite'];suite_name=suite['text'].split()[1]
def add(ident,text,ins=1,outs=1,types=None,varname=None):
 box={'id':ident,'maxclass':'newobj','text':text,'numinlets':ins,'numoutlets':outs,'outlettype':types or ['']*outs,'patching_rect':[20.,5060.,440.,22.]}
 if varname:box['varname']=varname
 boxes.append({'box':box});return ident
def wire(source,destination,outlet=0,inlet=0):lines.append({'patchline':{'source':[source,outlet],'destination':[destination,inlet]}})
# Four raw lanes: actual A/B plus direct expected/adjacent-word references.
# The references share real note and trigger signals, never a speaker route.
refbuffer=add('speech_ref_buffer','buffer~ '+namespace+'-speechref 8000 4',outs=2,types=['float','bang'])
record=add('speech_ref_record','record~ '+namespace+'-speechref 4',ins=5,types=['signal'],varname='speech_ref_record')
selector=add('speech_ref_side','selector~ 2',ins=3,types=['signal'],varname='speech_ref_side')
refs=[add('speech_ref_correct','vb.mi.plts~ @engine 7',ins=8,outs=3,types=['signal','signal',''],varname='speech_ref_correct'),add('speech_ref_wrong','vb.mi.plts~ @engine 7',ins=8,outs=3,types=['signal','signal',''],varname='speech_ref_wrong')]
patched=add('speech_ref_patched','i 1',varname='speech_ref_patched')
for ref in refs:wire(selector,ref,inlet=1);wire(patched,ref,inlet=6)
for si,side in enumerate(('a','b')):
 engine=named['engine_'+side];wire(engine['id'],record,inlet=si)
 for entry in list(lines):
  line=entry['patchline'];source,outlet=line['source'];target,inlet=line['destination']
  if target!=engine['id']:continue
  original=byid.get(source,{});types=original.get('outlettype',[])
  if outlet>=len(types) or types[outlet]!='signal':continue
  if inlet==1:wire(source,selector,outlet,inlet=si+1)
  elif inlet==6 and si==0:
   for ref in refs:wire(source,ref,outlet,inlet=6)
for i,ref in enumerate(refs):wire(ref,record,inlet=i+2)
# Existing base fixture protects the speakers; retain real audio-status outlets.
dac=named['audio_out']['id'];allboxes={e['box']['id']:e['box'] for e in boxes};speakers=[]
for entry in lines:
 line=entry['patchline'];source,outlet=line['source'];types=allboxes[source].get('outlettype',[])
 if line['destination'][0]==dac and outlet<len(types) and types[outlet]=='signal':speakers.append(allboxes[source].get('text'))
assert speakers==['*~ 0','*~ 0']
assert all(any(x['patchline']['source']==[named[k]['id'],1] for x in lines) for k in ('voicecheck_dsp','voicecheck_sr'))
# Accepted HIT observations also drive direct references through the shared DSP bus.
observer=add('speech_observe_hit','prepend observe_hit');wire(named['controller']['id'],observer,outlet=3);wire(observer,suite['id'])
for side in ('a','b'):
 for suffix in ('speech_bank','speech_word','lpg_colour'):
  key=side+'_'+suffix;observer=add('speech_observe_'+key,'prepend observe_widget '+key);wire(named[key]['id'],observer);wire(observer,suite['id'])
suite['text']='js '+suite_name+' '+namespace+' '+str(dest)+' speech_browser';fixture.write_text(json.dumps(doc,indent=2)+'\n')
suite_text=(ROOT/'speech_catalog.js').read_text()+'\n'+(ROOT/'source/native_speech_browser_suite.js').read_text();(dest/suite_name).write_text(suite_text)
sha=lambda path:hashlib.sha256(path.read_bytes()).hexdigest()
manifest.update({'version':spec['version'],'format':spec['format'],'mode':'speech_browser','report':'native_speech_browser_report.json','base_suite_sha256':manifest['suite_sha256'],'suite_sha256':sha(dest/suite_name),'suite_source_sha256':sha(ROOT/'source/native_speech_browser_suite.js'),'catalog_sha256':sha(ROOT/'source/speech_catalog.json'),'catalog_js_sha256':sha(ROOT/'speech_catalog.js'),'fixture_sha256':sha(fixture),'fixture_generator_sha256':sha(Path(__file__)),'runtime_files_hashed':len(manifest['source_sha256']),'speaker_routes_muted':2,'read_only_event_observers':7,'acceptance_complete_plan':args.word_limit==92,'fixture_only_direct_reference_engines':2,'word_ids':list(range(args.word_limit))+([0,1,90,91] if args.word_limit==92 else []),'reference_capture_channels':4,'reference_capture_ms':8000,'identity_scope':'Actual raw engine signal features versus expected and adjacent-word direct external references; not text-to-speech or human intelligibility.'})
manifest_path.write_text(json.dumps(manifest,indent=2)+'\n');print(json.dumps({k:manifest[k] for k in ('fixture','namespace','report','runtime_files_hashed','speaker_routes_muted')}))
