#!/usr/bin/env python3
"""Build a unique, speaker-muted Auto Play fixture. Never launch Max or any UI."""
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
manifest_path.write_text(json.dumps(manifest, indent=2)+'\n')
print(json.dumps({key: manifest[key] for key in ('fixture', 'namespace', 'report',
                                                'speaker_routes_muted', 'runtime_files_hashed')}))
