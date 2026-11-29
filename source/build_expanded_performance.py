"""Build a UI-only, one-page Expanded performance panel for the main host."""
from pathlib import Path
import json
from patch_build import Patch, BG, PANEL, FG, MUTED, ACCENT
from global_motion_indicators import add_motion_indicator, build_indicator_script

ROOT = Path(__file__).resolve().parents[1]
SPEC = json.loads((ROOT / 'source/expanded_schema.json').read_text())
p = Patch()
controls = {}
groups = {}
ui = p.obj('js performance_ui.js #1', outs=0, varname='performance_ui')


def send(source, command):
    q = p.obj('prepend ' + command)
    p.wire(source, q)
    p.wire(q, ui)


def box_for(object_id):
    return next(e['box'] for e in p.boxes if e['box']['id'] == object_id)


def control(key, x, y, width=142, height=56, label=None, font=11):
    lo, hi, integer = SPEC['schema'][key]
    label = label or SPEC['labels'][key]
    if key.endswith('_odd_even'): label = 'Odd / even rows'
    name = 'ui_' + key
    if key in SPEC['menus']:
        p.label(label, x, y, width, 18, font, MUTED, varname='label_' + key)
        items = list(SPEC['menus'][key])
        if key.endswith('_lfo_target'):
            items[6] = 'Pair pitch' if key.startswith('x_a_') else 'B pitch'
        if key == 'x_sync': items[1] = 'A resets B carrier'
        q = p.menu(name, items, x, y + 22, width)
        box_for(q)['fontsize'] = 11
    elif integer:
        p.label(label, x, y, width, 18, font, MUTED, varname='label_' + key)
        q = p.box('number', [x, y + 22, width, 28], ins=1, outs=2,
                  types=['int', 'bang'], ui=True, varname=name,
                  minimum=lo, maximum=hi, bgcolor=PANEL, textcolor=FG,
                  fontsize=13, parameter_enable=0)
    else:
        dial_width = min(width, 110)
        q = p.dial(name, label, x + (width - dial_width) / 2, y,
                   lo, hi, SPEC['defaults'][key], 1, dial_width, height)
        # Keep live.dial's established parameter metadata/range handling.
        # Distinct ui_x_* names identify these parent-controlled proxies.
        box_for(q).update(fontsize=font)
        add_motion_indicator(p, key, box_for(q)['presentation_rect'], '#1')
    controls[key] = q
    send(q, 'param ' + key)
    return q


def mark_model(start, side, model):
    names = []
    for entry in p.boxes[start:]:
        box = entry['box']
        if not box.get('presentation'):
            continue
        name = box.setdefault('varname', 'model_' + side + '_' + str(model) + '_' + box['id'])
        box['hidden'] = 0 if SPEC['defaults']['x_' + side + '_model'] == model else 1
        names.append(name)
    groups[side + '_' + str(model)] = names


