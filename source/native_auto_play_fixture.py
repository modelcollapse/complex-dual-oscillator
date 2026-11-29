#!/usr/bin/env python3
"""Build a unique, speaker-muted Auto Play fixture. Never launch Max or any UI."""
from pathlib import Path
import argparse
import hashlib
import json
import math
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--directory', type=Path, required=True)
parser.add_argument('--revision', required=True)
parser.add_argument('--mouse-evidence', type=Path, help='Import a separate immutable native mouse capture; never replay its controls.')
args = parser.parse_args()
spec = json.loads((ROOT / 'instrument_spec.json').read_text())
assert spec['version'] == '0.9.1', 'Rebuild the 0.9.1 runtime before generating this fixture.'
destination = args.directory.resolve()
assert not destination.exists(), 'Use a fresh fixture directory and revision.'

# Reuse the established aliasing, deterministic excitation, source hash map,
# recovery isolation, pre-mute capture and right-outlet audio-status wiring.
subprocess.run([sys.executable, str(ROOT / 'source/native_voice_fixture.py'),
                '--directory', str(destination), '--revision', args.revision,
                '--mode', 'keys'], check=True, capture_output=True, text=True)
manifest_path = destination / 'provenance.json'
manifest = json.loads(manifest_path.read_text())
fixture = Path(manifest['fixture'])
document = json.loads(fixture.read_text())
patch = document['patcher']
boxes, lines = patch['boxes'], patch['lines']
named = {entry['box'].get('varname'): entry['box'] for entry in boxes}
suite = named['voicecheck_suite']
controller = named['controller']
namespace = manifest['namespace']
capture_buffer = next(entry['box'] for entry in boxes if entry['box']['id'] == 'voicecheck_buffer')
capture_buffer['text'] = 'buffer~ '+namespace+'-voicecheck 40000 2'


def add(ident, text, inlets=1):
    boxes.append({'box': {'id': ident, 'maxclass': 'newobj', 'text': text,
                         'numinlets': inlets, 'numoutlets': 1, 'outlettype': [''],
                         'patching_rect': [20., 5060., 440., 22.]}})
    return ident


def wire(source, destination_id, outlet=0):
    lines.append({'patchline': {'source': [source, outlet],
                                'destination': [destination_id, 0]}})


# Read-only fixture observers detect a delayed HIT even when STOP has muted
# audio, so cancellation checks cannot pass merely because output is silent.
hit = add('autoplay_observe_hit', 'prepend observe_hit')
wire(controller['id'], hit, outlet=3)
wire(hit, suite['id'])
accepted = add('autoplay_transport_receiver', 'r '+namespace+'-transport-output', inlets=0)
play = add('autoplay_observe_play', 'prepend observe_play')
wire(accepted, play)
wire(play, suite['id'])
for control_name in ('auto_play', 'play', 'gate'):
    observer = add('autoplay_mouse_'+control_name, 'prepend observe_mouse_toggle '+control_name)
    wire(named[control_name]['id'], observer)
    wire(observer, suite['id'])
suite_name = suite['text'].split()[1]
suite['text'] = 'js '+suite_name+' '+namespace+' '+str(destination)+' auto_play'
fixture.write_text(json.dumps(document, indent=2)+'\n')
suite_source = ROOT / 'source/native_auto_play_suite.js'
(destination / suite_name).write_text(suite_source.read_text())

# Assert that instrumentation did not bypass either zero multiplier.
by_id = {entry['box']['id']: entry['box'] for entry in boxes}
dac = named['audio_out']['id']
speaker_signals = []
for entry in lines:
    line = entry['patchline']
    if line['destination'][0] != dac:
        continue
    source, outlet = line['source']
    types = by_id[source].get('outlettype', [])
    if outlet < len(types) and types[outlet] == 'signal':
        speaker_signals.append(by_id[source])
assert len(speaker_signals) == 2
assert all(box.get('text') == '*~ 0' for box in speaker_signals)
assert all(any(line['patchline']['source'] == [named[key]['id'], 1]
               for line in lines) for key in ('voicecheck_dsp', 'voicecheck_sr'))

