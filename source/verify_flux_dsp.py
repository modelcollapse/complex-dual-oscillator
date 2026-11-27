#!/usr/bin/env python3
"""Exercise the actual flux_input GenExpr equations through a mechanical runner.

This reports offline source-equation behavior. It does not compile Gen, load
Max, measure hardware calibration, or establish computer/audio-driver latency.
"""
from __future__ import annotations

import argparse
import hashlib
import json
from pathlib import Path

import numpy as np

from flux_dsp_reference import CONTRACT, Flux, PARAMETERS, ROOT, SOURCE


ACTIVE = {'cv_enable': 1, 'cal_valid': 1, 'pitch_slew_ms': 0,
          'vel_slew_ms': 0, 'g1_slew_ms': 0, 'g2_slew_ms': 0}
RATE_CASES = (44100, 48000, 96000)


def block(count=1, pitch=.4, vel=0., g1=0., g2=0.):
    return np.tile([pitch, vel, g1, g2], (count, 1)).astype(np.float64)


def equal(actual, expected, tolerance=2e-12):
    np.testing.assert_allclose(actual, expected, rtol=0, atol=tolerance)


def check_source_container():
    gen = json.loads((ROOT / 'flux_input.gendsp').read_text())['patcher']
    boxes = [entry['box'] for entry in gen['boxes']]
    codebox = [b for b in boxes if b['maxclass'] == 'codebox']
    assert len(codebox) == 1 and codebox[0]['code'] == SOURCE.read_text()
    assert codebox[0]['numinlets'] == 4 and codebox[0]['numoutlets'] == 12
    assert len(CONTRACT['inputs']) == 4 and len(CONTRACT['outputs']) == 12
    assert {b.get('text') for b in boxes if b.get('text', '').startswith('in ')} == {f'in {i}' for i in range(1, 5)}
    assert {b.get('text') for b in boxes if b.get('text', '').startswith('out ')} == {f'out {i}' for i in range(1, 13)}
    return {'editable_and_embedded_code_identical': True, 'inputs': 4, 'outputs': 12}


def check_calibrated_pitch():
    cases = []
    for rate in RATE_CASES:
        for raw_low, raw_high in [(.137, .239), (.239, .137)]:
            note_low, note_high = 48., 60.
            scale = (note_high - note_low) / (raw_high - raw_low)
            offset = note_low - scale * raw_low
            fractions = np.array([0., .123, .25, .5, .913, 1.])
            x = block(len(fractions))
            x[:, 0] = raw_low + (raw_high - raw_low) * fractions
            f = Flux(rate).set_params({**ACTIVE, 'pitch_scale': scale, 'pitch_offset': offset})
            try:
                y = f.render(x)
                equal(y[:, 0], note_low + 12 * fractions)
                equal(y[:, 11], y[:, 0])
                f.set_params({'transpose': 7.25})
                shifted = f.render(x)
                equal(shifted[:, 0], note_low + 12 * fractions + 7.25)
                f.set_params({'transpose': -7.25})
                equal(f.render(x)[:, 0], note_low + 12 * fractions - 7.25)
            finally:
                f.close()
            cases.append({'sample_rate': rate, 'calibration_scale': float(scale),
                          'raw_references': [raw_low, raw_high]})
    f = Flux().set_params({**ACTIVE, 'pitch_scale': 120, 'pitch_offset': 0})
    try:
        x = block(5)
        x[:, 0] = [-2, -1, 0, 1, 2]
        y = f.render(x)
        equal(y[:, 0], [0, 0, 0, 120, 120])
        equal(y[:, 11], [-120, -120, 0, 120, 120])
        f.set_params({'pitch_scale': 1000, 'pitch_offset': 1200, 'transpose': 48})
        y = f.render(block(1, pitch=1))
        equal(y[0, [0, 11]], [120, 2248])
    finally:
        f.close()
    return {'cases': cases, 'fractional_pitch_retained': True,
            'transpose_semitones_checked': [7.25, -7.25],
            'pitch_output_clamp': [0, 120], 'raw_adc_clamp': [-1, 1],
            'qualification': 'The DSP accepts measured calibration coefficients; the UI capture process is tested separately.'}


