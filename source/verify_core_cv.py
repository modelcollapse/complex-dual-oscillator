#!/usr/bin/env python3
"""Offline checks of v0.3 external gesture routing in the exact GenExpr source.

This exercises the mechanical C++ reference, not Max or the Gen compiler.
An optional --baseline package directory compares all seven output streams
sample-for-sample against an unmodified v0.2.1 numerical reference.
"""
from __future__ import annotations

import argparse
import hashlib
import importlib.util
import json
from pathlib import Path

import numpy as np

from dsp_reference import Core, SOURCE_PATH


FS = 192000
BASE = {
    'mode': 0, 'c_index': .4, 'c_fold_a': 1, 'c_fold_b': 2,
    'c_pw_a': .5, 'c_pw_b': .3, 'c_stereo': .4,
    'c_detune': 10, 'c_ratio': 1, 'c_lfo1_depth': 0,
    'c_lfo2_depth': 0, 'c_env_fm': 0, 'c_env_fold': 0,
}


def inputs(g1=0., g2=0., seconds=.2):
    x = np.zeros((round(seconds * FS), 6))
    x[:, 0] = 110
    x[:, 1] = 1
    x[:, 3] = 1
    x[:, 4] = g1
    x[:, 5] = g2
    return x


def result(t1, t2=0, g1=.25, g2=0., extra=None):
    with_core = Core(FS)
    try:
        with_core.set_params({**BASE, 'cv_target1': t1, 'cv_target2': t2,
                              **(extra or {})})
        audio, trace = with_core.render(inputs(g1, g2), traces=True)
        assert np.isfinite(audio).all()
        return audio, trace
    finally:
        with_core.close()


def end(trace, name, expected, tolerance=1e-10):
    value = float(trace[name][-1])
    assert abs(value - expected) < tolerance, (name, value, expected)


def check_destination_mapping():
    # Independent expected values for a quarter-scale gesture at settled state.
    standard = {'effective_index': .4, 'effective_fold_a': 1.,
                'effective_fold_b': 2., 'effective_pw_a': .5,
                'effective_pw_b': .3, 'effective_stereo': .4,
                'effective_base_detune': 10.}
    changed = {
        0: {}, 1: {'effective_index': .65},
        2: {'effective_fold_a': 2., 'effective_fold_b': 3.},
        3: {'effective_fold_a': 2.}, 4: {'effective_fold_b': 3.},
        5: {'effective_pw_a': .6125, 'effective_pw_b': .4125},
        6: {'effective_stereo': .65},
        7: {'effective_base_detune': 22.5},
    }
    for target in range(17):
        expected = {**standard, **changed.get(target, {})}
        for which in (1, 2):
            _, trace = result(target if which == 1 else 0,
                              target if which == 2 else 0,
                              .25 if which == 1 else 0,
                              .25 if which == 2 else 0)
            for name, value in expected.items():
                end(trace, name, value)
    return {'target_ids': list(range(17)), 'routes_checked': 2,
            'plaits_ids_8_through_16_leave_core_unmodulated': True}


def check_summing_and_clamps():
    _, trace = result(2, 3, .125, -.0625)
    end(trace, 'effective_fold_a', 1.25)
    end(trace, 'effective_fold_b', 2.5)
    limits = {
        1: ('effective_index', 0., 1.),
        2: ('effective_fold_a', 0., 4.),
        3: ('effective_fold_a', 0., 4.),
        4: ('effective_fold_b', 0., 4.),
        5: ('effective_pw_a', .05, .95),
        6: ('effective_stereo', 0., 1.),
        7: ('effective_base_detune', -50., 50.),
    }
    for target, (name, low, high) in limits.items():
        for gesture, bound in [(-1., low), (1., high)]:
            _, trace = result(target, target, gesture, gesture)
            end(trace, name, bound)
        _, trace = result(target, target, .5, -.5)
        end(trace, name, {'effective_index': .4, 'effective_fold_a': 1.,
                         'effective_fold_b': 2., 'effective_pw_a': .5,
                         'effective_stereo': .4,
                         'effective_base_detune': 10.}[name])
    return {'same_destination_addition': True,
            'opposite_signed_routes_cancel': True,
            'overlapping_shared_and_single_fold_routes': True,
            'upper_and_lower_limits': True}


