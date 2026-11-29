#!/usr/bin/env python3
"""Execute a mechanical C++ translation of expanded_core_v061.genexpr.

This restricted reference is NOT the Cycling '74 compiler or a Max runtime.
Data/Buffer reads and writes use frame/channel addressing. Host envelopes,
audio-device behavior and native Gen buffer bindings are outside this check.
"""
from pathlib import Path
import ctypes, hashlib, json, os, re, subprocess, tempfile
import numpy as np

ROOT=Path(__file__).resolve().parents[1]
PATH=ROOT/'expanded_core_v061.genexpr'
SPEC_PATH=ROOT/'source/expanded_schema.json'
INPUT_COUNT=len(json.loads(SPEC_PATH.read_text())['inputs'])
TRACE_NAMES=['hzA','hzB','phaseA','phaseB','pmA','pmB','modeA','modeB','fadeA','fadeB',
             'rawA','rawB','modA','modB','index','wtMipA','wtMipB']
_LIB=None

def assigned(text):
    return set(re.findall(r'(?<![\w.])([A-Za-z_]\w*)\s*(?:=(?!=)|\+=|-=|\*=|/=)',text))

def rewrite(text):
    for a,b in [('min','rmin'),('max','rmax'),('clamp','rclamp'),('abs','rabs')]:
        text=re.sub(r'\b'+a+r'\s*\(',b+'(',text)
    return text

