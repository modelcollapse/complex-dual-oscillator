#!/usr/bin/env python3
"""Build an isolated speaker-muted canonical-launcher sequencer fixture.

This creates files only. Max must be opened by the caller. Pilot evidence never
qualifies a release, and full fixtures require the complete current offline gate.
"""
from pathlib import Path
import argparse
import hashlib
import json
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--directory', required=True, type=Path)
parser.add_argument('--revision', required=True)
parser.add_argument('--mode', choices=['pilot', 'full'], default='pilot')
args = parser.parse_args()
spec = json.loads((ROOT / 'instrument_spec.json').read_text())
assert spec['version'] == '0.12.0' and spec['format'] == 'dual-oscillator/9'
assert len(spec['schema']) == 432 and len(spec['sequencer_parameters']) == 106
sys.path.insert(0, str(ROOT / 'source'))
from verify_all import source_hashes
current_sources = source_hashes()
gate = json.loads((ROOT / 'verification_release.json').read_text())
gate_current = (gate.get('version') == '0.12.0' and gate.get('status') == 'passed'
                and gate.get('source_sha256') == current_sources
                and all(s.get('status') == 'passed' and s.get('exit_code') == 0 for s in gate.get('suites', [])))
if args.mode == 'full':
    assert gate_current and gate.get('suites_passed') == len(gate['suites']) >= 47, 'Run the complete current offline gate first.'
destination = args.directory.resolve()
assert not destination.exists(), 'Use a fresh directory/revision; never replace a running fixture.'
subprocess.run([sys.executable, str(ROOT / 'source/native_voice_fixture.py'),
                '--directory', str(destination), '--revision', args.revision, '--mode', 'keys'],
               check=True, capture_output=True, text=True)

def alias(value):
    return value.replace('Voice_Check_090_', 'Seq_Check_012_').replace('voicecheck090', 'seqcheck012')

for copied in list(destination.iterdir()):
    if copied.is_file() and copied.suffix in {'.js', '.cjs', '.maxpat', '.gendsp', '.genexpr'}:
        target = copied.with_name(alias(copied.name))
        target.write_text(alias(copied.read_text()))
        if target != copied:
            copied.unlink()
manifest_path = destination / 'provenance.json'
manifest = json.loads(manifest_path.read_text())
manifest['fixture'] = alias(manifest['fixture'])
manifest['namespace'] = alias(manifest['namespace'])
fixture = Path(manifest['fixture'])
document = json.loads(fixture.read_text())
patch = document['patcher']
boxes, lines = patch['boxes'], patch['lines']
named = {entry['box'].get('varname'): entry['box'] for entry in boxes}
for required in ['controller', 'coupled_engine', 'expanded_engine', 'engine_a', 'engine_b',
                 'sequencer_audio_core', 'sequencer_note_signal',
                 'sequencer_active_signal', 'sequencer_window', 'sequencer_pcontrol']:
    assert required in named, 'Build current sequencer host/UI first: ' + required
assert named['coupled_engine']['numinlets'] == 14, 'Core must receive all old sources plus both sequencer lanes.'
assert named['sequencer_audio_core']['text'].startswith('gen~ ')
assert named['sequencer_audio_core']['numoutlets'] == 12
namespace = manifest['namespace']
suite = named['voicecheck_suite']
suite_name = suite['text'].split()[1]

def add(ident, text, inlets=1, outlets=1, types=None, name=None):
    box = {'id': ident, 'maxclass': 'newobj', 'text': text,
           'numinlets': inlets, 'numoutlets': outlets, 'outlettype': types or [''] * outlets,
           'patching_rect': [20., 5100., 440., 22.]}
    if name:
        box['varname'] = name
    boxes.append({'box': box})
    return ident

def wire(source, target, outlet=0, inlet=0):
    lines.append({'patchline': {'source': [source, outlet], 'destination': [target, inlet]}})

def signal_into(target, inlet):
    by_id = {entry['box']['id']: entry['box'] for entry in boxes}
    found = []
    for entry in lines:
        cord = entry['patchline']
        source, outlet = cord['source']
        kinds = by_id[source].get('outlettype', [])
        if cord['destination'] == [target, inlet] and outlet < len(kinds) and kinds[outlet] == 'signal':
            found.append((source, outlet))
    assert len(found) == 1, ('Expected one actual production signal input', target, inlet, found)
    return found[0]

lanes = {'seq_note': 1, 'seq_active': 2, 'pitch_hz': 3, 'gate': 4, 'trigger': 5,
         'velocity': 6, 'lane1': 7, 'lane2': 8, 'coupled_l': 9, 'coupled_r': 10,
         'expanded_l': 11, 'expanded_r': 12, 'plaits_a': 13, 'plaits_b': 14,
         'output_l': 15, 'output_r': 16, 'step': 17, 'tick_count': 18,
         'phase': 19, 'interval_samples': 20, 'epoch': 21}
channels = len(lanes)
add('seqcheck_buffer', 'buffer~ ' + namespace + '-sequence 4000 ' + str(channels),
    outlets=2, types=['float', 'bang'], name='seqcheck_buffer')
