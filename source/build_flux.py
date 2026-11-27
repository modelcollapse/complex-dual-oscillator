#!/usr/bin/env python3
"""Build FLUX CV conditioning and its hardware-settings window. Original MIT code."""
import json
from pathlib import Path
from patch_build import Patch, BG, PANEL, FG, MUTED, ACCENT, EDGE

ROOT = Path(__file__).resolve().parents[1]
CONTRACT = json.loads((ROOT / 'source/flux_contract.json').read_text())
SETTINGS = CONTRACT['settings']
APP = dict(major=8, minor=6, revision=5, architecture='x64', modernui=1)


def build_gen():
    code = '''// FLUX raw ADC conditioning, host sample rate. Original implementation.
// Inputs: raw pitch, raw VEL, raw gesture 1, raw gesture 2.
// No assumed 0V note. Calibration coefficients are measured by two captures.
fx_alpha(ms, rate) {
    return ms <= 0 ? 1 : 1 - exp(-1 / (0.001 * ms * rate));
}
fx_gesture(x, low, center, high, bipolar) {
    value = (x - low) / max(0.000001, high - low);
    if (bipolar > 0.5) {
        if (x >= center) {
            value = (x - center) / max(0.000001, high - center);
        } else {
            value = (x - center) / max(0.000001, center - low);
        }
        value = clamp(value, -1, 1);
    } else {
        value = clamp(value, 0, 1);
    }
    return value;
}
'''
    gen_specs = {}
    for key in CONTRACT['gen_parameters']:
        lo, hi, default, integer = SETTINGS[key]
        gen_specs[key] = dict(min=lo, max=hi, default=default)
    gen_specs.update({
        'cal_valid': dict(min=0, max=1, default=0),
        'pitch_scale': dict(min=-1000, max=1000, default=120),
        'pitch_offset': dict(min=-1200, max=1200, default=0),
        'cv_enable': dict(min=0, max=1, default=0),
    })
    for key, spec in gen_specs.items():
        code += f"Param {key}({spec['default']}, min={spec['min']}, max={spec['max']});\n"
    code += '''History h_initialized(0);
History h_note(48);
History h_expression(0);
History h_g1(0);
History h_g2(0);
History h_gate(0);
History h_counter(0);

// NaN inputs become zero; infinities and out-of-range samples are bounded.
raw_pitch = in1 == in1 ? clamp(in1, -1, 1) : 0;
raw_vel = in2 == in2 ? clamp(in2, -1, 1) : 0;
raw_g1 = in3 == in3 ? clamp(in3, -1, 1) : 0;
raw_g2 = in4 == in4 ? clamp(in4, -1, 1) : 0;
active = cv_enable > 0.5 && cal_valid > 0.5;
unclamped_note = pitch_offset + pitch_scale * raw_pitch + transpose;
target_note = clamp(unclamped_note, 0, 120);
note = h_note + (target_note - h_note) * fx_alpha(pitch_slew_ms, samplerate);
if (!h_initialized) {
    note = target_note;
}
velocity_linear = clamp((raw_vel - vel_min) / max(0.000001, vel_max - vel_min), 0, 1);
expression_target = pow(velocity_linear, vel_curve);
expression = h_expression + (expression_target - h_expression) * fx_alpha(vel_slew_ms, samplerate);
g1_normalized = fx_gesture(raw_g1, g1_min, g1_center, g1_max, g1_bipolar);
g2_normalized = fx_gesture(raw_g2, g2_min, g2_center, g2_max, g2_bipolar);
g1 = h_g1 + (g1_normalized * g1_depth - h_g1) * fx_alpha(g1_slew_ms, samplerate);
g2 = h_g2 + (g2_normalized * g2_depth - h_g2) * fx_alpha(g2_slew_ms, samplerate);

// Hysteresis uses linear VEL, independently of the response curve and smoothing.
gate = h_gate;
if (!active) {
    gate = 0;
} else if (velocity_linear >= gate_on) {
    gate = 1;
} else if (velocity_linear <= gate_off) {
    gate = 0;
}
retrigger = gate > 0.5 && h_gate < 0.5;
counter = h_counter + 1;
if (counter >= 1000000000) {
    counter = 0;
}
out1 = note;
out2 = clamp(expression, 0, 1);
out3 = gate;
out4 = retrigger;
out5 = g1 * active;
out6 = g2 * active;
out7 = active;
out8 = counter;
out9 = velocity_linear;
out10 = g1_normalized;
out11 = g2_normalized;
out12 = unclamped_note;

// STATE COMMITS: History values refer to the preceding sample above this block.
h_initialized = 1;
h_note = note;
h_expression = expression;
h_g1 = g1;
h_g2 = g2;
h_gate = gate;
h_counter = counter;
'''
    p = Patch()
    ins = [p.obj(f'in {i+1}', ins=0, rect=[30+i*180, 25, 60, 22]) for i in range(4)]
    cb = p.box('codebox', [30, 90, 1120, 520], ins=4, outs=12, types=['']*12,
               code=code, fontname='Menlo', fontsize=11)
    for i, source in enumerate(ins): p.wire(source, cb, di=i)
    for i, label in enumerate(CONTRACT['gen_outputs']):
        dest = p.obj(f'out {i+1}', outs=0, rect=[30+i*94, 650, 60, 22])
        p.wire(cb, dest, so=i)
    (ROOT/'flux_input.genexpr').write_text(code)
    (ROOT/'flux_input.gendsp').write_text(json.dumps({'patcher':dict(
        fileversion=1, appversion=APP, classnamespace='dsp.gen', rect=[0,0,1180,720],
        boxes=p.boxes, lines=p.lines)}, indent=2)+'\n')
    (ROOT/'source/flux_dsp_contract.json').write_text(json.dumps(dict(
        parameters=gen_specs, inputs=['raw_pitch','raw_vel','raw_g1','raw_g2'],
        outputs=CONTRACT['gen_outputs']), indent=2)+'\n')