def cpp(source, instrument_preview=False):
    clean=re.sub(r'/\*.*?\*/','',source,flags=re.S)
    clean=re.sub(r'//[^\n]*','',clean)
    funcs=[]; pos=0
    pattern=re.compile(r'\s*([A-Za-z_]\w*)\s*\(([A-Za-z0-9_,\s]*)\)\s*\{')
    while True:
        m=pattern.match(clean,pos)
        if not m: break
        name,args=m.groups(); args=[x.strip() for x in args.split(',') if x.strip()]
        end=m.end();depth=1
        while depth:
            depth+=(clean[end]=='{')-(clean[end]=='}');end+=1
        body=clean[m.end():end-1]
        local='\n'.join('double '+x+'=0;' for x in sorted(assigned(body)-set(args)))
        funcs.append('double '+name+'('+','.join('double '+x for x in args)+'){\n'+local+'\n'+rewrite(body)+'}\n')
        pos=end
    body=clean[pos:]
    prec=re.compile(r'Param\s+(\w+)\(([-+.0-9eE]+),\s*min=([-+.0-9eE]+),\s*max=([-+.0-9eE]+)\);')
    hrec=re.compile(r'History\s+(\w+)\(([-+.0-9eE]+)\);')
    drec=re.compile(r'Data\s+(\w+)\((\d+)(?:,\s*(\d+))?\);')
    brec=re.compile(r'Buffer\s+(\w+)\("[^\"]+"\);')
    params=prec.findall(body);hist=hrec.findall(body);data=drec.findall(body);bufs=brec.findall(body)
    for r in [prec,hrec,drec,brec]:body=r.sub('',body)
    if re.search(r'\b(?:Param|History|Data|Buffer)\b',body):raise ValueError('Untranslated Gen declaration')
    fields=[f'double {k}={d};' for k,d,*_ in params+hist]
    fields += [f'Buf {k}{{{n},{c or 1}}};' for k,n,c in data]
    fields += [f'Buf {k}{{0,1}};' for k in bufs]
    known={'samplerate'}|{f'in{i}' for i in range(1,INPUT_COUNT+1)}|{x[0] for x in params+hist+data}|set(bufs)
    locals_='\n'.join('double '+x+'=0;' for x in sorted(assigned(body)-known))
    setters='\n'.join(f'if(!strcmp(k,"{k}")){{{k}=rclamp(v,{lo},{hi});return 1;}}' for k,d,lo,hi in params)
    bufset='\n'.join(f'if(!strcmp(k,"{k}")){{{k}.assign(v,n,c);return 1;}}' for k in bufs)
    trace='\n'.join(f't[{i}]={k};' for i,k in enumerate(TRACE_NAMES))
    out='\n'.join(f'o[{i}]=out{i+1};' for i in range(6))
    digest=hashlib.sha256(source.encode()).hexdigest()
    input_signature=','.join(f'double in{i+1}' for i in range(INPUT_COUNT))
    input_arguments=','.join(f'x[{INPUT_COUNT}*i+{i}]' for i in range(INPUT_COUNT))
    translated=f'''#include <cmath>
#include <cstring>
#include <vector>
#include <algorithm>
using std::sin;using std::cos;using std::exp;using std::pow;using std::floor;
using std::ceil;using std::sqrt;using std::log2;
double rmin(double a,double b){{return a<b?a:b;}}
double rmax(double a,double b){{return a>b?a:b;}}
double rclamp(double x,double lo,double hi){{return rmin(hi,rmax(lo,x));}}
double rabs(double x){{return std::abs(x);}}
struct Buf{{
    int n,c;std::vector<double> a;
    Buf(int nn=0,int cc=1):n(nn),c(cc),a(nn*cc,0){{}}
    void assign(const double*v,int nn,int cc){{n=nn;c=cc;a.assign(v,v+nn*cc);}}
}};
double peek(Buf&b,double i,double c){{int ii=(int)i,cc=(int)c;return ii>=0&&ii<b.n&&cc>=0&&cc<b.c?b.a[ii*b.c+cc]:0;}}
void poke(Buf&b,double v,double i,double c){{int ii=(int)i,cc=(int)c;if(ii>=0&&ii<b.n&&cc>=0&&cc<b.c)b.a[ii*b.c+cc]=v;}}
double dim(Buf&b){{return b.n;}}
{''.join(funcs)}
struct Engine{{
double samplerate;
{''.join(fields)}
Engine(double sr):samplerate(sr){{}}
int set(const char*k,double v){{{setters}return 0;}}
int buffer(const char*k,const double*v,int n,int c){{{bufset}return 0;}}
void step({input_signature},double*o,double*t){{
{locals_}
{rewrite(body)}
{out}
if(t){{{trace}}}
}}
}};
extern "C"{{
void* ex_new(double sr){{return new Engine(sr);}}
void ex_free(void*p){{delete static_cast<Engine*>(p);}}
int ex_set(void*p,const char*k,double v){{return static_cast<Engine*>(p)->set(k,v);}}
int ex_buffer(void*p,const char*k,const double*v,int n,int c){{return static_cast<Engine*>(p)->buffer(k,v,n,c);}}
const char* ex_hash(){{return "{digest}";}}
void ex_render(void*p,const double*x,double*y,double*t,int n){{
auto*e=static_cast<Engine*>(p);
for(int i=0;i<n;++i)e->step({input_arguments},y+6*i,t?t+{len(TRACE_NAMES)}*i:nullptr);
}}
}}
'''
    if instrument_preview:
        # Instrument actual Buffer boundary calls without changing the source
        # branch logic. Keep the default translation stable for stress_dsp's
        # broader index/UBSan instrumentation.
        translated=translated.replace('int n,c;std::vector<double> a;',
            'int n,c;std::vector<double> a;long long peek_calls=0,invalid_peek_calls=0;')
        old='double peek(Buf&b,double i,double c){int ii=(int)i,cc=(int)c;return ii>=0&&ii<b.n&&cc>=0&&cc<b.c?b.a[ii*b.c+cc]:0;}'
        assert old in translated
        translated=translated.replace(old,'double peek(Buf&b,double i,double c){++b.peek_calls;int ii=(int)i,cc=(int)c;if(ii>=0&&ii<b.n&&cc>=0&&cc<b.c)return b.a[ii*b.c+cc];++b.invalid_peek_calls;return 0;}')
        translated+='\nextern "C" long long ex_audition_reads(void*p,int invalid){auto&e=static_cast<Engine*>(p)->auditionWT;return invalid?e.invalid_peek_calls:e.peek_calls;}\n'
    return translated

