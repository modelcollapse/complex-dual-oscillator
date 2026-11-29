#!/usr/bin/env python3
"""Build the independently selectable dual-source Gen engine.

All DSP is original code. Mutable Instruments binaries are not modified.
The Gen source is also the input of the offline numerical reference.
"""
from pathlib import Path
import json
import importlib.util
import global_motion_codegen as gm

ROOT = Path(__file__).resolve().parents[1]
MODES = ['Classic', 'Wavetable', 'Additive', 'Ensemble', 'Phase distortion',
         'Wave terrain', 'Scanned', 'Spectral', 'Granular']
PARAMETERS = []
GROUPS = {}
MENUS = {}

def parameter(key, lo, hi, default, label, group, integer=False, menu=None):
    PARAMETERS.append((key,lo,hi,default,integer,label))
    GROUPS.setdefault(group,[]).append(key)
    if menu is not None:
        MENUS[key] = menu

for side in ['a','b']:
    stem='x_'+side+'_'
    parameter(stem+'model',0,8,1 if side=='a' else 0,'Source',side+'_common',True,MODES)
    parameter(stem+'semitones',-48,48,0,'Semitones',side+'_common')
    parameter(stem+'cents',-100,100,0 if side=='a' else 4,'Cents',side+'_common')
    parameter(stem+'level',0,1,.65 if side=='a' else .4,'Level',side+'_common')
    parameter(stem+'pan',-1,1,-.25 if side=='a' else .25,'Pan',side+'_common')
    parameter(stem+'fold',0,4,0,'Fold',side+'_common')
    parameter(stem+'bias',-.8,.8,0,'Bias',side+'_common')
    parameter(stem+'wave',0,3,0,'Waveform',side+'_0',True,['Sine','Triangle','Saw','Pulse'])
    parameter(stem+'pw',.02,.98,.5,'Pulse width',side+'_0')
    parameter(stem+'position',0,1,0,'Position',side+'_1')
    parameter(stem+'navigation',0,1,0,'Navigation',side+'_1',True,['Linear','8 × 4 grid'])
    parameter(stem+'row',0,1,0,'Row',side+'_1')
    parameter(stem+'column',0,1,0,'Column',side+'_1')
    parameter(stem+'interp',0,1,1,'Frame blend',side+'_1',True,['Stepped','Smooth'])
    parameter(stem+'partials',1,32,16,'Partial count',side+'_2',True)
    parameter(stem+'stretch',.25,3,1,'Ratio stretch',side+'_2')
    parameter(stem+'tilt',-2,2,0,'Spectral tilt',side+'_2')
    parameter(stem+'odd_even',-1,1,0,'Odd / even',side+'_2')
    parameter(stem+'voices',1,8,4,'Voice count',side+'_3',True)
    parameter(stem+'ensemble_detune',0,100,12,'Detune cents',side+'_3')
    parameter(stem+'ensemble_spread',0,1,.6,'Stereo spread',side+'_3')
    parameter(stem+'ensemble_wave',0,2,0,'Voice waveform',side+'_3',True,['Sine','Triangle','Saw'])
    parameter(stem+'pd_bend',-.95,.95,0,'Phase bend',side+'_4')
    parameter(stem+'pd_shape',0,2,0,'Phase mapping',side+'_4',True,['Breakpoint','Sinusoidal','Resonant window'])
    parameter(stem+'pd_resonance',1,16,1,'Resonance ratio',side+'_4')
    parameter(stem+'terrain_surface',0,3,0,'Surface',side+'_5',True,['Crossed sines','Radial ripples','Saddle','Sine product'])
    parameter(stem+'terrain_x',-1,1,0,'X offset',side+'_5')
    parameter(stem+'terrain_y',-1,1,0,'Y offset',side+'_5')
    parameter(stem+'terrain_radius',.01,2,.7,'Orbit radius',side+'_5')
    parameter(stem+'terrain_ratio',.125,8,1,'Y / X ratio',side+'_5')
    parameter(stem+'terrain_warp',0,1,.2,'Surface detail',side+'_5')
    parameter(stem+'scan_speed',.1,8,1,'Motion speed',side+'_6')
    parameter(stem+'scan_tension',0,1,.25,'Spring tension',side+'_6')
    parameter(stem+'scan_damping',0,1,.08,'Damping',side+'_6')
    parameter(stem+'scan_strike',0,1,.25,'Strike position',side+'_6')
    parameter(stem+'scan_excite',0,1,.7,'Strike energy',side+'_6')
    parameter(stem+'scan_input',0,1,0,'Audio excitation',side+'_6')
    parameter(stem+'lfo_rate',.01,40,.11 if side=='a' else .07,'LFO rate Hz',side+'_motion')
    parameter(stem+'lfo_depth',-1,1,0,'LFO amount',side+'_motion')
    parameter(stem+'lfo_target',0,7,1,'LFO destination',side+'_motion',True,
              ['Off','Position / row','Column / spread','Shape','Fold','Pan','Pitch','Level'])

