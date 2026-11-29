"""Trace FLUX/ES-8 patch connections. This is not native Max execution."""
from __future__ import annotations

import argparse
import hashlib
import json
import re
from pathlib import Path

from audit_host import SignalGraph, audit_patch, clean_code, validated_motion_overlays


def only(items, label):
    assert len(items) == 1, f'{label}: expected one item, got {len(items)}'
    return items[0]


def object_text(graph, text):
    return only([b for b in graph.boxes.values() if b.get('text') == text], text)


def incoming(graph, dest, inlet=0):
    return [(graph.boxes[e['source'][0]], e['source'][1]) for e in graph.lines
            if e['destination'] == [dest, inlet]]


def smooth_source(graph, signal, milliseconds=None):
    """Follow an actual line~ <- pack <- message-source connection."""
    box = graph.boxes[signal[0]]
    assert signal[1] == 0 and box.get('text', '').startswith('line~ ')
    pack, outlet = only(incoming(graph, box['id']), 'line~ control input')
    assert outlet == 0 and pack.get('text', '').startswith('pack 0. ')
    if milliseconds is not None:
        assert float(pack['text'].split()[-1]) == milliseconds
    return only(incoming(graph, pack['id']), 'ramp pack source')


def product_inputs(graph, signal):
    assert signal[1] == 0 and graph.boxes[signal[0]].get('text') == '*~'
    return graph.signal_input(signal[0], 0), graph.signal_input(signal[0], 1)


def sum_inputs(graph, signal):
    assert signal[1] == 0 and graph.boxes[signal[0]].get('text') == '+~'
    return graph.signal_input(signal[0], 0), graph.signal_input(signal[0], 1)


def packed_expression(graph, expression, text, sources, label):
    """Require ordered cold/hot unpack wiring and its exact state sources."""
    assert expression.get('text') == text, label
    unpack, outlet = only(incoming(graph, expression['id']), label+' unpack')
    assert unpack.get('text') == 'unpack ' + ' '.join(['i'] * len(sources)) and outlet == 0
    for index in range(len(sources)):
        assert [(box['id'], output) for box, output in incoming(graph, expression['id'], index)] == [(unpack['id'], index)]
    state, outlet = only(incoming(graph, unpack['id']), label+' pack')
    assert state.get('text') == 'pak ' + ' '.join(['0'] * len(sources)) and outlet == 0
    for index, source in enumerate(sources):
        assert [(box['id'], output) for box, output in incoming(graph, state['id'], index)] == [source]


def global_delta(graph, signal, target, controls, route_count):
    """Verify the added shared-motion branch without hiding hardware routes."""
    box = graph.boxes[signal[0]]
    assert signal[1] == 0 and box.get('text', '').startswith('*~ ')
    assert float(box['text'].split()[1]) == target['span']
    normalized = graph.signal_input(box['id'])

    def terms(ref):
        node = graph.boxes[ref[0]]
        if ref[1] == 0 and node.get('text') == '+~':
            return terms(graph.signal_input(node['id'], 0)) + terms(graph.signal_input(node['id'], 1))
        return [ref]

    routes = []
    for term in terms(normalized):
        _, weight = product_inputs(graph, term)
        matcher, outlet = smooth_source(graph, weight, 10)
        assert outlet == 0 and matcher.get('text') == '== '+str(target['id'])
        selected, output = only(incoming(graph, matcher['id']), 'shared route destination')
        assert output == 0
        name = selected.get('varname', '')
        match = re.fullmatch(r'gm_route([0-9]+)_target', name)
        lane = re.fullmatch(r'seq_lane([12])_target',name)
        assert (match and 1 <= int(match[1]) <= route_count or lane) and selected['id'] == controls[name]['id']
        routes.append(name)
    expected={f'gm_route{i}_target' for i in range(1, route_count+1)}|{'seq_lane1_target','seq_lane2_target'}
    assert len(routes) == route_count+2 and set(routes) == expected


def global_base(graph, signal, target, controls, route_count):
    """Return the original base ramp after checking bounded additive motion."""
    box = graph.boxes[signal[0]]
    assert signal[1] == 0 and box.get('text', '').startswith('clip~ ')
    assert list(map(float, box['text'].split()[1:])) == [target['low'], target['high']]
    base, delta = sum_inputs(graph, graph.signal_input(box['id']))
    global_delta(graph, delta, target, controls, route_count)
    return base