def library():
    global _LIB
    if _LIB is not None:return _LIB
    source=PATH.read_text();directory=Path(tempfile.mkdtemp(prefix='expanded_ref_'))
    src=directory/'expanded.cpp';so=directory/'expanded.so';src.write_text(cpp(source,instrument_preview=True))
    run=subprocess.run([os.environ.get('CXX','c++'),'-std=c++17','-O2','-shared','-fPIC',str(src),'-o',str(so)],capture_output=True,text=True)
    if run.returncode:raise RuntimeError(run.stderr[:15000])
    lib=ctypes.CDLL(str(so));P=ctypes.POINTER(ctypes.c_double)
    lib.ex_new.argtypes=[ctypes.c_double];lib.ex_new.restype=ctypes.c_void_p
    lib.ex_free.argtypes=[ctypes.c_void_p]
    lib.ex_set.argtypes=[ctypes.c_void_p,ctypes.c_char_p,ctypes.c_double];lib.ex_set.restype=ctypes.c_int
    lib.ex_buffer.argtypes=[ctypes.c_void_p,ctypes.c_char_p,P,ctypes.c_int,ctypes.c_int];lib.ex_buffer.restype=ctypes.c_int
    lib.ex_render.argtypes=[ctypes.c_void_p,P,P,P,ctypes.c_int]
    lib.ex_hash.restype=ctypes.c_char_p
    lib.ex_audition_reads.argtypes=[ctypes.c_void_p,ctypes.c_int];lib.ex_audition_reads.restype=ctypes.c_longlong
    assert lib.ex_hash().decode()==hashlib.sha256(source.encode()).hexdigest()
    _LIB=lib;return lib

class Expanded:
    def __init__(self,sample_rate=48000):
        self.sample_rate=sample_rate;self.lib=library();self.ptr=self.lib.ex_new(sample_rate)
    def set_params(self,values):
        for k,v in values.items():
            if not np.isfinite(v):raise ValueError(k+' must be finite')
            if not self.lib.ex_set(self.ptr,k.encode(),float(v)):raise KeyError(k)
    def set_buffer(self,name,values):
        v=np.ascontiguousarray(values,dtype=np.float64)
        if v.ndim==1:v=v[:,None]
        if not self.lib.ex_buffer(self.ptr,name.encode(),v.ctypes.data_as(ctypes.POINTER(ctypes.c_double)),v.shape[0],v.shape[1]):raise KeyError(name)
    def render(self,inputs,traces=False):
        x=np.ascontiguousarray(inputs,dtype=np.float64);assert x.ndim==2 and x.shape[1] in (6,8,10,12,INPUT_COUNT)
        if x.shape[1]<INPUT_COUNT:x=np.pad(x,((0,0),(0,INPUT_COUNT-x.shape[1])))
        y=np.empty((len(x),6));t=np.empty((len(x),len(TRACE_NAMES))) if traces else None
        P=ctypes.POINTER(ctypes.c_double)
        self.lib.ex_render(self.ptr,x.ctypes.data_as(P),y.ctypes.data_as(P),t.ctypes.data_as(P) if traces else None,len(x))
        return (y,{k:t[:,i] for i,k in enumerate(TRACE_NAMES)}) if traces else y
    def audition_reads(self,invalid=False):
        return self.lib.ex_audition_reads(self.ptr,int(invalid))
    def close(self):
        if self.ptr:self.lib.ex_free(self.ptr);self.ptr=None
    def __del__(self):self.close()

def inputs(sr=48000,seconds=.4,hz=220):
    x=np.zeros((int(sr*seconds),6));x[:,0]=hz;return x

def partials():
    p=np.zeros((32,4));p[:,0]=np.arange(1,33);p[:,1]=1/np.arange(1,33);return p