def check_pitch_smoothing():
    records = []
    for rate in RATE_CASES:
        f = Flux(rate).set_params({**ACTIVE, 'pitch_slew_ms': 10})
        try:
            # First sample initializes directly to the current pitch.
            equal(f.render(block(1, pitch=.4))[0, 0], 48.)
            count = round(.01 * rate)
            y = f.render(block(count, pitch=.5))[:, 0]
            equal(y[-1], 48 + 12 * (1 - np.exp(-count / (.01 * rate))))
            assert np.all(np.diff(y) > 0) and np.all(y < 60)
            f.set_params({'pitch_slew_ms': 0})
            equal(f.render(block(1, pitch=.6))[0, 0], 72.)
            records.append({'sample_rate': rate, 'samples': count,
                            'note_after_one_time_constant': float(y[-1])})
        finally:
            f.close()
    return {'cases': records, 'zero_slew_is_immediate': True}


def check_gesture_normalization_and_depth():
    f = Flux().set_params({**ACTIVE, 'g1_min': -.7, 'g1_center': .1, 'g1_max': .5,
                           'g1_depth': -.6, 'g2_min': -.2, 'g2_max': .8,
                           'g2_center': -.9, 'g2_bipolar': 0, 'g2_depth': .4})
    try:
        x = block(7)
        x[:, 2] = [-1, -.7, -.3, .1, .3, .5, 1]
        x[:, 3] = [-1, -.2, 0, .3, .6, .8, 1]
        y = f.render(x)
        equal(y[:, 9], [-1, -1, -.5, 0, .5, 1, 1])
        equal(y[:, 4], [.6, .6, .3, 0, -.3, -.6, -.6])
        equal(y[:, 10], [0, 0, .2, .5, .8, 1, 1])
        equal(y[:, 5], [0, 0, .08, .2, .32, .4, .4])
        f.set_params({'g2_center': .99})
        y2 = f.render(x)
        equal(y2[:, [5, 10]], y[:, [5, 10]])
    finally:
        f.close()
    # The conditioner emits two independent additive contributions. The core or
    # Plaits routing sums them when they address the same destination.
    f = Flux().set_params({**ACTIVE, 'g1_depth': .3, 'g2_depth': -.8})
    try:
        x = block(1001)
        x[:, 2] = np.linspace(-.4, .4, len(x))
        x[:, 3] = .25
        y = f.render(x)
        expected_sum = np.linspace(-.24, .24, len(x)) - .4
        equal(y[:, 4] + y[:, 5], expected_sum)
        assert len(np.unique(y[:, 4])) == len(x)
    finally:
        f.close()
    return {'asymmetric_bipolar_center': True, 'unipolar_center_ignored': True,
            'signed_depths': [-.6, .4, .3, -.8], 'continuous_distinct_values': 1001,
            'two_independent_contributions_sum_as_expected': True}


def check_gesture_smoothing():
    records = []
    for rate in RATE_CASES:
        f = Flux(rate).set_params({**ACTIVE, 'g1_slew_ms': 20, 'g2_slew_ms': 5,
                                   'g1_depth': 1, 'g2_depth': -1})
        try:
            count = round(.02 * rate)
            y = f.render(block(count, g1=.5, g2=.5))
            expected1 = 1 - np.exp(-count / (.02 * rate))
            expected2 = -(1 - np.exp(-count / (.005 * rate)))
            equal(y[-1, 4], expected1)
            equal(y[-1, 5], expected2)
            assert np.all(np.diff(y[:, 4]) > 0)
            assert np.all(np.diff(y[:, 5]) < 0)
            records.append({'sample_rate': rate, 'positive_end': float(y[-1, 4]),
                            'negative_end': float(y[-1, 5])})
        finally:
            f.close()
    return {'cases': records}


