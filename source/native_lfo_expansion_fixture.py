#!/usr/bin/env python3
"""Build the isolated, speaker-muted LFO acceptance fixture. Never launch Max."""
from pathlib import Path
import argparse
import hashlib
import json
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--directory', type=Path, required=True)
parser.add_argument('--revision', required=True)
args = parser.parse_args()
spec = json.loads((ROOT / 'instrument_spec.json').read_text())
motion = json.loads((ROOT / 'source/global_motion_spec.json').read_text())
assert spec['version'] == '0.11.0' and spec['format'] == 'dual-oscillator/8', 'Build the current runtime first.'
assert motion['lfo_count'] == 4 and motion['route_count'] == 16
destination = args.directory.resolve()
assert not destination.exists(), 'Use a fresh fixture directory and revision.'
subprocess.run([sys.executable, str(ROOT / 'source/native_voice_fixture.py'),
                '--directory', str(destination), '--revision', args.revision, '--mode', 'keys'],
               check=True, capture_output=True, text=True)

def alias(value):
    return value.replace('Voice_Check_090_', 'LFO_Check_011_').replace('voicecheck090', 'lfocheck011')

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
namespace = manifest['namespace']
suite = named['voicecheck_suite']
suite_name = suite['text'].split()[1]

def add(ident, text, inlets=1, outlets=1, types=None, name=None):
    box = {'id': ident, 'maxclass': 'newobj', 'text': text,
           'numinlets': inlets, 'numoutlets': outlets,
           'outlettype': types or [''] * outlets,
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
        types = by_id[source].get('outlettype', [])
        if cord['destination'] == [target, inlet] and outlet < len(types) and types[outlet] == 'signal':
            found.append((source, outlet))
    assert len(found) == 1, ('Expected one actual signal input', target, inlet, found)
    return found[0]

outputs = max(max(source['value_output'], source['phase_output']) for source in motion['sources']) + 1
lanes = {'trigger': outputs + 1, 'gate': outputs + 2, 'pitch_hz': outputs + 3,
         'coupled_audio': outputs + 4, 'expanded_audio': outputs + 5,
         'plaits_audio': outputs + 6, 'plaits_timbre_delta': outputs + 7}
channels = max(lanes.values())
add('lfo_buffer', 'buffer~ ' + namespace + '-lfoaccept 4000 ' + str(channels),
    outlets=2, types=['float', 'bang'], name='lfo_buffer')
record = add('lfo_record', 'record~ ' + namespace + '-lfoaccept ' + str(channels),
             inlets=channels + 2, types=['signal'], name='lfo_record')
generator = named['global_lfo']
assert generator['numoutlets'] == outputs
for output in range(outputs):
    wire(generator['id'], record, output, output)
for key, target, inlet in [('trigger', generator['id'], 0), ('gate', generator['id'], 1),
                           ('pitch_hz', named['coupled_engine']['id'], 0),
                           ('plaits_timbre_delta', named['engine_a']['id'], 4)]:
    source, outlet = signal_into(target, inlet)
    wire(source, record, outlet, lanes[key] - 1)
for key, name in [('coupled_audio', 'coupled_engine'), ('expanded_audio', 'expanded_engine'),
                  ('plaits_audio', 'engine_a')]:
    wire(named[name]['id'], record, 0, lanes[key] - 1)

# Retain the real application pcontrol path and only name it for cleanup.
window_id = named['global_motion_window']['id']
controls = [entry['patchline']['source'][0] for entry in lines
            if entry['patchline']['destination'] == [window_id, 0]]
by_id = {entry['box']['id']: entry['box'] for entry in boxes}
connected = [by_id[ident] for ident in controls if by_id[ident].get('text') == 'pcontrol']
assert len(connected) == 1
connected[0]['varname'] = 'lfo_motion_pcontrol'

suite['text'] = 'js ' + suite_name + ' ' + namespace + ' ' + str(destination) + ' lfo_expansion'
fixture.write_text(json.dumps(document, indent=2) + '\n')
suite_source = ROOT / 'source/native_lfo_expansion_suite.js'
(destination / suite_name).write_text(suite_source.read_text())

# Instrumentation observes the production graph and cannot reach the speakers.
all_boxes = {entry['box']['id']: entry['box'] for entry in boxes}
speaker_sources = []
for entry in lines:
    cord = entry['patchline']
    if cord['destination'][0] != named['audio_out']['id']:
        continue
    source, outlet = cord['source']
    types = all_boxes[source].get('outlettype', [])
    if outlet < len(types) and types[outlet] == 'signal':
        speaker_sources.append(all_boxes[source].get('text'))
assert speaker_sources == ['*~ 0', '*~ 0']
assert all(any(entry['patchline']['source'] == [named[key]['id'], 1] for entry in lines)
           for key in ('voicecheck_dsp', 'voicecheck_sr'))
digest = lambda path: hashlib.sha256(path.read_bytes()).hexdigest()
manifest.update({'version': spec['version'], 'format': spec['format'], 'mode': 'lfo_expansion',
                 'report': 'native_lfo_expansion_report.json',
                 'suite_sha256': digest(destination / suite_name),
                 'suite_source_sha256': digest(suite_source),
                 'fixture_sha256': digest(fixture),
                 'fixture_generator_sha256': digest(Path(__file__)),
                 'base_fixture_generator_sha256': digest(ROOT / 'source/native_voice_fixture.py'),
                 'runtime_files_hashed': len(manifest['source_sha256']),
                 'motion_spec_sha256': digest(ROOT / 'source/global_motion_spec.json'),
                 'offline_source_sha256': json.loads((ROOT / 'verification_release.json').read_text())['source_sha256'],
                 'speaker_routes_muted': 2, 'capture_buffer_ms': 4000,
                 'capture_channels': channels, 'global_output_count': outputs,
                 'lanes': lanes, 'motion': motion,
                 'acceptance_complete_plan': True,
                 'scope': 'Actual production generator, trigger/gate/pitch signals and raw engine outputs. No physical mouse, human listening, hardware or realtime CPU claim.'})
manifest_path.write_text(json.dumps(manifest, indent=2) + '\n')
print(json.dumps({key: manifest[key] for key in
                  ('fixture', 'namespace', 'report', 'runtime_files_hashed', 'speaker_routes_muted', 'capture_channels')}))
