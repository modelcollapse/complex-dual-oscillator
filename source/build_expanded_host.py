"""Expanded source controls and material workspace. Does not run native Max."""
from pathlib import Path
import json
from patch_build import Patch, BG, PANEL, FG, MUTED, ACCENT, EDGE

ROOT=Path(__file__).resolve().parents[1]
SPEC=json.loads((ROOT/'source/expanded_schema.json').read_text())
p=Patch(); groups={}; controls={}
ui=p.obj('js expanded_ui.js #1',outs=1,varname='expanded_ui')
materials=p.obj('js oscillator_materials.js #1',outs=3,types=['','',''],varname='materials')

def send(src,msg,dst=ui,outlet=0):
    q=p.obj('prepend '+msg);p.wire(src,q,so=outlet);p.wire(q,dst);return q

def message(src,msg,dst=ui):
    q=p.msg(msg);p.wire(src,q);p.wire(q,dst);return q

def mark(start,group):
    names=[]
    for e in p.boxes[start:]:
        b=e['box']
        if b.get('presentation'):
            name=b.setdefault('varname',group+'_'+b['id'])
            b['hidden']=0 if group in ('page0','model_a_1','model_b_0') else 1
            names.append(name)
    groups[group]=names

def control(key,x,y,width=130):
    lo,hi,integer=SPEC['schema'][key];label=SPEC['labels'][key]
    if key in SPEC['menus']:
        p.label(label,x,y,width,24,11,MUTED)
        q=p.menu(key,SPEC['menus'][key],x,y+26,width)
    elif integer:
        p.label(label,x,y,width,24,11,MUTED)
        q=p.box('number',[x,y+26,width-12,28],ins=1,outs=2,types=['int','bang'],ui=True,
                varname=key,minimum=lo,maximum=hi,bgcolor=PANEL,textcolor=FG,fontsize=15,parameter_enable=0)
    else:q=p.dial(key,label,x,y,lo,hi,SPEC['defaults'][key],1,min(width,110),72)
    controls[key]=q;send(q,'param '+key);return q

def button(title,x,y,w,command,dst=ui,name=None):
    q=p.button(title,x,y,w,name);message(q,command,dst);return q

def number(name,label,x,y,w=130,lo=0,hi=1,integer=False,default=0):
    p.label(label,x,y,w,20,11,MUTED)
    q=p.box('number' if integer else 'flonum',[x,y+24,w,28],ins=1,outs=2,
        types=['int' if integer else 'float','bang'],ui=True,varname=name,minimum=lo,maximum=hi,
        bgcolor=PANEL,textcolor=FG,fontsize=15,parameter_enable=0)
    return q

p.label('SOURCE EDITORS',22,14,850,34,25,varname='editor_title')
p.label('Advanced source controls · the main instrument also has A + B controls',24,52,1150,22,12,MUTED,varname='editor_context')
for i,(label,x,w) in enumerate([('SOURCES',20,180),('INTERACTION',214,190),('TABLES / BANKS',418,220),('AUDIO / SPECTRA',652,230)]):
    q=p.button(label,x,82,w,'expanded_tab_'+str(i),toggle=True);message(q,'page '+str(i))
button('PLAY / MUTE',902,82,150,'toggle_play',name='expanded_play')
button('HIT',1064,82,84,'hit',name='expanded_hit')
button('PANIC',1160,82,100,'panic',name='expanded_panic')

start=len(p.boxes)
for side,x in [('a',20),('b',650)]:
    p.panel(x,132,610,624)
    p.label('OSCILLATOR '+side.upper(),x+18,144,570,25,17,ACCENT)
    q=p.menu('x_'+side+'_model',SPEC['modes'],x+18,180,570)
    controls['x_'+side+'_model']=q;send(q,'param x_'+side+'_model')
    for i,key in enumerate(SPEC['groups'][side+'_common'][1:]):control(key,x+16+i*97,222,93)
    p.label('METHOD CONTROLS',x+18,302,570,22,11,ACCENT)
    p.label('',x+18,602,570,46,11,MUTED,varname='method_note_'+side)
    p.label('MOTION',x+18,659,570,20,11,ACCENT)
    for i,key in enumerate(SPEC['groups'][side+'_motion']):control(key,x+18+i*194,683,178)
