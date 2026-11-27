#!/usr/bin/env python3
"""Execute the generated Gen fragments as C++ scalar equations, not native Max.

This restricted translator mechanically lifts Params, History, Data and Buffer
names into a C++ state object. The remaining arithmetic/branches/loops are the
literal GenExpr fragment. Native Gen compilation and native fzero~ are outside
this verification.
"""
from pathlib import Path
import ctypes
import hashlib
import json
import re
import subprocess
import tempfile
import numpy as np
import expanded_sample_parts as fragments
from build_monitor import monitor_code

ROOT = Path(__file__).resolve().parents[1]

def rewrite(code):
    for name in ['min','max','clamp','abs']:
        code=re.sub(r'\b'+name+r'\s*\(', 'ref_'+name+'(', code)
    return code

def compile_source(code, inputs, outputs, external_buffers=None):
    params=[]
    histories=[]
    arrays=[]
    external_buffers=external_buffers or {}
    clean=re.sub(r'//[^\n]*','',code)
    param_re=re.compile(r'Param\s+(\w+)\(([-+.0-9eE]+),\s*min=([-+.0-9eE]+),\s*max=([-+.0-9eE]+)\);')
    history_re=re.compile(r'History\s+(\w+)\(([-+.0-9eE]+)\);')
    data_re=re.compile(r'Data\s+(\w+)\((\d+)\);')
    params=[m.groups() for m in param_re.finditer(clean)]
    histories=[m.groups() for m in history_re.finditer(clean)]
    arrays=[m.groups() for m in data_re.finditer(clean)]
    clean=param_re.sub('',clean);clean=history_re.sub('',clean);clean=data_re.sub('',clean)
    declared={'samplerate'}|{f'in{i+1}' for i in range(inputs)}|{p[0] for p in params}|{p[0] for p in histories}|{p[0] for p in arrays}|set(external_buffers)
    variables=set(re.findall(r'\b([A-Za-z_]\w*)\s*=(?!=)',clean))-declared
    fields='\n'.join(f'double {n}={v};' for n,v,*_ in params+histories)
    all_arrays={n:int(count) for n,count in arrays};all_arrays.update(external_buffers)
    fields+='\n'+'\n'.join(f'Array {n}{{{count}}};' for n,count in all_arrays.items())
    setters='\n'.join(f'if(!std::strcmp(key,"{n}")){{{n}=ref_clamp(v,{lo},{hi});return 1;}}' for n,_,lo,hi in params)
    arrays_get='\n'.join(f'if(!std::strcmp(key,"{n}"))return &{n};' for n in all_arrays)
    locals_='\n'.join(f'double {n}=0;' for n in sorted(variables))
    calls=', '.join(f'input[{inputs}*i+{j}]' for j in range(inputs))
    sig=', '.join(f'double in{i+1}' for i in range(inputs))
    outs='\n'.join(f'output[{i}]=out{i+1};' for i in range(outputs))
    cpp='''#include <cmath>
#include <cstring>
#include <vector>
#include <cstddef>
#include <algorithm>
using std::sin;using std::cos;using std::exp;using std::pow;using std::floor;using std::sqrt;
double ref_min(double a,double b){return a<b?a:b;}
double ref_max(double a,double b){return a>b?a:b;}
double ref_clamp(double x,double a,double b){return ref_min(b,ref_max(a,x));}
double ref_abs(double x){return std::abs(x);}
double ec_phase(double x){double wrapped=x-floor(x);return wrapped>=1?0:wrapped;}
struct Array{std::vector<double> a;explicit Array(size_t n):a(n,0){}};
double peek(Array &a,double index,double channel){long i=long(index);return i>=0&&i<long(a.a.size())?a.a[i]:0;}
void poke(Array &a,double value,double index,double channel){long i=long(index);if(i>=0&&i<long(a.a.size()))a.a[i]=value;}
double dim(Array &a){return double(a.a.size());}
struct State{double samplerate;
'''+fields+'''
explicit State(double sr):samplerate(sr){}
int set(const char*key,double v){
'''+setters+'''
return 0;}
Array* get(const char*key){
'''+arrays_get+'''
return nullptr;}
void step('''+sig+''',double*output){
'''+locals_+'\n'+rewrite(clean)+'\n'+outs+'''
}};
extern "C" {
void* create(double sr){return new State(sr);}
void destroy(void*p){delete static_cast<State*>(p);}
int set(void*p,const char*k,double v){return static_cast<State*>(p)->set(k,v);}
void render(void*p,const double*input,double*output,size_t n){auto*s=static_cast<State*>(p);for(size_t i=0;i<n;i++)s->step('''+calls+f''',output+{outputs}*i);}}
int fill(void*p,const char*k,const double*values,size_t n){{auto*a=static_cast<State*>(p)->get(k);if(!a)return 0;a->a.assign(values,values+n);return 1;}}
double read(void*p,const char*k,size_t i){{auto*a=static_cast<State*>(p)->get(k);return a&&i<a->a.size()?a->a[i]:0;}}
}}
'''
    digest=hashlib.sha256(cpp.encode()).hexdigest()
    path=Path(tempfile.gettempdir())/'dual_v04_sample_reference'/digest
    path.mkdir(parents=True,exist_ok=True)
    cpath=path/'reference.cpp';libpath=path/'reference.so'
    cpath.write_text(cpp)
    if not libpath.exists():
        subprocess.run(['c++','-std=c++17','-O2','-shared','-fPIC',str(cpath),'-o',str(libpath)],capture_output=True,text=True,check=True)
    lib=ctypes.CDLL(str(libpath))
    ptr=ctypes.c_void_p;dp=ctypes.POINTER(ctypes.c_double)
    lib.create.argtypes=[ctypes.c_double];lib.create.restype=ptr
    lib.destroy.argtypes=[ptr]
    lib.set.argtypes=[ptr,ctypes.c_char_p,ctypes.c_double];lib.set.restype=ctypes.c_int
    lib.render.argtypes=[ptr,dp,dp,ctypes.c_size_t]
    lib.fill.argtypes=[ptr,ctypes.c_char_p,dp,ctypes.c_size_t];lib.fill.restype=ctypes.c_int
    lib.read.argtypes=[ptr,ctypes.c_char_p,ctypes.c_size_t];lib.read.restype=ctypes.c_double
    return lib