def tables():
    p=np.arange(2048)/2048;b=np.zeros((11,32,2048))
    limits=[1023,512,256,128,64,32,16,8,4,2,1]
    for l,cap in enumerate(limits):
        for f in range(32):
            harmonic=1 if f==0 else min(32,f+1)
            if harmonic<=cap:b[l,f]=np.sin(2*np.pi*p*harmonic)
    return b.reshape(-1)

def engine(mode=0,sr=48000):
    e=Expanded(sr);e.set_params({'x_a_model':mode,'x_b_model':0,'x_b_level':0,'x_a_level':1,'x_a_pan':0,'x_b_cents':0,'x_ready':1,'x_a_frames':32,'x_b_frames':32})
    e.set_buffer('partialA',partials());e.set_buffer('partialB',partials())
    e.set_buffer('wtA',tables());e.set_buffer('wtB',tables())
    e.set_buffer('spectralA',np.zeros(512));e.set_buffer('spectralB',np.zeros(512))
    return e

def peak_frequency(y,sr):
    y=np.asarray(y);sp=abs(np.fft.rfft(y*np.hanning(len(y))));k=int(np.argmax(sp[1:])+1)
    return float(k*sr/len(y))

def actual_material_fixture():
    """Run the delivered ES5 generator, then read its real mip layout in Gen.

    API stubs only supply the inert Max host globals. The waveform, FFT,
    mip-generation and original source-audio functions are the delivered JS.
    External buffers are quantized to float32, as documented for buffer~.
    """
    directory=Path(tempfile.mkdtemp(prefix='expanded_material_fixture_'))
    script=r'''
const fs=require('node:fs'),vm=require('node:vm'),path=require('node:path');
const root=process.argv[1],dest=process.argv[2],globals={};
const c=vm.createContext({jsarguments:['oscillator_materials_v061.js','fixture'],
 Global:function(k){return globals[k]||(globals[k]={});},
 messnamed:()=>{},outlet:()=>{},post:()=>{},error:()=>{},
 patcher:{getnamed:()=>null},arrayfromargs:x=>Array.from(x)});
vm.runInContext(fs.readFileSync(path.join(root,'oscillator_materials_v061.js'),'utf8'),c);
const state=c.initialState();
for(let s=0;s<2;s++){
 const bank=new Float32Array(11*32*2048),side=state.sides[s];
 for(let f=0;f<side.frames.length;f++){
  const spectrum=c.spectrumOf(side.frames[f]);
  for(let l=0;l<11;l++)bank.set(c.mipFromSpectrum(spectrum,c.mipLimits[l]),(l*32+f)*2048);
 }
 fs.writeFileSync(path.join(dest,'wt'+s+'.bin'),Buffer.from(bank.buffer));
 const partials=new Float32Array(side.partials.flat());
 fs.writeFileSync(path.join(dest,'partial'+s+'.bin'),Buffer.from(partials.buffer));
 const audio=new Float32Array(c.audioCache[side.source.id].samples);
 fs.writeFileSync(path.join(dest,'source'+s+'.bin'),Buffer.from(audio.buffer));
}
fs.writeFileSync(path.join(dest,'state.json'),JSON.stringify(state));
'''
    result=subprocess.run(['node','-e',script,str(ROOT),str(directory)],capture_output=True,text=True)
    if result.returncode:raise RuntimeError(result.stderr)
    state=json.loads((directory/'state.json').read_text());out=[]
    for s in range(2):
        out.append({'wavetable':np.fromfile(directory/f'wt{s}.bin',dtype=np.float32).astype(np.float64),
                    'partials':np.fromfile(directory/f'partial{s}.bin',dtype=np.float32).reshape(32,4).astype(np.float64),
                    'source':np.fromfile(directory/f'source{s}.bin',dtype=np.float32).astype(np.float64),
                    'frames':len(state['sides'][s]['frames']),
                    'sample_rate':state['sides'][s]['source']['sample_rate']})
    return out

