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


def button(title, command, x, y, width, name, local=False):
    q = p.button(title, x, y, width, name)
    msg = p.msg(command if local else 'command ' + command)
    p.wire(q, msg)
    p.wire(msg, ui)
    return q


def meter(index, x, y, width):
    q = p.box('jsui', [x, y, width, 24], ins=1, outs=0, ui=True,
              varname='motion_meter_' + str(index), filename='global_motion_meter.js',
              jsarguments=[], border=0, ignoreclick=1)
    box(q)['hint'] = 'Actual source output from the audio engine. Static while DSP is off.'


p.label('GLOBAL MOTION', 24, 16, 390, 32, 23, ACCENT)
p.label('Two LFOs + two envelopes · eight independent routes · v0.10.0', 24, 52, 650, 20, 11, MUTED)
button('PLAY', 'toggle_play', 710, 20, 120, 'motion_play')
button('HIT', 'hit', 842, 20, 88, 'motion_hit')
button('PANIC', 'panic', 942, 20, 150, 'motion_panic')
p.label('Stopped', 710, 57, 382, 18, 10, ACCENT, varname='motion_transport_status')

for index, x in [(1, 24), (2, 570)]:
    p.panel(x, 90, 522, 210)
    p.label('LFO ' + str(index), x + 16, 102, 80, 24, 16, ACCENT)
    prefix = 'gm_lfo' + str(index) + '_'
    meter(index, x + 110, 104, 260)
    menu(prefix + 'wave', SPEC['waveforms'], 'Waveform', x + 16, 138, 174)
    menu(prefix + 'sync', ['Free Hz', 'Tempo sync'], 'Clock', x + 202, 138, 128)
    number(prefix + 'rate', 'Rate Hz', x + 342, 138, 164)
    menu(prefix + 'division', [d['label'] for d in SPEC['divisions']], 'Division', x + 16, 196, 174)
    menu(prefix + 'retrigger', ['Free running', 'On note / HIT / Pulse'], 'Restart', x + 202, 196, 174)
    number(prefix + 'slew', 'Slew ms', x + 388, 196, 118)
    box(controls[prefix + 'slew'])['hint'] = 'Smooth changes in any LFO waveform. Zero preserves the original waveform.'
    p.label('Waiting for audio engine', x + 16, 254, 490, 36, 10, MUTED,
            varname='lfo_status_' + str(index))

for index, x in [(1, 24), (2, 570)]:
    p.panel(x, 310, 522, 112)
    p.label('ENVELOPE ' + str(index), x + 16, 320, 152, 24, 15, ACCENT)
    meter(index + 2, x + 178, 322, 160)
    p.label('Note / HIT / Pulse', x + 350, 324, 156, 18, 10, MUTED)
    prefix = 'gm_env' + str(index) + '_'
    for field, title, dx in [('attack', 'Attack ms', 16), ('decay', 'Decay ms', 142),
                              ('sustain', 'Sustain 0–1', 268), ('release', 'Release ms', 394)]:
        number(prefix + field, title, x + dx, 356, 112)

number('gm_tempo', 'Tempo BPM', 24, 434, 120)
menu('gm_bypass', ['Motion active', 'Bypass all motion'], 'Global bypass', 158, 434, 176)
p.label('Search destinations', 350, 434, 398, 16, 10, MUTED)
search = p.box('textedit', [350, 454, 398, 28], ins=1, outs=3, types=['', 'int', ''],
               ui=True, varname='motion_search', text='', keymode=1, outputmode=1,
               lines=1, wordwrap=0, tabmode=1, parameter_enable=0, fontsize=12,
               bgcolor=PANEL, textcolor=FG, border=1, bordercolor=EDGE)