class Ref:
    def __init__(self,code,inputs,outputs,sr=48000,buffers=None):
        self.lib=compile_source(code,inputs,outputs,buffers);self.p=self.lib.create(sr)
        self.inputs=inputs;self.outputs=outputs;self.sr=sr
    def set(self,**values):
        for k,v in values.items():assert self.lib.set(self.p,k.encode(),v),k
    def fill(self,name,values):
        values=np.ascontiguousarray(values,dtype=np.float64)
        assert self.lib.fill(self.p,name.encode(),values.ctypes.data_as(ctypes.POINTER(ctypes.c_double)),len(values))
    def read(self,name,index):return self.lib.read(self.p,name.encode(),index)
    def render(self,values):
        x=np.ascontiguousarray(values,dtype=np.float64);assert x.ndim==2 and x.shape[1]==self.inputs
        y=np.empty((len(x),self.outputs),np.float64)
        self.lib.render(self.p,x.ctypes.data_as(ctypes.POINTER(ctypes.c_double)),y.ctypes.data_as(ctypes.POINTER(ctypes.c_double)),len(x))
        return y

def sample_code():
    s=fragments.spec();code=[]
    for name,(lo,hi,integer) in s['schema'].items():code.append(f'Param {name}({s["defaults"][name]}, min={lo}, max={hi});')
    for name,(lo,hi,default) in s['runtime_parameters'].items():code.append(f'Param {name}({default}, min={lo}, max={hi});')
    code+=['Param test_mode(7, min=7, max=8);','History h_carrier(0);',fragments.declarations(),'modeA=test_mode;','phaseA=ec_phase(h_carrier+in1/samplerate);','positionModA=0;columnModA=0;shapeModA=0;']
    code.append(fragments.body('A','in1','phaseA','in2 > 0.5','in3'))
    code+=['out1=modeA==7?spA:grAL;','out2=modeA==7?spA:grAR;','out3=grDensityA;','out4=grWindowSumA;','h_carrier=phaseA;']
    return '\n'.join(code)

