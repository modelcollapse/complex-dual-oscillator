#!/usr/bin/env python3
"""Build an isolated, speaker-muted native Max voice test fixture; never launch Max."""
from pathlib import Path
import argparse
import hashlib
import json
import math
import re
import shutil
import struct
import wave

ROOT = Path(__file__).resolve().parents[1]
parser = argparse.ArgumentParser()
parser.add_argument('--directory', required=True, type=Path)
parser.add_argument('--revision', required=True)
parser.add_argument('--mode', choices=['full', 'keys'], default='full')
args = parser.parse_args()
assert re.fullmatch(r'r[1-9][0-9]*', args.revision)
DEST = args.directory.resolve()
assert not DEST.exists(), 'Use a fresh directory and revision; never overwrite a running fixture.'
DEST.mkdir(parents=True)
PREFIX = 'Voice_Check_090_' + args.revision + '_'
NAMESPACE = 'voicecheck090' + args.revision
RECOVERY = DEST / 'isolated-workspaces'
RECOVERY.mkdir()
files = [p for p in ROOT.iterdir() if p.is_file() and p.suffix in {'.js', '.cjs', '.maxpat', '.gendsp', '.genexpr'}]
aliases = {p.name: PREFIX + p.name for p in files}
aliases.update({'Complex_Dual_Oscillator.maxpat': PREFIX + 'Review.maxpat',
                'Expanded_Oscillators_v061.maxpat': PREFIX + 'Editor.maxpat',
                'Expanded_Performance.maxpat': PREFIX + 'Performance.maxpat',
                'Global_Motion.maxpat': PREFIX + 'Motion.maxpat',
                'complex_voice.maxpat': PREFIX + 'voice.maxpat'})


def replace(value):
    if isinstance(value, str):
        for old, new in sorted(aliases.items(), key=lambda pair: -len(pair[0])):
            value = value.replace(old, new)
        return value
    if isinstance(value, list):
        return [replace(v) for v in value]
    if isinstance(value, dict):
        return {k: replace(v) for k, v in value.items()}
    return value


documents = {}
for source in files:
    if source.suffix in {'.maxpat', '.gendsp'}:
        document = replace(json.loads(source.read_text()))
        document['patcher']['dependency_cache'] = []
        for entry in document['patcher'].get('boxes', []):
            box = entry['box']
            text = box.get('text', '')
            for name, alias in aliases.items():
                if name.endswith('.maxpat'):
                    text = re.sub(r'(?<![A-Za-z0-9_])' + re.escape(Path(name).stem) + r'(?=\s|$)', Path(alias).stem, text)
                elif name.endswith('.gendsp'):
                    text = text.replace('gen~ ' + Path(name).stem, 'gen~ ' + Path(alias).stem)
            if 'text' in box:
                box['text'] = text
        documents[source.name] = document
    else:
        text = replace(source.read_text()).replace('autowatch = 1', 'autowatch = 0').replace('autowatch=1', 'autowatch=0')
        (DEST / aliases[source.name]).write_text(text)
for name in ('vb.mi.plts~.mxo', 'vb.mi.wrps~.mxo'):
    shutil.copytree(ROOT / name, DEST / name)
shutil.copy2(ROOT / 'instrument_spec.json', DEST / 'instrument_spec.json')
main = documents['Complex_Dual_Oscillator.maxpat']['patcher']
boxes, lines = main['boxes'], main['lines']


def add(ident, text, **attrs):
    box = dict(id=ident, maxclass='newobj', text=text, numinlets=1, numoutlets=1,
               outlettype=[''], patching_rect=[20, 5000, 400, 22])
    box.update(attrs)
    boxes.append({'box': box})
    return ident


def wire(source, destination, outlet=0, inlet=0):
    lines.append({'patchline': {'source': [source, outlet], 'destination': [destination, inlet]}})


def named(name):
    return next(e['box'] for e in boxes if e['box'].get('varname') == name)


