"""Independent numerical checks of the mechanically translated GenExpr source.

This is not a Cycling '74 Gen compiler or a Max host test. The reference runner
retains the source equations and delayed-state commits, but does not reproduce
Max's poly~ resampling filters, scheduling, externals, audio driver, or UI.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import platform
import time
from pathlib import Path

import numpy as np

from dsp_reference import Core


ROOT = Path(__file__).resolve().parents[1]
FS = 192000
NEUTRAL = {
    'mode': 0, 'c_wave_a': 0, 'c_wave_b': 0,
    'c_fold_a': 0, 'c_fold_b': 0, 'c_bias_a': 0, 'c_bias_b': 0,
    'c_sub_a': 0, 'c_sub_b': 0, 'c_level_a': 1, 'c_level_b': 0,
    'c_fm_ab': 0, 'c_fm_ba': 0, 'c_pm_ab': 0, 'c_pm_ba': 0,
    'c_feedback': 0, 'c_index': 1, 'c_sync': 0, 'c_reset': 0,
    'c_stereo': 0, 'c_detune': 0, 'c_ratio': 2,
    'c_env_fm': 0, 'c_env_fold': 0, 'c_lfo1_depth': 0,
    'c_lfo2_depth': 0, 'c_lfo1_target': 0, 'c_lfo2_target': 0,
    'c_attack': 1, 'c_decay': 5, 'c_sustain': 1,
}


def block(seconds: float, hz=110.0, gate=1.0, velocity=1.0, fs=FS):
    result = np.zeros((round(seconds * fs), 4), dtype=np.float64)
    result[:, 0] = hz
    result[:, 1] = gate
    result[:, 3] = velocity
    return result


def core_with(params=None, fs=FS):
    core = Core(sample_rate=fs)
    core.set_params(NEUTRAL)
    if params:
        core.set_params(params)
    return core


def frequency_from_crossings(signal: np.ndarray, fs=FS):
    """Interpolate positive zero crossings of a sine, independently of state."""
    idx = np.flatnonzero((signal[:-1] <= 0) & (signal[1:] > 0))
    assert len(idx) >= 5, 'Too few positive crossings for frequency estimate'
    fractional = idx - signal[idx] / (signal[idx + 1] - signal[idx])
    return float(fs / np.mean(np.diff(fractional)))


def check_pitch():
    core = core_with()
    output = core.render(block(1.2, hz=55))
    a_hz = frequency_from_crossings(output[int(0.2 * FS):, 2])
    b_hz = frequency_from_crossings(output[int(0.2 * FS):, 3])
    assert abs(a_hz - 55) < 0.005, f'A frequency is {a_hz}'
    assert abs(b_hz - 110) < 0.005, f'B frequency is {b_hz}'
    assert np.max(np.abs(output[:, :2])) > 0.1, 'Audible outputs unexpectedly silent'
    return {'nominal_a_hz': 55, 'measured_a_hz': a_hz, 'measured_b_hz': b_hz,
            'method': 'Interpolated positive zero crossings after 200 ms settling'}


def check_tuning():
    records = []
    for hz, ratio, cents in [(110, 1.5, 0), (220, 1.5, 0), (110, .125, -50), (110, 8, 50)]:
        core = core_with({'c_ratio': ratio, 'c_detune': cents})
        output = core.render(block(1.0, hz=hz))
        a_hz = frequency_from_crossings(output[int(0.2 * FS):, 2])
        b_hz = frequency_from_crossings(output[int(0.2 * FS):, 3])
        expected_b = hz * ratio * 2 ** (cents / 1200)
        assert abs(a_hz - hz) / hz < 2e-5
        assert abs(b_hz - expected_b) / expected_b < 2e-5
        records.append({'input_hz': hz, 'ratio': ratio, 'detune_cents': cents,
                        'a_hz': a_hz, 'b_hz': b_hz, 'expected_b_hz': expected_b})
    assert abs(records[1]['a_hz'] / records[0]['a_hz'] - 2) < 1e-5
    assert abs(records[1]['b_hz'] / records[0]['b_hz'] - 2) < 1e-5
    return {'cases': records}


def check_signed_fm():
    core = core_with({'c_ratio': 1, 'c_fm_ba': 4})
    output, traces = core.render(block(.5, hz=110), traces=True)
    inc = traces['inc_a'][int(.1 * FS):]
    phase = traces['phase_a'][int(.1 * FS):]
    assert np.min(inc) < -2.8 * 110 / FS
    assert np.max(inc) > 4.8 * 110 / FS
    # Correct difference modulo one revolution; no sync or phase reset here.
    delta = (np.diff(phase) + .5) % 1 - .5
    # Runner may expose phase before or after this sample's increment. Either
    # convention must agree with the actual signed advance to floating tolerance.
    alignment_errors = [float(np.max(np.abs(delta - inc[:-1]))),
                        float(np.max(np.abs(delta - inc[1:])))]
    assert min(alignment_errors) < 1e-10, alignment_errors
    assert np.mean(delta < 0) > .35, 'Phase never spends substantial time travelling backward'
    assert np.all(np.isfinite(output))
    return {'minimum_instantaneous_a_hz': float(np.min(inc) * FS),
            'maximum_instantaneous_a_hz': float(np.max(inc) * FS),
            'fraction_negative_steps': float(np.mean(delta < 0)),
            'phase_step_max_error_cycles': min(alignment_errors)}


def check_stereo():
    params = {'c_level_a': .7, 'c_level_b': .6, 'c_fold_a': 1.7,
              'c_fold_b': 2.2, 'c_ratio': 1.51, 'c_pm_ab': .2}
    core = core_with(params)
    mono = core.render(block(.3))
    assert np.array_equal(mono[:, 0], mono[:, 1]), 'Stereo=0 must yield identical samples'
    core.set_params({'c_stereo': .65})
    stereo = core.render(block(.3))[int(.1 * FS):]
    difference = float(np.sqrt(np.mean((stereo[:, 0] - stereo[:, 1]) ** 2)))
    assert difference > .01, f'Stereo fold spread too small: {difference}'
    core.set_params({'c_stereo': 0})
    returning = core.render(block(.6))
    remaining = float(np.max(np.abs(returning[-int(.02 * FS):, 0] - returning[-int(.02 * FS):, 1])))
    assert remaining < 1e-7, 'Stereo/DC histories failed to converge after return to zero width'
    return {'mono_bit_identical_from_initial_state': True, 'stereo_spread': .65,
            'stereo_difference_rms': difference,
            'remaining_channel_difference_after_600ms_return_to_zero': remaining,
            'qualification': 'Returning from stereo to mono settles through control smoothing and DC filter memory'}


def check_envelopes():
    core = core_with({'mode': 1, 'c_attack': 20, 'c_decay': 80, 'c_sustain': .4,
                      'c_release': 120, 'c_mattack': 10, 'c_mdecay': 40,
                      'c_msustain': .2, 'c_mrelease': 60})
    core.render(block(.12, gate=0, velocity=.7))
    held = core.render(block(.4, gate=1, velocity=.7))
    amp = held[:, 4]
    mod = held[:, 5]
    assert .65 <= np.max(amp) <= .701, 'Amplitude attack must reach velocity-scaled peak'
    assert .95 <= np.max(mod) <= 1.001, 'Modulation attack must reach peak'
    assert abs(float(np.mean(amp[-int(.05 * FS):])) - .28) < .005
    assert abs(float(np.mean(mod[-int(.05 * FS):])) - .2) < .005
    assert np.all(np.diff(amp[:int(.015 * FS)]) >= -1e-7), 'Attack is not monotonic'
    released = core.render(block(.35, gate=0, velocity=.7))
    assert released[0, 4] > .2, 'Note-off killed the release tail'
    assert np.max(np.abs(released[-int(.05 * FS):, 4:6])) < 1e-5
    assert np.all(np.diff(released[:, 4]) <= 1e-7), 'Release is not monotonic'
    return {'amplitude_peak_at_velocity_0_7': float(np.max(amp)),
            'amplitude_sustain': float(np.mean(amp[-int(.05 * FS):])),
            'modulation_peak': float(np.max(mod)),
            'modulation_sustain': float(np.mean(mod[-int(.05 * FS):])),
            'amplitude_first_release_sample': float(released[0, 4]),
            'end_release_maximum': float(np.max(np.abs(released[-int(.05 * FS):, 4:6])))}


def check_retrigger():
    core = core_with({'mode': 1, 'c_attack': 10, 'c_decay': 40, 'c_sustain': .3,
                      'c_mattack': 5, 'c_mdecay': 30, 'c_msustain': 0})
    core.render(block(.2, gate=0))
    core.render(block(.2))
    inputs = block(.2)
    inputs[0, 2] = 1
    out = core.render(inputs)
    assert np.max(out[:int(.06 * FS), 4]) > .95
    assert np.max(out[:int(.04 * FS), 5]) > .95
    # A held drone must keep amplitude stable when its modulation is restarted.
    drone = core_with({'mode': 0, 'c_mattack': 5, 'c_mdecay': 30, 'c_msustain': 0})
    before = drone.render(block(.2))
    after = drone.render(inputs)
    assert np.max(np.abs(after[:, 4] - before[-1, 4])) < 1e-6
    assert np.max(after[:int(.04 * FS), 5]) > .95
    return {'keys_retrigger_amplitude_peak': float(np.max(out[:, 4])),
            'keys_retrigger_modulation_peak': float(np.max(out[:, 5])),
            'drone_amplitude_deviation': float(np.max(np.abs(after[:, 4] - before[-1, 4]))),
            'drone_modulation_retrigger_peak': float(np.max(after[:, 5]))}


def check_pulse_gate():
    core = core_with({'mode': 2, 'pulse_rate': 2})
    output = core.render(block(2.2, gate=0, velocity=.2))
    gate = output[:, 6]
    assert set(np.unique(gate)).issubset({0, 1}), 'Effective gate must be a binary signal before resampling'
    edges = np.flatnonzero(np.diff(gate) > .5) + 1
    assert len(edges) >= 3
    periods = np.diff(edges) / FS
    assert np.max(np.abs(periods - .5)) < 2 / FS
    # Ignore initial cycle because rate smoothing and initial phase may differ.
    start, end = edges[-2], edges[-1]
    duty = float(np.mean(gate[start:end]))
    assert abs(duty - .25) < 2 / FS
    return {'period_seconds': periods.tolist(), 'measured_duty_cycle': duty,
            'input_gate': 0, 'input_velocity': .2}


def check_event_behaviors():
    phase_results = []
    for reset in [0, 1]:
        core = core_with({'mode': 1, 'c_reset': reset, 'c_ratio': 1.73})
        core.render(block(.12, hz=113.7, gate=0))
        core.render(block(.14, hz=113.7))
        inputs = block(.01, hz=113.7)
        inputs[64, 2] = 1
        _, tr = core.render(inputs, traces=True)
        if reset:
            assert tr['phase_a'][64] == 0 and tr['phase_b'][64] == 0
        else:
            expected = (tr['phase_a'][63] + tr['inc_a'][63]) % 1
            assert abs(tr['phase_a'][64] - expected) < 1e-12
            assert tr['phase_a'][64] > .01
        phase_results.append({'reset': reset, 'phase_a_at_manual_event': float(tr['phase_a'][64]),
                              'phase_b_at_manual_event': float(tr['phase_b'][64])})

    sync_results = []
    for sync in [1, 2]:
        core = core_with({'c_sync': sync, 'c_ratio': 1.414, 'c_detune': 37})
        core.render(block(.12))
        _, tr = core.render(block(.2), traces=True)
        idx = np.flatnonzero(tr['sync_event'][:-1] > .5)
        assert len(idx) >= 20
        if sync == 1:
            fraction = (1 - tr['phase_a'][idx]) / tr['inc_a'][idx]
            remainder = tr['inc_b'][idx] * (1 - fraction)
            error = (tr['phase_b'][idx+1] - remainder + .5) % 1 - .5
            assert np.max(np.abs(error)) < 1e-10, 'Hard sync did not reset B at A wrap'
            sync_results.append({'mode': 'hard reset', 'events': len(idx),
                                 'maximum_phase_reset_error': float(np.max(np.abs(error)))})
        else:
            assert np.all(tr['direction_b'][idx+1] == -tr['direction_b'][idx])
            assert np.all(tr['inc_b'][idx+1] * tr['inc_b'][idx] < 0)
            sync_results.append({'mode': 'direction flip', 'events': len(idx),
                                 'reversed_every_event': True})

    pulse_results = []
    for elapsed_before_hit in [.05, .3]:
        core = core_with({'mode': 2, 'pulse_rate': 2})
        prior = core.render(block(elapsed_before_hit, gate=0))
        inputs = block(.2, gate=0)
        inputs[0, 2] = 1
        out, tr = core.render(inputs, traces=True)
        assert tr['pulse_phase'][0] == 0
        assert out[0, 6] == 1
        falling = np.flatnonzero(np.diff(out[:, 6]) < -.5) + 1
        assert len(falling) == 1 and abs(falling[0] / FS - .125) < 2 / FS
        assert np.count_nonzero(tr['trigger_event']) == 1
        pulse_results.append({'gate_before_hit': int(prior[-1, 6]),
                              'new_high_gate_seconds': float(falling[0] / FS)})

    core = core_with({'mode': 1, 'c_attack': 2000, 'c_release': 5})
    core.render(block(.15, gate=0, velocity=.7))
    attacking = core.render(block(.02, gate=1, velocity=.7))
    released = core.render(block(.02, gate=0, velocity=.7))
    assert 0 < released[0, 4] <= attacking[-1, 4]
    assert np.all(np.diff(released[:, 4]) <= 1e-9)
    assert np.max(np.abs(released[int(.0051 * FS):, 4])) < 1e-9
    return {'phase_reset_cases': phase_results, 'sync_cases': sync_results,
            'pulse_hit_cases': pulse_results,
            'release_during_attack': {'level_before_release': float(attacking[-1, 4]),
                                      'level_at_release': float(released[0, 4]),
                                      'zero_by_ms': 5.1}}


def check_stress():
    """Legal endpoint and mixed settings, including both sync modes and detuning."""
    rng = np.random.default_rng(20261127)
    peaks = []
    for index in range(24):
        params = {
            'c_wave_a': index % 4, 'c_wave_b': (index + 1) % 4,
            'c_pw_a': [.05, .95][index % 2], 'c_pw_b': [.95, .05][index % 2],
            'c_fold_a': 4, 'c_fold_b': 4,
            'c_bias_a': -.8 if index % 2 else .8, 'c_bias_b': .8 if index % 2 else -.8,
            'c_level_a': 1, 'c_level_b': 1, 'c_sub_a': 1, 'c_sub_b': 1,
            'c_ratio': [.125, 1, 1.5, 8][index % 4],
            'c_detune': -50 if index % 2 else 50,
            'c_fm_ab': 4, 'c_fm_ba': 4, 'c_pm_ab': 1, 'c_pm_ba': 1,
            'c_feedback': 1, 'c_sync': index % 3, 'c_reset': index % 2,
            'c_mod_a': index % 3, 'c_mod_b': (index + 1) % 3,
            'c_stereo': 1, 'mode': index % 3, 'pulse_rate': 8,
            'c_lfo1_rate': 20, 'c_lfo2_rate': 17, 'c_lfo1_depth': 1,
            'c_lfo2_depth': -1, 'c_lfo1_target': index % 6,
            'c_lfo2_target': (index + 3) % 6,
            'c_env_fold': 4 if index % 2 else -4,
            'c_env_fm': -1 if index % 2 else 1,
        }
        core = core_with(params)
        hz = float(440 * 2 ** (([12, 69, 108][index % 3] - 69) / 12))
        inputs = block(.12, hz=hz)
        inputs[:, 3] = rng.uniform(.25, 1)
        inputs[int(.06 * FS):, 1] = 0
        inputs[int(.03 * FS), 2] = 1
        output = core.render(inputs)
        assert np.all(np.isfinite(output)), f'Non-finite output in stress case {index}'
        peak = float(np.max(np.abs(output[:, :2])))
        assert peak <= 1.000001, f'Audio output above declared bound in case {index}: {peak}'
        assert np.max(np.abs(output[:, 4:7])) <= 1.000001
        peaks.append(peak)
    return {'cases': len(peaks), 'maximum_audio_peak': max(peaks),
            'sync_modes': [0, 1, 2], 'midi_pitch_endpoints': [12, 108],
            'finite_all_seven_outputs': True, 'deterministic_seed': 20261127,
            'coverage': 'Legal endpoint combinations, not an exhaustive parameter-space proof'}


def check_performance():
    core = core_with({'c_level_b': .7, 'c_fm_ab': 2, 'c_fm_ba': 1.5,
                      'c_pm_ab': .3, 'c_pm_ba': .2, 'c_fold_a': 3,
                      'c_fold_b': 2, 'c_stereo': .6, 'c_feedback': .5})
    inputs = block(2.0)
    core.render(block(.02))  # Exclude library build/load and first-call overhead.
    started = time.perf_counter()
    output = core.render(inputs)
    elapsed = time.perf_counter() - started
    assert np.all(np.isfinite(output))
    return {'rendered_seconds': 2, 'elapsed_seconds': elapsed,
            'faster_than_realtime_factor': 2 / elapsed,
            'sample_rate': FS, 'includes_trace_capture': False,
            'qualification': 'Offline generated C++ throughput on this machine; not Max CPU or latency'}


def render_demo(path: Path):
    from scipy.signal import resample_poly
    from scipy.io.wavfile import write
    sounds = [
        ('Pure tone', 110, {}),
        ('Coupled FM and folding', 110, {'c_level_b': .45, 'c_ratio': 1.5,
            'c_fm_ab': 1.8, 'c_fm_ba': .55, 'c_fold_a': 1.6, 'c_fold_b': .7}),
        ('Stereo phase and fold motion', 82.406889, {'c_level_b': .6, 'c_ratio': 2.01,
            'c_pm_ab': .23, 'c_pm_ba': .12, 'c_fold_a': 2, 'c_fold_b': 1.2,
            'c_stereo': .8, 'c_lfo1_target': 2, 'c_lfo1_rate': .6, 'c_lfo1_depth': .3}),
        ('Pulse articulation', 146.832384, {'mode': 2, 'pulse_rate': 3,
            'c_level_b': .5, 'c_ratio': 1.5, 'c_fm_ab': 1.3, 'c_fold_a': 1.8,
            'c_attack': 3, 'c_decay': 90, 'c_sustain': .2, 'c_release': 150,
            'c_mattack': 2, 'c_mdecay': 180, 'c_msustain': 0,
            'c_env_fm': .65, 'c_index': .25, 'c_env_fold': 1.3}),
    ]
    pieces, chapters, cursor = [], [], 0.0
    for name, hz, params in sounds:
        core = core_with(params)
        output = core.render(block(3.1, hz=hz))[:, :2]
        output = output[int(.1 * FS):].copy()
        fade_samples = int(.035 * FS)
        output[:fade_samples] *= np.linspace(0, 1, fade_samples)[:, None]
        output[-fade_samples:] *= np.linspace(1, 0, fade_samples)[:, None]
        pieces.append(output)
        pieces.append(np.zeros((int(.25 * FS), 2)))
        chapters.append({'start_seconds': cursor, 'length_seconds': 3, 'label': name, 'base_hz': hz})
        cursor += 3.25
    internal = np.concatenate(pieces)
    rendered = resample_poly(internal, 1, 4)
    # A fixed attenuation leaves headroom without loudness-normalizing segments.
    rendered *= .7
    assert np.max(np.abs(rendered)) < 1
    write(path, FS // 4, rendered.astype(np.float32))
    return {'file': path.name, 'sample_rate': FS // 4, 'channels': 2,
            'duration_seconds': len(rendered) / (FS // 4), 'peak': float(np.max(np.abs(rendered))),
            'chapters': chapters,
            'qualification': 'Offline mechanically translated GenExpr, with SciPy FIR downsampling. Not recorded from Max; excludes Plaits/Warps.'}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--output', type=Path, default=ROOT / 'verification_dsp.json')
    parser.add_argument('--demo', type=Path)
    args = parser.parse_args()
    source = ROOT / 'coupled_core.genexpr'
    report = {'status': 'pending', 'scope': 'Offline numerical verification of canonical GenExpr equations',
              'native_max_loaded': False, 'gen_compiler_executed': False,
              'sample_rate': FS, 'source_sha256': hashlib.sha256(source.read_bytes()).hexdigest(),
              'platform': platform.platform(), 'checks': []}
    for fn in [check_pitch, check_tuning, check_signed_fm, check_envelopes,
               check_retrigger, check_pulse_gate, check_event_behaviors,
               check_stereo, check_stress, check_performance]:
        started = time.perf_counter()
        try:
            metrics = fn()
            record = {'name': fn.__name__, 'status': 'passed', 'metrics': metrics}
        except Exception as exc:
            record = {'name': fn.__name__, 'status': 'failed', 'error': f'{type(exc).__name__}: {exc}'}
        record['elapsed_seconds'] = time.perf_counter() - started
        report['checks'].append(record)
        print(json.dumps(record), flush=True)
    report['status'] = 'passed' if all(c['status'] == 'passed' for c in report['checks']) else 'failed'
    if args.demo and report['status'] == 'passed':
        report['offline_demo'] = render_demo(args.demo)
    args.output.write_text(json.dumps(report, indent=2) + '\n', encoding='utf-8')
    raise SystemExit(0 if report['status'] == 'passed' else 1)


if __name__ == '__main__':
    main()
