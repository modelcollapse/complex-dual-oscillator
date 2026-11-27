#!/usr/bin/env python3
"""Build the independent signal-measurement window; native fzero~ estimates F0."""
import json
from pathlib import Path
from patch_build import Patch, BG, PANEL, FG, MUTED, ACCENT, EDGE

ROOT = Path(__file__).resolve().parents[1]
APP = dict(major=8, minor=6, revision=5, architecture='x64', modernui=1)

def monitor_code():
    code = ['''// Four audio inputs: final L/R, before final clip guard L/R.
// RMS is an exponentially weighted 100 ms measurement. Peaks are sample
// peaks, not inter-sample true peaks. Pre-guard peaks and clip sample counts
// hold until the reset counter changes. This patch does not alter the audio.
Param reset_count(0, min=0, max=1000000);
History h_reset(0);
History h_clock(0);
History h_bad(0);
''']
    for name in ['ol', 'orr', 'pl', 'pr']:
        code.append(f'History h_{name}_sq(0);\nHistory h_{name}_peak(0);\n')
    for name in ['ol', 'orr']:
        code.append(f'History h_{name}_dc(0);\n')
    code.append('History h_clip_l(0);\nHistory h_clip_r(0);\n')
    code.append('reset_now = reset_count != h_reset;\nbad = reset_now ? 0 : h_bad;\n')
    for i, name in enumerate(['ol', 'orr', 'pl', 'pr'], 1):
        code.append(f'{name} = in{i};\nif (!({name} >= -1000000 && {name} <= 1000000)) {{ {name} = 0; bad = bad + 1; }}\n')
    code.append('rms_alpha = 1 - exp(-1 / (samplerate * 0.1));\npeak_decay = exp(-1 / (samplerate * 0.3));\ndc_alpha = 1 - exp(-1 / samplerate);\n')
    for name in ['ol', 'orr', 'pl', 'pr']:
        code.append(f'{name}_sq = max(0, h_{name}_sq + rms_alpha * ({name} * {name} - h_{name}_sq));\n')
        if name[0] == 'p':
            code.append(f'{name}_peak = max(abs({name}), reset_now ? 0 : h_{name}_peak);\n')
        else:
            code.append(f'{name}_peak = max(abs({name}), h_{name}_peak * peak_decay);\n')
    code.append('''ol_dc = h_ol_dc + dc_alpha * (ol - h_ol_dc);
orr_dc = h_orr_dc + dc_alpha * (orr - h_orr_dc);
clip_l = (reset_now ? 0 : h_clip_l) + (abs(pl) > 0.98);
clip_r = (reset_now ? 0 : h_clip_r) + (abs(pr) > 0.98);
clock = h_clock + 1;
if (clock >= 16777216) { clock = 0; }
out1 = sqrt(ol_sq);
out2 = sqrt(orr_sq);
out3 = ol_peak;
out4 = orr_peak;
out5 = sqrt(pl_sq);
out6 = sqrt(pr_sq);
out7 = pl_peak;
out8 = pr_peak;
out9 = ol_dc;
out10 = orr_dc;
out11 = min(1000000000, clip_l);
out12 = min(1000000000, clip_r);
out13 = clock;
out14 = bad;
''')
    for name in ['ol', 'orr', 'pl', 'pr']:
        code.append(f'h_{name}_sq = {name}_sq;\nh_{name}_peak = {name}_peak;\n')
    code.append('h_ol_dc = ol_dc;\nh_orr_dc = orr_dc;\nh_clip_l = clip_l;\nh_clip_r = clip_r;\nh_clock = clock;\nh_bad = bad;\nh_reset = reset_count;\n')
    return ''.join(code)

