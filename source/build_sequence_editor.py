"""A native 16-step pitch sequencer and two independent modulation lanes."""
from pathlib import Path
import json
from patch_build import Patch, BG, PANEL, FG, MUTED, ACCENT, EDGE
ROOT=Path(__file__).resolve().parents[1]
ALL=json.loads((ROOT/'instrument_spec.json').read_text())
MOTION=json.loads((ROOT/'source/global_motion_spec.json').read_text())
KEYS=[k for k in ALL['schema'] if k.startswith('seq_')]
if len(KEYS)!=106: raise RuntimeError('Build controller/spec first: expected106 sequencer parameters')
SPEC={'schema':{k:ALL['schema'][k] for k in KEYS},'defaults':{k:ALL['defaults'][k] for k in KEYS},'targets':MOTION['targets'],'route_count':MOTION['route_count']}
p=Patch();ui=p.obj('js sequence_ui.js #1',outs=0,varname='sequence_ui');controls={}
def box(q):return next(e['box'] for e in p.boxes if e['box']['id']==q)
def send(q,cmd):
    pre=p.obj('prepend '+cmd);p.wire(q,pre);p.wire(pre,ui)
def button(label,cmd,x,y,w,name):
    q=p.button(label,x,y,w,name);m=p.msg(cmd);p.wire(q,m);p.wire(m,ui);return q
def number(key,label,x,y,w=72):
    lo,hi,integer=SPEC['schema'][key];p.label(label,x,y,w,16,10,MUTED,varname='label_'+key)
    q=p.box('number' if integer else 'flonum',[x,y+19,w,26],ins=1,outs=2,types=['int' if integer else 'float','bang'],ui=True,varname='ui_'+key,minimum=lo,maximum=hi,format=0 if integer else 6,bgcolor=PANEL,textcolor=FG,fontsize=12,parameter_enable=0);controls[key]=q;send(q,'param '+key);return q
def menu(key,items,label,x,y,w):
    if label:p.label(label,x,y,w,16,11,MUTED)
    q=p.menu('ui_'+key,items,x,y+19,w);box(q)['fontsize']=11;controls[key]=q;send(q,'param '+key);return q
p.label('SEQUENCE',24,16,370,32,24,ACCENT)
p.label('16 pitched steps · two modulation lanes · shared A/B voice',24,52,780,20,11,MUTED)
button('START SEQUENCE','command sequencer_start',718,20,176,'sequence_start')
button('STOP','command sequencer_stop',906,20,104,'sequence_stop')
button('PANIC','command sequencer_panic',1022,20,154,'sequence_panic')
p.label('Stopped · current sound and base note are retained',24,78,1152,22,11,ACCENT,varname='sequence_status')
menu('seq_enabled',['Disabled','Enabled'],'SEQUENCER',24,112,140)
number('seq_tempo','TEMPO BPM',180,112,116)
number('seq_length','STEPS',312,112,88)
number('seq_swing','SWING 0–0.75',416,112,130)
number('seq_transpose','TRANSPOSE st',562,112,128)
menu('seq_direction',['Forward','Reverse','Random'],'DIRECTION',706,112,180)
p.label('Drone holds through rests.\nKeys / Pulse use Note gates.\nStop releases the sequence.\nSaved mode and base note stay unchanged.',902,110,274,54,10,MUTED)
for step in range(1,17):
    x=24+(step-1)*72;prefix='seq_step'+str(step)+'_'
    p.panel(x,182,66,258,varname='sequence_step_panel_'+str(step))
    p.label(f'{step:02d}',x+4,190,58,22,14,ACCENT,varname='sequence_step_label_'+str(step),textjustification=1)
    number(prefix+'pitch','PITCH',x+5,223,56)
    q=p.box('slider',[x+22,280,22,60],ins=1,outs=1,types=['int'],ui=True,varname='ui_'+prefix+'velocity',size=128,min=0,floatoutput=0,parameter_enable=0,bgcolor=BG,knobcolor=ACCENT);controls[prefix+'velocity']=q;send(q,'param '+prefix+'velocity')
    p.label('VEL',x+2,344,62,15,11,MUTED,textjustification=1,varname='label_'+prefix+'velocity')
    q=number(prefix+'gate','GATE',x+5,360,56);box(q)['numdecimalplaces']=3
    q=menu(prefix+'state',['Rest','Note','Tie'],'',x+3,410,60);box(q).update(presentation_rect=[x+3.,410.,60.,24.],patching_rect=[x+3.,410.,60.,24.],fontsize=11)
    box(q)['hint']='Note uses its saved pitch, velocity and Gate fraction. Tie holds the prior pitch/velocity for the complete step and ignores its own three values. Rest releases in Keys/Pulse; Drone holds.'
