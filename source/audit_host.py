"""Structural checks for the Max deliverable; never a native Max compile test."""
from __future__ import annotations
import argparse
import json
import re
from pathlib import Path


def audit_patch(path: Path) -> dict:
    data = json.loads(path.read_text(encoding='utf-8'))
    p = data['patcher']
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
        assert not (b.get('maxclass')=='newobj' and re.match(r'^expr~(?:\s|$)',b.get('text',''))), \
            f'{path.name}: expr~ is not a Max MSP object; use a supported MSP operator'
        if b.get('presentation'):
            r = b.get('presentation_rect')
            assert r and len(r) == 4 and r[2] > 0 and r[3] > 0, f'{path.name}: invalid presentation rectangle'
    return {'file': path.name, 'boxes': len(boxes), 'connections': len(p.get('lines', [])), 'named_objects': len(names)}


def validated_motion_overlays(patcher: dict) -> set:
    """Allow only exact, passive dial rings and their contained route badges."""
    boxes=[e['box'] for e in patcher['boxes']]
    named={b['varname']:b for b in boxes if b.get('varname')}
    allowed=set()
    for name,ring in named.items():
        if not name.startswith('mod_range_'):continue
        key=name[len('mod_range_'):]
        dial=named.get(key) or named.get('ui_'+key)
        badge=named.get('mod_badge_'+key)
        assert dial and dial['maxclass']=='live.dial' and badge,(name,'missing native dial or badge')
        assert ring['maxclass']=='jsui' and ring['filename']=='global_motion_range.js'
        assert ring.get('ignoreclick')==1 and ring.get('numoutlets')==0 and ring.get('presentation')
        assert ring['presentation_rect']==dial['presentation_rect'],name
        x,y,w,h=dial['presentation_rect']
        assert badge['maxclass']=='jsui' and badge['filename']=='global_motion_badge.js'
        assert badge.get('numoutlets')==0 and badge.get('presentation')
        assert badge['presentation_rect']==[x+1,y+h-11,9,9],badge['varname']
        allowed.update([ring['id'],badge['id']])
    assert all(b['id'] in allowed for b in boxes if b.get('varname','').startswith('mod_badge_')), 'Orphan modulation badge'
    return allowed


def clean_code(text: str) -> str:
    return re.sub(r'//[^\n]*|/\*.*?\*/', '', text, flags=re.S)


def graph_helpers(patcher: dict):
    boxes = {e['box']['id']: e['box'] for e in patcher['boxes']}
    lines = [e['patchline'] for e in patcher['lines']]
    cords = {(e['source'][0],e['source'][1],e['destination'][0],e['destination'][1]) for e in lines}
    by_text = {}
    for box in boxes.values():by_text.setdefault(box.get('text'),[]).append(box)

    def direct(source, destination, outlet=0, inlet=0):
        return (source,outlet,destination,inlet) in cords

    def following(source, text, outlet=0, inlet=0):
        return [b for b in by_text.get(text,[]) if direct(source,b['id'],outlet,inlet)]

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

    def signal_cycle(self):
        """Return an MSP-only cycle; a bang/float conversion breaks this graph.

        Max rejects recursive MSP patch cords even when each Gen abstraction
        maintains its own internal history. Control-rate output from edge~ or
        snapshot~ must not be treated as another sample-rate dependency.
        """
        adjacency={key:[] for key in self.boxes}
        for edge in self.lines:
            source,outlet=edge['source'];destination,_=edge['destination']
            types=self.boxes[source].get('outlettype',[])
            if outlet<len(types) and types[outlet]=='signal':
                adjacency[source].append(destination)
        colors={};active=[];positions={}
        for start in self.boxes:
            if colors.get(start):continue
            colors[start]=1;positions[start]=0;active.append(start)
            stack=[(start,iter(adjacency[start]))]
            while stack:
                node,following=stack[-1]
                try:destination=next(following)
                except StopIteration:
                    stack.pop();active.pop();positions.pop(node);colors[node]=2
                    continue
                if colors.get(destination)==1:
                    return active[positions[destination]:]+[destination]
                if not colors.get(destination):
                    colors[destination]=1;positions[destination]=len(active);active.append(destination)
                    stack.append((destination,iter(adjacency[destination])))
        return []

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