send(search, 'search')
# textedit emits the typed key from outlet 1. Defer its bang until the buffer has
# accepted that key, then output the complete buffer; this is event-driven.
key = p.obj('t b')
defer = p.obj('deferlow')
p.wire(search, key, so=1)
p.wire(key, defer)
p.wire(defer, search)
clear = button('CLEAR', 'clear_search', 758, 454, 66, 'motion_clear_search', local=True)
box(clear)['presentation_rect'][3] = box(clear)['patching_rect'][3] = 28.
filter_menu = p.menu('motion_filter', ['All engines', 'Current engine + shared'], 838, 454, 254)
box(filter_menu)['fontsize'] = 11
send(filter_menu, 'filter_engine')
p.label('Current engine: Expanded', 24, 488, 310, 18, 10, ACCENT, varname='motion_engine_status')
p.label('', 350, 488, 742, 18, 10, MUTED, varname='motion_filter_status')

for title, x, width in [('ROUTE', 24, 42), ('ON', 66, 24), ('SOURCE', 102, 126),
                         ('DESTINATION', 242, 420), ('AMOUNT %', 676, 98), ('ROUTE STATUS', 788, 304)]:
    p.label(title, x, 526, width, 16, 10, MUTED)

for index in range(1, SPEC['route_count'] + 1):
    y = 552 + (index - 1) * 34
    prefix = 'gm_route' + str(index) + '_'
    p.label(f'{index:02d}', 24, y + 4, 30, 20, 11, MUTED)
    enabled = p.box('toggle', [66, y + 4, 22, 22], ins=1, outs=1, types=['int'],
                    ui=True, varname='ui_' + prefix + 'enabled', parameter_enable=0,
                    bgcolor=PANEL, checkedcolor=ACCENT, uncheckedcolor=EDGE)
    source = p.menu('ui_' + prefix + 'source', ['LFO 1', 'LFO 2', 'Envelope 1', 'Envelope 2'], 102, y, 126)
    target = p.menu('ui_' + prefix + 'target', [t['label'] for t in SPEC['targets']], 242, y, 420)
    amount = p.box('flonum', [676, y, 98, 28], ins=1, outs=2,
                   types=['float', 'bang'], ui=True, varname='ui_' + prefix + 'amount',
                   minimum=-100, maximum=100, parameter_enable=0, bgcolor=PANEL,
                   textcolor=FG, fontsize=13)
    for suffix, object_id in [('enabled', enabled), ('source', source), ('target', target), ('amount', amount)]:
        controls[prefix + suffix] = object_id
        box(object_id)['fontsize'] = 11 if suffix != 'amount' else 13
        send(object_id, 'param ' + prefix + suffix)
    box(amount)['hint'] = 'Signed percentage of the destination range. Negative reverses motion. Bypass retains this amount.'
    p.label('Off', 788, y + 4, 304, 20, 10, MUTED, varname='route_status_' + str(index))

p.label('Amount is a signed percentage of the destination range. Pitch: 100% = 12 semitones. Base controls stay editable.',
        24, 850, 1068, 18, 10, MUTED)
p.label('LFOs are bipolar; envelopes are unipolar. Bypass keeps assignments. Save Sound stores these sources and routes.',
        24, 872, 1068, 18, 10, MUTED)

accepted = p.obj('r #1-global-motion-state', ins=0, varname='accepted_motion_state')
p.wire(accepted, ui)
transport = p.obj('r #1-expanded-editor-command', ins=0, varname='accepted_transport_state')
p.wire(transport, ui)
inlet = p.box('inlet', ins=0, outs=1, varname='host_commands')
p.wire(inlet, ui)
ready = p.obj('loadmess init')
p.wire(ready, ui)

assert set(controls) == set(SPEC['schema']), set(SPEC['schema']) - set(controls)
doc = {
    'fileversion': 1,
    'appversion': {'major': 8, 'minor': 6, 'revision': 5, 'architecture': 'x64', 'modernui': 1},
    'classnamespace': 'box', 'rect': [0., 0., 1120., 900.],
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
(ROOT / 'global_motion_ui.js').write_text(
    header + (ROOT / 'source/global_motion_context.js').read_text() + '\n' +
    (ROOT / 'source/global_motion_ui_body.js').read_text())
print(json.dumps({'global_motion_boxes': len(p.boxes), 'parameters': len(controls),
                  'routes': SPEC['route_count'], 'targets': len(SPEC['targets']) - 1,
                  'presentation_size': [1120, 900], 'dsp_objects': 0}))