def build_gen():
    code = monitor_code()
    p = Patch()
    ins = [p.obj('in ' + str(i+1), ins=0, types=[''], rect=[20+140*i,20,70,22]) for i in range(4)]
    cb = p.box('codebox', [20,80,800,400], ins=4, outs=14, types=['']*14, code=code, fontsize=11, fontname='Menlo')
    for i, src in enumerate(ins): p.wire(src, cb, di=i)
    for i in range(14):
        out = p.obj('out ' + str(i+1), outs=0, rect=[20+(i%7)*120,520+(i//7)*60,70,22])
        p.wire(cb, out, so=i)
    (ROOT/'monitor_core.genexpr').write_text(code)
    (ROOT/'monitor_core.gendsp').write_text(json.dumps({'patcher':dict(fileversion=1,appversion=APP,classnamespace='dsp.gen',rect=[0,0,900,680],boxes=p.boxes,lines=p.lines)},indent=2)+'\n')

def build_window():
    p = Patch()
    p.label('TUNER / METERS',20,16,620,36,26)
    p.label('Measured audio · sample peaks · 100 ms RMS',22,50,620,18,11,MUTED)
    reset = p.button('RESET PEAKS',728,24,150,'reset_monitor')
    p.panel(20,83,540,248)
    p.panel(578,83,300,248)
    p.label('TUNER SOURCE',40,98,180,18,10,MUTED)
    source = p.menu('tuner_source',['Output L','Output R','Source A','Source B','Expanded carrier A','Expanded carrier B'],40,120,300)
    p.label('A4 REFERENCE',370,98,160,18,10,MUTED)
    ref = p.box('flonum',[370,120,140,28],ins=1,outs=2,types=['float','bang'],ui=True,varname='reference_hz',minimum=400.,maximum=480.,fontsize=14,bgcolor=PANEL,textcolor=FG,parameter_enable=0)
    p.label('—',40,160,145,62,46,FG,varname='tuner_note')
    p.label('No estimate',204,170,330,30,22,FG,varname='tuner_frequency')
    p.label('— cents',40,230,224,40,27,FG,varname='tuner_cents')
    p.label('Waiting for audio',40,276,480,28,12,MUTED,varname='tuner_status')
    p.label('OUTPUT',598,98,240,20,12,ACCENT)
    for i, side in enumerate(['L','R']):
        x=610+i*132
        p.label(side,x,128,100,20,13,FG,textjustification=1)
        meter=p.box('meter~',[x+26,154,48,104],ins=1,outs=1,types=['float'],ui=True,varname='output_meter_'+side.lower(),orientation=2,numleds=20,interval=50,bgcolor=PANEL)
        p.label('−∞ dBFS',x-4,270,112,26,13,FG,varname='output_rms_'+side.lower(),textjustification=1)
    p.label('RMS below each meter',598,303,260,18,10,MUTED)
    p.panel(20,345,858,210)
    p.label('SIGNAL CHECK',40,358,220,22,13,ACCENT)
    p.label('LEFT',390,358,190,22,11,MUTED)
    p.label('RIGHT',630,358,190,22,11,MUTED)
    rows=[('Output sample peak','peak',394),('Before guard · held peak','prepeak',426),('Output DC offset','dc',458),('Guard activity · sample count','clips',490)]
    for title,name,y in rows:
        p.label(title,40,y,330,24,12,FG)
        for side,x in [('l',390),('r',630)]:
            p.label('—',x,y,200,24,14,FG,varname=name+'_'+side)
    p.label('Ready',40,525,800,20,11,MUTED,varname='meter_status')
    p.label('Played base: — Hz',22,569,850,24,12,FG,varname='expected_pitch')
    p.label('A stable estimate is not proof of the fundamental. Clean carrier measurements are available in Expanded.\nOutput meters follow PLAY and master level. Source and carrier measurements can continue while muted.',22,599,850,42,11,MUTED)
    inputs=[]
    for i in range(8): inputs.append(p.box('inlet',[20+i*104,700,25,25],ins=0,outs=1,types=['signal'],comment=['Output L','Output R','Before guard L','Before guard R','Source A','Source B','Carrier A','Carrier B'][i]))
    js=p.obj('js monitor.js #1',outs=1,types=[''],varname='monitor_controller')
    gen=p.obj('gen~ monitor_core',ins=4,outs=14,types=['signal']*14,varname='monitor_dsp')
    for i in range(4): p.wire(inputs[i],gen,di=i)
    for side,i in [('l',0),('r',1)]:
        box=next(b['box']['id'] for b in p.boxes if b['box'].get('varname')=='output_meter_'+side)
        p.wire(inputs[i],box)
    selector=p.obj('selector~ 6 1',ins=7,types=['signal'])
    plus=p.obj('+ 1',ins=2)
    p.wire(source,plus); p.wire(plus,selector)
    for i,which in enumerate([0,1,4,5,6,7],1): p.wire(inputs[which],selector,di=i)
    fzero=p.obj('fzero~ @freqmin 20 @freqmax 6000 @size 4096 @period 2048 @threshold 0.001 @quiet 1',ins=1,outs=3,types=['float','float','bang'],varname='pitch_estimator')
    p.wire(selector,fzero)
    for src,so,msg in [(fzero,0,'pitch'),(fzero,1,'amplitude'),(source,0,'source'),(ref,0,'reference')]:
        pre=p.obj('prepend '+msg);p.wire(src,pre,so=so);p.wire(pre,js)
    expected=p.obj('r #1-monitor-expected',ins=0)
    pre=p.obj('prepend expected');p.wire(expected,pre);p.wire(pre,js)
    pack=p.obj('pack '+' '.join(['0.']*14),ins=14)
    pre=p.obj('prepend levels');p.wire(pack,pre);p.wire(pre,js)
    tick=p.obj('qmetro 50',ins=2)
    start=p.obj('loadmess 1');p.wire(start,tick)
    trig=p.obj('t '+' '.join(['b']*14),outs=14,types=['bang']*14)
    p.wire(tick,trig)
    for i in range(14):
        snap=p.obj('snapshot~',ins=2,types=['float'])
        p.wire(gen,snap,so=i);p.wire(trig,snap,so=i);p.wire(snap,pack,di=i)
    count=p.obj('counter 1 1000000',ins=5,outs=4,types=['int','int','int','int'])
    p.wire(reset,count)
    resetpre=p.obj('prepend reset_count');p.wire(count,resetpre);p.wire(resetpre,gen)
    resetmsg=p.msg('reset');p.wire(reset,resetmsg);p.wire(resetmsg,js)
    remote=p.obj('r #1-monitor-command',ins=0,varname='monitor_remote')
    route=p.obj('route source reset snapshot',outs=4,types=['','','',''],varname='monitor_remote_route')
    p.wire(remote,route);p.wire(route,source,so=0)
    p.wire(route,count,so=1);p.wire(route,resetmsg,so=1)
    snapshot=p.msg('snapshot');p.wire(route,snapshot,so=2);p.wire(snapshot,js)
    init=p.obj('loadmess init');p.wire(init,js)
    initref=p.obj('loadmess 440.');p.wire(initref,ref)
    initsource=p.obj('loadmess 0');p.wire(initsource,source)
    patcher=dict(fileversion=1,appversion=APP,classnamespace='box',rect=[80.,70.,900.,650.],openinpresentation=1,bgcolor=BG,editing_bgcolor=BG,locked_bgcolor=BG,default_fontname='Arial',default_fontsize=12.,enablehscroll=0,enablevscroll=1,boxes=p.boxes,lines=p.lines,dependency_cache=[{'name':'monitor.js','type':'TEXT','implicit':1},{'name':'monitor_core.gendsp','type':'gDSP','implicit':1}])
    (ROOT/'Monitor.maxpat').write_text(json.dumps({'patcher':patcher},indent=2)+'\n')
    print(json.dumps({'monitor_boxes':len(p.boxes),'monitor_connections':len(p.lines)}))

def build_strip():
    p=Patch()
    p.panel(0,0,730,90)
    p.label('MEASURED PITCH',8,5,172,16,10,ACCENT)
    source=p.menu('tuner_source',['Output L','Output R','Source A','Source B','Expanded carrier A','Expanded carrier B'],8,28,172)
    p.label('A4 = 440.0 Hz',8,64,172,18,11,MUTED,varname='reference_label')
    p.label('—',192,24,60,36,28,FG,varname='tuner_note')
    p.label('No estimate',260,21,120,23,15,FG,varname='tuner_frequency')
    p.label('— cents',260,45,120,23,14,FG,varname='tuner_cents')
    p.label('Waiting for audio',192,73,194,14,10,MUTED,varname='tuner_status')
    p.label('OUTPUT PEAK / RMS',396,5,214,16,10,ACCENT)
    meters=[]
    for i,side in enumerate(['l','r']):
        y=25+i*25
        p.label(side.upper(),396,y-4,12,20,11,FG)
        meters.append(p.box('meter~',[412,y,86,13],ins=1,outs=1,types=['float'],ui=True,
                            varname='output_meter_'+side,orientation=1,numleds=20,interval=50,bgcolor=PANEL))
        p.label('−∞ dBFS',506,y-3,104,21,11,FG,varname='output_rms_'+side)
    p.label('Guard clear',396,73,214,14,10,MUTED,varname='guard_status')
    details=p.button('DETAILS',626,8,96,'monitor_details')
    reset=p.button('RESET',626,43,96,'monitor_reset')
    js=p.obj('js monitor_strip.js #1',outs=0,varname='monitor_strip_controller')
    for i,meter in enumerate(meters):
        inlet=p.box('inlet',[20+i*100,140,25,25],ins=0,outs=1,types=['signal'],index=i+1,
                    comment='Final output '+('L' if i==0 else 'R'))
        p.wire(inlet,meter)
    display=p.obj('r #1-monitor-display',ins=0);p.wire(display,js)
    pre=p.obj('prepend source');p.wire(source,pre);p.wire(pre,js)
    for button,command in [(details,'details'),(reset,'reset')]:
        message=p.msg(command);p.wire(button,message);p.wire(message,js)
    load=p.obj('loadbang');defer=p.obj('deferlow');message=p.msg('init')
    p.wire(load,defer);p.wire(defer,message);p.wire(message,js)
    patcher=dict(fileversion=1,appversion=APP,classnamespace='box',rect=[0.,0.,730.,90.],
                 openinpresentation=1,bgcolor=BG,editing_bgcolor=BG,locked_bgcolor=BG,
                 default_fontname='Arial',default_fontsize=12.,enablehscroll=0,enablevscroll=0,
                 boxes=p.boxes,lines=p.lines,
                 dependency_cache=[{'name':'monitor_strip.js','type':'TEXT','implicit':1}])
    (ROOT/'Monitor_Strip.maxpat').write_text(json.dumps({'patcher':patcher},indent=2)+'\n')
    (ROOT/'monitor_strip.js').write_text((ROOT/'source/monitor_strip_body.js').read_text())
    print(json.dumps({'monitor_strip_boxes':len(p.boxes),'monitor_strip_connections':len(p.lines)}))

if __name__=='__main__':
    build_gen();build_window();build_strip()
