"""Build the shared, UI-only Global Motion workspace."""
from pathlib import Path
import json
from patch_build import Patch, BG, PANEL, FG, MUTED, ACCENT, EDGE

ROOT = Path(__file__).resolve().parents[1]
SPEC = json.loads((ROOT / 'source/global_motion_spec.json').read_text())
p = Patch()
controls = {}
ui = p.obj('js global_motion_ui.js #1', outs=0, varname='global_motion_ui')


def box(object_id):
    return next(e['box'] for e in p.boxes if e['box']['id'] == object_id)


def send(source, command):
    pre = p.obj('prepend ' + command)
    p.wire(source, pre)
    p.wire(pre, ui)


def menu(key, items, title, x, y, width):
    p.label(title, x, y, width, 16, 10, MUTED, varname='label_' + key)
    q = p.menu('ui_' + key, items, x, y + 20, width)
    box(q)['fontsize'] = 11
    controls[key] = q
    send(q, 'param ' + key)
    return q


def number(key, title, x, y, width, percent=False):
    lo, hi, integer = SPEC['schema'][key]
    p.label(title, x, y, width, 16, 10, MUTED, varname='label_' + key)
    q = p.box('number' if integer else 'flonum', [x, y + 20, width, 28],
              ins=1, outs=2, types=['int' if integer else 'float', 'bang'],
              ui=True, varname='ui_' + key, minimum=lo * (100 if percent else 1),
              maximum=hi * (100 if percent else 1), parameter_enable=0,
              bgcolor=PANEL, textcolor=FG, fontsize=13)
    controls[key] = q
    send(q, 'param ' + key)
    return q


def button(title, command, x, y, width, name):
    q = p.button(title, x, y, width, name)
    msg = p.msg('command ' + command)
    p.wire(q, msg)
    p.wire(msg, ui)
    return q


p.label('GLOBAL MOTION', 24, 16, 390, 32, 23, ACCENT)
p.label('Two shared LFOs · eight independent routes · v0.7.0', 24, 52, 610, 20, 11, MUTED)
button('PLAY', 'toggle_play', 710, 20, 120, 'motion_play')
button('HIT', 'hit', 842, 20, 88, 'motion_hit')
button('PANIC', 'panic', 942, 20, 150, 'motion_panic')
p.label('Stopped', 710, 57, 382, 18, 10, ACCENT, varname='motion_transport_status')

for index, x in [(1, 24), (2, 570)]:
    p.panel(x, 90, 522, 222)
    p.label('LFO ' + str(index), x + 16, 102, 80, 24, 16, ACCENT)
    prefix = 'gm_lfo' + str(index) + '_'
    menu(prefix + 'wave', SPEC['waveforms'], 'Waveform', x + 16, 142, 174)
    menu(prefix + 'sync', ['Free Hz', 'Tempo sync'], 'Clock', x + 202, 142, 128)
    number(prefix + 'rate', 'Rate Hz', x + 342, 142, 164)
    menu(prefix + 'division', [d['label'] for d in SPEC['divisions']], 'Division', x + 16, 202, 174)
    menu(prefix + 'retrigger', ['Free running', 'On note / HIT / Pulse'], 'Restart', x + 202, 202, 304)
    meter = p.box('jsui', [x + 110, 106, 260, 26], ins=1, outs=0, ui=True,
                  varname='motion_meter_' + str(index), filename='global_motion_meter.js',
                  jsarguments=[], border=0, ignoreclick=1)
    box(meter)['hint'] = 'Actual LFO output and cycle position from the audio engine. Static while DSP is off.'
    p.label('Waiting for audio engine', x + 16, 274, 490, 18, 10, MUTED,
            varname='lfo_status_' + str(index))

number('gm_tempo', 'Tempo BPM · shared by both LFOs', 24, 326, 244)
p.label('Tempo sync uses this saved instrument tempo.', 284, 350, 420, 20, 11, MUTED)
p.label('Current engine: Expanded', 718, 350, 374, 20, 11, ACCENT, varname='motion_engine_status')