def make_sample(sr=48000):
    return Ref(sample_code(),3,4,sr,{'sourceA':48000,'sourceB':48000,'spectralA':512,'spectralB':512})

def block(n,hz=220,audio=None,trigger=None):
    x=np.zeros((n,3));x[:,0]=hz
    if audio is not None:x[:,2]=audio
    if trigger is not None:x[:,1]=trigger
    return x

def dominant(x,sr):
    x=x-np.mean(x);spec=np.abs(np.fft.rfft(x*np.hanning(len(x))))
    return np.argmax(spec)*sr/len(x)

def run():
    checks=[]
    def record(name,**details):checks.append({'name':name,'passed':True,**details})
    sr=48000;t=np.arange(sr)/sr
    ref=make_sample(sr);ref.set(x_a_analysis_hz=110,x_a_spectral_time=20)
    audio=.7*np.sin(2*np.pi*110*t)+.2*np.sin(2*np.pi*220*t)
    y=ref.render(block(sr,220,audio))
    a1=ref.read('spMagA',0);a2=ref.read('spMagA',1)
    assert abs(a1-.7)<.025 and abs(a2-.2)<.025,(a1,a2)
    assert abs(dominant(y[-12000:,0],sr)-220)<5
    record('harmonic amplitudes and independent resynthesis pitch',partial1=a1,partial2=a2,output_hz=dominant(y[-12000:,0],sr))
    ref.set(x_a_spectral_mode=1,x_a_spectral_store=3,sp_capture_a=1)
    ref.render(block(1));stored=np.array([ref.read('spectralA',96+i) for i in range(32)])
    assert abs(stored[0]-a1)<1e-12
    ref.render(block(sr//4,audio=np.zeros(sr//4)))
    assert abs(ref.read('spMagA',0)-a1)<1e-12
    record('hold freezes analysis and capture stores selected slot')
    bank=np.zeros(512);bank[3*32]=.8;bank[4*32+1]=.8
    ref.fill('spectralA',bank);ref.set(x_a_spectral_mode=2,x_a_spectral_scan=3.5)
    ref.render(block(sr//2))
    assert abs(ref.read('spSmoothA',0)-.4)<.001 and abs(ref.read('spSmoothA',1)-.4)<.001
    record('stored spectrum interpolation',partial1=ref.read('spSmoothA',0),partial2=ref.read('spSmoothA',1))
    bank[:]=np.nan;ref.fill('spectralA',bank)
    y=ref.render(block(4096));assert np.isfinite(y).all()
    record('nonfinite stored spectrum containment')
    for source_sr in [44100,48000,96000]:
        r=make_sample(sr);samples=np.sin(2*np.pi*220*np.arange(source_sr)/source_sr)
        r.fill('sourceA',samples);r.set(test_mode=8,source_frames_a=len(samples),source_sr_a=source_sr,x_a_grain_root=69,x_a_grain_ms=1000,x_a_grain_density=2,x_a_grain_jitter=0,x_a_grain_pitchrand=0,x_a_grain_width=0)
        y=r.render(block(sr*2,440));freq=dominant(y[-sr:,0],sr)
        assert abs(freq-220)<2,(source_sr,freq)
        r.set(x_a_grain_pitch=12);y=r.render(block(sr*3,440));freq2=dominant(y[-sr:,0],sr)
        assert abs(freq2-440)<2,(source_sr,freq2)
        record('granular sample-rate and transpose '+str(source_sr),fundamental_hz=freq,octave_hz=freq2)
    r=make_sample(sr);r.fill('sourceA',np.ones(sr)*.9);r.set(test_mode=8,source_frames_a=sr,source_sr_a=sr,x_a_grain_root=69,x_a_grain_ms=1000,x_a_grain_density=100,x_a_grain_jitter=0,x_a_grain_width=1)
    trig=np.zeros(sr*2);trig[::48]=1
    y=r.render(block(len(trig),440,trigger=trig))
    assert np.isfinite(y).all() and np.max(np.abs(y[:,:2]))<=.900001
    active=sum(r.read('grAgeA',i)<r.read('grLengthA',i) for i in range(16));assert active<=16
    record('grain pool and actual-overlap normalization',maximum=float(np.max(np.abs(y[:,:2]))),active_grains=active)
    for reverse,sign in [(0,1),(1,-1)]:
        r=make_sample(sr);r.fill('sourceA',np.sin(2*np.pi*np.arange(sr)/sr));r.set(test_mode=8,source_frames_a=sr,source_sr_a=44100,x_a_grain_root=69,x_a_grain_jitter=0,x_a_grain_position=.5,x_a_grain_reverse=reverse)
        r.render(block(100,440));pos=r.read('grPosA',0)
        assert abs(pos-(sr*.5+sign*100*44100/sr))<1e-5,(reverse,pos)
    record('grain forward and reverse read direction')
    r=make_sample();r.set(test_mode=8);y=r.render(block(1000));assert np.max(np.abs(y[:,:2]))==0
    r.fill('sourceA',np.full(48000,np.nan));r.set(source_frames_a=48000);y=r.render(block(4800));assert np.isfinite(y).all() and np.max(np.abs(y[:,:2]))==0
    record('missing and nonfinite sample source containment')
    r=make_sample(sr);r.fill('sourceA',np.sin(2*np.pi*110*t));r.set(test_mode=8,source_frames_a=sr,source_sr_a=sr,x_a_grain_ms=1000,x_a_grain_density=2,x_a_grain_jitter=0,x_a_grain_pitchrand=0,x_a_grain_width=0)
    y=r.render(block(sr*2,220));freq=dominant(y[-sr:,0],sr)
    assert abs(freq-220)<2,freq
    d=fragments.spec()['defaults'];assert abs(440*2**((d['x_b_grain_root']-69)/12)-220)<1e-9 and d['x_b_analysis_hz']==220
    record('bundled source root tuning follows the played pitch',source_hz=110,played_hz=220,output_hz=freq)

    monitor=[]
    def monrecord(name,**details):monitor.append({'name':name,'passed':True,**details})
    m=Ref(monitor_code(),4,14,sr)
    tone=.5*np.sin(2*np.pi*1000*np.arange(sr*2)/sr)
    x=np.column_stack([tone,tone,tone,tone]);y=m.render(x)
    assert abs(y[-1,0]-.5/np.sqrt(2))<.001
    assert abs(y[-1,6]-.5)<1e-8 and y[-1,10]==0
    monrecord('RMS and sample peak calibration',rms=float(y[-1,0]),held_peak=float(y[-1,6]))
    x=np.array([[.98,-.98,1.2,-1.1]]*100);y=m.render(x)
    assert y[-1,10]==100 and y[-1,11]==100 and y[-1,6]==1.2
    m.render(np.zeros((1000,4)));assert m.render(np.zeros((1,4)))[0,10]==100
    m.set(reset_count=1);y=m.render(np.zeros((1,4)));assert y[0,10]==0 and y[0,6]==0
    monrecord('guard sample latch and reset')
    m=Ref(monitor_code(),4,14,sr);y=m.render(np.full((sr*8,4),.1));assert abs(y[-1,8]-.1)<.00004
    monrecord('one-second DC estimate',dc=float(y[-1,8]))
    y=m.render(np.array([[float('nan'),float('inf'),0,0]]));assert np.isfinite(y).all() and y[0,13]==2
    monrecord('nonfinite measurement input counter')
    result={'source_sha256':hashlib.sha256(Path(fragments.__file__).read_bytes()).hexdigest(),'verification':'same GenExpr equations mechanically translated to C++; not native Max','checks':checks}
    (ROOT/'verification_sample_spectral.json').write_text(json.dumps(result,indent=2)+'\n')
    result2={'source_sha256':hashlib.sha256((ROOT/'monitor_core.genexpr').read_bytes()).hexdigest(),'verification':'same GenExpr equations mechanically translated to C++; fzero~ not executed','checks':monitor}
    (ROOT/'verification_monitor_dsp.json').write_text(json.dumps(result2,indent=2)+'\n')
    print(json.dumps({'sample_spectral_groups':len(checks),'monitor_dsp_groups':len(monitor),'passed':True}))

if __name__=='__main__':run()
