"""Structural checks for the Max deliverable; never a native Max compile test."""
from __future__ import annotations
import argparse
import copy
import json
import math
import re
from pathlib import Path


def assert_no_expr_tilde(patcher: dict, label: str) -> None:
    """Reject the non-MSP object that passed the old serialized-graph checks."""
    for entry in patcher.get('boxes', []):
        box = entry['box']
        tokens = box.get('text', '').split()
        assert box.get('maxclass') != 'expr~' and not (
            box.get('maxclass') == 'newobj' and tokens and tokens[0] == 'expr~'
        ), f'{label}: unsupported native Max/MSP expr~ object {box["id"]}'
        if 'patcher' in box:
            assert_no_expr_tilde(box['patcher'], label + '/' + box['id'])


def audit_patch(path: Path) -> dict:
    data = json.loads(path.read_text(encoding='utf-8'))
    p = data['patcher']
    assert_no_expr_tilde(p, path.name)
    boxes = {entry['box']['id']: entry['box'] for entry in p.get('boxes', [])}
    assert len(boxes) == len(p.get('boxes', [])), f'{path.name}: duplicate box IDs'
    for edge in p.get('lines', []):
        edge = edge['patchline']
        for field, count_key in [('source', 'numoutlets'), ('destination', 'numinlets')]:
            obj, port = edge[field]
            assert obj in boxes, f'{path.name}: unknown {field} {obj}'
            assert isinstance(port, int) and port >= 0
            assert port < boxes[obj].get(count_key, 0), f'{path.name}: {obj} invalid {field} port {port}'
    names = [b['varname'] for b in boxes.values() if b.get('varname')]
    assert len(set(names)) == len(names), f'{path.name}: duplicate scripting names'
    for b in boxes.values():
        if b.get('presentation'):
            r = b.get('presentation_rect')
            assert r and len(r) == 4 and r[2] > 0 and r[3] > 0, f'{path.name}: invalid presentation rectangle'
    return {'file': path.name, 'boxes': len(boxes), 'connections': len(p.get('lines', [])),
            'named_objects': len(names), 'expr_tilde_absent': True}


def clean_code(text: str) -> str:
    return re.sub(r'//[^\n]*|/\*.*?\*/', '', text, flags=re.S)


def graph_helpers(patcher: dict):
    boxes = {e['box']['id']: e['box'] for e in patcher['boxes']}
    lines = [e['patchline'] for e in patcher['lines']]

    def direct(source, destination, outlet=0, inlet=0):
        return any(e['source'] == [source, outlet] and
                   e['destination'] == [destination, inlet] for e in lines)

    def following(source, text, outlet=0, inlet=0):
        return [b for b in boxes.values() if b.get('text') == text and
                direct(source, b['id'], outlet, inlet)]

    def chain(source, texts, outlet=0):
        candidates = [source]
        for i, text in enumerate(texts):
            candidates = [b['id'] for candidate in candidates
                          for b in following(candidate, text, outlet if i == 0 else 0)]
        return candidates

    return boxes, lines, direct, following, chain


class SignalGraph:
    """Trace serialized MSP cords without pretending to execute MSP or Gen."""

    def __init__(self, patcher: dict):
        self.boxes, self.lines, self.direct, self.following, self.chain = graph_helpers(patcher)

    def signal_inputs(self, destination: str, inlet: int = 0):
        refs = []
        for edge in self.lines:
            if edge['destination'] != [destination, inlet]:
                continue
            source, outlet = edge['source']
            types = self.boxes[source].get('outlettype', [])
            if outlet < len(types) and types[outlet] == 'signal':
                refs.append((source, outlet))
        return refs

    def signal_input(self, destination: str, inlet: int = 0):
        refs = self.signal_inputs(destination, inlet)
        assert len(refs) == 1, f'{destination} inlet {inlet}: expected one MSP cord, got {refs}'
        return refs[0]

    def assert_xfade(self, result, first, second, weight):
        """Require the actual a*(1-w)+b*w connection topology."""
        result = (result, 0) if isinstance(result, str) else result
        first = (first, 0) if isinstance(first, str) else first
        second = (second, 0) if isinstance(second, str) else second
        weight = (weight, 0) if isinstance(weight, str) else weight
        assert result[1] == 0 and self.boxes[result[0]].get('text') == '+~'
        a = self.signal_input(result[0], 0)
        b = self.signal_input(result[0], 1)
        assert self.boxes[a[0]].get('text') == '*~' and a[1] == 0
        assert self.boxes[b[0]].get('text') == '*~' and b[1] == 0
        assert self.signal_input(a[0], 0) == first
        assert self.signal_input(b[0], 0) == second
        assert self.signal_input(b[0], 1) == weight
        complement = self.signal_input(a[0], 1)
        assert complement[1] == 0 and self.boxes[complement[0]].get('text') == '!-~ 1.'
        assert self.signal_input(complement[0]) == weight

    def bridge_outputs(self, source, count):
        refs = []
        for outlet in range(count):
            wrappers = self.following(source, '*~ 1.', outlet=outlet)
            assert len(wrappers) == 1, f'Expected one signal wrapper for {source} outlet {outlet}'
            refs.append((wrappers[0]['id'], 0))
        return refs