parameter('x_ratio',.125,8,1,'B / A ratio','interaction')
parameter('x_fm_ab',0,4,0,'FM A → B','interaction')
parameter('x_fm_ba',0,4,0,'FM B → A','interaction')
parameter('x_pm_ab',0,1,0,'PM A → B','interaction')
parameter('x_pm_ba',0,1,0,'PM B → A','interaction')
parameter('x_feedback',0,1,0,'Self PM','interaction')
parameter('x_index',0,1,.5,'FM / PM index','interaction')
parameter('x_sync',0,2,0,'Sync','interaction',True,['Free-running','A resets B','A reverses B'])
parameter('x_reset',0,1,0,'Phase on trigger','interaction',True,['Free-running','Restart phases'])
G_TARGETS=['Off','A position / row','B position / row','A column / spread','B column / spread',
           'A shape','B shape','A+B fold','FM / PM index','A+B pan','B pitch']
for i in [1,2]:
    parameter('x_g'+str(i)+'_target',0,10,0,'Gesture '+str(i),'gestures',True,G_TARGETS)

RUNTIME={
    'x_a_frames':[1,32,1,True], 'x_b_frames':[1,32,1,True],
    'x_ready':[0,1,0,True],
    'audition_on':[0,1,0,True], 'audition_side':[0,1,0,True],
}

def sample_module():
    path=ROOT/'source/expanded_sample_parts.py'
    if not path.exists(): return None
    spec=importlib.util.spec_from_file_location('expanded_sample_parts',path)
    mod=importlib.util.module_from_spec(spec); spec.loader.exec_module(mod)
    return mod

def schema():
    out={'version':'0.4','modes':MODES,
         'schema':{k:[lo,hi,int(i)] for k,lo,hi,d,i,l in PARAMETERS},
         'defaults':{k:d for k,lo,hi,d,i,l in PARAMETERS},
         'labels':{k:l for k,lo,hi,d,i,l in PARAMETERS},
         'groups':dict(GROUPS),'menus':dict(MENUS),
         'log_parameters':['x_ratio']+[f'x_{s}_'+k for s in ['a','b'] for k in ['lfo_rate','terrain_ratio','scan_speed']],
         'runtime_parameters':dict(RUNTIME),
         'buffers':{'wtA':[720896,1],'wtB':[720896,1], 'auditionWT':[22528,1],
                    'partialA':[32,4],'partialB':[32,4],
                    'sourceA':[0,1],'sourceB':[0,1],
                    'spectralA':[512,1],'spectralB':[512,1]},
         'inputs':['frequency_hz','trigger','gesture1','gesture2','audioA','audioB'] + [
             'global_'+('env' if source['kind']=='envelope' else 'lfo')+str(source['index'])
             for source in gm.SOURCES] + gm.SEQUENCER_INPUT_NAMES,
         'outputs':['stereo_L','stereo_R','source_A','source_B','carrier_A','carrier_B']}
    out['modulation_map']={
        '0':{'position':'Unused','column':'Unused','shape':'Pulse width (Pulse waveform)'},
        '1':{'position':'Linear table position or grid row','column':'Grid column','shape':'Unused'},
        '2':{'position':'Partial count','column':'Partial ratio stretch','shape':'Spectral tilt'},
        '3':{'position':'Voice count','column':'Stereo spread','shape':'Detune cents'},
        '4':{'position':'Unused','column':'Unused','shape':'Phase bend'},
        '5':{'position':'Orbit X offset','column':'Orbit radius','shape':'Surface detail'},
        '6':{'position':'Strike position','column':'Physical motion speed','shape':'Spring tension'},
        '7':{'position':'Stored-spectrum frame','column':'Spectral blur','shape':'Spectral tilt'},
        '8':{'position':'Grain source position','column':'Grain stereo spread','shape':'Grain density'},
    }
    sm=sample_module()
    if sm:
        ss=sm.spec()
        for key in ['schema','defaults','labels','groups','menus','runtime_parameters']:
            out[key].update(ss.get(key,{}))
        out['log_parameters'] += ss.get('log_parameters',[])
    out['runtime_parameters'].update({key:[lo,hi,default] for key,lo,hi,default,_ in gm.route_parameters()})
    return out

def write_schema():
    obj=schema()
    (ROOT/'source/expanded_schema.json').write_text(json.dumps(obj,indent=2,ensure_ascii=False)+'\n')
    return obj