def check_velocity_curve_and_smoothing():
    cases = []
    for curve in [.25, .5, 1., 2., 4.]:
        f = Flux().set_params({**ACTIVE, 'vel_min': -.2, 'vel_max': .6,
                               'vel_curve': curve})
        try:
            x = block(101)
            x[:, 1] = np.linspace(-.2, .6, len(x))
            y = f.render(x)
            linear = np.linspace(0, 1, len(x))
            equal(y[:, 8], linear)
            equal(y[:, 1], linear ** curve)
            assert np.all(np.diff(y[:, 1]) > 0)
            equal(y[[0, -1], 1], [0, 1])
            cases.append({'curve': curve, 'midpoint_expression': float(y[50, 1])})
        finally:
            f.close()
    for rate in RATE_CASES:
        f = Flux(rate).set_params({**ACTIVE, 'vel_slew_ms': 10})
        try:
            count = round(.01 * rate)
            y = f.render(block(count, vel=.8))[:, 1]
            equal(y[-1], 1 - np.exp(-count / (.01 * rate)))
            assert np.all(np.diff(y) > 0)
            release = f.render(block(count, vel=0))[:, 1]
            assert np.all(np.diff(release) < 0)
            equal(release[-1], y[-1] * np.exp(-count / (.01 * rate)))
        finally:
            f.close()
    return {'curve_cases': cases, 'zero_slew_is_immediate': True,
            'positive_slew_attack_release_monotonic': True,
            'smoothing_rates': list(RATE_CASES)}


def check_gate_hysteresis():
    # Thresholds are applied to linear VEL, independent of curved/smoothed gain.
    vel = np.array([0, .05, .1, .15, .19, .2, .18, .11, .15, .101,
                    .1, .15, .199, .2, .21, .199, .11, .1, 0])
    expected_gate = np.array([0, 0, 0, 0, 0, 1, 1, 1, 1, 1,
                              0, 0, 0, 1, 1, 1, 1, 0, 0])
    expected_trigger = np.zeros(len(vel)); expected_trigger[[5, 13]] = 1
    for rate in RATE_CASES:
        for curve in [.25, 4.]:
            f = Flux(rate).set_params({**ACTIVE, 'vel_min': 0, 'vel_max': 1,
                                       'gate_on': .2, 'gate_off': .1,
                                       'vel_curve': curve, 'vel_slew_ms': 200})
            try:
                x = block(len(vel)); x[:, 1] = vel
                y = f.render(x)
                equal(y[:, 2], expected_gate)
                equal(y[:, 3], expected_trigger)
            finally:
                f.close()
    return {'rates': list(RATE_CASES), 'expression_curves': [.25, 4.],
            'trigger_sample_indices': [5, 13], 'between_threshold_chatter': False,
            'exact_on_off_thresholds_checked': True}


def check_source_and_calibration_gating():
    f = Flux().set_params({**ACTIVE, 'cv_enable': 0})
    x = block(16, vel=.8, g1=.5, g2=-.5)
    try:
        y = f.render(x)
        equal(y[:, [2, 3, 4, 5, 6]], 0)
        equal(y[:, 1], 1)  # Expression remains measured, deliberately.
        equal(y[:, 9], 1); equal(y[:, 10], -1)
        f.set_params({'cv_enable': 1})
        y = f.render(x)
        equal(y[:, 2], 1); equal(y[:, 6], 1)
        equal(y[:, 3], [1] + [0] * 15)
        f.set_params({'cal_valid': 0})
        y = f.render(x)
        equal(y[:, [2, 3, 4, 5, 6]], 0)
        equal(y[:, 1], 1)
        f.set_params({'cal_valid': 1})
        y = f.render(x)
        equal(y[:, 3], [1] + [0] * 15)
        equal(y[:, 4], .5); equal(y[:, 5], -.5)
        f.set_params({'cv_enable': 0})
        equal(f.render(x)[:, [2, 3, 4, 5, 6]], 0)
    finally:
        f.close()
    return {'inactive_gate_trigger_gestures_zero': True,
            'expression_and_raw_normalized_meters_remain_live': True,
            'activation_with_held_vel_produces_one_trigger': True,
            'calibration_reactivation_produces_one_trigger': True}


def check_counter():
    f = Flux()
    try:
        equal(f.render(block(5))[:, 7], [1, 2, 3, 4, 5])
        f.seed_history_for_test('h_counter', 999999998.)
        equal(f.render(block(4))[:, 7], [999999999., 0, 1, 2])
    finally:
        f.close()
    return {'increments_while_source_inactive': True, 'wrap_modulus': 1000000000,
            'qualification': 'Reference History seeded near wrap for this boundary test; no native Gen state injection.'}


