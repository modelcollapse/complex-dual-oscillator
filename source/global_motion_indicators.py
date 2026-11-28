"""Read-only modulation overlays for existing native dials.

Every view receives accepted state directly. The dial remains the only editable
control; the tiny badge opens the matching route and the transparent ring ignores
mouse events. No overlay sends a parameter edit or runs a polling task.
"""
from pathlib import Path
import json

ROOT = Path(__file__).resolve().parents[1]
SPEC = json.loads((ROOT / 'source/global_motion_spec.json').read_text())
TARGETS = {t['key']: t for t in SPEC['targets'] if t['id']}


def add_motion_indicator(p, key, control_rect, parent_arg, target_key=None):
    target_key = target_key or key
    if target_key not in TARGETS:
        return None
    controller = next((e['box']['id'] for e in p.boxes
                       if e['box'].get('varname') == 'motion_indicators'), None)
    if controller is None:
        controller = p.obj('js global_motion_indicators.js ' + parent_arg,
                           outs=0, varname='motion_indicators')
        accepted = p.obj('r ' + parent_arg + '-global-motion-state', ins=0,
                         varname='accepted_motion_indicators')
        p.wire(accepted, controller)
        ready = p.obj('loadmess init')
        p.wire(ready, controller)
    x, y, w, h = control_rect
    ring = p.box('jsui', [x, y, w, h], ins=1, outs=0, ui=True,
                 varname='mod_range_' + key, filename='global_motion_range.js',
                 jsarguments=[], border=0, ignoreclick=1, background=0,
                 hint='Assigned global modulation range. The base dial remains editable.')
    badge = p.box('jsui', [x + 1, y + h - 11, 9, 9], ins=1, outs=0, ui=True,
                  varname='mod_badge_' + key, filename='global_motion_badge.js',
                  jsarguments=[parent_arg, target_key], border=0, ignoreclick=1,
                  hint='Show the global modulation routes assigned to this dial.')
    native = next((e['box'] for e in reversed(p.boxes) if e['box'].get('maxclass') == 'live.dial'
                   and e['box'].get('presentation_rect') == list(map(float, control_rect))), None)
    bounds = native.get('saved_attribute_attributes', {}).get('valueof', {}) if native else {}
    lo = bounds.get('parameter_mmin', TARGETS[target_key]['low'])
    hi = bounds.get('parameter_mmax', TARGETS[target_key]['high'])
    exponent = bounds.get('parameter_exponent', 1.0)
    register = p.obj('loadmess register ' + key + ' ' + target_key + ' ' + str(lo) + ' ' + str(hi) + ' ' + str(exponent))
    p.wire(register, controller)
    return ring, badge


def build_indicator_script():
    header = ('autowatch=1; inlets=1; outlets=0;\nvar motionSpec=' +
              json.dumps(SPEC, separators=(',', ':')) + ';\n')
    (ROOT / 'global_motion_indicators.js').write_text(
        header + (ROOT / 'source/global_motion_context.js').read_text() + '\n' +
        (ROOT / 'source/global_motion_indicators_body.js').read_text())


if __name__ == '__main__':
    build_indicator_script()
    print(json.dumps({'indicator_targets': len(TARGETS), 'parameter_writes': 0}))