FUNCTIONS=r'''// Original dual-source engine, v0.4.
// Sources are independently selected. All mutual feedback is one sample old.
// Runs at the host sample rate. External audio buffers retain their own rate.
ec_phase(x) {
    // Tiny negative inputs can round x-floor(x) to exactly 1. Keep [0,1).
    wrapped = x - floor(x);
    return wrapped >= 1 ? 0 : wrapped;
}
ec_safe(x, bound) {
    result = 0;
    if (x == x && abs(x) <= bound) { result = x; }
    return result;
}
// Branch-free oscillator helpers: every shape is computed, then selected.
ec_blep(p, d) {
    bw = max(0.0000001, d);
    tl = p / bw;
    th = (p - 1) / bw;
    lo = p < bw;
    hi = (p > 1 - bw) * (1 - lo);
    return lo * (2*tl - tl*tl - 1) + hi * (th*th + 2*th + 1);
}
ec_blamp(p,d) {
    bw = max(0.0000001, d);
    tl = 1 - p / bw;
    th = 1 + (p - 1) / bw;
    lo = p < bw;
    hi = (p > 1 - bw) * (1 - lo);
    return bw * (lo*tl*tl*tl + hi*th*th*th) / 3;
}
ec_classic(p,d,pw,wave) {
    sv = sin(6.283185307179586*p);
    tv = 1-4*abs(p-.5)+4*(ec_blamp(p,d)-ec_blamp(ec_phase(p-.5),d));
    sw = 2*p-1-ec_blep(p,d);
    pv = (p < pw ? 1 : -1)+ec_blep(p,d)-ec_blep(ec_phase(p-pw),d);
    return wave==1 ? tv : (wave==2 ? sw : (wave==3 ? pv : sv));
}
ec_fold(x,amount,bias) {
    driven=(x+bias)*(1+2*amount);
    wrapped=driven+1-4*floor((driven+1)*.25);
    return 1-abs(wrapped-2);
}
'''

def wavetable(side):
    S=side.upper(); s=side.lower()
    # Scalar reads are expanded explicitly; no interpolation may cross a frame.
    pre=f'''wtCount{S}=floor(clamp(x_{s}_frames,1,32));
wtPos{S}=clamp(sx_{s}_position+positionMod{S},0,1)*(wtCount{S}-1);
wtX{S}=clamp(sx_{s}_column+columnMod{S},0,1)*7;
wtY{S}=clamp(sx_{s}_row+positionMod{S},0,1)*3;
wtBlend{S}=floor(clamp(x_{s}_interp,0,1)+.5);
// Both navigation branches update variables owned by this outer scope.
wtF00{S}=0; wtF10{S}=0; wtF01{S}=0; wtF11{S}=0; wtFX{S}=0; wtFY{S}=0;
if (x_{s}_navigation < .5) {{
    wtF00{S}=floor(wtPos{S}); wtF10{S}=min(wtCount{S}-1,wtF00{S}+1);
    wtF01{S}=wtF00{S}; wtF11{S}=wtF10{S};
    wtFX{S}=wtBlend{S}*(wtPos{S}-wtF00{S}); wtFY{S}=0;
}} else {{
    wtIX{S}=floor(wtX{S}); wtIY{S}=floor(wtY{S});
    wtF00{S}=min(wtCount{S}-1,wtIY{S}*8+wtIX{S});
    wtF10{S}=min(wtCount{S}-1,wtIY{S}*8+min(7,wtIX{S}+1));
    wtF01{S}=min(wtCount{S}-1,min(3,wtIY{S}+1)*8+wtIX{S});
    wtF11{S}=min(wtCount{S}-1,min(3,wtIY{S}+1)*8+min(7,wtIX{S}+1));
    wtFX{S}=wtBlend{S}*(wtX{S}-wtIX{S}); wtFY{S}=wtBlend{S}*(wtY{S}-wtIY{S});
}}
// Floor selects a table which remains below .45*sr at the top of each
// transition interval. Crossfade towards the NEXT more restricted table.
wtMip{S}=clamp(log2(max(1,2048*abs(hz{S})/(samplerate*.45))),0,10);
wtLo{S}=floor(wtMip{S}); wtHi{S}=min(10,wtLo{S}+1); wtMF{S}=wtMip{S}-wtLo{S};
wtSample{S}=read{S}*2048; wtI{S}=floor(wtSample{S}); wtJ{S}=wtI{S}+1;
if (wtJ{S}>=2048) {{ wtJ{S}=0; }}
wtSF{S}=wtSample{S}-wtI{S};
'''
    reads=[]
    for m,mvar in [('L','Lo'),('H','Hi')]:
        for c in ['00','10','01','11']:
            reads.append(f'''wtBase{m}{c}{S}=({ 'wt'+mvar+S}*32+wtF{c}{S})*2048;
wtV{m}{c}{S}=peek(wt{S},wtBase{m}{c}{S}+wtI{S},0);
wtV{m}{c}{S}=wtV{m}{c}{S}+(peek(wt{S},wtBase{m}{c}{S}+wtJ{S},0)-wtV{m}{c}{S})*wtSF{S};
''')
        reads.append(f'''wtRow{m}0{S}=wtV{m}00{S}+(wtV{m}10{S}-wtV{m}00{S})*wtFX{S};
wtRow{m}1{S}=wtV{m}01{S}+(wtV{m}11{S}-wtV{m}01{S})*wtFX{S};
wtValue{m}{S}=wtRow{m}0{S}+(wtRow{m}1{S}-wtRow{m}0{S})*wtFY{S};
''')
    return pre+''.join(reads)+f'''raw{S}=wtValueL{S}+(wtValueH{S}-wtValueL{S})*wtMF{S};
raw{S}L=raw{S}; raw{S}R=raw{S};
'''