for lane in (1,2):
    y=462+(lane-1)*156;prefix='seq_lane'+str(lane)+'_'
    p.panel(24,y,1152,140,varname='sequence_lane_panel_'+str(lane))
    p.label('MOD '+str(lane),36,y+12,100,24,16,ACCENT)
    menu(prefix+'target',[t['label'] for t in SPEC['targets']],'DESTINATION',144,y+10,470)
    number(prefix+'amount','SIGNED AMOUNT',632,y+10,140)
    p.label('Off · values kept',790,y+16,370,42,10,MUTED,varname='sequence_lane_status_'+str(lane))
    q=p.box('multislider',[36,y+70,1128,55],ins=1,outs=2,types=['',''],ui=True,varname='sequence_lane_values_'+str(lane),size=16,setminmax=[-1.,1.],setstyle=1,settype=1,signed=1,contdata=1,bgcolor=BG,slidercolor=[.30,.78,.95,1.],candycane=0,spacing=3,parameter_enable=0)
    send(q,'lane '+str(lane))
    for step in range(1,17):controls[prefix+'step'+str(step)]=q
p.label('Gate applies to Note only. Tie holds the prior pitch/velocity for the full step; its own pitch, velocity and Gate are kept but unused.',24,780,1152,20,10,MUTED)
p.label('These lanes have their own destinations and amounts. All16 Global Motion routes remain available. Stop returns both lane signals to zero.',24,804,1152,20,10,MUTED)
receive=p.obj('r #1-sequencer-ui',ins=0,varname='sequence_accepted_state');p.wire(receive,ui)
context=p.obj('r #1-panel-state',ins=0,varname='sequence_host_context');p.wire(context,ui)
ready=p.obj('loadmess init');p.wire(ready,ui)
inlet=p.obj('inlet',ins=0,rect=[20,850,30,22]);p.wire(inlet,ui)
assert set(controls)==set(KEYS),(set(KEYS)-set(controls))
doc=dict(fileversion=1,appversion=dict(major=8,minor=6,revision=5,architecture='x64',modernui=1),classnamespace='box',rect=[80.,60.,1200.,840.],openinpresentation=1,bgcolor=BG,default_fontname='Arial',default_fontsize=11.,enablehscroll=0,enablevscroll=0,boxes=p.boxes,lines=p.lines,autosave=0,dependency_cache=[dict(name='sequence_ui.js',type='TEXT',implicit=1)])
(ROOT/'Sequence_Editor.maxpat').write_text(json.dumps({'patcher':doc},indent=2)+'\n')
context_helper='\nfunction sequenceTargetState(target){var state=contexts,motionSpec=sequenceSpec;\n'+(ROOT/'source/global_motion_context.js').read_text()+'\nreturn motionTargetState(target);}\n'
(ROOT/'sequence_ui.js').write_text('autowatch=1;inlets=1;outlets=0;\nvar sequenceSpec='+json.dumps(SPEC,separators=(',',':'))+';\n'+context_helper+(ROOT/'source/sequence_ui_body.js').read_text())
print('Built106 native sequencer proxies; no clock or DSP in the editor.')