record = add('seqcheck_record', 'record~ ' + namespace + '-sequence ' + str(channels),
             inlets=channels + 2, types=['signal'], name='seqcheck_record')
for key, name in [('seq_note', 'sequencer_note_signal'), ('seq_active', 'sequencer_active_signal')]:
    wire(named[name]['id'], record, inlet=lanes[key] - 1)
for key, inlet in [('pitch_hz', 0), ('gate', 1), ('trigger', 2), ('velocity', 3), ('lane1', 12), ('lane2', 13)]:
    source, outlet = signal_into(named['coupled_engine']['id'], inlet)
    wire(source, record, outlet, lanes[key] - 1)
for key, name, outlet in [('coupled_l', 'coupled_engine', 0), ('coupled_r', 'coupled_engine', 1),
                           ('expanded_l', 'expanded_engine', 0), ('expanded_r', 'expanded_engine', 1),
                           ('plaits_a', 'engine_a', 0), ('plaits_b', 'engine_b', 0)]:
    wire(named[name]['id'], record, outlet, lanes[key] - 1)
for key, outlet in [('step', 7), ('tick_count', 8), ('phase', 9), ('interval_samples', 10), ('epoch', 11)]:
    wire(named['sequencer_audio_core']['id'], record, outlet, lanes[key] - 1)
for key, inlet in [('output_l', 0), ('output_r', 1)]:
    source, outlet = signal_into(named['voicecheck_record']['id'], inlet)
    wire(source, record, outlet, lanes[key] - 1)
suite['text'] = 'js ' + suite_name + ' ' + namespace + ' ' + str(destination) + ' ' + args.mode
fixture.write_text(json.dumps(document, indent=2) + '\n')
suite_source = ROOT / 'source/native_sequencer_suite.js'
suite_helper = ROOT / 'source/native_sequencer_ui_cases.js'
(destination / suite_name).write_text(suite_source.read_text() + '\n' + suite_helper.read_text())
digest = lambda path: hashlib.sha256(Path(path).read_bytes()).hexdigest()
all_boxes = {entry['box']['id']: entry['box'] for entry in boxes}
speaker_sources = []
for entry in lines:
    cord = entry['patchline']
    if cord['destination'][0] != named['audio_out']['id']:
        continue
    source, outlet = cord['source']
    kinds = all_boxes[source].get('outlettype', [])
    if outlet < len(kinds) and kinds[outlet] == 'signal':
        speaker_sources.append(all_boxes[source].get('text'))
assert speaker_sources == ['*~ 0', '*~ 0']
assert all(any(entry['patchline']['source'] == [named[key]['id'], 1] for entry in lines)
           for key in ['voicecheck_dsp', 'voicecheck_sr'])
manifest.update({'version': '0.12.0', 'format': spec['format'], 'mode': args.mode,
                 'report': 'native_sequencer_report.json',
                 'acceptance_complete_plan': args.mode == 'full',
                 'suite_sha256': digest(destination / suite_name), 'suite_source_sha256': digest(suite_source),
                 'suite_helper_sha256': digest(suite_helper),
                 'fixture_sha256': digest(fixture), 'fixture_generator_sha256': digest(Path(__file__)),
                 'base_fixture_generator_sha256': digest(ROOT / 'source/native_voice_fixture.py'),
                 'sequencer_spec_sha256': digest(ROOT / 'source/sequencer_spec.json'),
                 'sequencer_body_sha256': digest(ROOT / 'source/sequencer_body.js'),
                 'sequencer_host_sha256': digest(ROOT / 'source/sequencer_host.py'),
                 'sequencer_core_generator_sha256': digest(ROOT / 'source/build_sequencer_core.py'),
                 'sequencer_core_genexpr_sha256': digest(ROOT / 'sequencer_core.genexpr'),
                 'sequencer_core_gendsp_sha256': digest(ROOT / 'sequencer_core.gendsp'),
                 'runtime_files_hashed': len(manifest['source_sha256']),
                 'source_snapshot_sha256': current_sources,
                 'offline_source_sha256': gate['source_sha256'] if gate_current else None,
                 'full_offline_gate_bound': gate_current,
                 'speaker_routes_muted': 2, 'capture_buffer_ms': 4000,
                 'capture_channels': channels, 'lanes': lanes,
                 'native_clock_graph': {'audio_clock': True, 'object': named['sequencer_audio_core']['text'],
                                        'outputs': 12, 'signal_inputs': 0,
                                        'observed_boundary_lanes': ['step', 'tick_count', 'phase', 'interval_samples', 'epoch'],
                                        'suite_advances_steps_directly': False},
                 'entrypoint_scope': 'Aliased copy of the complete canonical production launcher; normal unaliased startup requires a separate observation.',
                 'scope': 'Actual Gen DSP sample boundaries and production performance/audio signals; no physical mouse, human listening or realtime CPU claim.'})
manifest_path.write_text(json.dumps(manifest, indent=2) + '\n')
print(json.dumps({key: manifest[key] for key in ['fixture', 'namespace', 'mode', 'report', 'runtime_files_hashed', 'capture_channels', 'speaker_routes_muted', 'full_offline_gate_bound']}))