def bank(side):
    S=side.upper();s=side.lower()
    return f'''bankCount{S}=mode{S}==2 ? floor(clamp(x_{s}_partials+positionMod{S}*31,1,32)) : floor(clamp(x_{s}_voices+positionMod{S}*7,1,8));
bankSum{S}=0; bankL{S}=0; bankR{S}=0;
for (bk{S}=0; bk{S}<32; bk{S}+=1) {{
    if (bk{S}<bankCount{S}) {{
        bankRatio{S}=clamp(ec_safe(peek(partial{S},bk{S},0),256),.03125,128);
        bankAmp{S}=clamp(ec_safe(peek(partial{S},bk{S},1),8),0,4);
        bankOffset{S}=ec_phase(ec_safe(peek(partial{S},bk{S},2),100000));
        bankPan{S}=clamp(ec_safe(peek(partial{S},bk{S},3),8),-1,1);
        if (mode{S}==2) {{
            bankRatio{S}=pow(bankRatio{S},clamp(sx_{s}_stretch+columnMod{S},.25,3));
            bankAmp{S}=bankAmp{S}*pow(bk{S}+1,clamp(sx_{s}_tilt+shapeMod{S}*2,-2,2));
            bankParity{S}=bk{S}-2*floor(bk{S}*.5);
            bankAmp{S}=bankAmp{S}*(bankParity{S}<.5 ? 1-max(0,sx_{s}_odd_even) : 1+min(0,sx_{s}_odd_even));
        }} else {{
            bankSpread{S}=bankCount{S}>1 ? 2*bk{S}/(bankCount{S}-1)-1 : 0;
            bankRatio{S}=bankRatio{S}*pow(2,bankSpread{S}*clamp(sx_{s}_ensemble_detune+shapeMod{S}*100,0,100)/1200);
            bankPan{S}=clamp(bankPan{S}+bankSpread{S}*clamp(sx_{s}_ensemble_spread+columnMod{S},0,1),-1,1);
        }}
        bankInc{S}=clamp(hz{S}*bankRatio{S}/samplerate,-.49,.49);
        bankBand{S}=clamp((.48-abs(hz{S}*bankRatio{S}/samplerate))/.03,0,1);
        bankPhase{S}=peek(bankPhase{S},bk{S},0);
        if (reset{S}) {{ bankPhase{S}=0; }}
        bankPhase{S}=ec_phase(bankPhase{S}+bankInc{S});
        bankRead{S}=ec_phase(bankPhase{S}+bankOffset{S}+pm{S}*bankRatio{S});
        bankValue{S}=sin(6.283185307179586*bankRead{S});
        if (mode{S}==3) {{ bankValue{S}=ec_classic(bankRead{S},min(.49,abs(bankInc{S})),.5,floor(clamp(x_{s}_ensemble_wave,0,2)+.5)); }}
        bankWeight{S}=bankAmp{S}*bankBand{S};
        bankL{S}=bankL{S}+bankValue{S}*bankWeight{S}*sqrt((1-bankPan{S})*.5);
        bankR{S}=bankR{S}+bankValue{S}*bankWeight{S}*sqrt((1+bankPan{S})*.5);
        bankSum{S}=bankSum{S}+bankWeight{S};
        poke(bankPhase{S},bankPhase{S},bk{S},0);
    }}
}}
raw{S}L=bankL{S}/max(1,bankSum{S});
raw{S}R=bankR{S}/max(1,bankSum{S});
raw{S}=(raw{S}L+raw{S}R)*.5;
'''.replace('Data bankPhase','Data bankState')\
       .replace(f'peek(bankPhase{S},',f'peek(bankState{S},')\
       .replace(f'poke(bankPhase{S},',f'poke(bankState{S},')

def phase_distortion(side):
    S=side.upper();s=side.lower()
    return f'''pdBend{S}=clamp(sx_{s}_pd_bend+shapeMod{S},-.95,.95);
pdBreak{S}=.5+.49*pdBend{S};
pdPhase{S}=read{S} < pdBreak{S} ? .5*read{S}/pdBreak{S} : .5+.5*(read{S}-pdBreak{S})/(1-pdBreak{S});
if (x_{s}_pd_shape>=.5 && x_{s}_pd_shape<1.5) {{
    pdPhase{S}=read{S}+pdBend{S}*sin(6.283185307179586*read{S})/6.283185307179586;
}}
raw{S}=sin(6.283185307179586*pdPhase{S});
if (x_{s}_pd_shape>=1.5) {{
    pdRes{S}=min(sx_{s}_pd_resonance,max(1,samplerate*.40/max(.001,abs(hz{S}))));
    raw{S}=sin(6.283185307179586*pdRes{S}*pdPhase{S})*(.5-.5*cos(6.283185307179586*read{S}));
}}
raw{S}L=raw{S}; raw{S}R=raw{S};
'''