dac = named('audio_out')['id']
by_id = {e['box']['id']: e['box'] for e in boxes}
taps = []
for number, entry in enumerate(list(lines)):
    cord = entry['patchline']
    source = by_id.get(cord['source'][0], {})
    types = source.get('outlettype', [])
    if cord['destination'][0] != dac or cord['source'][1] >= len(types) or types[cord['source'][1]] != 'signal':
        continue
    src, outlet = cord['source']
    channel = cord['destination'][1]
    taps.append((src, outlet, channel))
    muted = add('voicecheck_mute_' + str(number), '*~ 0', numinlets=2, outlettype=['signal'])
    cord['destination'] = [muted, 0]
    wire(muted, dac, inlet=channel)
assert len(taps) == 2
add('voicecheck_buffer', 'buffer~ #0-voicecheck 2000 2', numoutlets=2, outlettype=['float', 'bang'])
add('voicecheck_record', 'record~ #0-voicecheck 2', numinlets=3, outlettype=['signal'], varname='voicecheck_record')
for src, outlet, channel in taps:
    wire(src, 'voicecheck_record', outlet, channel)
add('voicecheck_dsp', 'adstatus switch', varname='voicecheck_dsp', numinlets=2, numoutlets=2, outlettype=['', ''])
add('voicecheck_sr', 'adstatus sr', varname='voicecheck_sr', numinlets=2, numoutlets=2, outlettype=['', ''])
add('voicecheck_suite', 'js ' + PREFIX + 'suite.js #0 ' + str(DEST) + ' ' + args.mode, numoutlets=0, varname='voicecheck_suite')
for ident, command in [('voicecheck_dsp', 'status_dsp'), ('voicecheck_sr', 'status_sr')]:
    prefix = add(ident + '_prefix', 'prepend ' + command)
    wire(ident, prefix, outlet=1)
    wire(prefix, 'voicecheck_suite')
named('workspace_recovery')['text'] = 'js ' + aliases['workspace_recovery.js'] + ' #0 ' + str(RECOVERY)
documents['Complex_Dual_Oscillator.maxpat']['patcher'] = json.loads(json.dumps(main).replace('#0', NAMESPACE))
for original, document in documents.items():
    (DEST / aliases[original]).write_text(json.dumps(document, indent=2) + '\n')
(DEST / (PREFIX + 'suite.js')).write_text((ROOT / 'source/native_vocal_cases.js').read_text() + '\n' + (ROOT / 'source/native_voice_suite.js').read_text())
with wave.open(str(DEST / 'excitation.wav'), 'wb') as f:
    f.setnchannels(1)
    f.setsampwidth(2)
    f.setframerate(48000)
    # Stable rich, pitched excitation; no external hardware or private audio.
    data = []
    for i in range(96000):
        value = sum(math.sin(2 * math.pi * 110 * h * i / 48000) / h for h in range(1, 17)) * .2
        data.append(struct.pack('<h', round(max(-.95, min(.95, value)) * 32767)))
    f.writeframes(b''.join(data))
manifest = {'version': '0.9.0', 'mode': args.mode, 'fixture': str(DEST / aliases['Complex_Dual_Oscillator.maxpat']),
            'namespace': NAMESPACE, 'recovery_root': str(RECOVERY), 'speaker_routes_muted': len(taps),
            'source_sha256': {p.name: hashlib.sha256(p.read_bytes()).hexdigest() for p in files},
            'suite_sha256': hashlib.sha256((ROOT / 'source/native_voice_suite.js').read_bytes()).hexdigest(),
            'vocal_suite_sha256': hashlib.sha256((ROOT / 'source/native_vocal_cases.js').read_bytes()).hexdigest()}
(DEST / 'provenance.json').write_text(json.dumps(manifest, indent=2) + '\n')
print(json.dumps({k: manifest[k] for k in ('fixture', 'namespace', 'recovery_root', 'speaker_routes_muted')}))