def audit_legacy_width(patcher: dict) -> dict:
    """Check connected native MSP width gains against their mathematical contract."""
    signal = SignalGraph(patcher)
    named = {b['varname']: b for b in signal.boxes.values() if b.get('varname')}
    width = signal.chain(named['width']['id'], ['pack 0. 20', 'line~ 0.55'])
    assert len(width) == 1, 'Width must retain its existing signal-rate smoothing'
    source = (width[0], 0)
    branches = {'near': ['+~ 1.', '*~ 0.5', 'sqrt~'],
                'far': ['!-~ 1.', '*~ 0.5', 'sqrt~']}
    outputs = {}
    for name, operations in branches.items():
        upstream = width[0]
        for operation in operations:
            nodes = signal.following(upstream, operation)
            assert len(nodes) == 1, f'{name}: missing or ambiguous width operation {operation}'
            node = nodes[0]
            assert signal.signal_input(node['id']) == (upstream, 0)
            assert node['numoutlets'] == 1 and node['outlettype'] == ['signal']
            assert node['numinlets'] == (1 if operation == 'sqrt~' else 2)
            assert not any(e['destination'] == [node['id'], 1] for e in signal.lines), \
                f'{name}: a connection overrides the width arithmetic constant'
            upstream = node['id']
        outputs[name] = (upstream, 0)

    def evaluate(reference, value):
        if reference == source:
            return value
        node, outlet = reference
        assert outlet == 0
        tokens = signal.boxes[node]['text'].split()
        x = evaluate(signal.signal_input(node), value)
        if tokens[0] == 'sqrt~':
            return math.sqrt(max(0., x))
        constant = float(tokens[1])
        if tokens[0] == '+~': return x + constant
        if tokens[0] == '!-~': return constant - x
        if tokens[0] == '*~': return x * constant
        raise AssertionError('Unexpected width signal operator: ' + tokens[0])

    # Both gains must still feed the two dry source multipliers, with one gain
    # of each kind in each stereo sum. Presence of unattached objects is insufficient.
    products = {}
    for name, output in outputs.items():
        nodes = signal.following(output[0], '*~', inlet=1)
        assert len(nodes) == 2, f'{name}: width gain must feed both stereo dry routes'
        products[name] = {signal.signal_input(n['id']): n['id'] for n in nodes}
    assert len(products['near']) == 2 and set(products['near']) == set(products['far'])
    delays = [b for b in signal.boxes.values() if b.get('text') == 'delay~ 128 59']
    assert len(delays) == 2
    stereo_pairs = []
    for delay in delays:
        summed = signal.signal_input(delay['id'])
        assert summed[1] == 0 and signal.boxes[summed[0]].get('text') == '+~'
        pair = {signal.signal_input(summed[0], inlet)[0] for inlet in (0, 1)}
        assert len(pair & set(products['near'].values())) == 1
        assert len(pair & set(products['far'].values())) == 1
        assert len({signal.signal_input(product) for product in pair}) == 2
        stereo_pairs.append(pair)
    assert stereo_pairs[0].isdisjoint(stereo_pairs[1]), 'Stereo width branches were duplicated'

    error = power_error = 0.
    for i in range(1001):
        value = i / 1000.
        near = evaluate(outputs['near'], value)
        far = evaluate(outputs['far'], value)
        error = max(error, abs(near - math.sqrt((1. + value) * 0.5)),
                    abs(far - math.sqrt((1. - value) * 0.5)))
        power_error = max(power_error, abs(near * near + far * far - 1.))
    assert error <= 1e-14 and power_error <= 1e-14
    return {'signal_topology_checked': True, 'width_domain': [0., 1.], 'sampled_widths': 1001,
            'near_equation': 'sqrt((1 + width) * 0.5)',
            'far_equation': 'sqrt((1 - width) * 0.5)',
            'maximum_absolute_equation_error': error,
            'maximum_equal_power_error': power_error,
            'native_msp_objects': ['+~', '!-~', '*~', 'sqrt~'],
            'official_references': ['https://docs.cycling74.com/legacy/max8/refpages/plus~',
                'https://docs.cycling74.com/legacy/max8/refpages/rminus~',
                'https://docs.cycling74.com/legacy/max8/refpages/times~',
                'https://docs.cycling74.com/legacy/max8/refpages/sqrt~']}