def terrain(side):
    S=side.upper();s=side.lower()
    return f'''terrainPY{S}=ec_phase(h_terrainPY{S}+hz{S}*sx_{s}_terrain_ratio/samplerate);
if (reset{S}) {{ terrainPY{S}=0; }}
terrainRadius{S}=clamp(sx_{s}_terrain_radius+columnMod{S},.01,2);
terrainX{S}=sx_{s}_terrain_x+positionMod{S}+terrainRadius{S}*cos(6.283185307179586*read{S});
terrainY{S}=sx_{s}_terrain_y+terrainRadius{S}*sin(6.283185307179586*(terrainPY{S}+pm{S}*sx_{s}_terrain_ratio));
terrainDetail{S}=1+3*clamp(sx_{s}_terrain_warp+shapeMod{S},0,1);
if (x_{s}_terrain_surface<.5) {{
    raw{S}=.5*(sin(3.141592653589793*terrainX{S}*terrainDetail{S})+sin(3.141592653589793*terrainY{S}));
}} else if (x_{s}_terrain_surface<1.5) {{
    raw{S}=sin(3.141592653589793*terrainDetail{S}*sqrt(terrainX{S}*terrainX{S}+terrainY{S}*terrainY{S}));
}} else if (x_{s}_terrain_surface<2.5) {{
    raw{S}=sin(3.141592653589793*(terrainX{S}*terrainX{S}-terrainY{S}*terrainY{S})*terrainDetail{S});
}} else {{
    raw{S}=sin(3.141592653589793*terrainX{S}*terrainDetail{S})*cos(3.141592653589793*terrainY{S});
}}
raw{S}L=raw{S}; raw{S}R=raw{S};
h_terrainPY{S}=terrainPY{S};
'''

def scanned(side):
    S=side.upper();s=side.lower()
    return f'''scanClock{S}=h_scanClock{S}+2000/samplerate;
scanStrike{S}=floor(clamp(sx_{s}_scan_strike+positionMod{S},0,1)*31+.5);
if (reset{S} || trigger) {{
    for (sk{S}=0;sk{S}<32;sk{S}+=1) {{
        scanDistance{S}=abs(sk{S}-scanStrike{S}); scanDistance{S}=min(scanDistance{S},32-scanDistance{S});
        scanShape{S}=exp(-.18*scanDistance{S}*scanDistance{S})-.13055;
        poke(scanPos{S},clamp(peek(scanPos{S},sk{S},0)+scanShape{S}*sx_{s}_scan_excite,-2,2),sk{S},0);
    }}
}}
if (scanClock{S}>=1) {{
    scanClock{S}=ec_phase(scanClock{S});
    scanDt{S}=clamp(sx_{s}_scan_speed+columnMod{S}*4,.1,8)/2000;
    scanK{S}=100+9900*clamp(sx_{s}_scan_tension+shapeMod{S},0,1);
    scanLoss{S}=exp(-(0.02+10*sx_{s}_scan_damping)*scanDt{S});
    for (sk{S}=0;sk{S}<32;sk{S}+=1) {{
        scanPrev{S}=sk{S}-1; if (scanPrev{S}<0) {{ scanPrev{S}=31; }}
        scanNext{S}=sk{S}+1; if (scanNext{S}>31) {{ scanNext{S}=0; }}
        scanP{S}=peek(scanPos{S},sk{S},0);
        scanV{S}=peek(scanVel{S},sk{S},0);
        scanForce{S}=scanK{S}*(peek(scanPos{S},scanPrev{S},0)+peek(scanPos{S},scanNext{S},0)-2.02*scanP{S});
        if (sk{S}==scanStrike{S}) {{ scanForce{S}=scanForce{S}+input{S}*sx_{s}_scan_input*500; }}
        scanV{S}=clamp((scanV{S}+scanForce{S}*scanDt{S})*scanLoss{S},-100,100);
        scanP{S}=clamp(scanP{S}+scanV{S}*scanDt{S},-2,2);
        poke(scanNextPos{S},scanP{S},sk{S},0);
        poke(scanVel{S},scanV{S},sk{S},0);
    }}
    for (sk{S}=0;sk{S}<32;sk{S}+=1) {{ poke(scanPos{S},peek(scanNextPos{S},sk{S},0),sk{S},0); }}
}}
scanIndex{S}=read{S}*32; scanLow{S}=floor(scanIndex{S}); scanHigh{S}=scanLow{S}+1;
if (scanHigh{S}>31) {{ scanHigh{S}=0; }}
scanFirst{S}=peek(scanPos{S},scanLow{S},0);
raw{S}=.5*(scanFirst{S}+(peek(scanPos{S},scanHigh{S},0)-scanFirst{S})*(scanIndex{S}-scanLow{S}));
raw{S}L=raw{S}; raw{S}R=raw{S}; h_scanClock{S}=scanClock{S};
'''