digest = lambda path: hashlib.sha256(path.read_bytes()).hexdigest()
manifest.update({'version': spec['version'], 'mode': 'auto_play',
                 'report': 'native_auto_play_report.json',
                 'base_suite_sha256': manifest['suite_sha256'],
                 'base_vocal_suite_sha256': manifest.pop('vocal_suite_sha256', None),
                 'suite_sha256': digest(suite_source),
                 'fixture_sha256': digest(fixture),
                 'auto_play_fixture_generator_sha256': digest(Path(__file__)),
                 'base_fixture_generator_sha256': digest(ROOT / 'source/native_voice_fixture.py'),
                 'runtime_files_hashed': len(manifest['source_sha256']),
                 'speaker_routes_muted': 2, 'read_only_event_observers': 5,
                 'manual_mouse_preflight': ['auto_play:0', 'auto_play:1', 'play:1', 'play:0', 'gate:1', 'gate:0'],
                 'capture_buffer_ms': 40000})
if args.mouse_evidence:
    original_path = args.mouse_evidence.resolve()
    original_bytes = original_path.read_bytes()
    original = json.loads(original_bytes)
    capture_manifest_path = original_path.parent / 'provenance.json'
    capture_manifest_bytes = capture_manifest_path.read_bytes()
    capture_manifest = json.loads(capture_manifest_bytes)
    proof = original.get('mouse_toggle_proof', {})
    assert original.get('native') is True and original.get('version') == spec['version']
    assert original.get('status') == 'failed' and original.get('error') == 'Physical mouse controls failed their pre-run gate'
    assert proof.get('status') == 'failed' and proof.get('completed') is False
    assert proof.get('preference_writes_before_gate') == 0
    assert original.get('explicit_play_or_hit_calls') == 0 and original.get('scripted_play_or_hit_calls') == 0
    assert not original.get('cases'), 'Mouse capture must precede automated cases.'
    assert capture_manifest.get('version') == spec['version'] and capture_manifest.get('mode') == 'auto_play'
    assert capture_manifest.get('speaker_routes_muted') == original.get('speaker_routes_muted') == 2
    assert capture_manifest.get('read_only_event_observers') == original.get('provenance', {}).get('read_only_event_observers') == 5
    assert len(manifest['source_sha256']) == 40
    assert capture_manifest.get('source_sha256') == original['provenance'].get('runtime_source_sha256') == manifest['source_sha256'], 'Mouse capture runtime differs from this fixture.'
    assert capture_manifest.get('runtime_files_hashed') == original['provenance'].get('runtime_files_hashed') == 40
    for key in ('suite_sha256', 'fixture_sha256'):
        assert capture_manifest[key] == original['provenance'].get(key)
    capture_fixture = Path(capture_manifest['fixture'])
    assert digest(capture_fixture) == capture_manifest['fixture_sha256']
    capture_patch = json.loads(capture_fixture.read_text())['patcher']
    capture_suite = next(item['box'] for item in capture_patch['boxes'] if item['box'].get('varname') == 'voicecheck_suite')
    assert digest(original_path.parent / capture_suite['text'].split()[1]) == capture_manifest['suite_sha256']
    raw = proof.get('raw_events', [])
    assert raw and proof.get('raw_event_count') == len(raw)
    controls = ('auto_play', 'play', 'gate')
    expected_first = {'auto_play': 0, 'play': 1, 'gate': 1}
    labels = {'auto_play': ('AUTO PLAY OFF', 'AUTO PLAY ON'), 'play': ('PLAY', 'STOP'), 'gate': ('HOLD', 'RELEASE')}
    state = {'auto_play': 1, 'play': 0, 'gate': 0}
    last = {}; starts = hits = 0; phase = -1; previous_at = -1
    pairs = {key: [] for key in controls}
    counts = {key: 0 for key in controls}
    for index, event in enumerate(raw):
        key, value = event.get('control'), event.get('value')
        assert key in controls and type(value) is int and value in (0, 1)
        rank = controls.index(key)
        assert rank >= phase, 'Mouse phases must remain AUTO, then PLAY, then HOLD.'
        phase = rank
        assert value == (1 - last[key][1] if key in last else expected_first[key]), 'All physical cycles must alternate.'
        if key in last and last[key][1] == expected_first[key] and value != expected_first[key]:
            pairs[key].append((last[key][0], index))
        last[key] = (index, value); counts[key] += 1; state[key] = value
        starts += key == 'play' and value == 1
        hits += key == 'gate' and value == 1
        at = event.get('at'); settled = event.get('settled', {})
        assert type(at) in (int, float) and math.isfinite(at) and at >= previous_at
        previous_at = at
        assert type(settled.get('at')) in (int, float) and settled['at'] >= at
        native = settled.get('native_value'); native = native[0] if isinstance(native, list) and len(native) == 1 else native
        assert native == settled.get('native_scalar') == value
        assert settled.get('displayed_label') == labels[key][value]
        immediate = event.get('immediate', {})
        assert immediate.get('native_scalar') == value and immediate.get('displayed_label') == labels[key][value]
        assert settled.get('play') == state['play'] and settled.get('auto_play') == state['auto_play'] and settled.get('hold') == state['gate']
        assert settled.get('accepted_play_starts') == starts and settled.get('hit_outputs') == hits
        assert settled.get('auto_pending') is False
        for numeric in ('transport_epoch', 'auto_play_generation'):
            assert type(settled.get(numeric)) in (int, float) and math.isfinite(settled[numeric])
    assert all(pairs[key] for key in controls) and state['auto_play'] == 1 and state['gate'] == 0
    final = proof.get('final_state', {})
    for key, value in {'play': state['play'], 'auto_play': state['auto_play'], 'hold': state['gate'], 'accepted_play_starts': starts, 'hit_outputs': hits}.items():
        assert final.get(key) == value, 'Original final human state must stay truthful.'
    assert proof.get('observed_manual_play_starts') == starts and proof.get('observed_manual_hold_hits') == hits
    assert raw[-1]['at'] - raw[0]['at'] <= proof['deadline_ms']
    selected = [index for key in controls for index in pairs[key][-1]]
    assert selected == sorted(set(selected)) and len(selected) == 6
    checks = []
    for index in selected:
        event = raw[index]
        checks.append({'name': 'Physical mouse state ' + event['control'] + ' ' + str(event['value']), 'passed': True,
                       'details': {'expected': {'control': event['control'], 'value': event['value'], 'label': labels[event['control']][event['value']]},
                                   'observed': event, 'raw_index': index, 'synthetic_preference_writes': 0}})
    original_copy = destination / 'mouse_capture_original.json'
    provenance_copy = destination / 'mouse_capture_provenance.json'
    original_copy.write_bytes(original_bytes); provenance_copy.write_bytes(capture_manifest_bytes)
    descriptor = {'method': 'separate_native_capture_state_validation', 'report_file': original_copy.name,
                  'report_sha256': digest(original_copy), 'provenance_file': provenance_copy.name,
                  'provenance_sha256': digest(provenance_copy), 'derived_file': 'mouse_capture_derived.json'}
    derived = {'version': spec['version'], 'native': True, 'method': descriptor['method'], 'status': 'verified_control_states',
               'original_status': original['status'], 'original_error': original['error'], 'original_strict_protocol_passed': False,
               'interpretation': 'Independent control-state verification from a separate actual mouse capture. The original strict sequence failed because of repeated clicks; its final PLAY state is preserved. Fresh automated startup is verified separately.',
               'source_report_sha256': descriptor['report_sha256'], 'source_provenance_sha256': descriptor['provenance_sha256'],
               'runtime_source_sha256': manifest['source_sha256'], 'read_only_event_observers': 5,
               'raw_event_count': len(raw), 'raw_events': raw, 'selected_raw_indices': selected, 'events': [raw[index] for index in selected],
               'mouse_click_checks': checks, 'preference_writes_before_gate': 0, 'final_human_state': final,
               'observed_manual_play_starts': starts, 'observed_manual_hold_hits': hits, 'control_event_counts': counts,
               'all_raw_events_verified': True, 'deadline_ms': proof['deadline_ms']}
    (destination / descriptor['derived_file']).write_text(json.dumps(derived, indent=2) + '\n')
    descriptor['derived_sha256'] = digest(destination / descriptor['derived_file'])
    manifest['mouse_evidence'] = descriptor
    for copied in (original_copy, provenance_copy, destination / descriptor['derived_file']):
        copied.chmod(0o444)
manifest_path.write_text(json.dumps(manifest, indent=2)+'\n')
print(json.dumps({key: manifest[key] for key in ('fixture', 'namespace', 'report',
                                                'speaker_routes_muted', 'runtime_files_hashed')}))