def width_regression_mutations(patcher: dict) -> list[str]:
    """Prove the checks reject the original object, a bad constant and a bad cord."""
    rejected = []
    broken = copy.deepcopy(patcher)
    node = next(e['box'] for e in broken['boxes'] if e['box'].get('text') == 'sqrt~')
    node['text'] = 'expr~ sqrt((1. + $v1) * 0.5)'
    cases = [('unsupported_expr_tilde', broken, assert_no_expr_tilde)]
    nested = {'boxes': [{'box': {'id': 'nested', 'maxclass': 'newobj', 'text': 'p nested', 'patcher': broken}}]}
    cases.append(('nested_unsupported_expr_tilde', nested, assert_no_expr_tilde))
    broken = copy.deepcopy(patcher)
    signal = SignalGraph(broken)
    width_control = next(b for b in signal.boxes.values() if b.get('varname') == 'width')
    width = signal.chain(width_control['id'], ['pack 0. 20', 'line~ 0.55'])[0]
    offset = signal.following(width, '+~ 1.')[0]
    scale = signal.following(offset['id'], '*~ 0.5')[0]
    scale['text'] = '*~ 0.25'
    cases.append(('incorrect_width_scale', broken, audit_legacy_width))
    broken = copy.deepcopy(patcher)
    for edge in broken['lines']:
        if edge['patchline']['destination'] == [offset['id'], 0]:
            edge['patchline']['destination'][1] = 1
            break
    cases.append(('width_signal_connected_to_constant_inlet', broken, audit_legacy_width))
    for name, candidate, check in cases:
        try:
            check(candidate, name) if check is assert_no_expr_tilde else check(candidate)
        except AssertionError:
            rejected.append(name)
        else:
            raise AssertionError('Compatibility regression was not caught: ' + name)
    return rejected