def code(spec):
    import re
    sm=sample_module()
    if sm is None: raise RuntimeError('expanded_sample_parts.py is required for spectral/granular sources')
    chunks=[FUNCTIONS,gm.FUNCTIONS]
    for k,(lo,hi,isint) in spec['schema'].items():
        chunks.append(f'Param {k}({spec["defaults"][k]},min={lo},max={hi});\n')
    for k,v in spec['runtime_parameters'].items():
        chunks.append(f'Param {k}({v[2]},min={v[0]},max={v[1]});\n')
    for name in spec['buffers']:
        chunks.append(f'Buffer {name}("{name}");\n')
    histories={'h_init':0,'h_trigger':0,'h_phaseA':0,'h_phaseB':0,'h_directionB':1,
               'h_modA':0,'h_modB':0,'h_pmA':0,'h_pmB':0,'h_dcL':0,'h_dcR':0,
               'h_lastL':0,'h_lastR':0,'h_ready':0,'h_material_ready':0,
               'h_auditionPhase':0,'h_auditionOn':0}
    for S in ['A','B']:
        histories.update({f'h_mode{S}':0,f'h_fade{S}':0,f'h_lfo{S}':0,
                          f'h_terrainPY{S}':0,f'h_scanClock{S}':0})
        chunks.append(f'Data bankState{S}(32);\nData scanPos{S}(32);\nData scanVel{S}(32);\nData scanNextPos{S}(32);\n')
    for k,(lo,hi,isint) in spec['schema'].items():
        if not isint: histories['h_s'+k]=spec['defaults'][k]
    for k,v in histories.items(): chunks.append(f'History {k}({v});\n')
    chunks.append(gm.route_histories())
    chunks.append(sm.declarations())
    chunks.append('''
controlAlpha=1-exp(-1/(samplerate*.005));
ready=x_ready>=.5;
materialRise=ready && !h_material_ready;
triggerHigh=in2>.5;
trigger=triggerHigh && !h_trigger;
inputA=clamp(ec_safe(in5,100000),-8,8); inputB=clamp(ec_safe(in6,100000),-8,8);
gesture1=clamp(ec_safe(in3,100000),-1,1); gesture2=clamp(ec_safe(in4,100000),-1,1);
''')
    chunks.append(gm.route_body('controlAlpha'))
    for k,(lo,hi,isint) in spec['schema'].items():
        if not isint:
            chunks.append(f'b{k}=h_s{k}+controlAlpha*(clamp(ec_safe({k},100000000),{lo},{hi})-h_s{k});\n')
            chunks.append(gm.apply_target(k,'b'+k,'s'+k))
    chunks.append('''
lfoA=ec_phase(h_lfoA+sx_a_lfo_rate/samplerate); lfoB=ec_phase(h_lfoB+sx_b_lfo_rate/samplerate);
motionA=sin(6.283185307179586*lfoA)*sx_a_lfo_depth;
motionB=sin(6.283185307179586*lfoB)*sx_b_lfo_depth;
indexMod=(x_g1_target==8 ? gesture1 : 0)+(x_g2_target==8 ? gesture2 : 0);
index=clamp(sx_index+indexMod,0,1);
''')
    for S in ['A','B']:
        s=S.lower();baseid=1 if s=='a' else 2
        for name,lfotarget,gid in [('position',1,baseid),('column',2,baseid+2),('shape',3,baseid+4),('fold',4,7),('pan',5,9)]:
            chunks.append(f'{name}Mod{S}=(x_{s}_lfo_target=={lfotarget} ? motion{S} : 0)+(x_g1_target=={gid} ? gesture1 : 0)+(x_g2_target=={gid} ? gesture2 : 0);\n')
        chunks.append(f'pitchMod{S}=(x_{s}_lfo_target==6 ? motion{S} : 0);\n')
        if S=='B': chunks.append('pitchModB=pitchModB+(x_g1_target==10 ? gesture1 : 0)+(x_g2_target==10 ? gesture2 : 0);\n')
        chunks.append(f'''want{S}=floor(clamp(ec_safe(x_{s}_model,1000),0,8)+.5);
mode{S}=h_mode{S}; fade{S}=h_fade{S}; reset{S}=(trigger && x_reset>=.5) || materialRise;
if (!h_init) {{ mode{S}=want{S}; reset{S}=1; }}
if (want{S}!=mode{S}) {{
    fade{S}=max(0,fade{S}-1/(samplerate*.008));
    if (fade{S}<=0) {{ mode{S}=want{S}; reset{S}=1; }}
}} else {{ fade{S}=min(1,fade{S}+1/(samplerate*.008)); }}
''')
    chunks.append('''
baseHz=clamp(ec_safe(in1,10000000),.001,samplerate*.45);
nominalA=baseHz*pow(2,(sx_a_semitones+sx_a_cents*.01+pitchModA*12)/12);
nominalB=nominalA*sx_ratio*pow(2,(sx_b_semitones+sx_b_cents*.01+pitchModB*12)/12);
hzA=clamp(nominalA*(1+sx_fm_ba*index*h_modB),-samplerate*.45,samplerate*.45);
hzB=clamp(nominalB*(1+sx_fm_ab*index*h_modA),-samplerate*.45,samplerate*.45);
phaseA=h_phaseA+hzA/samplerate;
wrapA=phaseA<0 || phaseA>=1;
phaseA=ec_phase(phaseA);
if (resetA) { phaseA=0; wrapA=0; }
directionB=h_directionB;
if (x_sync<1.5) { directionB=1; }
if (x_sync>=1.5 && wrapA) { directionB=-directionB; }
hzB=hzB*directionB;
phaseB=ec_phase(h_phaseB+hzB/samplerate);
if ((x_sync>=.5 && x_sync<1.5 && wrapA) || resetB) { phaseB=0; resetB=1; }
pmA=index*(sx_pm_ba*h_modB+.25*sx_feedback*h_modA);
pmB=index*(sx_pm_ab*h_modA+.25*sx_feedback*h_modB);
readA=ec_phase(phaseA+pmA); readB=ec_phase(phaseB+pmB);
widthA=min(.49,max(.0000001,abs(hzA/samplerate+pmA-h_pmA)));
widthB=min(.49,max(.0000001,abs(hzB/samplerate+pmB-h_pmB)));
''')
    for S in ['A','B']:
        s=S.lower()
        chunks.append(f'raw{S}=0; raw{S}L=0; raw{S}R=0;\nif (mode{S}==0) {{\n')
        chunks.append(f'raw{S}=ec_classic(read{S},width{S},clamp(sx_{s}_pw+shapeMod{S}*.45,.02,.98),floor(clamp(x_{s}_wave,0,3)+.5));\nraw{S}L=raw{S};raw{S}R=raw{S};\n')
        chunks.append(f'}} else if (mode{S}==1) {{\n'+wavetable(S))
        chunks.append(f'}} else if (mode{S}==2 || mode{S}==3) {{\n'+bank(S))
        chunks.append(f'}} else if (mode{S}==4) {{\n'+phase_distortion(S))
        chunks.append(f'}} else if (mode{S}==5) {{\n'+terrain(S))
        chunks.append(f'}} else if (mode{S}==6) {{\n'+scanned(S))
        spectral=sm.spectral_body(S,f'hz{S}',f'read{S}','trigger',f'input{S}')
        granular=sm.granular_body(S,f'hz{S}',f'read{S}','trigger',f'input{S}')
        # Dezipper continuous sample/spectral controls with the same five-ms
        # parameter smoother. Discrete controls keep their exact integers.
        for k,(lo,hi,isint) in spec['schema'].items():
            if not isint:
                spectral=re.sub(r'\b'+re.escape(k)+r'\b','s'+k,spectral)
                granular=re.sub(r'\b'+re.escape(k)+r'\b','s'+k,granular)
        chunks.append(f'}} else if (mode{S}==7) {{\n'+spectral+f'raw{S}=sp{S};raw{S}L=raw{S};raw{S}R=raw{S};\n')
        chunks.append(f'}} else if (mode{S}==8) {{\n'+granular+f'raw{S}=gr{S};raw{S}L=gr{S}L;raw{S}R=gr{S}R;\n}}\n')
        chunks.append(f'''fold{S}=clamp(sx_{s}_fold+foldMod{S}*4,0,4);
folded{S}L=ec_fold(clamp(ec_safe(raw{S}L,10000),-4,4),fold{S},sx_{s}_bias);
folded{S}R=ec_fold(clamp(ec_safe(raw{S}R,10000),-4,4),fold{S},sx_{s}_bias);
if (fold{S}<=.000000001 && abs(sx_{s}_bias)<=.000000001) {{
    folded{S}L=clamp(ec_safe(raw{S}L,10000),-8,8);
    folded{S}R=clamp(ec_safe(raw{S}R,10000),-8,8);
}}
mod{S}=clamp((folded{S}L+folded{S}R)*.5,-1,1)*fade{S};
pan{S}=clamp(sx_{s}_pan+panMod{S},-1,1);
level{S}=clamp(sx_{s}_level+(x_{s}_lfo_target==7 ? motion{S} : 0),0,1)*fade{S};
mix{S}L=folded{S}L*level{S}*sqrt((1-pan{S})*.5);
mix{S}R=folded{S}R*level{S}*sqrt((1+pan{S})*.5);
''')
    chunks.append('''
preL=.5*(mixAL+mixBL); preR=.5*(mixAR+mixBR);
dcCoefficient=exp(-6.283185307179586*5/samplerate);
dcL=preL-h_lastL+dcCoefficient*h_dcL;
dcR=preR-h_lastR+dcCoefficient*h_dcR;
readyGain=h_ready+controlAlpha*((ready ? 1 : 0)-h_ready);
out1=clamp(ec_safe(dcL,1000),-2,2)*readyGain;
out2=clamp(ec_safe(dcR,1000),-2,2)*readyGain;
out3=modA*readyGain;out4=modB*readyGain;
out5=sin(6.283185307179586*phaseA)*readyGain;
out6=sin(6.283185307179586*phaseB)*readyGain;
// Isolated selected-frame audition. Read one eleven-mip cycle, independent of
// normal table navigation, source models, modulation, folding and stereo pan.
auditionActive=audition_on>=.5;
auditionB=audition_side>=.5;
auditionHz=baseHz*pow(2,(clamp(ec_safe(x_a_semitones,1000000),-48,48)+clamp(ec_safe(x_a_cents,1000000),-100,100)*.01)/12);
if (auditionB) {
    auditionHz=auditionHz*clamp(ec_safe(x_ratio,1000000),.125,8)*pow(2,(clamp(ec_safe(x_b_semitones,1000000),-48,48)+clamp(ec_safe(x_b_cents,1000000),-100,100)*.01)/12);
}
auditionHz=clamp(auditionHz,.001,samplerate*.45);
auditionPhase=auditionActive ? ec_phase(h_auditionPhase+auditionHz/samplerate) : 0;
if (auditionActive && !h_auditionOn) { auditionPhase=0; }
auditionSample=0;
if (auditionActive && dim(auditionWT)>=22528) {
auditionMip=clamp(log2(max(1,2048*auditionHz/(samplerate*.45))),0,10);
auditionLo=floor(auditionMip);auditionHi=min(10,auditionLo+1);auditionMF=auditionMip-auditionLo;
auditionIndex=auditionPhase*2048;auditionI=floor(auditionIndex);auditionJ=auditionI+1;
if (auditionJ>=2048) { auditionJ=0; }
auditionSF=auditionIndex-auditionI;
auditionLow=peek(auditionWT,auditionLo*2048+auditionI,0);
auditionLow=auditionLow+(peek(auditionWT,auditionLo*2048+auditionJ,0)-auditionLow)*auditionSF;
auditionHigh=peek(auditionWT,auditionHi*2048+auditionI,0);
auditionHigh=auditionHigh+(peek(auditionWT,auditionHi*2048+auditionJ,0)-auditionHigh)*auditionSF;
auditionSample=clamp(ec_safe(auditionLow+(auditionHigh-auditionLow)*auditionMF,1000),-1,1);
}
if (auditionActive) {
    out1=.35*auditionSample;out2=out1;
    out3=auditionB ? 0 : auditionSample;out4=auditionB ? auditionSample : 0;
    out5=auditionB ? 0 : sin(6.283185307179586*auditionPhase);
    out6=auditionB ? sin(6.283185307179586*auditionPhase) : 0;
}
// STATE COMMITS: cross-feedback reads the preceding sample until here.
h_phaseA=phaseA;h_phaseB=phaseB;h_pmA=pmA;h_pmB=pmB;
h_modA=modA;h_modB=modB;h_directionB=directionB;
h_modeA=modeA;h_modeB=modeB;h_fadeA=fadeA;h_fadeB=fadeB;
h_lfoA=lfoA;h_lfoB=lfoB;h_ready=readyGain;
h_material_ready=ready;
h_trigger=triggerHigh;h_init=1;
h_auditionPhase=auditionPhase;h_auditionOn=auditionActive;
h_lastL=preL;h_lastR=preR;h_dcL=ec_safe(dcL,1000);h_dcR=ec_safe(dcR,1000);
''')
    for k,(lo,hi,isint) in spec['schema'].items():
        if not isint: chunks.append(f'h_s{k}=b{k};\n')
    chunks.append(gm.route_commits())
    return ''.join(chunks)

