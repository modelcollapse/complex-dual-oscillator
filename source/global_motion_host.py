"""Shared LFO audio graph helpers; base controls remain parent-owned."""
import json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
SPEC=json.loads((ROOT/'source/global_motion_spec.json').read_text())
SOURCES=sorted(SPEC['sources'], key=lambda source: source['id'])
OUTPUT_COUNT=1+max(max(source['value_output'], source['phase_output']) for source in SOURCES)

class GlobalMotion:
    def __init__(self,patch,controls):
        self.p=patch;self.controls=controls;self.cache={};self.targets={t['key']:t for t in SPEC['targets'] if t['id']}
        p=patch
        self.gen=p.obj('gen~ global_lfo',ins=2,outs=OUTPUT_COUNT,types=['signal']*OUTPUT_COUNT,varname='global_lfo')
        self.outputs=[]
        for n in range(OUTPUT_COUNT):
            q=p.obj('*~ 1.',ins=2,types=['signal']);p.wire(self.gen,q,so=n);self.outputs.append(q)
        for key in SPEC['schema']:
            if key.startswith('gm_route') or key=='gm_bypass':continue
            q=p.obj('prepend '+key);p.wire(controls[key],q);p.wire(q,self.gen)
        self.rows=[]
        bypass=p.obj('< 1',ins=2);p.wire(controls['gm_bypass'],bypass)
        master=p.smooth(bypass,1.,10)
        source_outputs=[self.outputs[source['value_output']] for source in SOURCES]
        for n in range(1,SPEC['route_count']+1):
            sources=[]
            for source,output in enumerate(source_outputs,1):
                choose=p.obj('== '+str(source),ins=2);p.wire(controls[f'gm_route{n}_source'],choose)
                select=p.smooth(choose,1. if SPEC['defaults'][f'gm_route{n}_source']==source else 0.,10)
                sources.append(p.binary('*~',output,select))
            total=sources[0]
            for item in sources[1:]:total=p.binary('+~',total,item)
            amount=p.smooth(controls[f'gm_route{n}_amount'],0.,10)
            enabled=p.smooth(controls[f'gm_route{n}_enabled'],1.,10)
            value=p.binary('*~',p.binary('*~',p.binary('*~',total,amount),enabled),master)
            self.rows.append((value,controls[f'gm_route{n}_target']))
        # Dedicated audio-rate lanes: smoothing has no scheduler/JS return.
        # Both ramp lengths follow the actual DSP sampling rate (five ms).
        dsp_state=p.obj('dspstate~',ins=1,outs=4,types=['int','float','int','int'],varname='sequencer_lane_dsp_state')
        ramp_samples=p.obj('* 0.005',ins=2,varname='sequencer_lane_ramp_samples')
        p.wire(dsp_state,ramp_samples,so=1)
        rounding=p.obj('+ 0.5',ins=2)
        samples=p.obj('i',ins=2,varname='sequencer_lane_ramp_integer')
        p.wire(ramp_samples,rounding);p.wire(rounding,samples)
        self.sequencer_lanes=[]
        for lane in (1,2):
            signal=p.obj('rampsmooth~ 240 240',ins=3,types=['signal'],varname=f'sequencer_lane{lane}_signal')
            p.wire(samples,signal,di=1);p.wire(samples,signal,di=2)
            self.sequencer_lanes.append(signal)
            amount=p.smooth(controls[f'seq_lane{lane}_amount'],0.,10)
            self.rows.append((p.binary('*~',signal,amount),controls[f'seq_lane{lane}_target']))
    def normalized(self,key):
        if key in self.cache:return self.cache[key]
        p=self.p;target=self.targets[key];parts=[]
        for value,selector in self.rows:
            match=p.obj('== '+str(target['id']),ins=2);p.wire(selector,match)
            parts.append(p.binary('*~',value,p.smooth(match,0.,10)))
        result=parts[0]
        for value in parts[1:]:result=p.binary('+~',result,value)
        self.cache[key]=result
        return result
    def delta(self,key):
        return self.p.unary('*~ '+str(self.targets[key]['span']),self.normalized(key))
    def effective(self,key,base):
        p=self.p;t=self.targets[key]
        if t['scale']=='log':
            ratio=p.obj('pow~ '+str(t['high']/t['low']),ins=2,types=['signal'])
            p.wire(p.unary('clip~ -1. 1.',self.normalized(key)),ratio)
            value=p.binary('*~',base,ratio)
        else:value=p.binary('+~',base,self.delta(key))
        return p.unary('clip~ '+str(t['low'])+' '+str(t['high']),value)
    def control(self,key,initial=0.,ms=20):
        return self.effective(key,self.p.smooth(self.controls[key],initial,ms))
    def meters(self,destination):
        p=self.p
        clock=p.obj('qmetro 50');p.wire(p.obj('loadmess 1'),clock)
        for source_spec in SOURCES:
            n=source_spec['id']
            order=p.obj('t b b',outs=2,types=['bang','bang']);p.wire(clock,order)
            value=p.obj('snapshot~',ins=2,types=['float']);phase=p.obj('snapshot~',ins=2,types=['float'])
            source=source_spec['value_output']
            cycle=source_spec['phase_output']
            p.wire(self.outputs[source],value);p.wire(self.outputs[cycle],phase)
            p.wire(order,phase,so=1);p.wire(order,value)
            pair=p.obj('pack 0. 0.',ins=2);p.wire(value,pair);p.wire(phase,pair,di=1)
            q=p.obj('prepend meter '+str(n));p.wire(pair,q);p.wire(q,destination)