mark(start,'page0')
for side,x in [('a',20),('b',650)]:
    for mode in range(9):
        start=len(p.boxes)
        for i,key in enumerate(SPEC['groups'].get(side+'_'+str(mode),[])):
            control(key,x+18+(i%4)*145,334+(i//4)*88,132)
        mark(start,'model_'+side+'_'+str(mode))

start=len(p.boxes)
p.panel(20,132,815,624);p.panel(852,132,408,624)
p.label('OSCILLATOR INTERACTION',42,150,750,28,18,ACCENT)
for i,key in enumerate(SPEC['groups']['interaction']):control(key,46+(i%4)*194,204+(i//4)*112,176)
p.label('FM changes frequency. PM moves the waveform read phase.\nEach direction uses the other source before its audible level control.\nSome source methods interpret phase and sync differently; read the method note.\nThe index scales FM, PM and self-feedback together.',44,581,760,120,13,MUTED)
p.label('FLUX GESTURES',875,150,360,28,18,ACCENT)
for i,key in enumerate(SPEC['groups']['gestures']):control(key,876,206+i*102,360)
p.label('These destinations belong to Expanded sources.\nInput calibration, gesture amount and slew\nremain in the FLUX / ES-8 window.\n\nSelect Manual / MIDI to play without hardware.\n\nSource levels can be zero while their\nmodulation remains active.',878,450,350,230,13,MUTED)
mark(start,'page1')

start=len(p.boxes)
p.panel(20,132,790,624);p.panel(828,132,432,624)
p.label('WAVETABLE · A',42,148,210,28,18,ACCENT,varname='table_heading')
side=p.menu('mat_side',['Oscillator A','Oscillator B'],42,188,210);send(side,'select_side',materials);send(side,'editor_side')
frame=number('mat_frame','Frame (0–31)',276,164,138,0,31,True);send(frame,'select_frame',materials)
count=number('mat_count','Frames in bank',438,164,138,1,32,True);send(count,'frame_count',materials)
button('FRAME ←',600,188,84,'move_selected -1',materials)
button('FRAME →',696,188,90,'move_selected 1',materials)
p.label('Draw the selected cycle, then press APPLY DRAW.',42,238,730,24,12,MUTED)
points=p.box('multislider',[42,273,744,170],ins=1,outs=2,types=['',''],ui=True,varname='mat_points',
    size=128,setminmax=[-1.,1.],settype=1,setstyle=1,contdata=1,bgcolor=BG,slidercolor=ACCENT,parameter_enable=0)
button('APPLY DRAW',42,459,150,'apply_draw')
button('IMPORT TABLE',206,459,154,'open_table')
isize=number('mat_import_size','Samples / frame',382,445,164,16,16384,True)
iframes=number('mat_import_frames','Frames in file',566,445,152,1,32,True)
p.label('GENERATE WAVES',42,518,210,20,11,ACCENT)
basis=p.menu('mat_basis',['Fourier','Walsh','Daubechies D4'],42,550,215)
shape=number('mat_shape','Shape',278,526,132,0,1)
bright=number('mat_brightness','Brightness',432,526,132,0,1)
button('GENERATE FRAME',584,550,202,'generate_frame')
button('GENERATE BANK',584,598,202,'generate_bank')
p.label('CAPTURE A CYCLE FROM LOADED / RECORDED AUDIO',42,610,530,20,10,ACCENT)
cstart=number('mat_capture_start','Start ms',42,641,154,0,10000)
clen=number('mat_capture_length','Cycle length ms',218,641,154,0.05,10000)
button('CAPTURE FRAME',394,665,170,'capture_cycle')
p.label('The selected frame is replaced. Source edits mute PLAY.\nImport uses the explicit frame size and count above.',42,710,735,34,11,MUTED)
p.label('PARTIAL / VOICE BANK · A',850,148,385,28,17,ACCENT,varname='partial_heading')
partial=number('mat_partial','Partial / voice (0–31)',852,188,250,0,31,True);send(partial,'select_partial',materials)
for i,(key,title,lo,hi) in enumerate([('ratio','Frequency ratio',0.0625,64),('amplitude','Amplitude',0,1),('phase','Phase cycles',0,1),('pan','Pan',-1,1)]):
    number('mat_'+key,title,852+(i%2)*194,280+(i//2)*98,172,lo,hi)
button('APPLY PARTIAL',852,506,175,'apply_partial',materials)
button('HARMONIC BANK',1042,506,195,'harmonic_bank',materials)
p.label('Additive uses up to 32 entries.\nEnsemble uses the first eight entries.\n\nRatios define the tuning of each component.\nAmplitude, phase and pan are independent.\n\nSAVE SOUND in the main window keeps\nthese tables and banks with the sound.',852,570,380,158,13,MUTED)
mark(start,'page2')

start=len(p.boxes)
for side,x in [('a',20),('b',650)]:
    p.panel(x,132,610,624)
    p.label('AUDIO '+side.upper(),x+18,148,570,27,18,ACCENT,varname='audio_heading_'+side)
    p.label('No source loaded',x+18,186,570,36,12,MUTED,varname='audio_status_'+side)
    button('LOAD AUDIO',x+18,242,160,'open_source '+side)
    button('RECORD',x+190,242,125,'record_request '+side)
    button('STOP',x+327,242,110,'record_stop '+side)
    p.label('Record input',x+450,226,138,15,10,MUTED)
    recin=p.menu('record_input_'+side,['Input 1','Input 2'],x+450,246,138)
    next(e['box'] for e in p.boxes if e['box']['id']==recin)['hint']='Max logical audio input. With the ES-8, these inputs may currently carry FLUX control voltages.'
    send(recin,'record_input '+side)
    p.label('Analysis / excitation source',x+18,298,290,18,11,MUTED)
    aud=p.menu('audio_input_'+side,['Loaded audio loop','Live input 1','Live input 2'],x+18,325,340)
    next(e['box'] for e in p.boxes if e['box']['id']==aud)['hint']='Live input uses Max logical input 1 or 2. Select an input carrying audio; FLUX CV is a different signal.'
    send(aud,'audio_input '+side)
    p.label('Recording: idle',x+376,314,210,50,12,MUTED,varname='record_status_'+side)
    wave=p.box('waveform~',[x+18,384,570,152],ins=5,outs=6,types=['float']*5+['list'],ui=True,
        varname='source_wave_'+side,buffername='#1-source'+side.upper(),bgcolor=BG,waveformcolor=ACCENT,
        selectioncolor=[0.3,0.4,0.2,0.5])
    p.label('SPECTRAL FRAME CAPTURE',x+18,558,570,24,13,ACCENT)
    sn=number('spectrum_slot_'+side,'Store slot (0–15)',x+18,601,180,0,15,True)
    send(sn,'param x_'+side+'_spectral_store')
    button('CAPTURE SPECTRUM',x+220,625,220,'capture_spectrum '+side)
    p.label('Select Spectral on SOURCES. Set Analysis Hz to the source root.\nCapture while Live analysis is running, then choose Stored spectra.\nRecording uses up to 10 seconds. Loaded sources retain their sample rate.',x+18,688,570,58,11,MUTED)
mark(start,'page3')

p.label('Preparing editable material banks…',24,779,1220,38,12,FG,varname='mat_status')

# DSP, parameter reflection and instance-scoped buffers.
gen=p.obj('gen~ expanded_core',ins=6,outs=6,types=['signal']*6,varname='expanded_gen')
for i in range(4):
    inlet=p.box('inlet',[20+i*80,920,30,30],ins=0,outs=1,types=['signal'],index=i+1)
    p.wire(inlet,gen,di=i)
for i in range(6):
    out=p.box('outlet',[20+i*80,980,30,30],ins=1,outs=0,index=i+1)
    p.wire(gen,out,so=i)
receive=p.obj('r #1-expanded-params',ins=0)
p.wire(receive,gen);send(receive,'reflect')
for name,(samples,channels) in SPEC['buffers'].items():
    b=p.obj('buffer~ #1-'+name+' 1. '+str(channels),ins=1,outs=2,types=['float','bang'],varname='buffer_'+name)
    p.wire(p.obj('loadmess '+name+' #1-'+name),gen)
for name,callback in [('tableImport','import_ready'),('sourceImport','source_import_ready')]:
    b=p.obj('buffer~ #1-'+name+' 1. 1',outs=2,types=['float','bang'],varname='buffer_'+name)
    bang=p.msg(callback);p.wire(b,bang,so=1);p.wire(bang,materials)
for side in ['a','b']:
    p.obj('buffer~ #1-record'+side.upper()+' 10000. 1',outs=2,types=['float','bang'],varname='record_buffer_'+side)
raw=p.obj('adc~ 1 2',ins=1,outs=2,types=['signal','signal'],varname='source_input')
counter=p.obj('gen~ recording_counter',ins=2,outs=8,types=['signal']*8,varname='recording_counter')
record_packs=[]
record_snapshots=[]
recorders=[]
for s,side in enumerate(['a','b']):
    groove=p.obj('groove~ #1-source'+side.upper()+' 1 @loop 1',ins=3,outs=2,types=['signal','signal'],varname='source_player_'+side)
    p.wire(p.obj('sig~ 1.',types=['signal']),groove)
    p.wire(p.obj('loadmess startloop'),groove)
    choose=p.obj('selector~ 3 1',ins=4,types=['signal'],varname='analysis_selector_'+side)
    p.wire(groove,choose,di=1);p.wire(raw,choose,di=2);p.wire(raw,choose,so=1,di=3)
    p.wire(choose,gen,di=4+s)
    record_choose=p.obj('selector~ 2 '+str(s+1),ins=3,types=['signal'],varname='record_selector_'+side)
    p.wire(raw,record_choose,di=1);p.wire(raw,record_choose,so=1,di=2)
    recorder=p.obj('record~ #1-record'+side.upper()+' 1',ins=3,types=['signal'],varname='mat_recorder_'+side)
    p.wire(record_choose,recorder)
    # Count actual record~ sync progress, not a parallel control-message clock.
    p.wire(recorder,counter,di=s)
    flag=p.obj('sig~ 0.',types=['signal'],varname='record_flag_'+side)
    recorders.append(recorder)
    pack=p.obj('pack 0. 0.',ins=2);record_packs.append(pack);send(pack,'record_count '+side)
    snap=p.obj('snapshot~',ins=2,types=['float'],varname='record_snapshot_'+side);p.wire(counter,snap,so=s);p.wire(snap,pack)
    record_snapshots.append(snap)
fresh=p.obj('pack 0. 0.',ins=2);send(fresh,'sample_rate')
poll=p.obj('qmetro 40',ins=2);p.wire(p.obj('loadmess 1'),poll)
poll_order=p.obj('t b b b b b b',outs=6,types=['bang']*6);p.wire(poll,poll_order)
# Refresh epochs and the advancing clock before the hot count/rate fields.
for outlet,target,inlet,order in [(5,fresh,1,5),(6,record_packs[0],1,4),(7,record_packs[1],1,3),(4,fresh,0,2)]:
    snap=p.obj('snapshot~',ins=2,types=['float']);p.wire(counter,snap,so=outlet);p.wire(snap,target,di=inlet);p.wire(poll_order,snap,so=order)
p.wire(poll_order,record_snapshots[1],so=1);p.wire(poll_order,record_snapshots[0],so=0)
materialEvents=p.obj('prepend material_event');p.wire(materials,materialEvents,so=2);p.wire(materialEvents,ui)
matReceive=p.obj('r #1-material-control',ins=0);p.wire(matReceive,materials)
editorReceive=p.obj('r #1-expanded-editor-command',ins=0,varname='editor_command_receive');p.wire(editorReceive,ui)
cancelReceive=p.obj('r #1-expanded-cancel-recording',ins=0,varname='parent_record_cancel')
message(cancelReceive,'cancel_recording')
mainSend=p.obj('s #1-expanded-host-command',outs=0);p.wire(ui,mainSend)
for name,command in [('table_dialog','table_selected'),('source_dialog','source_selected')]:
    d=p.obj('opendialog',outs=2,types=['','bang'],varname=name);send(d,command)
    c=p.msg('dialog_cancel');p.wire(d,c,so=1);p.wire(c,ui)
load=p.obj('loadbang');delay=p.obj('delay 35',ins=2);p.wire(load,delay)
message(delay,'init',materials);message(delay,'init',ui)

assert set(controls)==set(SPEC['schema']), (set(SPEC['schema'])-set(controls))
doc={'fileversion':1,'appversion':{'major':8,'minor':6,'revision':5,'architecture':'x64','modernui':1},
    'classnamespace':'box','rect':[40.,40.,1280.,830.],'openinpresentation':1,'bgcolor':BG,
    'default_fontname':'Arial','default_fontsize':12.,'enablehscroll':0,'enablevscroll':1,
    'boxes':p.boxes,'lines':p.lines,'autosave':0}
(ROOT/'Expanded_Oscillators.maxpat').write_text(json.dumps({'patcher':doc},indent=2)+'\n')
header='autowatch=1; inlets=1; outlets=1;\nvar expandedSpec='+json.dumps(SPEC,separators=(',',':'))+';\nvar pageGroups='+json.dumps(groups,separators=(',',':'))+';\n'
(ROOT/'expanded_ui.js').write_text(header+(ROOT/'source/expanded_ui_body.js').read_text())

countcode='''// Inputs are native record~ sync ramps, not parallel manual flags.
History countA(0); History countB(0); History prevA(0); History prevB(0);
History epochA(0); History epochB(0); History clock(0);
pa = clamp(in1, 0, 1); pb = clamp(in2, 0, 1);
ga = pa > 0; gb = pb > 0;
startA = ga && !prevA; startB = gb && !prevB;
ca = startA ? 0 : countA; cb = startB ? 0 : countB;
if (ga) { ca = min(samplerate * 10, max(ca, floor(pa * samplerate * 10 + 0.5) + 1)); }
if (gb) { cb = min(samplerate * 10, max(cb, floor(pb * samplerate * 10 + 0.5) + 1)); }
ea = epochA + startA; eb = epochB + startB;
if (ea >= 1000000) { ea = 0; } if (eb >= 1000000) { eb = 0; }
clk = clock + 1; if (clk >= 16777216) { clk = 0; }
out1 = ca; out2 = cb; out3 = ga; out4 = gb; out5 = samplerate;
out6 = clk; out7 = ea; out8 = eb;
countA = ca; countB = cb; prevA = ga; prevB = gb; epochA = ea; epochB = eb; clock = clk;
'''
g=Patch();c=g.box('codebox',[20,80,650,330],ins=2,outs=8,types=['']*8,code=countcode)
for i in range(2):q=g.obj('in '+str(i+1),ins=0,rect=[20+160*i,20,80,22]);g.wire(q,c,di=i)
for i in range(8):q=g.obj('out '+str(i+1),outs=0,rect=[20+(i%4)*150,450+(i//4)*50,80,22]);g.wire(c,q,so=i)
(ROOT/'recording_counter.genexpr').write_text(countcode)
(ROOT/'recording_counter.gendsp').write_text(json.dumps({'patcher':{'fileversion':1,'classnamespace':'dsp.gen','rect':[0,0,720,500],'boxes':g.boxes,'lines':g.lines}},indent=2)+'\n')
print(json.dumps({'expanded_boxes':len(p.boxes),'connections':len(p.lines),'parameters':len(controls),'groups':len(groups)}))