def main():
    results=[]
    def check(name,condition,**details):
        if not condition:raise AssertionError(name+': '+str(details))
        results.append({'name':name,'passed':True,**details})
    # Carrier pitch at all supported test sample rates; source assertions use
    # a settled tail, avoiding the intentional eight-ms source fade-in.
    pitch=[]
    for sr in [44100,48000,96000]:
        e=engine(sr=sr);y=e.render(inputs(sr,1,220));f=peak_frequency(y[-int(sr*.5):,2],sr)
        pitch.append({'sample_rate':sr,'frequency_hz':f});e.close()
    check('Classic carrier pitch at 44.1/48/96 kHz',all(abs(x['frequency_hz']-220)<2.1 for x in pitch),cases=pitch)
    e=engine(1);e.set_params({'x_a_frames':2,'x_a_position':1});y=e.render(inputs(seconds=1,hz=220));f=peak_frequency(y[-24000:,2],48000)
    check('Wavetable frame selection changes harmonic content',abs(f-440)<2.1,dominant_hz=f);e.close()
    e=engine(1);e.set_params({'x_a_frames':2,'x_a_position':.5});y=e.render(inputs(seconds=1,hz=220))[-24000:,2]
    spec=abs(np.fft.rfft(y*np.hanning(len(y))));ratio=spec[220]/spec[110]
    check('Wavetable smooth frame interpolation',.95<ratio<1.05,harmonic_2_to_1=float(ratio));e.close()
    e=engine(1);x=inputs(seconds=.08,hz=5000);y,t=e.render(x,True)
    check('Wavetable high pitch chooses restricted mip',np.min(t['wtMipA'][-500:])>=8,minimum_mip=float(np.min(t['wtMipA'][-500:])));e.close()
    e=engine(2);p=partials();p[:,1]=0;p[0,:3]=[3,1,.25];e.set_buffer('partialA',p);e.set_params({'x_a_partials':1});y=e.render(inputs(seconds=1,hz=110));f=peak_frequency(y[-24000:,2],48000)
    check('Additive editable ratio and phase buffer',abs(f-330)<2.1,dominant_hz=f);e.close()
    e=engine(3);p=partials();p[:4,0]=[1,1.25,1.5,2];p[:4,1]=1;e.set_buffer('partialA',p);e.set_params({'x_a_voices':4,'x_a_ensemble_detune':0,'x_a_ensemble_spread':.8});y=e.render(inputs(seconds=1,hz=160));sp=abs(np.fft.rfft(y[-24000:,2]*np.hanning(24000)));amps=[float(sp[k//2]) for k in [160,200,240,320]]
    check('Ensemble custom intervals and stereo distribution',min(amps)>50 and np.max(abs(y[:,0]-y[:,1]))>.01,component_amplitudes=amps);e.close()
    e=engine(4);e.set_params({'x_a_pd_bend':.8});y=e.render(inputs(seconds=1,hz=220));sp=abs(np.fft.rfft(y[-24000:,2]*np.hanning(24000)));harm=float(sp[220]/sp[110])
    check('Phase distortion introduces controlled harmonics',harm>.05,second_to_fundamental=harm);e.close()
    e=engine(5);y=e.render(inputs(seconds=.6,hz=110));check('Wave terrain produces finite nonconstant signal',np.all(np.isfinite(y)) and np.std(y[-12000:,2])>.02,rms=float(np.sqrt(np.mean(y[:,2]**2))));e.close()
    e=engine(6);y=e.render(inputs(seconds=1,hz=110));check('Scanned physical state is excited and evolves',np.all(np.isfinite(y)) and np.max(abs(y[:,2]))>.02 and np.max(abs(y[:,2]))<2,peak=float(np.max(abs(y[:,2]))));e.close()
    e=engine(0);e.set_params({'x_fm_ba':4,'x_fm_ab':3,'x_pm_ab':.2,'x_feedback':.1,'x_index':1});y,t=e.render(inputs(seconds=.5,hz=220),True)
    check('Signed cross FM traverses zero without nonfinite output',np.min(t['hzA'])<0 and np.all(np.isfinite(y)),minimum_hz=float(np.min(t['hzA'])));e.close()
    # Both source selectors and control combinations are exercised; this is an
    # output-containment check, not an alias-free or perceptual-quality claim.
    stress=[]
    for a,b in [(0,8),(1,7),(2,3),(4,5),(6,6)]:
        e=engine(a);e.set_params({'x_b_model':b,'x_b_level':1,'x_a_fold':4,'x_b_fold':4,'x_fm_ab':4,'x_fm_ba':4,'x_pm_ab':1,'x_pm_ba':1,'x_index':1,'x_feedback':1,'x_sync':2})
        e.set_buffer('sourceA',np.sin(np.arange(4800)*2*np.pi*440/48000));e.set_buffer('sourceB',np.sin(np.arange(4800)*2*np.pi*440/48000));e.set_params({'source_frames_a':4800,'source_frames_b':4800})
        x=inputs(seconds=.3,hz=330);x[100:104,0]=[np.nan,np.inf,-np.inf,0];x[120:124,4]=[np.nan,np.inf,-np.inf,1];y=e.render(x)
        stress.append({'A':a,'B':b,'finite':bool(np.isfinite(y).all()),'peak':float(np.max(abs(y[:,:4])))});e.close()
    check('Mixed-source stress and invalid input containment',all(s['finite'] and s['peak']<=2.001 for s in stress),cases=stress)
    e=engine(0);e.set_params({'x_ready':0});y=e.render(inputs(seconds=.05));check('Unready materials mute all outputs',np.max(abs(y))==0);e.close()
    # Cross-language integration: material generation is JS; the oscillator
    # reads those exact float32 buffers through the translated Gen algorithm.
    fixture=actual_material_fixture();f=fixture[0];e=engine(1)
    e.set_buffer('wtA',f['wavetable']);e.set_buffer('partialA',f['partials'])
    e.set_params({'x_a_frames':f['frames'],'x_a_position':0})
    y=e.render(inputs(seconds=.7,hz=110));frequency=peak_frequency(y[-24000:,2],48000)
    check('Delivered JS factory tables play through the actual Gen reader',abs(frequency-110)<2.1 and .94<float(np.max(abs(y[-12000:,2])))<.951,
          frequency_hz=frequency,peak=float(np.max(abs(y[-12000:,2]))));e.close()
    variants=[]
    for settings in [{'x_a_navigation':0,'x_a_position':1},{'x_a_navigation':1,'x_a_column':1,'x_a_row':0}]:
        e=engine(1);e.set_buffer('wtA',f['wavetable']);e.set_params({'x_a_frames':f['frames'],**settings});variants.append(e.render(inputs(seconds=.6,hz=110))[-8000:,2]);e.close()
    difference=float(np.max(abs(variants[0]-variants[1])))
    check('Factory final frame agrees between linear and grid navigation',difference<1e-10,maximum_difference=difference)
    # Audition reads one separate frame, including its own mips, and bypasses
    # every normal oscillator choice, table position and modulation path.
    cycle=np.sin(2*np.pi*2*np.arange(2048)/2048)
    preview=np.tile(cycle,11)
    rendered=[]
    for noisy in (False,True):
        e=engine(8 if noisy else 1);e.set_buffer('auditionWT',preview)
        settings={'audition_on':1,'audition_side':0,'x_a_semitones':12,'x_a_cents':0,'x_ready':0}
        if noisy:settings.update({'x_b_model':7,'x_a_position':1,'x_a_navigation':1,'x_a_fold':4,'x_a_bias':.8,'x_a_pan':-1,'x_a_level':0,'x_fm_ab':4,'x_fm_ba':4,'x_pm_ab':1,'x_pm_ba':1,'x_feedback':1,'x_index':1,'x_ratio':7,'gm_route1_target':53,'gm_route1_source':3,'gm_route1_amount':1})
        e.set_params(settings);x=inputs(seconds=.3,hz=110)
        if noisy:x=np.pad(x,((0,0),(0,4)));x[:,2:4]=.9;x[:,6:]=1
        y=e.render(x);rendered.append(y[:,:2]);e.close()
    phase=np.arange(len(rendered[0]))*220/48000;idx=(phase%1)*2048;i=np.floor(idx).astype(int);j=(i+1)%2048
    expected=.35*(cycle[i]+(cycle[j]-cycle[i])*(idx-i))
    audition_error=float(np.max(abs(rendered[0][:,0]-expected)))
    check('Selected-frame audition is exact, centered and independent of source mode, materials readiness and all modulation',
          audition_error<1e-10 and np.array_equal(rendered[0][:,0],rendered[0][:,1]) and np.array_equal(rendered[0],rendered[1]),maximum_sample_error=audition_error)
    e=engine(1);e.set_buffer('auditionWT',preview)
    e.set_params({'audition_on':1,'audition_side':1,'x_a_semitones':12,'x_b_semitones':12,'x_ratio':1.5})
    y=e.render(inputs(seconds=.6,hz=110));f=peak_frequency(y[-24000:,0],48000)
    check('B frame audition uses stored pair transposition, B interval and B/A ratio',abs(f-1320)<2.1 and np.max(abs(y[:,2]))==0 and np.max(abs(y[:,3]))>.9,dominant_hz=f);e.close()
    e=engine(1);e.set_buffer('auditionWT',np.concatenate([np.full(2048,k/10) for k in range(11)]));e.set_params({'audition_on':1})
    y=e.render(inputs(seconds=.02,hz=5000));expected=.35*min(10,max(0,np.log2(2048*5000/(48000*.45))))/10
    check('Audition uses single-frame mip stride and crossfades the restricted mip at high pitches',np.max(abs(y[:,0]-expected))<1e-12,expected_sample=float(expected));e.close()
    e=engine(1);e.set_params({'audition_on':1});y=e.render(inputs(seconds=.02));check('Unprepared audition buffer produces silence',np.max(abs(y[:,:4]))==0);e.close()
    bounds=[]
    for enabled,length in [(0,0),(0,22528),(1,0),(1,1),(1,2048),(1,22527),(1,22528)]:
        e=engine(0);e.set_params({'audition_on':enabled})
        if length:e.set_buffer('auditionWT',np.ones(length)*.2)
        x=inputs(seconds=.005);y=e.render(x)
        reads=e.audition_reads();invalid=e.audition_reads(invalid=True)
        expected_reads=4*len(x) if enabled and length>=22528 else 0
        assert reads==expected_reads and invalid==0,(enabled,length,reads,invalid)
        if enabled and length<22528:assert np.max(abs(y[:,:4]))==0
        assert np.isfinite(y).all()
        bounds.append({'enabled':enabled,'buffer_frames':length,'actual_peek_calls':reads,'invalid_peek_calls':invalid})
        e.close()
    check('Inactive, missing and short audition buffers are never read; valid preview performs only bounded mip reads',True,cases=bounds)
    report={'status':'passed','verification':'same-source C++ numerical reference; not native Max/Gen execution',
            'genexpr_sha256':hashlib.sha256(PATH.read_bytes()).hexdigest(),
            'schema_sha256':hashlib.sha256(SPEC_PATH.read_bytes()).hexdigest(),
            'materials_js_sha256':hashlib.sha256((ROOT/'oscillator_materials_v061.js').read_bytes()).hexdigest(),
            'checks':results,'check_count':len(results)}
    path=ROOT/'verification_expanded_dsp.json';path.write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps({'status':'passed','checks':len(results),'report':str(path)}))

if __name__=='__main__':main()
