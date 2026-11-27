#!/usr/bin/env python3
"""Render audible Expanded DSP references; this does not execute or record Max.

Requires NumPy, Node.js, C++17 and FFmpeg with libmp3lame. The restricted
translation and float32 factory fixtures come from verify_expanded_dsp.py.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import shutil
import subprocess
import tempfile
import time
import wave
from pathlib import Path

import numpy as np
import verify_expanded_dsp as ref

ROOT = Path(__file__).resolve().parents[1]
SAMPLE_RATE = 48000
DURATION = 8.0
BLOCK = 480  # Ten-ms control updates; the Gen source retains its smoothing.
ATTENUATION_DB = -3.0
FADE_IN = .12
FADE_OUT = .18
SOURCE_FILES = ['expanded_core_v061.genexpr', 'expanded_core_v061.gendsp',
                'oscillator_materials_v061.js', 'source/expanded_schema.json',
                'source/verify_expanded_dsp.py', 'source/render_audio_examples.py']


def automation(points, interpolation='linear'):
    return {'interpolation': interpolation, 'points': points}


def examples():
    return [
        {'file': '01_classic_dual_fm.mp3', 'title': 'Classic: dual FM and folding', 'mode': 0,
         'description': 'Two sine carriers at 110/220 Hz; mutual FM, PM and folding increase and recede.',
         'parameters': {'x_a_level': .9, 'x_b_level': .1, 'x_a_pan': -.2, 'x_b_pan': .2,
                        'x_ratio': 2, 'x_fm_ba': 2.6, 'x_fm_ab': .08,
                        'x_pm_ab': .05, 'x_feedback': .03},
         'automation': {'x_index': automation([[0, 0], [1, 0], [4, .85], [6, .85], [8, .15]]),
                        'x_a_fold': automation([[0, 0], [3, 0], [6, .45], [8, .1]])}},
        {'file': '02_wavetable_scan.mp3', 'title': 'Wavetable: eight factory frames', 'mode': 1,
         'description': 'Smooth forward and backward traversal of the eight original factory frames.',
         'parameters': {'x_a_navigation': 0, 'x_a_interp': 1},
         'automation': {'x_a_position': automation([[0, 0], [4, 1], [8, 0]])}},
        {'file': '03_additive_spectrum.mp3', 'title': 'Additive: harmonic tilt and stretch', 'mode': 2,
         'description': 'The original sixteen nonzero partials change spectral tilt and ratio stretch.',
         'parameters': {'x_a_partials': 16},
         'automation': {'x_a_tilt': automation([[0, -1], [3, .65], [6, .25], [8, -.6]]),
                        'x_a_stretch': automation([[0, 1], [3, 1], [6, 1.04], [8, 1]])}},
        {'file': '04_ensemble_eight_voices.mp3', 'title': 'Ensemble: eight detuned harmonic voices', 'mode': 3,
         'description': 'Eight triangle voices use the factory harmonic ratios, widening in detune and stereo spread.',
         'parameters': {'x_a_voices': 8, 'x_a_ensemble_wave': 1},
         'automation': {'x_a_ensemble_detune': automation([[0, 3], [5, 32], [8, 8]]),
                        'x_a_ensemble_spread': automation([[0, .15], [4, 1], [8, .7]])}},
        {'file': '05_phase_distortion.mp3', 'title': 'Phase distortion: moving breakpoint', 'mode': 4,
         'description': 'A sine carrier changes its phase breakpoint from negative to positive bend.',
         'parameters': {'x_a_pd_shape': 0},
         'automation': {'x_a_pd_bend': automation([[0, 0], [2, -.75], [5, .85], [8, 0]])}},
        {'file': '06_wave_terrain.mp3', 'title': 'Wave terrain: radial surface', 'mode': 5,
         'description': 'An orbit reads the radial-ripple surface while radius, X offset and surface detail move.',
         'parameters': {'x_a_terrain_surface': 1, 'x_a_terrain_ratio': 1.5, 'x_a_terrain_y': .2},
         'automation': {'x_a_terrain_x': automation([[0, -.35], [8, .35]]),
                        'x_a_terrain_radius': automation([[0, .55], [5, 1.25], [8, .7]]),
                        'x_a_terrain_warp': automation([[0, .05], [6, .75], [8, .2]])}},
        {'file': '07_scanned_strikes.mp3', 'title': 'Scanned: repeated physical strikes', 'mode': 6,
         'description': 'The 32-point physical state is struck every 0.7 seconds while tension and strike location move.',
         'parameters': {'x_a_scan_speed': 1, 'x_a_scan_damping': .22,
                        'x_a_scan_excite': 1, 'x_a_scan_input': 0},
         'triggers': [round(.05 + i * .7, 6) for i in range(12) if .05 + i * .7 < 8],
         'automation': {'x_a_scan_tension': automation([[0, .15], [8, .65]]),
                        'x_a_scan_strike': automation([[0, .2], [8, .75]])}},
        {'file': '08_spectral_capture.mp3', 'title': 'Spectral: live, hold and stored resynthesis', 'mode': 7,
         'description': 'Analyze the original 110-Hz factory source, capture at 2 s, then resynthesize the stored spectrum at higher pitches.',
         'parameters': {'x_a_analysis_hz': 110, 'x_a_spectral_time': 60,
                        'x_a_spectral_store': 0, 'x_a_spectral_scan': 0},
         'analysis_audio': 'factory_source_loop',
         'pitch_hz': automation([[0, 110], [4, 146.8323839587038], [6, 220]], 'step'),
         'automation': {'x_a_spectral_mode': automation([[0, 0], [2, 1], [4, 2]], 'step'),
                        'sp_capture_a': automation([[0, 0], [2, 1]], 'step'),
                        'x_a_spectral_tilt': automation([[0, -.25], [4, -.25], [8, .3]]),
                        'x_a_spectral_blur': automation([[0, 0], [4, 0], [8, .2]])}},
        {'file': '09_granular_factory_source.mp3', 'title': 'Granular: original factory source', 'mode': 8,
         'description': 'Grains move through the original one-second source with changing size, density, transpose and direction.',
         'parameters': {'x_a_grain_root': 45, 'x_a_grain_width': .9,
                        'x_a_grain_jitter': .25, 'x_a_grain_pitchrand': .3},
         'automation': {'x_a_grain_position': automation([[0, .05], [8, .95]]),
                        'x_a_grain_ms': automation([[0, 140], [4, 60], [8, 220]]),
                        'x_a_grain_density': automation([[0, 12], [4, 28], [8, 9]]),
                        'x_a_grain_pitch': automation([[0, 0], [3, 7], [6, 7], [8, 0]]),
                        'x_a_grain_reverse': automation([[0, 0], [4, 1], [6, 0]], 'step')}},
    ]


def value_at(control, second):
    points = control['points']
    if control['interpolation'] == 'linear':
        return float(np.interp(second, [p[0] for p in points], [p[1] for p in points]))
    return next(value for at, value in reversed(points) if at <= second)


def hashes():
    return {name: hashlib.sha256((ROOT / name).read_bytes()).hexdigest() for name in SOURCE_FILES}


def metrics(audio):
    assert audio.ndim == 2 and audio.shape[1] == 2 and np.isfinite(audio).all()
    peak = float(np.max(np.abs(audio)))
    rms = float(np.sqrt(np.mean(audio * audio)))
    assert peak < .98, f'Insufficient playback headroom: {peak}'
    assert rms > .001, f'Silent or very quiet render: {rms}'
    return {'frames': len(audio), 'duration_seconds': len(audio) / SAMPLE_RATE,
            'sample_peak': peak, 'sample_peak_dbfs': float(20 * np.log10(peak)),
            'rms': rms, 'rms_dbfs': float(20 * np.log10(rms)),
            'nonfinite_samples': 0, 'samples_at_or_above_full_scale': 0}


def write_wave(path, audio):
    integers = np.rint(audio * (2 ** 23 - 1)).astype('<i4')
    packed = integers.reshape(-1).view(np.uint8).reshape(-1, 4)[:, :3].tobytes()
    with wave.open(str(path), 'wb') as stream:
        stream.setnchannels(2); stream.setsampwidth(3); stream.setframerate(SAMPLE_RATE)
        stream.writeframes(packed)


def render(example, schema, fixture):
    parameters = {**schema['defaults'], 'x_a_model': example['mode'], 'x_b_model': 0,
                  'x_a_level': 1, 'x_b_level': 0, 'x_a_pan': 0, 'x_b_pan': 0,
                  'x_a_cents': 0, 'x_b_cents': 0, 'x_index': 0,
                  **example['parameters']}
    for key, control in example['automation'].items():
        if key in parameters:
            parameters[key] = value_at(control, 0)
    runtime = {'x_ready': 1, 'sp_capture_a': 0, 'sp_capture_b': 0}
    engine = ref.Expanded(SAMPLE_RATE)
    for side, material in zip('AB', fixture):
        engine.set_buffer('wt' + side, material['wavetable'])
        engine.set_buffer('partial' + side, material['partials'])
        engine.set_buffer('source' + side, material['source'])
        engine.set_buffer('spectral' + side, np.zeros(512))
        runtime.update({f'x_{side.lower()}_frames': material['frames'],
                        f'source_frames_{side.lower()}': len(material['source']),
                        f'source_sr_{side.lower()}': material['sample_rate']})
    engine.set_params({**parameters, **runtime})
    frames = round(SAMPLE_RATE * DURATION)
    audio = np.empty((frames, 2))
    trigger_samples = {round(x * SAMPLE_RATE) for x in example.get('triggers', [])}
    for begin in range(0, frames, BLOCK):
        end = min(frames, begin + BLOCK); second = begin / SAMPLE_RATE
        engine.set_params({key: value_at(control, second) for key, control in example['automation'].items()})
        inputs = np.zeros((end - begin, 6))
        inputs[:, 0] = value_at(example.get('pitch_hz', automation([[0, 110]], 'step')), second)
        for sample in trigger_samples:
            if begin <= sample < end:
                inputs[sample - begin, 1] = 1
        if example.get('analysis_audio') == 'factory_source_loop':
            for side, material in enumerate(fixture):
                inputs[:, 4 + side] = material['source'][np.arange(begin, end) % len(material['source'])]
        output = engine.render(inputs)
        assert np.isfinite(output).all(), example['file']
        audio[begin:end] = output[:, :2]
    engine.close()
    raw_peak = float(np.max(np.abs(audio)))
    audio *= 10 ** (ATTENUATION_DB / 20)
    fade_in = round(FADE_IN * SAMPLE_RATE); fade_out = round(FADE_OUT * SAMPLE_RATE)
    audio[:fade_in] *= (.5 - .5 * np.cos(np.linspace(0, np.pi, fade_in)))[:, None]
    audio[-fade_out:] *= (.5 + .5 * np.cos(np.linspace(0, np.pi, fade_out)))[:, None]
    return audio, parameters, runtime, raw_peak


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output-dir', type=Path, default=ROOT / 'media/audio')
    parser.add_argument('--work-dir', type=Path, default=Path(tempfile.gettempdir()) / 'complex_dual_audio_work')
    args = parser.parse_args()
    destination, work = args.output_dir.resolve(), args.work_dir.resolve()
    if work == ROOT or ROOT in work.parents:
        raise SystemExit('Keep lossless WAV intermediates outside the repository.')
    for command in ['node', 'ffmpeg', 'ffprobe']:
        if not shutil.which(command):
            raise SystemExit('Missing command: ' + command)
    destination.mkdir(parents=True, exist_ok=True); work.mkdir(parents=True, exist_ok=True)
    started = time.perf_counter(); source_hashes = hashes()
    schema = json.loads((ROOT / 'source/expanded_schema.json').read_text())
    fixture = ref.actual_material_fixture()
    records = []
    for example in examples():
        audio, parameters, runtime, raw_peak = render(example, schema, fixture)
        pcm_metrics = metrics(audio)
        wav_path = work / (Path(example['file']).stem + '.wav')
        mp3_path = destination / example['file']
        write_wave(wav_path, audio)
        subprocess.run(['ffmpeg', '-hide_banner', '-loglevel', 'error', '-y', '-i', str(wav_path),
                        '-map_metadata', '-1', '-c:a', 'libmp3lame', '-b:a', '256k', '-ar', str(SAMPLE_RATE),
                        '-write_xing', '1', '-id3v2_version', '3', '-metadata', 'title=' + example['title'],
                        '-metadata', 'comment=Offline GenExpr numerical reference; not a Max recording.',
                        str(mp3_path)], check=True)
        decoded = subprocess.run(['ffmpeg', '-hide_banner', '-loglevel', 'error', '-i', str(mp3_path),
                                  '-f', 'f64le', '-c:a', 'pcm_f64le', '-ac', '2', '-ar', str(SAMPLE_RATE),
                                  'pipe:1'], check=True, capture_output=True).stdout
        decoded_audio = np.frombuffer(decoded, dtype='<f8').reshape(-1, 2)
        decoded_metrics = metrics(decoded_audio)
        assert len(decoded_audio) == len(audio), 'MP3 gapless duration changed'
        probe = json.loads(subprocess.run(['ffprobe', '-v', 'error', '-select_streams', 'a:0',
                                          '-show_entries', 'stream=codec_name,sample_rate,channels,bit_rate,duration',
                                          '-of', 'json', str(mp3_path)], check=True, text=True, capture_output=True).stdout)['streams'][0]
        assert probe['codec_name'] == 'mp3' and int(probe['bit_rate']) == 256000
        records.append({**example, 'initial_sound_parameters': parameters, 'initial_runtime_parameters': runtime,
                        'raw_engine_stereo_peak': raw_peak, 'pcm_before_encoding': pcm_metrics,
                        'decoded_mp3': decoded_metrics, 'encoded_stream': probe,
                        'file_bytes': mp3_path.stat().st_size,
                        'sha256': hashlib.sha256(mp3_path.read_bytes()).hexdigest(),
                        'lossless_wav_sha256': hashlib.sha256(wav_path.read_bytes()).hexdigest()})
        print(json.dumps({'file': example['file'], 'decoded_peak_dbfs': decoded_metrics['sample_peak_dbfs'],
                          'decoded_rms_dbfs': decoded_metrics['rms_dbfs'], 'seconds': DURATION}), flush=True)
    assert hashes() == source_hashes, 'A render input changed during generation'
    manifest = {
        'format': 'complex-dual-oscillator/offline-audio-examples-1',
        'scope': 'Audible references from a restricted C++ translation of the delivered Expanded GenExpr; not native Max recordings.',
        'native_max_executed': False, 'native_plaits_warps_executed': False,
        'host_envelopes_oversampling_and_device_path_executed': False,
        'sample_rate_hz': SAMPLE_RATE, 'channels': 2, 'duration_per_clip_seconds': DURATION,
        'control_update_ms': BLOCK / SAMPLE_RATE * 1000,
        'postprocessing': {'fixed_gain_db': ATTENUATION_DB, 'fade_shape': 'raised cosine',
                           'fade_in_seconds': FADE_IN, 'fade_out_seconds': FADE_OUT,
                           'per_clip_normalization': False, 'additional_effects': [],
                           'intermediate': '24-bit stereo PCM WAV outside repository', 'delivery': '256 kbps CBR MP3'},
        'randomness': {'renderer_randomness': 'none', 'Gen_initial_grain_seed_A': 12345, 'Gen_initial_grain_seed_B': 56789},
        'material_origin': 'Unmodified initialState(), generatedWave(), initialPartials() and initialAudio() from delivered oscillator_materials_v061.js, quantized to float32 by actual_material_fixture(). No external samples.',
        'materials': [{'side': 'AB'[i], 'wavetable_frames': f['frames'], 'source_frames': len(f['source']),
                       'source_sample_rate_hz': f['sample_rate'],
                       'float32_sha256': {name: hashlib.sha256(np.asarray(f[name], dtype='<f4').tobytes()).hexdigest()
                                          for name in ['wavetable', 'partials', 'source']}}
                      for i, f in enumerate(fixture)],
        'source_sha256': source_hashes, 'numpy_version': np.__version__,
        'ffmpeg_version': subprocess.run(['ffmpeg', '-version'], check=True, text=True, capture_output=True).stdout.splitlines()[0],
        'clips': records, 'elapsed_seconds': round(time.perf_counter() - started, 3),
    }
    (destination / 'manifest.json').write_text(json.dumps(manifest, indent=2) + '\n')
    rows = '\n'.join('| [' + r['title'] + '](' + r['file'] + ') | ' + r['description'] + ' | '
                     + f"{r['decoded_mp3']['sample_peak_dbfs']:.2f} / {r['decoded_mp3']['rms_dbfs']:.2f}" + ' |'
                     for r in records)
    readme = '''# Audible DSP references

Nine 8-second stereo examples cover the nine Expanded source methods. The Classic example includes dual-oscillator FM/PM and folding interaction. These are **offline numerical-reference renders, not recordings from Max**. The native host, optional Plaits/Warps binaries, audio device and hardware were not executed.

| MP3 | What changes | Peak / RMS dBFS |
|---|---|---:|
''' + rows + '''

Every clip uses 48 kHz, 256 kbps CBR MP3. The levels above are measured after decoding the delivered MP3. Each decoded clip contains exactly 384,000 stereo frames (8 seconds); the encoded container may report additional MP3 padding. All checked samples are finite, non-silent and below full scale.

## Signal and material provenance

The renderer mechanically translates the delivered `expanded_core_v061.genexpr` using `source/verify_expanded_dsp.py`. It feeds the Gen reader the actual factory wavetable mips, partial buffers and original source audio generated by `oscillator_materials_v061.js`, quantized to float32. Source A is the built-in one-second 110-Hz harmonic source; source B is the built-in 220-Hz variant. Both are procedurally generated by the delivered material manager. No external recordings or third-party sample packs are used. The spectral example analyzes the looping factory source, holds it at 2 seconds and uses the captured spectrum from 4 seconds. The granular example reads the factory source buffer.

The exact sound parameters, time-stamped automation, runtime parameters, material/source hashes, seeded granular state and pre/post-encoding measurements are in [manifest.json](manifest.json). Control updates occur every 10 ms; the delivered Gen parameter smoothing remains active. The renderer adds the same fixed **−3 dB attenuation**, a **120 ms fade-in** and **180 ms fade-out** to every clip. There is no per-clip normalization, compression, reverb or other added effect. The DSP's own processing remains present.

These examples demonstrate the delivered equations and parameter movements. Native Max playback, Gen compilation, platform behavior, real-time CPU/latency and alias rejection require separate verification. The legacy Coupled engine is not rendered by this script.

## Reproduce

From the repository root, with Python/NumPy, Node.js, a C++17 compiler, and FFmpeg/FFprobe including `libmp3lame`:

```bash
python3 source/render_audio_examples.py --work-dir /tmp/complex_dual_audio_work
```

The script writes MP3s and this manifest under `media/audio/`. Lossless 24-bit WAV intermediates stay in the external work directory. It checks finite and non-silent audio, sample headroom, MP3 bitrate and the exact decoded duration. The manifest pins source and material hashes; MP3 byte identity also depends on the FFmpeg/libmp3lame build.
'''
    (destination / 'README.md').write_text(readme)
    print(json.dumps({'status': 'passed', 'clips': len(records), 'total_seconds': DURATION * len(records),
                      'output_dir': str(destination), 'lossless_work_dir': str(work),
                      'elapsed_seconds': manifest['elapsed_seconds']}), flush=True)


if __name__ == '__main__':
    main()