def check_continuous_response():
    # A signal ramp stays continuous: it is not sampled into MIDI note steps
    # or a UI-rate message stream. Analytic one-pole lag for a linear ramp is
    # evaluated independently after the transient has decayed.
    x = inputs(seconds=.25)
    x[:, 4] = np.linspace(-.1, .1, len(x))
    core = Core(FS).set_params({**BASE, 'cv_target1': 1})
    try:
        _, trace = core.render(x, traces=True)
    finally:
        core.close()
    tail = slice(len(x) // 2, None)
    differences = np.diff(trace['effective_index'][tail])
    slope = .2 / (len(x) - 1)
    assert np.all(differences > 0)
    assert np.max(np.abs(differences - slope)) < 1e-12
    coefficient = 1 - np.exp(-1 / (.001 * FS))
    expected_lag = slope * (1 - coefficient) / coefficient
    measured_lag = float(.1 - trace['gesture1'][-1])
    assert abs(expected_lag - measured_lag) < 1e-12
    return {'unique_second_half_values': len(np.unique(trace['effective_index'][tail])),
            'expected_ramp_lag': float(expected_lag),
            'measured_ramp_lag': measured_lag,
            'smoothing_time_constant_ms': 1.}


def check_route_symmetry_and_disabled():
    first, _ = result(1, 3, .2, .1)
    swapped, _ = result(3, 1, .1, .2)
    assert np.array_equal(first, swapped)
    baseline, _ = result(0, 0, 0, 0)
    disabled, _ = result(0, 0, 1, -1)
    plaits_only, _ = result(8, 16, 1, -1)
    assert np.array_equal(baseline, disabled)
    assert np.array_equal(baseline, plaits_only)
    return {'swapping_routes_and_inputs_is_sample_identical': True,
            'off_and_plaits_only_routes_ignore_core_inputs': True}


def check_zero_cv_baseline(path):
    file = path / 'source' / 'dsp_reference.py'
    spec = importlib.util.spec_from_file_location('previous_core_reference', file)
    previous = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(previous)
    combinations = [
        {},
        {'c_wave_a': 2, 'c_wave_b': 3, 'c_pw_b': .19, 'c_sync': 1},
        {'c_fm_ab': 1.1, 'c_fm_ba': 2.1, 'c_pm_ab': .12, 'c_pm_ba': .18,
         'c_fold_a': 1.4, 'c_fold_b': .7, 'c_feedback': .22, 'c_stereo': .6},
        {'c_detune': 50, 'c_lfo1_target': 5, 'c_lfo2_target': 5,
         'c_lfo1_depth': 1, 'c_lfo2_depth': 1, 'c_lfo1_rate': 20,
         'c_lfo2_rate': 13, 'c_sync': 2},
    ]
    cases = 0
    for mode in range(3):
        for extra in combinations:
            params = {**extra, 'mode': mode, 'c_attack': 4, 'c_decay': 70,
                      'c_release': 55, 'c_mattack': 3, 'pulse_rate': 5}
            old = previous.Core(FS).set_params(params)
            new = Core(FS).set_params(params)
            try:
                x = inputs(seconds=.35)
                count = len(x)
                x[:, 0] = np.linspace(82.406889, 220, count)
                x[:, 1] = 0
                x[count//10:count//2, 1] = 1
                x[count//10, 2] = 1
                x[count//3, 2] = 1
                x[:, 3] = .7
                old_audio = old.render(x[:, :4])
                new_audio = new.render(x)
                assert np.array_equal(old_audio, new_audio), (
                    mode, extra, np.max(np.abs(old_audio - new_audio)))
                # Four-column callers have exactly the same semantics.
                compat = Core(FS).set_params(params)
                try:
                    assert np.array_equal(new_audio, compat.render(x[:, :4]))
                finally:
                    compat.close()
                cases += 1
            finally:
                old.close()
                new.close()
    return {'cases': cases, 'outputs_compared': 7,
            'exact_sample_equality': True, 'legacy_four_input_compatibility': True,
            'baseline_source_sha256': hashlib.sha256((path / 'coupled_core.genexpr').read_bytes()).hexdigest()}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--baseline', type=Path)
    parser.add_argument('--output', type=Path)
    args = parser.parse_args()
    report = {'scope': 'Offline mechanical reference of core CV routing',
              'native_max_loaded': False, 'gen_compiler_executed': False,
              'source_sha256': hashlib.sha256(SOURCE_PATH.read_bytes()).hexdigest(),
              'checks': []}
    tests = [check_destination_mapping, check_summing_and_clamps,
             check_continuous_response, check_route_symmetry_and_disabled]
    if args.baseline:
        tests.append(lambda: check_zero_cv_baseline(args.baseline))
    for test in tests:
        name = test.__name__ if test.__name__ != '<lambda>' else 'check_zero_cv_baseline'
        try:
            metrics = test()
            record = {'name': name, 'status': 'passed', 'metrics': metrics}
        except Exception as exc:
            record = {'name': name, 'status': 'failed', 'error': f'{type(exc).__name__}: {exc}'}
        report['checks'].append(record)
    if not args.baseline:
        report['baseline_comparison'] = 'Not run; provide --baseline pointing to v0.2.1 to compare all seven output streams.'
    report['status'] = 'passed' if all(c['status'] == 'passed' for c in report['checks']) else 'failed'
    text = json.dumps(report, indent=2) + '\n'
    if args.output:
        args.output.write_text(text)
    print(text)
    raise SystemExit(0 if report['status'] == 'passed' else 1)


if __name__ == '__main__':
    main()