def audit(root: Path) -> dict:
    expression_scan = []
    for candidate in sorted(root.rglob('*')):
        if candidate.is_file() and candidate.suffix in {'.maxpat', '.gendsp', '.maxhelp'}:
            label = candidate.relative_to(root).as_posix()
            assert_no_expr_tilde(json.loads(candidate.read_text())['patcher'], label)
            expression_scan.append(label)
    paths = [root/'Complex_Dual_Oscillator.maxpat', root/'complex_voice.maxpat', root/'coupled_core.gendsp',
             root/'legacy_trigger.gendsp']
    for path in paths:
        assert path.is_file(), f'Missing {path.name}'
    details = [audit_patch(p) for p in paths]
    main = json.loads(paths[0].read_text())['patcher']
    voice = json.loads(paths[1].read_text())['patcher']
    gen = json.loads(paths[2].read_text())['patcher']
    main_boxes = [x['box'] for x in main['boxes']]
    voice_boxes = [x['box'] for x in voice['boxes']]
    _, _, direct, following, chain = graph_helpers(main)
    width_report = audit_legacy_width(main)
    width_report['regression_mutations_rejected'] = width_regression_mutations(main)
    poly = [b for b in main_boxes if b.get('text', '').startswith('poly~ complex_voice')]
    assert len(poly) == 1, 'Exactly one complex voice poly~ expected'
    poly = poly[0]
    assert re.search(r'(?<!@)\bup\s+4\b', poly['text']), 'Use documented positional up 4'
    assert '@up' not in poly['text'], '@up is not a documented poly~ attribute'
    assert re.search(r'(?:@?args)\s+#0\s*$', poly['text']), 'Instance argument must be last'
    assert poly['numinlets'] == 6 and poly['numoutlets'] == 7
    sender = next(b for b in main_boxes if b.get('text') == 's #0-core-params')
    assert any(b.get('text') == 'r #1-core-params' for b in voice_boxes)
    for i in range(1,7):
        assert any(b.get('text') == f'in~ {i}' for b in voice_boxes), f'Missing voice input {i}'
    for i in range(1,8):
        assert any(b.get('text') == f'out~ {i}' for b in voice_boxes), f'Missing voice output {i}'
    engines = [b for b in main_boxes if b.get('text', '').startswith('vb.mi.plts~')]
    assert len(engines) == 2 and all(b['numinlets'] == 8 and b['numoutlets'] == 3 for b in engines)
    wrps = [b for b in main_boxes if b.get('text', '').startswith('vb.mi.wrps~')]
    assert len(wrps) == 1 and wrps[0]['numinlets'] == 6 and wrps[0]['numoutlets'] == 2
    controller = next(b for b in main_boxes if b.get('text', '').startswith('js oscillator_presets.js'))
    assert controller['numoutlets'] == 5
    assert any(b.get('text', '').startswith('notein') for b in main_boxes)
    assert not any(b.get('text', '').startswith('stripnote') for b in main_boxes), 'Note-offs must reach controller'

    boxes = [x['box'] for x in gen['boxes']]
    codeboxes = [b for b in boxes if b['maxclass'] == 'codebox']
    assert len(codeboxes) == 1
    code = codeboxes[0]['code']
    source = (root/'coupled_core.genexpr').read_text()
    assert code.strip() == source.strip(), 'Embedded GenExpr and editable source differ'
    stripped = clean_code(code)
    inputs = sorted(set(map(int, re.findall(r'\bin([0-9]+)\b', stripped))))
    outputs = sorted(set(map(int, re.findall(r'\bout([0-9]+)\b', stripped))))
    assert inputs == list(range(1,7)) and outputs == list(range(1,8))
    assert codeboxes[0]['numinlets'] == 6 and codeboxes[0]['numoutlets'] == 7
    params = re.findall(r'\bParam\s+([A-Za-z_]\w*)\s*\(', stripped)
    assert len(params) == len(set(params)), 'Duplicate Gen parameter declarations'
    named = {b['varname']: b for b in main_boxes if b.get('varname')}
    hardware_params = {'cv_target1', 'cv_target2'}
    assert hardware_params <= set(params)
    for p in set(params) - hardware_params:
        assert p in named, f'No control for {p}'
        route = following(named[p]['id'], f'prepend {p}')
        assert any(direct(b['id'], sender['id']) for b in route), f'No connected host route for {p}'
    assert not hardware_params & set(named), 'Hardware target settings belong to the FLUX window'

    for name in ['play', 'master', 'view', 'factory', 'status', 'gate', 'scene_morph',
                 'tab_core', 'tab_motion', 'tab_plaits', 'engine', 'mode', 'note']:
        assert name in named, f'Missing controller UI target {name}'

    # These checks inspect real connections, not only object presence. They guard
    # against dropped note-offs, disconnected velocity, and repeated pulse edges.
    signal = SignalGraph(main)
    flux = named['flux_bridge']
    assert flux['text'] == 'FLUX_ES8 #0' and flux['numoutlets'] == 7
    cv = signal.bridge_outputs(flux['id'], 7)
    active = cv[6]
    held = following(controller['id'], 'sig~ 0.', outlet=2)
    assert len(held) == 1
    signal.assert_xfade(signal.signal_input(poly['id'], 1), held[0]['id'], cv[2], active)
    velocity = following(controller['id'], 'sig~ 1.', outlet=4)
    assert len(velocity) == 1
    unity = [b for b in main_boxes if b.get('text') == 'sig~ 1.' and b['id'] != velocity[0]['id']]
    assert len(unity) == 1 and not any(e['patchline']['destination'][0] == unity[0]['id'] for e in main['lines'])
    signal.assert_xfade(signal.signal_input(poly['id'], 3), velocity[0]['id'], unity[0]['id'], active)
    clicks = following(controller['id'], 'click~', outlet=3)
    assert len(clicks) == 1
    selected_trigger = signal.signal_input(poly['id'], 2)
    signal.assert_xfade(selected_trigger, clicks[0]['id'], cv[3], active)
    assert signal.signal_input(poly['id'], 4) == cv[4]
    assert signal.signal_input(poly['id'], 5) == cv[5]
    manual_hz = chain(named['note']['id'], ['mtof', 'pack 0. 5', 'line~ 130.81278265'])
    converted_cv = following(cv[0][0], 'mtof~')
    assert len(manual_hz) == len(converted_cv) == 1
    signal.assert_xfade(signal.signal_input(poly['id'], 0), manual_hz[0], converted_cv[0]['id'], active)

    pulse_edges = chain(poly['id'], ['*~ 1.', '>~ 0.5', 'delta~', '>~ 0.'], outlet=6)
    assert len(pulse_edges) == 1, 'Threshold resampled effective gate before differentiating'
    pulse_gates = following(pulse_edges[0], '*~ 0.')
    mode_checks = following(named['mode']['id'], '== 2')
    assert any(direct(m['id'], g['id'], inlet=1) for m in mode_checks for g in pulse_gates), \
        'Effective-gate triggers must be restricted to Pulse mode'
    conditioners = following(selected_trigger[0], 'gen~ legacy_trigger')
    assert len(conditioners) == 1
    conditioner = conditioners[0]
    assert conditioner['numinlets'] == 2 and conditioner['numoutlets'] == 1
    assert any(direct(g['id'], conditioner['id'], inlet=1) for g in pulse_gates)
    assert all(direct(conditioner['id'], engine['id'], inlet=6) for engine in engines)
    trigger_gen = json.loads(paths[3].read_text())['patcher']
    trigger_codebox = next(e['box'] for e in trigger_gen['boxes'] if e['box']['maxclass'] == 'codebox')
    assert trigger_codebox['code'].strip() == (root/'legacy_trigger.genexpr').read_text().strip()
    assert trigger_codebox['numinlets'] == 2 and trigger_codebox['numoutlets'] == 1

    voice_by_id, _, voice_direct, _, _ = graph_helpers(voice)
    gen_instance = next(b for b in voice_boxes if b.get('text') == 'gen~ coupled_core')
    receiver = next(b for b in voice_boxes if b.get('text') == 'r #1-core-params')
    assert voice_direct(receiver['id'], gen_instance['id'])
    assert gen_instance['numinlets'] == 6 and gen_instance['numoutlets'] == 7
    for i in range(6):
        inlet = next(b for b in voice_boxes if b.get('text') == f'in~ {i+1}')
        assert voice_direct(inlet['id'], gen_instance['id'], inlet=i)
    for i in range(7):
        outlet = next(b for b in voice_boxes if b.get('text') == f'out~ {i+1}')
        assert voice_direct(gen_instance['id'], outlet['id'], outlet=i)

    # Geometry is verifiable from JSON even when the native renderer is absent.
    # Text metrics and platform widget rendering remain outside this check.
    width, height = main['rect'][2:]
    ui = [b for b in main_boxes if b.get('presentation')]
    for b in ui:
        x, y, w, h = b['presentation_rect']
        assert x >= 0 and y >= 0 and x+w <= width and y+h <= height, \
            f'Presentation object outside declared window: {b.get("varname", b["id"])}'
    schema = json.loads((root/'parameter_schema.json').read_text())
    page_names = schema['pages']
    registered = []
    for page in range(len(page_names)):
        names = page_names[str(page)]
        registered.extend(names)
        expected = 'register_page ' + str(page) + ' ' + ' '.join(names)
        registration = next(b for b in main_boxes if b.get('text') == expected)
        assert direct(registration['id'], controller['id'])
        for name in names:
            assert name in named and named[name].get('presentation')
            assert named[name].get('hidden', 0) == int(page != schema.get('initial_page',0)), f'Incorrect initial page visibility: {name}'
    assert len(registered) == len(set(registered)), 'Presentation object registered on multiple pages'
    common_names = ['play', 'master', 'view', 'factory', 'status', 'gate', 'scene_morph',
                    'tab_core', 'tab_motion', 'tab_plaits', 'tab_expanded', 'engine', 'mode', 'note',
                    'c_attack','c_decay','c_sustain','c_release','monitor_strip']
    assert not set(common_names) & set(registered), 'A common control is hidden as part of a page'
    assert all(not named[n].get('hidden', 0) for n in common_names if n!='tab_motion')
    assert named['tab_motion'].get('hidden')==1, 'Core-only motion is initially hidden while Expanded is selected'
    assert not named['engine'].get('presentation'), 'Engine selection is represented by buttons only'
    assert schema['initial_page']==3 and schema['startup_factory']==10
    initializer=next(b for b in main_boxes if b.get('text')=='init 10')
    assert direct(initializer['id'],controller['id'])

    # Check only controls that accept user input; background panels and labels
    # intentionally share their bounds with foreground widgets. Different pages
    # occupy the same rectangle but are never displayed simultaneously.
    interactive_classes = {'live.dial', 'live.text', 'umenu', 'number', 'flonum'}
    registered_set = set(registered)
    interactive_counts = {}
    for page, members in page_names.items():
        visible = [b for n, b in named.items() if b.get('presentation') and
                   b['maxclass'] in interactive_classes and
                   (n not in registered_set or n in members)]
        interactive_counts[page] = len(visible)
        for i, a in enumerate(visible):
            x, y, w, h = a['presentation_rect']
            for b in visible[i+1:]:
                u, v, k, l = b['presentation_rect']
                overlap = min(x+w, u+k) > max(x, u) and min(y+h, v+l) > max(y, v)
                assert not overlap, f'Page {page}: controls overlap: {a["varname"]}, {b["varname"]}'

    foreground_counts = {}
    for page, members in page_names.items():
        foreground = [b for b in ui if b['maxclass'] != 'panel' and
                      (b.get('varname') not in registered_set or b.get('varname') in members)]
        foreground_counts[page] = len(foreground)
        for i, a in enumerate(foreground):
            x, y, w, h = a['presentation_rect']
            for b in foreground[i+1:]:
                u, v, k, l = b['presentation_rect']
                overlap = min(x+w, u+k) > max(x, u) and min(y+h, v+l) > max(y, v)
                assert not overlap, (f'Page {page}: foreground rectangles overlap: '
                                     f'{a.get("varname", a["id"])}, {b.get("varname", b["id"])}')

    report = {
        'status': 'passed',
        'scope': 'Static serialized patch graph, file consistency, parameter routes, and documented integration syntax only.',
        'native_max_loaded': False,
        'gen_compiler_executed': False,
        'audio_device_tested': False,
        'patches': details,
        'core_signal_inputs': 6,
        'core_signal_outputs': 7,
        'core_parameters': len(params),
        'documented_oversampling_factor': 4,
        'connected_parameter_routes_checked': True,
        'controller_gate_trigger_velocity_routes_checked': True,
        'manual_cv_signal_selection_topology_checked': True,
        'cv_core_velocity_is_unity': True,
        'cv_gesture_signal_inputs_checked': True,
        'threshold_before_pulse_edge_checked': True,
        'legacy_pulse_mode_gate_checked': True,
        'legacy_trigger_conditioner_routes_checked': True,
        'expr_tilde_absent_in_audited_patches': True,
        'expr_tilde_absence_scan': {'files_checked': len(expression_scan), 'files': expression_scan,
                                  'nested_patchers_checked': True},
        'legacy_stereo_width': width_report,
        'presentation_bounds': {'width': width, 'height': height, 'objects_checked': len(ui)},
        'initial_page_visibility_checked': True,
        'interactive_controls_do_not_overlap': True,
        'interactive_control_counts_by_page': interactive_counts,
        'foreground_ui_rectangles_do_not_overlap': True,
        'foreground_object_counts_by_page': foreground_counts,
        'registered_page_object_counts': {k: len(v) for k, v in page_names.items()},
        'requires_native_verification': [
            'GenExpr compilation in Max', 'External initialization and search-path resolution',
            'Presentation rendering and native dialogs', 'Poly~ resampling and event-threshold behavior',
            'Audio-driver latency, levels, CPU, and listening checks'
        ]
    }
    return report


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--root', type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument('--output', type=Path)
    args = parser.parse_args()
    result = audit(args.root)
    data = json.dumps(result, indent=2)+'\n'
    if args.output:
        args.output.write_text(data)
    print(data)