for title, x, width in [('ROUTE', 24, 42), ('SOURCE', 78, 106), ('DESTINATION', 198, 438),
                         ('AMOUNT %', 650, 102), ('ROUTE STATUS', 768, 324)]:
    p.label(title, x, 394, width, 16, 10, MUTED)

for index in range(1, SPEC['route_count'] + 1):
    y = 420 + (index - 1) * 34
    p.label(f'{index:02d}', 24, y + 4, 42, 20, 11, MUTED)
    source = p.menu('ui_gm_route' + str(index) + '_source', ['LFO 1', 'LFO 2'], 78, y, 106)
    target = p.menu('ui_gm_route' + str(index) + '_target', [t['label'] for t in SPEC['targets']], 198, y, 438)
    amount = p.box('flonum', [650, y, 102, 28], ins=1, outs=2,
                   types=['float', 'bang'], ui=True, varname='ui_gm_route' + str(index) + '_amount',
                   minimum=-100, maximum=100, parameter_enable=0, bgcolor=PANEL,
                   textcolor=FG, fontsize=13)
    for suffix, object_id in [('source', source), ('target', target), ('amount', amount)]:
        key = 'gm_route' + str(index) + '_' + suffix
        controls[key] = object_id
        box(object_id)['fontsize'] = 11 if suffix != 'amount' else 13
        send(object_id, 'param ' + key)
    box(amount)['hint'] = 'Signed percentage of the destination range. Negative values reverse the LFO; zero makes this route silent.'
    p.label('Off', 768, y + 4, 324, 20, 10, MUTED, varname='route_status_' + str(index))

p.label('Amount is a signed percentage of each destination range. Pitch: 100% = 12 semitones. Base controls stay editable.',
        24, 704, 1068, 18, 10, MUTED)
p.label('Routes follow the active engine and source method. Inactive routes keep their saved settings. Save Sound stores this panel.',
        24, 726, 1068, 18, 10, MUTED)

accepted = p.obj('r #1-global-motion-state', ins=0, varname='accepted_motion_state')
p.wire(accepted, ui)
transport = p.obj('r #1-expanded-editor-command', ins=0, varname='accepted_transport_state')
p.wire(transport, ui)
inlet = p.box('inlet', ins=0, outs=1, varname='host_commands')
p.wire(inlet, ui)
ready = p.obj('loadmess init')
p.wire(ready, ui)

assert set(controls) == set(SPEC['schema'])
doc = {
    'fileversion': 1,
    'appversion': {'major': 8, 'minor': 6, 'revision': 5, 'architecture': 'x64', 'modernui': 1},
    'classnamespace': 'box', 'rect': [0., 0., 1120., 760.],
    'openinpresentation': 1, 'bgcolor': BG, 'default_fontname': 'Arial',
    'default_fontsize': 11., 'enablehscroll': 0, 'enablevscroll': 0,
    'boxes': p.boxes, 'lines': p.lines, 'autosave': 0,
    'dependency_cache': [
        {'name': 'global_motion_ui.js', 'type': 'TEXT', 'implicit': 1},
        {'name': 'global_motion_meter.js', 'type': 'TEXT', 'implicit': 1}]
}
(ROOT / 'Global_Motion.maxpat').write_text(json.dumps({'patcher': doc}, indent=2) + '\n')
header = ('autowatch=1; inlets=1; outlets=0;\nvar motionSpec=' +
          json.dumps(SPEC, separators=(',', ':')) + ';\n')
(ROOT / 'global_motion_ui.js').write_text(header + (ROOT / 'source/global_motion_ui_body.js').read_text())
print(json.dumps({'global_motion_boxes': len(p.boxes), 'parameters': len(controls),
                  'routes': SPEC['route_count'], 'targets': len(SPEC['targets']) - 1,
                  'presentation_size': [1120, 760], 'dsp_objects': 0}))