def audit(root: Path) -> dict:
    motion=json.loads((root/'source/global_motion_spec.json').read_text())
    motion_sources=sorted(motion['sources'],key=lambda source:source['id'])
    core_inputs=8+len(motion_sources)
    motion_outputs=1+max(max(source['value_output'],source['phase_output']) for source in motion_sources)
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
    poly = [b for b in main_boxes if b.get('text', '').startswith('poly~ complex_voice')]
    assert len(poly) == 1, 'Exactly one complex voice poly~ expected'
    poly = poly[0]
    assert re.search(r'(?<!@)\bup\s+4\b', poly['text']), 'Use documented positional up 4'
    assert '@up' not in poly['text'], '@up is not a documented poly~ attribute'
    assert re.search(r'(?:@?args)\s+#0\s*$', poly['text']), 'Instance argument must be last'
    assert poly['numinlets'] == core_inputs and poly['numoutlets'] == 7
    sender = next(b for b in main_boxes if b.get('text') == 's #0-core-params')
    assert any(b.get('text') == 'r #1-core-params' for b in voice_boxes)
    for i in range(1,core_inputs+1):
        assert any(b.get('text') == f'in~ {i}' for b in voice_boxes), f'Missing voice input {i}'
    for i in range(1,8):
        assert any(b.get('text') == f'out~ {i}' for b in voice_boxes), f'Missing voice output {i}'
    engines = [b for b in main_boxes if b.get('text', '').startswith('vb.mi.plts~')]
    assert len(engines) == 2 and all(b['numinlets'] == 8 and b['numoutlets'] == 3 for b in engines)
    wrps = [b for b in main_boxes if b.get('text', '').startswith('vb.mi.wrps~')]
    assert len(wrps) == 1 and wrps[0]['numinlets'] == 6 and wrps[0]['numoutlets'] == 2
    controller = next(b for b in main_boxes if b.get('text', '').startswith('js oscillator_presets.js'))
    assert controller['numoutlets'] == 7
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
    assert inputs == list(range(1,core_inputs+1)) and outputs == list(range(1,8))
    assert codeboxes[0]['numinlets'] == core_inputs and codeboxes[0]['numoutlets'] == 7
    params = re.findall(r'\bParam\s+([A-Za-z_]\w*)\s*\(', stripped)
    assert len(params) == len(set(params)), 'Duplicate Gen parameter declarations'
    named = {b['varname']: b for b in main_boxes if b.get('varname')}
    hardware_params = {'cv_target1', 'cv_target2'}
    assert hardware_params <= set(params)
    for p in set(params) - hardware_params:
        assert p in named, f'No control for {p}'
        owner=named['sequencer_effective_mode'] if p=='mode' else named[p]
        route = following(owner['id'], f'prepend {p}')
        assert any(direct(b['id'], sender['id']) for b in route), f'No connected host route for {p}'
    assert not hardware_params & set(named), 'Hardware target settings belong to the FLUX window'

    for name in ['play', 'master', 'view', 'factory', 'auto_play', 'status', 'gate', 'scene_morph',
                 'tab_core', 'tab_motion', 'tab_plaits', 'engine', 'mode', 'note']:
        assert name in named, f'Missing controller UI target {name}'

    # These checks inspect real connections, not only object presence. They guard
    # against dropped note-offs, disconnected velocity, and repeated pulse edges.
    signal = SignalGraph(main)
    cycle=signal.signal_cycle()
    assert not cycle, 'Recursive MSP graph: '+' -> '.join(signal.boxes[key].get('varname',signal.boxes[key].get('text',key)) for key in cycle)
    flux = named['flux_bridge']
    assert flux['text'] == 'FLUX_ES8 #0' and flux['numoutlets'] == 7
    cv = signal.bridge_outputs(flux['id'], 7)
    seq_active=(named['sequencer_active_signal']['id'],0)
    seq_note=(named['sequencer_note_signal']['id'],0)
    # Hardware remains unchanged while sequence override is zero. During an
    # accepted sequence the explicit product prevents simultaneous CV ownership.
    audio_seq=named['sequencer_audio_core']
    assert audio_seq['text']=='gen~ sequencer_core' and audio_seq['numoutlets']==12
    assert not signal.signal_inputs(audio_seq['id']), 'Clock has no audio feedback input'
    # Trigger's right outlet executes first. Stop/arm disable Gen before any
    # base-note or epoch update; run activation remains after both updates.
    route=named['sequencer_runtime_route']
    run_pre=named['sequencer_run_preflight']; arm_pre=named['sequencer_arm_preflight']
    assert run_pre['text']=='t l l' and arm_pre['text']=='t l 0'
    assert direct(route['id'],run_pre['id']) and direct(route['id'],arm_pre['id'],outlet=1)
    assert direct(run_pre['id'],named['sequencer_runtime_unpack']['id'])
    assert direct(arm_pre['id'],named['sequencer_arm_unpack']['id'])
    assert named['sequencer_run_stop_flag']['text']=='unpack 0'
    assert named['sequencer_run_stop_select']['text']=='sel 0'
    assert named['sequencer_stop_before_epoch']['text']=='0'
    assert direct(run_pre['id'],named['sequencer_run_stop_flag']['id'],outlet=1)
    assert direct(named['sequencer_run_stop_flag']['id'],named['sequencer_run_stop_select']['id'])
    assert direct(named['sequencer_run_stop_select']['id'],named['sequencer_stop_before_epoch']['id'])
    assert direct(named['sequencer_stop_before_epoch']['id'],named['sequencer_runtime_active']['id'])
    assert direct(arm_pre['id'],named['sequencer_runtime_active']['id'],outlet=1)
    assert direct(named['sequencer_runtime_active']['id'],audio_seq['id'])
    for output,key in enumerate(['note','gate','trigger','velocity','lane1_raw','lane2_raw','active','step','tick','phase','interval_samples','epoch']):
        wrapper=named['sequencer_'+key+'_signal']
        assert wrapper['text']=='*~ 1.' and signal.signal_input(wrapper['id'])==(audio_seq['id'],output)
    def underlying_first(result):
        return signal.signal_input(signal.signal_input(result[0])[0])
    gate_result=signal.signal_input(poly['id'],1)
    manual_cv_gate=underlying_first(gate_result)
    signal.assert_xfade(gate_result,manual_cv_gate,named['sequencer_gate_signal']['id'],seq_active)
    gate_b=signal.signal_input(manual_cv_gate[0],1)
    active=signal.signal_input(gate_b[0],1)
    assert signal.boxes[active[0]].get('text')=='*~'
    assert signal.signal_input(active[0])==cv[6]
    complement=signal.signal_input(active[0],1)
    assert signal.boxes[complement[0]].get('text')=='!-~ 1.' and signal.signal_input(complement[0])==seq_active
    held = following(controller['id'], 'sig~ 0.', outlet=2)
    assert len(held) == 1
    signal.assert_xfade(manual_cv_gate, held[0]['id'], cv[2], active)
    velocity = following(controller['id'], 'sig~ 1.', outlet=4)
    assert len(velocity) == 1
    velocity_result=signal.signal_input(poly['id'],3)
    velocity_mix=underlying_first(velocity_result)
    signal.assert_xfade(velocity_result,velocity_mix,named['sequencer_velocity_signal']['id'],seq_active)
    cv_velocity_term=signal.signal_input(velocity_mix[0],1)
    unity=signal.signal_input(cv_velocity_term[0],0)
    assert unity[1]==0 and signal.boxes[unity[0]].get('text')=='sig~ 1.'
    assert not any(e['patchline']['destination'][0]==unity[0] for e in main['lines']), 'CV velocity must remain an unmodified unity constant'
    signal.assert_xfade(velocity_mix, velocity[0]['id'], unity, active)
    clicks = following(controller['id'], 'click~', outlet=3)
    assert len(clicks) == 1
    selected_trigger = signal.signal_input(poly['id'], 2)
    manual_cv_trigger=underlying_first(selected_trigger)
    signal.assert_xfade(selected_trigger,manual_cv_trigger,named['sequencer_trigger_signal']['id'],seq_active)
    signal.assert_xfade(manual_cv_trigger, clicks[0]['id'], cv[3], active)
    assert signal.signal_input(poly['id'], 4) == cv[4]
    assert signal.signal_input(poly['id'], 5) == cv[5]
    shared_lfo=named['global_lfo']
    assert shared_lfo['text']=='gen~ global_lfo' and shared_lfo['numinlets']==2 and shared_lfo['numoutlets']==motion_outputs
    shared_motion=signal.bridge_outputs(shared_lfo['id'],motion_outputs)
    for index,source in enumerate(motion_sources):
        assert signal.signal_input(poly['id'],6+index)==shared_motion[source['value_output']]
    for lane in (1,2):
        source=named[f'sequencer_lane{lane}_signal']
        assert source['text']=='rampsmooth~ 240 240'
        assert signal.signal_input(source['id'])==(named[f'sequencer_lane{lane}_raw_signal']['id'],0)
        assert signal.signal_input(poly['id'],5+len(motion_sources)+lane)==(source['id'],0)
    manual_hz = chain(named['note']['id'], ['mtof', 'pack 0. 5', 'line~ 130.81278265'])
    converted_cv = following(cv[0][0], 'mtof~')
    assert len(manual_hz) == len(converted_cv) == 1
    pitched_hz=signal.signal_input(poly['id'],0)
    assert pitched_hz[1]==0 and signal.boxes[pitched_hz[0]].get('text')=='*~'
    selected_hz=signal.signal_input(pitched_hz[0],0)
    pitch_ratio=signal.signal_input(pitched_hz[0],1)
    assert pitch_ratio==(named['global_pitch_factor']['id'],0)
    assert signal.boxes[pitch_ratio[0]].get('text')=='pow~ 2.'
    assert not signal.signal_inputs(pitch_ratio[0],1), 'The documented right/base argument must remain 2'
    pitch_exponent=signal.signal_input(pitch_ratio[0],0)
    assert pitch_exponent[1]==0 and signal.boxes[pitch_exponent[0]].get('text')=='*~ 0.08333333333333333'
    pitch_semitones=signal.signal_input(pitch_exponent[0])
    assert pitch_semitones[1]==0 and signal.boxes[pitch_semitones[0]].get('text')=='clip~ -48. 48.'
    manual_cv=signal.signal_input(signal.signal_input(selected_hz[0],0)[0])
    seq_hz=signal.following(seq_note[0],'mtof~')
    assert len(seq_hz)==1
    signal.assert_xfade(selected_hz,manual_cv,seq_hz[0]['id'],seq_active)
    signal.assert_xfade(manual_cv, manual_hz[0], converted_cv[0]['id'], active)
    plaits_a=named['engine_a']
    plaits_pitch=signal.signal_input(plaits_a['id'],1)
    assert plaits_pitch[1]==0 and signal.boxes[plaits_pitch[0]].get('text')=='+~'
    assert signal.signal_input(plaits_pitch[0],1)==pitch_semitones
    manual_note=chain(named['note']['id'],['pack 0. 5','line~ 48.0'])
    assert len(manual_note)==1
    note_override=signal.signal_input(plaits_pitch[0],0)
    manual_cv_note=signal.signal_input(signal.signal_input(note_override[0],0)[0])
    signal.assert_xfade(note_override,manual_cv_note,seq_note,seq_active)
    signal.assert_xfade(manual_cv_note,manual_note[0],cv[0],active)

    pulse_edges = chain(poly['id'], ['*~ 1.', '>~ 0.5', 'delta~', '>~ 0.'], outlet=6)
    assert len(pulse_edges) == 1, 'Threshold resampled effective gate before differentiating'
    pulse_gates = following(pulse_edges[0], '*~ 0.')
    mode_checks = following(named['sequencer_effective_mode']['id'], '== 2')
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
    assert gen_instance['numinlets'] == core_inputs and gen_instance['numoutlets'] == 7
    for i in range(core_inputs):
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
    common_names = ['play', 'master', 'view', 'factory', 'auto_play', 'status', 'gate', 'scene_morph',
                    'tab_core', 'tab_motion', 'tab_plaits', 'tab_expanded', 'engine', 'mode', 'note',
                    'c_attack','c_decay','c_sustain','c_release','monitor_strip','global_motion_button']
    assert not set(common_names) & set(registered), 'A common control is hidden as part of a page'
    assert all(not named[n].get('hidden', 0) for n in common_names if n!='tab_motion')
    assert named['tab_motion'].get('hidden')==1, 'Core-only motion is initially hidden while Expanded is selected'
    assert not named['engine'].get('presentation'), 'Canonical pair-family value stays behind the three visible family selectors'
    assert all(named[key].get('presentation') for key in ['tab_core','tab_plaits','tab_expanded'])
    assert schema['initial_page']==3 and schema['startup_factory']==10
    initializer=next(b for b in main_boxes if b.get('text')=='init 10')
    assert direct(initializer['id'],controller['id'])

    # Check only controls that accept user input; background panels and labels
    # intentionally share their bounds with foreground widgets. Different pages
    # occupy the same rectangle but are never displayed simultaneously.
    interactive_classes = {'live.dial', 'live.text', 'textbutton', 'umenu', 'number', 'flonum'}
    registered_set = set(registered)
    def visible_on_page(box,page,members):
        # Core Motion is a contextual common control: its real controller
        # hides it for Plaits/Expanded. Those engine pages must not include an
        # invisible Core-only button in their geometry comparison.
        name=box.get('varname')
        if name=='tab_motion' and str(page) not in {'0','1'}:
            return False
        return name not in registered_set or name in members
    interactive_counts = {}
    for page, members in page_names.items():
        visible = [b for n, b in named.items() if b.get('presentation') and
                   b['maxclass'] in interactive_classes and
                   visible_on_page(b,page,members)]
        interactive_counts[page] = len(visible)
        for i, a in enumerate(visible):
            x, y, w, h = a['presentation_rect']
            for b in visible[i+1:]:
                u, v, k, l = b['presentation_rect']
                overlap = min(x+w, u+k) > max(x, u) and min(y+h, v+l) > max(y, v)
                assert not overlap, f'Page {page}: controls overlap: {a["varname"]}, {b["varname"]}'

    foreground_counts = {}
    overlays=validated_motion_overlays(main)
    for page, members in page_names.items():
        foreground = [b for b in ui if b['maxclass'] != 'panel' and b['id'] not in overlays and
                      visible_on_page(b,page,members)]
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
        'core_signal_inputs': core_inputs,
        'core_signal_outputs': 7,
        'core_parameters': len(params),
        'documented_oversampling_factor': 4,
        'connected_parameter_routes_checked': True,
        'controller_gate_trigger_velocity_routes_checked': True,
        'manual_cv_signal_selection_topology_checked': True,
        'cv_core_velocity_is_unity': True,
        'cv_gesture_signal_inputs_checked': True,
        'shared_lfo_audio_inputs_checked': True,
        'bounded_shared_pitch_after_manual_cv_selection_checked':True,
        'native_pow_pitch_operator_checked':True,
        'signal_only_msp_graph_acyclic':True,
        'sequencer_stop_disables_before_epoch_update':True,
        'threshold_before_pulse_edge_checked': True,
        'legacy_pulse_mode_gate_checked': True,
        'legacy_trigger_conditioner_routes_checked': True,
        'presentation_bounds': {'width': width, 'height': height, 'objects_checked': len(ui)},
        'initial_page_visibility_checked': True,
        'core_only_motion_visibility_applied_to_geometry':True,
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