def check_nonfinite_adc_and_parameter_extremes():
    edge_values = [np.nan, np.inf, -np.inf, -1e300, 1e300, -1, 0, 1]
    x = np.array([[a, b, c, d] for a, b, c, d in zip(
        edge_values, edge_values[2:] + edge_values[:2],
        edge_values[4:] + edge_values[:4], edge_values[6:] + edge_values[:6])])
    finite_cases = 0
    rng = np.random.default_rng(20261127)
    for rate in RATE_CASES:
        setups = [ACTIVE]
        for choose in ('min', 'max'):
            setups.append({name: spec[choose] for name, spec in PARAMETERS.items()})
        for _ in range(24):
            # Deliberately includes individual-range-valid but incoherent min /
            # center / max or gate settings. The controller rejects these; this
            # numerical check only expects finite bounded DSP output.
            setups.append({name: spec['max'] if rng.integers(2) else spec['min']
                           for name, spec in PARAMETERS.items()})
        for params in setups:
            f = Flux(rate).set_params(params)
            try:
                y = f.render(x)
                assert np.isfinite(y).all()
                assert np.all((y[:, 0] >= 0) & (y[:, 0] <= 120))
                assert np.all((y[:, 1] >= 0) & (y[:, 1] <= 1))
                assert np.all(np.isin(y[:, [2, 3, 6]], [0, 1]))
                assert np.all(np.abs(y[:, [4, 5, 9, 10]]) <= 1)
                assert np.all((y[:, 8] >= 0) & (y[:, 8] <= 1))
                finite_cases += 1
            finally:
                f.close()
    # Isolate source sanitization semantics: NaN becomes zero; infinities clamp.
    f = Flux().set_params({**ACTIVE, 'pitch_offset': 60, 'pitch_scale': 60,
                           'g1_depth': 1, 'g2_depth': 1})
    try:
        y = f.render(np.array([[np.nan] * 4, [np.inf] * 4, [-np.inf] * 4]))
        equal(y[:, 0], [60, 120, 0])
        equal(y[:, 1], [0, 1, 0])
        equal(y[:, 4], [0, 1, -1])
        equal(y[:, 5], [0, 1, -1])
    finally:
        f.close()
    return {'parameter_and_sample_rate_cases': finite_cases,
            'rates': list(RATE_CASES), 'all_twelve_outputs_finite': True,
            'nan_becomes_zero': True, 'infinities_and_huge_values_clamped': True,
            'qualification': 'Invalid relationships between individual parameters are rejected by the UI; here only numerical containment is asserted.'}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--output', type=Path, default=ROOT / 'verification_flux_dsp.json')
    args = parser.parse_args()
    report = {'scope': 'Offline mechanical execution of actual flux_input.genexpr equations',
              'native_max_loaded': False, 'gen_compiler_executed': False,
              'hardware_connected': False,
              'source_sha256': hashlib.sha256(SOURCE.read_bytes()).hexdigest(), 'checks': []}
    for test in [check_source_container, check_calibrated_pitch, check_pitch_smoothing,
                 check_gesture_normalization_and_depth, check_gesture_smoothing,
                 check_velocity_curve_and_smoothing, check_gate_hysteresis,
                 check_source_and_calibration_gating, check_counter,
                 check_nonfinite_adc_and_parameter_extremes]:
        try:
            metrics = test()
            record = {'name': test.__name__, 'status': 'passed', 'metrics': metrics}
        except Exception as exc:
            record = {'name': test.__name__, 'status': 'failed',
                      'error': f'{type(exc).__name__}: {exc}'}
        report['checks'].append(record)
        print(json.dumps(record), flush=True)
    report['status'] = 'passed' if all(c['status'] == 'passed' for c in report['checks']) else 'failed'
    args.output.write_text(json.dumps(report, indent=2) + '\n')
    raise SystemExit(0 if report['status'] == 'passed' else 1)


if __name__ == '__main__':
    main()