for side, x in [('a', 0), ('b', 474)]:
    p.panel(x, 0, 462, 440)
    p.label('OSCILLATOR ' + side.upper(), x + 12, 8, 438, 22, 16, ACCENT,
            varname='source_title_' + side)
    model = p.menu('ui_x_' + side + '_model', SPEC['modes'], x + 12, 34, 438)
    controls['x_' + side + '_model'] = model
    send(model, 'param x_' + side + '_model')
    for i, key in enumerate(SPEC['groups'][side + '_common'][1:]):
        label = ('Pair st' if side == 'a' else 'B interval st') if key.endswith('_semitones') else ('Pair cents' if side == 'a' else 'B cents') if key.endswith('_cents') else None
        control(key, x + 12 + i * 73, 70, 69, 54, label=label, font=10)
    box_for(controls['x_' + side + '_semitones'])['hint'] = (
        'Transposes the whole A/B pair in semitones.' if side == 'a'
        else 'B semitones relative to A multiplied by the B/A ratio.')
    box_for(controls['x_' + side + '_cents'])['hint'] = (
        'Fine tuning of the A/B pair in cents.' if side == 'a'
        else 'Additional B fine tuning in cents.')
    p.label('METHOD CONTROLS', x + 12, 132, 438, 14, 10, MUTED,
            varname='method_heading_' + side)
    for mode in range(9):
        start = len(p.boxes)
        for i, key in enumerate(SPEC['groups'][side + '_' + str(mode)]):
            control(key, x + 12 + (i % 3) * 146, 150 + (i // 3) * 62)
        mark_model(start, side, mode)
    for i, key in enumerate(SPEC['groups'][side + '_motion']):
        control(key, x + 12 + i * 146, 338, 142, 54)
    edit = p.button('EDIT WAVES', x + 12, 402, 180, 'editor_' + side)
    box_for(edit).update(fontsize=11)
    box_for(edit)['patching_rect'][3] = 28.
    box_for(edit)['presentation_rect'][3] = 28.
    q = p.msg('edit ' + side)
    p.wire(edit, q)
    p.wire(q, ui)
    p.label('', x + 204, 402, 246, 28, 10, MUTED, varname='editor_note_' + side)

p.panel(948, 0, 292, 440)
p.label('INTERACTION', 960, 8, 268, 22, 16, ACCENT)
for i, key in enumerate(['x_ratio', 'x_index', 'x_feedback']):
    control(key, 960 + 91 * i, 44, 86, 56, font=10)
for i, key in enumerate(['x_fm_ab', 'x_fm_ba']):
    control(key, 960 + 142 * i, 110, 126, 56)
for i, key in enumerate(['x_pm_ab', 'x_pm_ba']):
    control(key, 960 + 142 * i, 172, 126, 56)
control('x_sync', 960, 238, 268)
control('x_reset', 960, 294, 268)
control('x_g1_target', 960, 350, 126)
control('x_g2_target', 1102, 350, 126)
p.label('Source levels do not reduce modulation.', 960, 408, 268, 20, 10, MUTED)

receive = p.obj('r #1-expanded-params', ins=0, varname='accepted_parameters')
send(receive, 'reflect')
runtime_receive = p.obj('r #1-expanded-performance-context', ins=0, varname='expanded_context_receive')
p.wire(runtime_receive, ui)
ready = p.obj('loadmess init')
p.wire(ready, ui)

assert set(controls) == set(SPEC['schema']), (set(SPEC['schema']) - set(controls))
for entry in p.boxes:
    box=entry['box']
    if not box.get('presentation'):continue
    x=box['presentation_rect'][0]
    delta=-474 if x>=948 else 304 if x>=474 else 0
    for field in ['presentation_rect','patching_rect']:box[field][0]+=delta
doc = {
    'fileversion': 1,
    'appversion': {'major': 8, 'minor': 6, 'revision': 5, 'architecture': 'x64', 'modernui': 1},
    'classnamespace': 'box', 'rect': [0., 0., 1240., 440.],
    'openinpresentation': 1, 'bgcolor': BG, 'default_fontname': 'Arial',
    'default_fontsize': 11., 'enablehscroll': 0, 'enablevscroll': 0,
    'boxes': p.boxes, 'lines': p.lines, 'autosave': 0,
    'dependency_cache': [{'name': name, 'type': 'TEXT', 'implicit': 1} for name in
                         ['performance_ui.js', 'global_motion_indicators.js',
                          'global_motion_range.js', 'global_motion_badge.js']]
}
(ROOT / 'Expanded_Performance.maxpat').write_text(json.dumps({'patcher': doc}, indent=2) + '\n')
header = ('autowatch=1; inlets=1; outlets=0;\nvar expandedSpec=' +
          json.dumps(SPEC, separators=(',', ':')) + ';\nvar modelGroups=' +
          json.dumps(groups, separators=(',', ':')) + ';\n')
(ROOT / 'performance_ui.js').write_text(header + (ROOT / 'source/expanded_context_helpers.js').read_text() + '\n' + (ROOT / 'source/performance_ui_body.js').read_text())
build_indicator_script()
print(json.dumps({'performance_boxes': len(p.boxes), 'connections': len(p.lines),
                  'parameters': len(controls), 'model_groups': len(groups),
                  'presentation_size': [1240, 440], 'dsp_objects': 0}))