def check_window_geometry(patcher, label):
    width, height = patcher['rect'][2:]
    visible = [e['box'] for e in patcher['boxes'] if e['box'].get('presentation')]
    for box in visible:
        x, y, w, h = box['presentation_rect']
        assert 0 <= x and 0 <= y and x+w <= width and y+h <= height, \
            f'{label}: out-of-window object {box.get("varname", box["id"])}'
    overlays=validated_motion_overlays(patcher)
    foreground = [b for b in visible if b['maxclass'] != 'panel' and b['id'] not in overlays and not b.get('hidden', 0)]
    for index, first in enumerate(foreground):
        x, y, w, h = first['presentation_rect']
        for second in foreground[index+1:]:
            a, b, c, d = second['presentation_rect']
            overlap = min(x+w, a+c) > max(x, a) and min(y+h, b+d) > max(y, b)
            assert not overlap, f'{label}: foreground overlap: {first.get("varname", first["id"])}, {second.get("varname", second["id"])}'
    return {'width': width, 'height': height, 'presentation_objects': len(visible),
            'nonoverlapping_foreground_objects': len(foreground)}


def audit(root: Path):
    paths = [root/'Complex_Dual_Oscillator.maxpat', root/'FLUX_ES8.maxpat', root/'flux_input.gendsp']
    details = [audit_patch(path) for path in paths]
    main, window, gen = [json.loads(path.read_text())['patcher'] for path in paths]
    mg, wg, gg = [SignalGraph(patcher) for patcher in (main, window, gen)]
    mn = {b['varname']: b for b in mg.boxes.values() if b.get('varname')}
    wn = {b['varname']: b for b in wg.boxes.values() if b.get('varname')}
    contract = json.loads((root/'source/flux_contract.json').read_text())
    dsp_contract = json.loads((root/'source/flux_dsp_contract.json').read_text())
    sound = json.loads((root/'instrument_spec.json').read_text())
    motion_spec = json.loads((root/'source/global_motion_spec.json').read_text())
    motion_targets = {target['key']: target for target in motion_spec['targets'] if target['key']}
    controller = (root/'flux_settings.js').read_text()
    main_controller = (root/'oscillator_presets.js').read_text()
    assert (root/'source/flux_controller_body.js').read_text().strip() in controller
    assert (root/'source/controller_body.js').read_text().strip() in main_controller
    assert re.search(r'\binlets\s*=\s*1\s*;', controller)
    assert re.search(r'\boutlets\s*=\s*5\s*;', controller)

    # Interface order comes from the abstraction's horizontal outlet positions,
    # not from JSON creation order or from comments alone.
    bridge = mn['flux_bridge']
    assert bridge['text'] == 'FLUX_ES8 #0'
    assert bridge['numinlets'] == 1 and bridge['numoutlets'] == 7
    assert bridge['outlettype'] == ['signal'] * 7
    flux_gen, adc, settings = [wn[n] for n in ('flux_conditioner', 'flux_adc', 'flux_controller')]
    assert flux_gen['text'] == 'gen~ flux_input' and flux_gen['numinlets'] == 4 and flux_gen['numoutlets'] == 12
    assert adc['text'] == 'adc~ 1 2 3 4' and adc['numoutlets'] == 4
    assert settings['text'] == 'js flux_settings.js' and settings['numoutlets'] == 5
    abstraction_outlets = sorted([b for b in wg.boxes.values() if b.get('text') == 'outlet'],
                                 key=lambda box: box['patching_rect'][0])
    assert len(abstraction_outlets) == 7
    assert len({b['patching_rect'][0] for b in abstraction_outlets}) == 7
    for i, (outlet, name) in enumerate(zip(abstraction_outlets, contract['bridge_outputs'])):
        assert outlet['comment'] == name
        assert wg.signal_input(outlet['id']) == (flux_gen['id'], i)
    for i in range(4):
        assert wg.signal_input(flux_gen['id'], i) == (adc['id'], i)
    abstraction_inlet = object_text(wg, 'inlet')
    assert wg.direct(abstraction_inlet['id'], settings['id'])

    codebox = only([b for b in gg.boxes.values() if b['maxclass'] == 'codebox'], 'FLUX codebox')
    code = (root/'flux_input.genexpr').read_text()
    assert codebox['code'].strip() == code.strip()
    stripped = clean_code(code)
    assert sorted(set(map(int, re.findall(r'\bin(\d+)\b', stripped)))) == [1, 2, 3, 4]
    assert sorted(set(map(int, re.findall(r'\bout(\d+)\b', stripped)))) == list(range(1, 13))
    assert codebox['numinlets'] == 4 and codebox['numoutlets'] == 12
    for i in range(4):
        source = object_text(gg, f'in {i+1}')
        assert gg.direct(source['id'], codebox['id'], inlet=i)
    for i in range(12):
        output = object_text(gg, f'out {i+1}')
        assert gg.direct(codebox['id'], output['id'], outlet=i)
    assert dsp_contract['outputs'] == contract['gen_outputs']
    assert dsp_contract['outputs'][:7] == contract['bridge_outputs']
    assert set(re.findall(r'\bParam\s+(\w+)\s*\(', stripped)) == set(dsp_contract['parameters'])
    assert dsp_contract['parameters']['cv_enable']['default'] == 0
    assert dsp_contract['parameters']['cal_valid']['default'] == 0

    # Controller outlets are individually checked through actual patch cords.
    assert wg.direct(settings['id'], flux_gen['id'], outlet=0)
    assert wg.direct(settings['id'], adc['id'], outlet=4)
    status_prepend = only(wg.following(settings['id'], 'prepend set', outlet=1), 'status formatter')
    assert wg.direct(status_prepend['id'], wn['flux_status']['id'])
    for bus in ('core-params', 'flux-targets'):
        send = object_text(wg, 's #1-' + bus)
        assert wg.direct(settings['id'], send['id'], outlet=2)
    send_mute = object_text(wg, 's #1-flux-mute')
    assert wg.direct(settings['id'], send_mute['id'], outlet=3)
    route_enable = object_text(wg, 'route cv_enable')
    send_source = object_text(wg, 's #1-flux-source')
    assert wg.direct(settings['id'], route_enable['id'])
    assert wg.direct(route_enable['id'], send_source['id'])
    assert not any(e['source'] == [route_enable['id'], 1] for e in wg.lines)
    channel_list = re.search(r'function emitChannels\(\)\s*\{\s*physicalMessage\(4,\s*\[([^]]+)\]\)', controller)
    assert channel_list and re.sub(r'\s+', '', channel_list.group(1)) == 'settings.ch_pitch,settings.ch_vel,settings.ch_g1,settings.ch_g2'
    assert not re.search(r'outlet\(4,\s*["\']set', controller), 'ADC accepts a channel list, not a set list'
    # The controller's queued physical-message path preserves the current CV
    # gain while the parent PLAY control fades. Controller behavioral tests are
    # separate; these checks bind this graph review to the revised JS contract.
    def function_text(name):
        return only(re.findall(r'function ' + name + r'\([^)]*\)\s*\{.*?(?=\nfunction |\Z)',
                               controller, re.S), name + ' function')

    disable = function_text('disableSource')
    assert disable.index("outlet(3, 'bang')") < disable.index("outlet(0, ['cv_enable', 0])")
    assert 'task.schedule(50)' in disable
    assert disable.index("outlet(0, ['cv_enable', 0])") < disable.index('drainPhysicalQueue(generation)')
    assert 'physicalQueue.push({index:index, value:value.slice(0)})' in function_text('physicalMessage')
    assert 'physicalMessage(0, [key, value])' in function_text('genParam')
    assert 'physicalQueue.shift()' in function_text('drainPhysicalQueue')
    assert 'deliverPhysical(message.index, message.value)' in function_text('drainPhysicalQueue')
    enable = function_text('scheduleEnable')
    assert 'task.schedule(10)' in enable
    assert enable.index('drainPhysicalQueue(generation)') < enable.index("outlet(0, ['cv_enable', 1])")
    delivery = function_text('deliverPhysical')
    assert delivery.index('if (index === 4) resetSamples()') < delivery.index('outlet(index, value)')
    assert 'physicalQueue[queued].index === 4' in function_text('captureStats')
    for key in contract['settings']:
        assert key in wn and wn[key].get('presentation')
        prepend = only(wg.following(wn[key]['id'], 'prepend set_param ' + key), key + ' setting route')
        assert wg.direct(prepend['id'], settings['id'])
    source_prepend = only(wg.following(wn['source_mode']['id'], 'prepend source'), 'source selector route')
    assert wg.direct(source_prepend['id'], settings['id'])

    # Confirm #1 substitution in the hardware abstraction corresponds to the
    # main patch's #0. Global unscoped hardware buses would cross-talk instances.
    main_controller_box = mn['controller']
    receive_source = object_text(mg, 'r #0-flux-source')
    source_bridge = only(mg.following(receive_source['id'], 'prepend external_input'), 'main source notification')
    assert mg.direct(source_bridge['id'], main_controller_box['id'])
    receive_mute = object_text(mg, 'r #0-flux-mute')
    zero = only(mg.following(receive_mute['id'], '0'), 'main hardware mute')
    assert mg.direct(zero['id'], mn['play']['id'])
    receive_targets = object_text(mg, 'r #0-flux-targets')
    route_targets = object_text(mg, 'route cv_target1 cv_target2')
    assert mg.direct(receive_targets['id'], route_targets['id'])
    for graph, token in ((mg, '#0-'), (wg, '#1-')):
        for box in graph.boxes.values():
            if re.match(r'^[rs] .*flux-', box.get('text', '')):
                assert token + 'flux-' in box['text'], 'Unscoped FLUX bus'
    voice = json.loads((root/'complex_voice.maxpat').read_text())['patcher']
    vg = SignalGraph(voice)
    assert vg.direct(object_text(vg, 'r #1-core-params')['id'], object_text(vg, 'gen~ coupled_core')['id'])
    assert re.search(r"uiBoxActive\('note',\s*!externalInput\)", main_controller)
    assert re.search(r"uiBoxActive\('gate',\s*!externalInput\)", main_controller)
    assert re.search(r"uiBoxActive\('hit_button',\s*!externalInput\)", main_controller)

    # Meter snapshots are deliberately a low-priority display/capture path.
    # Trigger emits right-to-left: inlet10 fills first and hot inlet0 last.
    order, pack = wn['flux_meter_order'], wn['flux_meter_pack']
    assert order['text'].split() == ['t'] + ['b'] * 11
    assert order['numoutlets'] == pack['numinlets'] == 11
    assert pack['text'].split() == ['pack'] + ['0.'] * 11
    meter_expected = [(adc['id'], i) for i in range(4)] + [(flux_gen['id'], i) for i in (0, 1, 2, 9, 10, 6, 7)]
    for i, expected in enumerate(meter_expected):
        snap = wn['flux_snapshot_' + str(i)]
        assert snap['text'] == 'snapshot~'
        assert wg.signal_input(snap['id']) == expected
        assert wg.direct(order['id'], snap['id'], outlet=i)
        assert wg.direct(snap['id'], pack['id'], inlet=i)
    assert set(contract['meter_arguments']) <= set(wn), 'Every meter field needs a concrete scripting target'
    metro = object_text(wg, 'qmetro 40')
    assert wg.direct(metro['id'], order['id'])
    assert only(wg.following(pack['id'], 'prepend meter'), 'meter formatter')
    meter_prepend = wg.following(pack['id'], 'prepend meter')[0]
    assert wg.direct(meter_prepend['id'], settings['id'])

    cv = mg.bridge_outputs(bridge['id'], 7)
    active = cv[6]
    core = mn['coupled_engine']
    core_outputs = mg.bridge_outputs(core['id'], 7)
    velocity = only(mg.following(main_controller_box['id'], 'sig~ 1.', outlet=4), 'MIDI velocity')
    core_velocity = mg.signal_input(core['id'], 3)
    outer_first,_=sum_inputs(mg,core_velocity)
    manual_cv_velocity,_=product_inputs(mg,outer_first)
    mg.assert_xfade(core_velocity,manual_cv_velocity,mn['sequencer_velocity_signal']['id'],mn['sequencer_active_signal']['id'])
    _, flux_velocity_term = sum_inputs(mg, manual_cv_velocity)
    unity_ref, unity_weight = product_inputs(mg, flux_velocity_term)
    unity = mg.boxes[unity_ref[0]]
    assert unity_ref[1] == 0 and unity.get('text') == 'sig~ 1.'
    assert unity['id'] != velocity['id']
    flux_owner,seq_complement=product_inputs(mg,unity_weight)
    assert flux_owner==active
    assert mg.boxes[seq_complement[0]].get('text')=='!-~ 1.'
    assert mg.signal_input(seq_complement[0])==(mn['sequencer_active_signal']['id'],0)
    active=unity_weight
    # Other unity signals legitimately drive file-reader playback. Select the
    # one actually used by Core velocity, then verify that complete crossfade.
    mg.assert_xfade(manual_cv_velocity, velocity['id'], unity['id'], active)
    for i in (4, 5):
        assert mg.signal_input(core['id'], i) == cv[i]
    legacy_trigger = mn['legacy_trigger']
    assert mg.signal_input(legacy_trigger['id']) == mg.signal_input(core['id'], 2)

    # Plaits uses absolute semitones with baseline note0. The B offset is added
    # in signal domain; no scheduler conversion of live CV to note messages.
    a, b = mn['engine_a'], mn['engine_b']
    plaits_morph_cv = {}
    for name, engine in (('a', a), ('b', b)):
        for text in ('loadmess note 0.', 'loadmess freq_mod 0.', 'loadmess timbre_mod 1.', 'loadmess morph_mod 1.'):
            assert any(box.get('text') == text and outlet == 0 for box, outlet in incoming(mg, engine['id']))
        assert any(box.get('text') == 'loadmess 1' for box, _ in incoming(mg, engine['id'], 4))
        # Morph remains patched in legacy/scanning operation. Triggered Speech
        # Words explicitly unpatches it so the native attenuverter controls
        # speed; the same signal-domain CV is then bridged to the Morph pot.
        morph_inputs = incoming(mg, engine['id'], 5)
        morph_flag, outlet = only([(box, output) for box, output in morph_inputs if box.get('text') == '!- 1'],
                                  name+' Morph patched-state control')
        assert morph_flag.get('text') == '!- 1' and outlet == 0
        # The generic Patch.unary builder annotates even control `!- 1` as a
        # signal outlet. Its name is control arithmetic, so separate this exact
        # proven flag path from the one +~ audio-rate CV input rather than
        # trusting that annotation or overlooking another incoming cord.
        morph_cv, outlet = only([(box, output) for box, output in morph_inputs if box['id'] != morph_flag['id']],
                               name+' Morph signal CV')
        assert morph_cv.get('text') == '+~' and outlet == 0
        plaits_morph_cv[engine['id']] = (morph_cv['id'], outlet)
        speech_on, outlet = only(incoming(mg, morph_flag['id']), name+' Speech Words gate')
        assert speech_on.get('text') == 'expr ($i1 == 7) && ($i2 != 0) && ($i3 > 0)' and outlet == 0
        speech_unpack, outlet = only(incoming(mg, speech_on['id']), name+' Speech state unpack')
        assert speech_unpack.get('text') == 'unpack i i i' and outlet == 0
        for index in range(3):
            assert [(box['id'], output) for box, output in incoming(mg, speech_on['id'], index)] == [(speech_unpack['id'], index)]
        speech_state, outlet = only(incoming(mg, speech_unpack['id']), name+' Speech state pack')
        assert speech_state.get('text') == 'pak 0 0 0' and outlet == 0
        for index, key in enumerate((name+'_model', name+'_speech_words', 'mode')):
            owner=mn['sequencer_effective_mode'] if key=='mode' else mn[key]
            assert [(box['id'], output) for box, output in incoming(mg, speech_state['id'], index)] == [(owner['id'], 0)]
        h_clock, morph_clock = mn['speech_h_clock_'+name], mn['speech_morph_clock_'+name]
        assert h_clock.get('text') == morph_clock.get('text') == 'qmetro 2'
        selected, outlet = only(incoming(mg, h_clock['id']), name+' selected Speech clock')
        assert outlet == 0
        packed_expression(mg, selected, 'expr ($i1 == 7) && ($i2 == 1)',
                          [(mn[name+'_model']['id'], 0), (mn['engine']['id'], 0)], name+' selected Speech')
        morph_on, outlet = only(incoming(mg, morph_clock['id']), name+' triggered Words clock')
        assert outlet == 0
        packed_expression(mg, morph_on, 'expr $i1 && $i2',
                          [(speech_on['id'], 0), (selected['id'], 0)], name+' selected triggered Speech')
        for target, clock, enabled, key in ((0, h_clock, selected, 'harmonics'), (2, morph_clock, morph_on, 'morph')):
            bridge_sample = mn['speech_snapshot_'+name+'_'+str(target)]
            assert bridge_sample.get('text') == 'snapshot~', 'Speech snapshots must not run their own timer'
            assert mg.direct(clock['id'], bridge_sample['id'])
            bridge_gate, outlet = only([(box, output) for box, output in incoming(mg, bridge_sample['id'])
                                       if box.get('text') == 'gate 1'], name+' '+key+' change bang gate')
            assert outlet == 0
            assert [(box['id'], output) for box, output in incoming(mg, bridge_gate['id'])] == [(enabled['id'], 0)]
            changed, outlet = only(incoming(mg, bridge_gate['id'], 1), name+' '+key+' immediate change bang')
            assert changed.get('text') == 't b' and outlet == 0
            expected_changes = {mn[field]['id'] for field in (name+'_'+key, name+'_model', 'engine', 'mode', name+'_speech_words')}
            assert {(box['id'], output) for box, output in incoming(mg, changed['id'])} == {(field, 0) for field in expected_changes}
            bridge_value = mg.signal_input(bridge_sample['id'])
            assert mg.boxes[bridge_value[0]].get('text') == 'clip~ 0. 1.'
            assert {(box['id'], output) for box, output in incoming(mg, bridge_sample['id'])} == {
                bridge_value, (clock['id'], 0), (bridge_gate['id'], 0)}
            bridge_motion, bridge_base = sum_inputs(mg, mg.signal_input(bridge_value[0]))
            expected_cv = plaits_morph_cv[engine['id']] if key == 'morph' else mg.signal_input(engine['id'], 3)
            assert bridge_motion == expected_cv, 'Speech bridge must retain the actual '+key+' CV sum'
            base_control, outlet = smooth_source(mg, bridge_base, 0)
            assert base_control['id'] == mn[name+'_'+key]['id'] and outlet == 0
            bridge_command = only(mg.following(bridge_sample['id'], 'prepend plaits_'+key+' '+name), name+' '+key+' bridge command')
            assert mg.direct(bridge_command['id'], main_controller_box['id'])
        restore_pot = only(mg.following(speech_on['id'], 'sel 0'), name+' legacy Morph pot restoration')
        assert mg.direct(restore_pot['id'], mn[name+'_morph']['id'])
        assert [(box.get('text'), outlet) for box, outlet in incoming(mg, engine['id'], 7)] == [('loadmess 0', 0)]
        assert mg.direct(legacy_trigger['id'], engine['id'], inlet=6)
        assert not any(box.get('text', '').startswith('prepend note') for box, _ in incoming(mg, engine['id']))
    selected_note = mg.signal_input(a['id'], 1)
    original_selected_note, pitch_motion = sum_inputs(mg, selected_note)
    assert mg.boxes[pitch_motion[0]].get('text') == 'clip~ -48. 48.'
    global_delta(mg, mg.signal_input(pitch_motion[0]), motion_targets['pitch'], mn, motion_spec['route_count'])
    manual_note = only(mg.chain(mn['note']['id'], ['pack 0. 5', 'line~ 48.0']), 'manual semitone ramp')
    manual_cv_note=product_inputs(mg,sum_inputs(mg,original_selected_note)[0])[0]
    mg.assert_xfade(original_selected_note,manual_cv_note,mn['sequencer_note_signal']['id'],mn['sequencer_active_signal']['id'])
    mg.assert_xfade(manual_cv_note, manual_note, cv[0], active)
    b_note, b_offsets = sum_inputs(mg, mg.signal_input(b['id'], 1))
    assert b_note == selected_note
    semitones, cents = sum_inputs(mg, b_offsets)
    source, outlet = smooth_source(mg, global_base(mg, semitones, motion_targets['interval'], mn, motion_spec['route_count']), 5)
    assert source['id'] == mn['interval']['id'] and outlet == 0
    assert mg.boxes[cents[0]].get('text') == '*~ 0.01'
    source, outlet = smooth_source(mg, global_base(mg, mg.signal_input(cents[0]), motion_targets['detune'], mn, motion_spec['route_count']), 5)
    assert source['id'] == mn['detune']['id'] and outlet == 0

    # Both independent gesture selectors must reach all six H/T/M inputs, and
    # each input must still receive its original per-instance LFO contribution.
    map_rows = []
    for name, engine in (('a', a), ('b', b)):
        for target, inlet in enumerate((3, 4, 5)):
            input_signal = plaits_morph_cv[engine['id']] if inlet == 5 else mg.signal_input(engine['id'], inlet)
            original_combined, shared_motion = sum_inputs(mg, input_signal)
            global_delta(mg, shared_motion, motion_targets[name+'_'+('harmonics', 'timbre', 'morph')[target]], mn, motion_spec['route_count'])
            left_sum, contribution2 = sum_inputs(mg, original_combined)
            lfo, contribution1 = sum_inputs(mg, left_sum)
            motion, lfo_weight = product_inputs(mg, lfo)
            lfo_choice, outlet = smooth_source(mg, lfo_weight)
            assert lfo_choice.get('text') == '== ' + str(target) and outlet == 0
            assert mg.direct(mn[name + '_target']['id'], lfo_choice['id'])
            oscillator, depth = product_inputs(mg, motion)
            assert mg.boxes[oscillator[0]].get('text') == 'cycle~'
            rate_source, _ = smooth_source(mg, mg.signal_input(oscillator[0]))
            depth_source, _ = smooth_source(mg, depth)
            assert rate_source['id'] == mn[name + '_rate']['id']
            assert depth_source['id'] == mn[name + '_depth']['id']
            expected_single, expected_both = 8 + (0 if name == 'a' else 3) + target, 14 + target
            for gesture, contribution in enumerate((contribution1, contribution2)):
                raw, weight = product_inputs(mg, contribution)
                assert raw == cv[4 + gesture]
                matcher, outlet = smooth_source(mg, weight, 10)
                expression = re.fullmatch(r'expr \(\$i1 == (\d+)\) \|\| \(\$i1 == (\d+)\)', matcher.get('text', ''))
                assert expression and outlet == 0
                choices = set(map(int, expression.groups()))
                assert choices == {expected_single, expected_both}
                assert mg.direct(route_targets['id'], matcher['id'], outlet=gesture)
                assert len(incoming(mg, matcher['id'])) == 1
                for selected in range(17):
                    assert (selected in choices) == (selected in {expected_single, expected_both})
            map_rows.append({'engine': name.upper(), 'parameter': ('Harmonics', 'Timbre', 'Morph')[target],
                             'single_target': expected_single, 'both_target': expected_both,
                             'gesture_inputs': [1, 2], 'lfo_retained': True})

    # Follow both dac~ inputs backward through clipping and master gain. Exactly
    # one common expression factor occurs after the selected engine mix.
    engine_weight = only(mg.chain(mn['engine']['id'], ['== 1','pack 0. 25', 'line~ 0.0']), 'legacy engine blend')
    expanded_weight = only(mg.chain(mn['engine']['id'], ['== 2','pak 0 0','maximum 0','pack 0. 25', 'line~ 0.0']), 'expanded engine blend')
    selection=only(mg.chain(mn['engine']['id'], ['== 2','pak 0 0']), 'expanded audition selection')
    assert mg.direct(mn['frame_audition_runtime']['id'],selection,inlet=1)
    audition_weight=only(mg.chain(mn['frame_audition_runtime']['id'], ['pack 0. 8','line~ 0.0']), 'isolated frame audition blend')
    expanded_outputs=mg.bridge_outputs(mn['expanded_engine']['id'],6)
    expression_ref = None
    engine_output_refs = []
    accepted_playback = mn['accepted_playback']
    assert accepted_playback.get('text') == 'r #0-transport-output', 'Playback must use the authoritative accepted-state bus'
    for side in range(2):
        clipped = mg.signal_input(mn['audio_out']['id'], side)
        assert mg.boxes[clipped[0]].get('text') == 'clip~ -0.98 0.98'
        audible, master_gain = product_inputs(mg, mg.signal_input(clipped[0]))
        gain_and_play, duck = product_inputs(mg, master_gain)
        master_level, play_ramp = product_inputs(mg, gain_and_play)
        play_source, play_outlet = smooth_source(mg, play_ramp, 35)
        assert play_source['id'] == accepted_playback['id'] and play_outlet == 0
        engine_mix, listening_expression = product_inputs(mg, audible)
        expression_term,_=sum_inputs(mg,listening_expression)
        expression=mg.signal_input(expression_term[0])
        mg.assert_xfade(listening_expression,expression,unity['id'],audition_weight)
        if expression_ref is None:
            expression_ref = expression
        assert expression == expression_ref
        mg.assert_xfade(expression, unity['id'], cv[1], active)
        expanded_first, expanded_second = sum_inputs(mg, engine_mix)
        old_mix=mg.signal_input(expanded_first[0])
        expanded_audio=mg.signal_input(expanded_second[0])
        mg.assert_xfade(engine_mix,old_mix,expanded_audio,expanded_weight)
        expanded_raw,expanded_amp=product_inputs(mg,expanded_audio)
        assert expanded_raw == expanded_outputs[side]
        mg.assert_xfade(expanded_amp,core_outputs[4],unity['id'],audition_weight)
        assert expanded_amp != expression_ref, 'Frame audition bypasses only the envelope; expression and output safety stay downstream'
        first, second = sum_inputs(mg, old_mix)
        legacy = mg.signal_input(second[0])
        mg.assert_xfade(old_mix, core_outputs[side], legacy, engine_weight)
        dry_wet, amp = product_inputs(mg, legacy)
        assert amp == core_outputs[4], 'Legacy engine must receive shared amplitude envelope once'
        assert dry_wet != expression and master_gain != expression
        engine_output_refs.append(audible)
    amp_diagnostics = [box for box in mg.boxes.values() if box.get('text') == '*~' and
                       mg.signal_inputs(box['id'], 0) == [core_outputs[4]] and
                       mg.signal_inputs(box['id'], 1) == [expression_ref]]
    assert len(amp_diagnostics) == 1

    # All editable hardware controls live outside the sound schema and scene
    # representation. Hardware save/load has its own versioned file format.
    assert not set(contract['settings']) & set(sound['schema'])
    vocal_parameters = sound['vocal_parameters']
    assert len(vocal_parameters) == 10 and len(set(vocal_parameters)) == 10
    assert set(vocal_parameters) <= set(sound['schema'])
    assert not set(vocal_parameters) & (set(sound['expanded_parameters']) | set(motion_spec['schema']))
    speech_parameters=sound['speech_parameters']
    phrase_parameters=sound['phrase_parameters']
    assert len(speech_parameters)==2 and len(phrase_parameters)==20
    assert len(set(speech_parameters+phrase_parameters))==22
    assert not set(speech_parameters+phrase_parameters) & set(contract['settings'])
    assert len(sound['sequencer_parameters'])==106 and len(sound['v8_parameters'])==326
    assert len(sound['schema']) == 71 + len(sound['expanded_parameters']) + len(motion_spec['schema']) + len(vocal_parameters) + len(speech_parameters) + len(phrase_parameters) + len(sound['sequencer_parameters'])
    assert set(motion_spec['schema']) <= set(sound['schema'])
    assert contract['format'] == 'dual-oscillator-flux/1'
    assert not {'cv_target1', 'cv_target2'} & set(sound['core_parameters'])
    embedded_schema = re.search(r'var schema = (\{.*?\});', main_controller)
    assert embedded_schema and json.loads(embedded_schema.group(1)) == sound['schema']
    assert 'sourceMode' not in re.search(r'function settingsDocument\(\).*?\n\}', controller, re.S).group(0)
    for name in ('raw_pitch', 'raw_vel', 'raw_g1', 'raw_g2', 'live_vel', 'live_gate', 'live_g1', 'live_g2', 'live_active'):
        assert wn[name].get('ignoreclick') == 1 and wn[name].get('cantchange') == 1
    assert wn['live_note']['maxclass'] == 'comment' or wn['live_note'].get('ignoreclick') == 1
    geometry = check_window_geometry(window, 'FLUX window')

    return {
        'status': 'passed',
        'scope': 'Static graph topology, message connections, interface order, parameter routing, and presentation bounds. No Max/MSP or Gen runtime was executed.',
        'native_max_loaded': False, 'gen_compiler_executed': False, 'audio_device_tested': False,
        'patches': details,
        'abstraction_outlet_order': contract['bridge_outputs'],
        'adc_logical_channel_argument_order': [1, 2, 3, 4],
        'adc_channel_message_order': ['ch_pitch', 'ch_vel', 'ch_g1', 'ch_g2'],
        'controller_outlet_routes_checked': contract['controller_outlets'],
        'scoped_main_abstraction_buses_checked': True,
        'ordered_meter_pack_arguments': contract['meter_arguments'],
        'cold_pack_inlets_filled_before_hot_inlet': True,
        'plaits_baseline_note_zero_and_semitone_signal_checked': True,
        'plaits_b_interval_and_cents_signal_addition_checked': True,
        'shared_motion_preserves_original_manual_flux_pitch_and_all_six_gesture_lfo_branches': True,
        'shared_route_destination_branches_checked_for_each_added_plaits_offset': motion_spec['route_count'],
        'plaits_level_input_disabled_and_timbre_unity_checked': True,
        'plaits_legacy_morph_patched_and_opt_in_speech_words_bridge_checked': True,
        'speech_snapshot_clocks_disabled_outside_selected_speech_and_morph_words': True,
        'additive_vocal_parameters_excluded_from_hardware_settings': len(vocal_parameters),
        'plaits_two_gesture_target_maps': map_rows,
        'core_and_legacy_share_selected_trigger': True,
        'core_velocity_unity_under_flux_checked': True,
        'one_common_expression_gain_per_output_checked': True,
        'frame_audition_bypasses_envelope_and_hardware_expression_only_while_active':True,
        'hardware_settings_excluded_from_sound_parameters': True,
        'manual_note_hold_hit_context_hooks_present': True,
        'source_transition_review': {
            'parent_play_fade_ms': 35,
            'physical_switch_delay_ms': 50,
            'enable_settle_after_actual_flush_ms': 10,
            'mute_before_physical_switch': True,
            'queued_parameter_channel_target_order_preserved': True,
            'capture_frames_reset_on_physical_adc_remap': True,
            'pending_adc_remap_capture_rejected': True,
            'scope': 'Reviewed JS source and serialized host routes; scheduler mocks are covered by the separate controller verification, and native DSP timing remains untested.',
        },
        'hardware_window_geometry': geometry,
        'input_sha256': {path.name: hashlib.sha256(path.read_bytes()).hexdigest()
                         for path in paths + [root/'flux_settings.js', root/'oscillator_presets.js', root/'source/global_motion_spec.json']},
        'requires_native_verification': [
            'Gen compilation and external initialization',
            'Max Audio I/O mapping to the physical ES-8 analogue jacks',
            'ADC calibration, pitch tracking, gate thresholds, and live VEL response',
            'Plaits external control-block and trigger behavior',
            'Source-change transients and playback mute behavior',
            'Native presentation rendering and file dialogs',
        ],
    }


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--root', type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument('--output', type=Path)
    args = parser.parse_args()
    report = audit(args.root)
    rendered = json.dumps(report, indent=2) + '\n'
    if args.output:
        args.output.write_text(rendered)
    print(rendered)