def build(spec):
    from patch_build import Patch
    src=code(spec)
    (ROOT/'expanded_core_v061.genexpr').write_text(src)
    p=Patch()
    input_count=6+len(gm.SOURCES)+len(gm.SEQUENCER_INPUT_NAMES)
    ins=[p.obj('in '+str(i+1),ins=0,types=[''],rect=[20+i*110,20,70,22]) for i in range(input_count)]
    cb=p.box('codebox',[20,80,960,560],ins=input_count,outs=6,types=['']*6,code=src,fontname='Menlo',fontsize=11)
    outs=[p.obj('out '+str(i+1),outs=0,rect=[20+i*110,680,70,22]) for i in range(6)]
    for i,o in enumerate(ins): p.wire(o,cb,di=i)
    for i,o in enumerate(outs):p.wire(cb,o,so=i)
    patch={'patcher':{'fileversion':1,'appversion':{'major':8,'minor':6,'revision':5,'architecture':'x64','modernui':1},
                      'classnamespace':'dsp.gen','rect':[0,0,1020,740],'boxes':p.boxes,'lines':p.lines}}
    (ROOT/'expanded_core_v061.gendsp').write_text(json.dumps(patch,indent=2)+'\n')

if __name__=='__main__':
    result=write_schema();build(result)
    print(json.dumps({'parameters':len(result['schema']),'runtime':len(result['runtime_parameters']),
                      'source':str(ROOT/'expanded_core_v061.genexpr')}))