def build_window():
    p = Patch()
    controls = {}
    actions = []
    def number(key, x, y, w=90, readonly=False, decimals=4):
        spec = SETTINGS.get(key, [-10000, 10000, 0, False])
        integer = spec[3]
        obj = p.box('number' if integer else 'flonum', [x,y,w,28], outs=2,
                    types=['int' if integer else 'float','bang'], ui=True, varname=key,
                    minimum=spec[0], maximum=spec[1], bgcolor=PANEL, textcolor=FG,
                    fontsize=13, parameter_enable=0, ignoreclick=int(readonly),
                    cantchange=int(readonly), numdecimalplaces=decimals)
        if not readonly: controls[key]=obj
        return obj
    def menu(key, items, x,y,w):
        obj=p.menu(key,items,x,y,w); controls[key]=obj; return obj
    def button(text, x,y,w, command, name):
        obj=p.button(text,x,y,w,name)
        actions.append((obj,command)); return obj
    def send(source,prefix,dest,outlet=0):
        msg=p.obj('prepend '+prefix); p.wire(source,msg,so=outlet); p.wire(msg,dest)

    p.label('FLUX / ES-8',24,16,340,36,26)
    p.label('Calibrate the controller. Return to the main window to press PLAY.',24,57,820,20,12,MUTED)
    p.label('CV active 0 / 1',882,57,148,20,11,MUTED)
    number('live_active',1040,53,100,readonly=True,decimals=0)
    source=p.menu('source_mode',['Manual / MIDI','FLUX / ES-8'],394,23,220)
    monitor=p.button('MONITOR INPUTS',632,21,132,'monitor_inputs')
    save=p.button('SAVE SETUP',776,21,120,'save_setup')
    load=p.button('LOAD SETUP',908,21,120,'load_setup')
    audio=p.button('AUDIO',1040,21,100,'audio_settings')

    p.panel(20,94,1120,120)
    for index,(label,key,raw) in enumerate([
        ('PITCH / CV I','ch_pitch','raw_pitch'),('VEL I','ch_vel','raw_vel'),
        ('GESTURE 1','ch_g1','raw_g1'),('GESTURE 2','ch_g2','raw_g2')]):
        x=40+280*index
        p.label(label,x,103,246,22,13,ACCENT)
        p.label('Max input',x,137,98,20,11,MUTED)
        number(key,x+112,132,112,decimals=0)
        p.label('Raw sample',x,176,98,20,11,MUTED)
        number(raw,x+112,170,112,readonly=True,decimals=6)

    p.panel(20,230,552,252)
    p.label('PITCH CALIBRATION',40,240,510,22,14,ACCENT)
    for idx,y in [(1,280),(2,320)]:
        p.label(f'Known MIDI {idx}',40,y+4,102,20,11,MUTED)
        number('reference_note'+str(idx),146,y,72,decimals=2)
        button('CAPTURE '+str(idx),230,y-2,112,'capture_pitch '+str(idx-1),'capture_pitch'+str(idx))
        p.label('Not captured',354,y,198,34,11,MUTED,varname='capture'+str(idx)+'_status')
    button('APPLY CALIBRATION',40,363,174,'apply_pitch','apply_calibration')
    p.label('Capture two known notes an octave apart.',226,360,326,42,11,FG,varname='calibration_status')
    for key,label,x,w in [('pitch_slew_ms','Pitch slew ms',40,100),('transpose','Transpose st',220,100)]:
        p.label(label,x,416,w+30,18,11,MUTED)
        number(key,x,440,w,decimals=2)
    p.label('Calibrated MIDI',400,416,140,18,11,MUTED)
    p.label('—',400,440,140,28,16,FG,varname='live_note')

    p.panel(588,230,552,252)
    p.label('LOUDNESS / ARTICULATION',608,240,510,22,14,ACCENT)
    for key,label,x in [('vel_min','Rest: raw sample',608),('vel_max','Full: raw sample',864)]:
        p.label(label,x,269,232,18,11,MUTED)
        number(key,x,291,108,decimals=6)
        button('CAPTURE',x+120,289,108,'capture_input '+key,'capture_'+key)
    for key,label,x in [('vel_curve','Curve',608),('vel_slew_ms','Slew ms',738),
                        ('gate_on','Gate on',868),('gate_off','Gate off',998)]:
        p.label(label,x,335,112,18,11,MUTED)
        number(key,x,357,112,decimals=3)
    p.label('Live level 0–1',608,405,126,18,11,MUTED)
    number('live_vel',608,427,112,readonly=True,decimals=3)
    p.label('Gate 0 / 1',754,405,112,18,11,MUTED)
    number('live_gate',754,427,112,readonly=True,decimals=0)
    p.label('Gate thresholds use linear VEL.\nCurve shapes continuous loudness.',890,405,226,52,11,MUTED)

    for n,x in [(1,20),(2,588)]:
        p.panel(x,500,552,270)
        p.label('GESTURE '+str(n),x+20,510,510,22,14,ACCENT)
        menu('cv_target'+str(n),CONTRACT['targets'],x+20,544,512)
        for end,label,dx in [('min','Minimum',20),('center','Center',196),('max','Maximum',372)]:
            key=f'g{n}_{end}'
            p.label(label,x+dx,584,150,18,11,MUTED)
            number(key,x+dx,606,146,decimals=6)
            button('CAPTURE',x+dx,641,146,'capture_input '+key,'capture_'+key)
        for label,dx,w in [('Range',20,166),('Amount',202,90),('Slew ms',308,90),('Live',414,118)]:
            p.label(label,x+dx,683,w,18,11,MUTED)
        menu(f'g{n}_bipolar',['0 to 1','−1 to +1'],x+20,706,166)
        number(f'g{n}_depth',x+202,706,90,decimals=3)
        number(f'g{n}_slew_ms',x+308,706,90,decimals=2)
        number(f'live_g{n}',x+414,706,118,readonly=True,decimals=3)
        p.label('Amount adds to the saved control. Center is used only for −1 to +1.',x+20,746,512,18,10,MUTED)
    status=p.label('Start MONITOR INPUTS, verify channels, then capture pitch references.',24,786,1114,42,12,FG,varname='flux_status')

    assert set(controls)==set(SETTINGS), set(SETTINGS)-set(controls)
    ctrl=p.obj('js flux_settings.js',outs=5,types=['','','','bang',''],varname='flux_controller')
    # Internal freshness counter has a named debug display outside presentation.
    p.box('flonum', outs=2, types=['float','bang'], varname='sample_counter',
          minimum=0, maximum=1000000000, ignoreclick=1, cantchange=1)
    adc=p.obj('adc~ 1 2 3 4',ins=1,outs=4,types=['signal']*4,varname='flux_adc')
    gen=p.obj('gen~ flux_input',ins=4,outs=12,types=['signal']*12,varname='flux_conditioner')
    for i in range(4): p.wire(adc,gen,so=i,di=i)
    p.wire(ctrl,gen)
    p.wire(ctrl,adc,so=4)
    send(source,'source',ctrl)
    for key,obj in controls.items(): send(obj,'set_param '+key,ctrl)
    for obj,command in actions:
        msg=p.msg(command); p.wire(obj,msg); p.wire(msg,ctrl)
    start=p.msg('start'); p.wire(monitor,start); p.wire(start,adc)
    open_audio=p.msg('open'); p.wire(audio,open_audio); p.wire(open_audio,adc)
    sd=p.obj('savedialog',outs=2,types=['','bang']); p.wire(save,sd); send(sd,'save_to',ctrl)
    ld=p.obj('opendialog',outs=2,types=['','bang']); p.wire(load,ld); send(ld,'load_from',ctrl)
    send(ctrl,'set',status,outlet=1)
    params=p.obj('s #1-core-params',outs=0); p.wire(ctrl,params,so=2)
    targets=p.obj('s #1-flux-targets',outs=0); p.wire(ctrl,targets,so=2)
    mute=p.obj('s #1-flux-mute',outs=0); p.wire(ctrl,mute,so=3)
    enable_route=p.obj('route cv_enable',outs=2,types=['',''])
    p.wire(ctrl,enable_route)
    source_send=p.obj('s #1-flux-source',outs=0); p.wire(enable_route,source_send)
    # Signal outlets: 1 pitch, 2 expression, 3 gate, 4 trigger, 5/6 gestures, 7 active.
    for i,name in enumerate(CONTRACT['bridge_outputs']):
        out=p.obj('outlet',ins=1,outs=0,rect=[30+i*150,2320,80,22],comment=name)
        p.wire(gen,out,so=i)
    incoming=p.obj('inlet',ins=0,outs=1,rect=[30,2250,80,22]); p.wire(incoming,ctrl)
    # One ordered message per display tick. Cold inlets fill before raw pitch fires pack.
    meter_sources=[(adc,i) for i in range(4)]+[(gen,i) for i in [0,1,2,9,10,6,7]]
    pack=p.obj('pack '+' '.join(['0.']*11),ins=11,varname='flux_meter_pack')
    order=p.obj('t '+' '.join(['b']*11),outs=11,types=['bang']*11,varname='flux_meter_order')
    for i,(src,outlet) in enumerate(meter_sources):
        snap=p.obj('snapshot~',ins=2,types=['float'],varname='flux_snapshot_'+str(i))
        p.wire(src,snap,so=outlet); p.wire(order,snap,so=i); p.wire(snap,pack,di=i)
    send(pack,'meter',ctrl)
    metro=p.obj('qmetro 40',ins=2,types=['bang']); p.wire(metro,order)
    p.wire(p.obj('loadmess 1'),metro)
    lb=p.obj('loadbang'); delay=p.obj('delay 100',ins=2,types=['bang']); p.wire(lb,delay)
    init=p.msg('init'); p.wire(delay,init); p.wire(init,ctrl)
    patcher=dict(fileversion=1,appversion=APP,classnamespace='box',rect=[80,50,1160,842],
                 openinpresentation=1,default_fontname='Arial',default_fontsize=12,
                 bgcolor=BG,editing_bgcolor=BG,locked_bgcolor=BG,enablehscroll=0,enablevscroll=1,
                 boxes=p.boxes,lines=p.lines,dependency_cache=[
                     dict(name='flux_settings.js',type='TEXT',implicit=1),
                     dict(name='flux_input.gendsp',type='gDSP',implicit=1)],autosave=0)
    (ROOT/'FLUX_ES8.maxpat').write_text(json.dumps({'patcher':patcher},indent=2)+'\n')
    print(f'FLUX window: {len(p.boxes)} boxes, {len(p.lines)} cords; four ADC inputs / seven signal outlets.')


if __name__=='__main__':
    build_gen()
    build_window()
