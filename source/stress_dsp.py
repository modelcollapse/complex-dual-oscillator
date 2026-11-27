#!/usr/bin/env python3
"""Reproducible numerical stress test of the delivered Expanded Gen equations.

This uses the restricted C++ translation in verify_expanded_dsp.py, with added
History/Data checks and UBSan. It does not execute Max, its Gen compiler, audio
drivers, external Plaits/Warps binaries, or the host's oversampling path.
"""
from pathlib import Path
import ctypes
import hashlib
import json
import os
import re
import subprocess
import tempfile
import time

import numpy as np
import verify_expanded_dsp as ref

ROOT = Path(__file__).resolve().parents[1]
SEED = 20261127
RATES = (44100, 48000, 96000)
SCHEMA = json.loads((ROOT / 'source/expanded_schema.json').read_text())


def instrumented_library():
    """Keep the arithmetic translation unchanged; instrument its host boundary."""
    source = (ROOT / 'expanded_core_v061.genexpr').read_text()
    code = ref.cpp(source)
    old_read = 'double peek(Buf&b,double i,double c){int ii=(int)i,cc=(int)c;return ii>=0&&ii<b.n&&cc>=0&&cc<b.c?b.a[ii*b.c+cc]:0;}'
    old_write = 'void poke(Buf&b,double v,double i,double c){int ii=(int)i,cc=(int)c;if(ii>=0&&ii<b.n&&cc>=0&&cc<b.c)b.a[ii*b.c+cc]=v;}'
    assert old_read in code and old_write in code
    code = code.replace(old_read, '''
long long stress_bad_index=0,stress_outside_read=0,stress_outside_write=0;
bool valid_index(double i,double c){return std::isfinite(i)&&std::isfinite(c)&&std::abs(i)<2147483647.&&std::abs(c)<2147483647.;}
double peek(Buf&b,double i,double c){
 if(!valid_index(i,c)){++stress_bad_index;return 0;}
 int ii=(int)i,cc=(int)c;
 if(ii>=0&&ii<b.n&&cc>=0&&cc<b.c)return b.a[ii*b.c+cc];
 ++stress_outside_read;return 0;
}''').replace(old_write, '''
void poke(Buf&b,double v,double i,double c){
 if(!valid_index(i,c)){++stress_bad_index;return;}
 int ii=(int)i,cc=(int)c;
 if(ii>=0&&ii<b.n&&cc>=0&&cc<b.c)b.a[ii*b.c+cc]=v;
 else ++stress_outside_write;
}''')
    histories = re.findall(r'\bHistory\s+(\w+)\(', source)
    data = re.findall(r'\bData\s+(\w+)\(', source)
    checks = ''.join(f'if(!std::isfinite(e->{name}))return 0;' for name in histories)
    checks += ''.join(f'for(double v:e->{name}.a)if(!std::isfinite(v))return 0;' for name in data)
    code += '''
extern "C" {
int stress_valid(void*p){auto*e=static_cast<Engine*>(p);''' + checks + '''return 1;}
long long stress_invalid(){return stress_bad_index;}
long long stress_reads(){return stress_outside_read;}
long long stress_writes(){return stress_outside_write;}
double stress_phase(double x){return ec_phase(x);}
}
'''
    directory = Path(tempfile.mkdtemp(prefix='complex_dual_dsp_stress_'))
    src, shared = directory / 'stress.cpp', directory / 'stress.so'
    src.write_text(code)
    compiler = os.environ.get('CXX', 'c++')
    options = ['-std=c++17', '-O2', '-shared', '-fPIC',
               '-fsanitize=undefined,float-cast-overflow', '-fno-sanitize-recover=all']
    subprocess.run([compiler, *options, str(src), '-o', str(shared)], check=True, capture_output=True, text=True)
    lib = ctypes.CDLL(str(shared))
    ptr = ctypes.POINTER(ctypes.c_double)
    lib.ex_new.argtypes = [ctypes.c_double]; lib.ex_new.restype = ctypes.c_void_p
    lib.ex_free.argtypes = [ctypes.c_void_p]
    lib.ex_set.argtypes = [ctypes.c_void_p, ctypes.c_char_p, ctypes.c_double]; lib.ex_set.restype = ctypes.c_int
    lib.ex_buffer.argtypes = [ctypes.c_void_p, ctypes.c_char_p, ptr, ctypes.c_int, ctypes.c_int]; lib.ex_buffer.restype = ctypes.c_int
    lib.ex_render.argtypes = [ctypes.c_void_p, ptr, ptr, ptr, ctypes.c_int]
    lib.ex_hash.restype = ctypes.c_char_p
    lib.stress_valid.argtypes = [ctypes.c_void_p]; lib.stress_valid.restype = ctypes.c_int
    for name in ['stress_invalid', 'stress_reads', 'stress_writes']:
        getattr(lib, name).restype = ctypes.c_longlong
    lib.stress_phase.argtypes = [ctypes.c_double]; lib.stress_phase.restype = ctypes.c_double
    assert lib.ex_hash().decode() == hashlib.sha256(source.encode()).hexdigest()
    ref._LIB = lib
    version = subprocess.run([compiler, '--version'], capture_output=True, text=True, check=True).stdout.splitlines()[0]
    return lib, {'compiler': version, 'flags': options, 'histories_checked': len(histories), 'data_arrays_checked': len(data)}


def main():
    started = time.perf_counter()
    lib, compilation = instrumented_library()
    fixture = ref.actual_material_fixture()
    # Fill all 32 legal slots by repeating the delivered original frame bank.
    for f in fixture:
        bank = f['wavetable'].reshape(11, 32, 2048).copy()
        for frame in range(f['frames'], 32):
            bank[:, frame] = bank[:, frame % f['frames']]
        f['wavetable'] = bank.reshape(-1)
    spectral = np.zeros((16, 32))
    for frame in range(16):
        spectral[frame, :8] = (1 / np.arange(1, 9)) * (0.2 + 0.8 * frame / 15)
    rng = np.random.default_rng(SEED)
    totals = {'render_calls': 0, 'samples_per_channel': 0, 'rendered_seconds': 0.,
              'peak_audio': 0., 'peak_source': 0., 'negative_frequency_samples': 0,
              'minimum_carrier_hz': 0., 'largest_phase': 0.}
    groups = []

    phase_inputs = [-1.25, -1., -.25, -1e-20, -np.nextafter(0., 1.),
                    0., np.nextafter(0., 1.), 1e-20, .25, 1., 1.25]
    phase_outputs = [lib.stress_phase(x) for x in phase_inputs]
    assert all(0 <= x < 1 for x in phase_outputs), 'Phase boundary regression'
    assert phase_outputs[3] == 0 and phase_outputs[4] == 0
    assert phase_outputs[0] == .75 and phase_outputs[2] == .75 and phase_outputs[-1] == .25
    groups.append({'name': 'signed phase wrapping stays within [0,1), including negative sub-epsilon values',
                   'passed': True, 'inputs': phase_inputs, 'outputs': phase_outputs,
                   'regression': 'Before the fix, matrix 44100 Hz, Wavetable A / Additive B, upper profile, sample 2271 produced phaseB=1.0. ec_phase(-1e-20) also returned 1.0. Both now stay in [0,1).'})

    def new_engine(sr, a=0, b=0):
        e = ref.Expanded(sr)
        e.set_params({**SCHEMA['defaults'], 'x_a_model': a, 'x_b_model': b,
                      'x_a_level': 1, 'x_b_level': 1, 'x_a_frames': 32,
                      'x_b_frames': 32, 'x_ready': 1})
        for side, f in zip('AB', fixture):
            e.set_buffer('wt' + side, f['wavetable'])
            e.set_buffer('partial' + side, f['partials'])
            e.set_buffer('source' + side, f['source'])
            e.set_buffer('spectral' + side, spectral.reshape(-1))
            e.set_params({'source_frames_' + side.lower(): len(f['source']),
                          'source_sr_' + side.lower(): f['sample_rate']})
        return e

    def signal(sr, seconds, hz=220, phase=0, corrupt=False):
        n = max(1, round(sr * seconds)); t = (np.arange(n) + phase) / sr
        x = np.zeros((n, 6)); x[:, 0] = hz
        x[:, 1] = (np.arange(n) % max(1, int(sr * .017)) == 0)
        x[:, 2] = np.sin(2 * np.pi * 13 * t)
        x[:, 3] = np.cos(2 * np.pi * 7 * t)
        x[:, 4] = .65 * np.sin(2 * np.pi * 110 * t) + .25 * np.sin(2 * np.pi * 330 * t)
        x[:, 5] = .65 * np.sin(2 * np.pi * 220 * t) + .25 * np.sin(2 * np.pi * 660 * t)
        if corrupt and n > 16:
            for channel in [0, 2, 3, 4, 5]:
                x[4:9, channel] = [np.nan, np.inf, -np.inf, 1e100, -1e100]
        return x

    def render(e, x, label):
        y, trace = e.render(x, True)
        assert np.isfinite(y).all(), (label, 'nonfinite output')
        assert all(np.isfinite(v).all() for v in trace.values()), (label, 'nonfinite trace')
        assert lib.stress_valid(e.ptr), (label, 'nonfinite History/Data state')
        assert lib.stress_invalid() == 0, (label, 'invalid numeric buffer index')
        assert np.max(abs(y[:, :2])) <= 2.000001, (label, 'audio bounds')
        assert np.max(abs(y[:, 2:])) <= 1.000001, (label, 'diagnostic/carrier bounds')
        for key in ['phaseA', 'phaseB']:
            assert np.min(trace[key]) >= 0 and np.max(trace[key]) < 1, (
                label, key, float(np.min(trace[key])), float(np.max(trace[key])),
                np.flatnonzero((trace[key] < 0) | (trace[key] >= 1)).tolist()[:8])
        for key in ['fadeA', 'fadeB']:
            assert np.min(trace[key]) >= -1e-12 and np.max(trace[key]) <= 1 + 1e-12, (label, key)
        totals['render_calls'] += 1
        totals['samples_per_channel'] += len(x)
        totals['rendered_seconds'] += len(x) / e.sample_rate
        totals['peak_audio'] = max(totals['peak_audio'], float(np.max(abs(y[:, :2]))))
        totals['peak_source'] = max(totals['peak_source'], float(np.max(abs(y[:, 2:4]))))
        totals['negative_frequency_samples'] += int(np.count_nonzero(trace['hzA'] < 0) + np.count_nonzero(trace['hzB'] < 0))
        totals['minimum_carrier_hz'] = min(totals['minimum_carrier_hz'], float(np.min(trace['hzA'])), float(np.min(trace['hzB'])))
        totals['largest_phase'] = max(totals['largest_phase'], float(np.max(trace['phaseA'])), float(np.max(trace['phaseB'])))
        return y

    def boundary(upper):
        values = {key: bound[1 if upper else 0] for key, bound in SCHEMA['schema'].items()}
        values.update(x_a_level=1, x_b_level=1, x_fm_ab=4, x_fm_ba=4,
                      x_pm_ab=1, x_pm_ba=1, x_feedback=1, x_index=1,
                      x_sync=2 if upper else 1, x_a_scan_input=1, x_b_scan_input=1)
        return values

    cases = 0
    for sr in RATES:
        for a in range(9):
            for b in range(9):
                e = new_engine(sr, a, b)
                for profile, settings in [('default', SCHEMA['defaults']), ('upper', boundary(True)), ('lower', boundary(False))]:
                    e.set_params({**settings, 'x_a_model': a, 'x_b_model': b,
                                  'x_a_level': 1, 'x_b_level': 1})
                    hz = [16.3516, 110, 440, 4186.009, 12000][(a * 9 + b) % 5]
                    render(e, signal(sr, .1, hz), ('matrix', sr, a, b, profile))
                    cases += 1
                e.close()
        print(json.dumps({'progress': 'all-pair matrix complete', 'sample_rate': sr, 'cases_so_far': cases}), flush=True)
    assert lib.stress_reads() == 0 and lib.stress_writes() == 0, 'Valid material matrix accessed outside its buffers'
    groups.append({'name': 'all 81 ordered source pairs with default and both boundary profiles at three rates',
                   'passed': True, 'cases': cases, 'seconds_per_case': .1,
                   'buffer_reads_outside_bounds': 0, 'buffer_writes_outside_bounds': 0})

    # Parameter churn deliberately includes changes faster than the source fade.
    changes = 0
    keys = list(SCHEMA['schema'])
    for sr in RATES:
        e = new_engine(sr)
        for step in range(240):
            selected = rng.choice(keys, size=24, replace=False)
            values = {}
            for key in selected:
                low, high, integer = SCHEMA['schema'][str(key)]
                branch = int(rng.integers(0, 3))
                v = low if branch == 0 else high if branch == 1 else float(rng.uniform(low, high))
                values[str(key)] = round(v) if integer else v
            values.update(x_a_model=step % 9, x_b_model=(step // 9) % 9,
                          sp_capture_a=step, sp_capture_b=step)
            e.set_params(values)
            seconds = [.002, .005, .01, .025][step % 4]
            render(e, signal(sr, seconds, float(rng.uniform(12, 14000)), corrupt=step % 31 == 0), ('churn', sr, step))
            changes += 1
        e.set_params({'x_ready': 0})
        y = render(e, signal(sr, .2), ('ready-fade', sr))
        assert np.max(abs(y[-max(1, int(sr * .02)):])) < 1e-12, 'Readiness fade failed to settle'
        e.set_params({**SCHEMA['defaults'], 'x_a_model': 0, 'x_b_level': 0,
                      'x_ready': 1, 'x_a_lfo_depth': 0, 'x_a_cents': 0})
        y = render(e, signal(sr, 1, 440), ('recovery', sr))
        frequency = ref.peak_frequency(y[-int(sr * .5):, 4], sr)
        assert abs(frequency - 440) <= 2.1, ('Recovery pitch', sr, frequency)
        e.close()
    groups.append({'name': 'rapid seeded parameter/method changes, invalid audio/CV containment and clean-pitch recovery',
                   'passed': True, 'parameter_batches': changes, 'values_per_batch': 24,
                   'update_periods_ms': [2, 5, 10, 25], 'seed': SEED, 'recovered_carrier_hz': 440})
    assert lib.stress_reads() == 0 and lib.stress_writes() == 0, 'Valid material parameter churn accessed outside its buffers'
    print(json.dumps({'progress': 'parameter churn complete', 'batches': changes}), flush=True)

    edge_cases = 0
    missing_accesses = {'reads': 0, 'writes': 0}
    for sr in RATES:
        outside_before = (lib.stress_reads(), lib.stress_writes())
        e = new_engine(sr, 8, 8)
        e.set_params({**boundary(True), 'x_a_model': 8, 'x_b_model': 8})
        for length in [0, 1, 2, 3, 4, 31, 32, 33, 127]:
            samples = np.sin(np.arange(length) * .31)
            for side in 'AB':
                e.set_buffer('source' + side, samples)
                e.set_params({'source_frames_' + side.lower(): 28800000,
                              'source_sr_' + side.lower(): 384000 if side == 'A' else 8000})
            render(e, signal(sr, .05, 4186.009), ('short-sample', sr, length))
            edge_cases += 1
        e.close()
        assert outside_before == (lib.stress_reads(), lib.stress_writes()), 'Short samples or frame boundaries accessed outside their buffers'
        e = new_engine(sr, 1, 1)
        for count in [1, 2, 31, 32]:
            for nav in [0, 1]:
                for end in [0, 1]:
                    settings = {}
                    for side in 'ab':
                        settings.update({f'x_{side}_frames': count, f'x_{side}_navigation': nav,
                                         f'x_{side}_position': end, f'x_{side}_column': end,
                                         f'x_{side}_row': end, f'x_{side}_interp': end})
                    e.set_params(settings)
                    render(e, signal(sr, .025, 12000), ('table-boundary', sr, count, nav, end))
                    edge_cases += 1
        e.close()
        assert outside_before == (lib.stress_reads(), lib.stress_writes()), 'Wavetable boundaries accessed outside their buffers'
        # Missing material must not produce invalid state even with x_ready set.
        # This is a containment exercise; the real manager holds x_ready low.
        e = new_engine(sr, 1, 7)
        for name in ['wtA', 'wtB', 'partialA', 'partialB', 'sourceA', 'sourceB', 'spectralA', 'spectralB']:
            e.set_buffer(name, np.zeros((0, 4 if name.startswith('partial') else 1)))
        for mode in [1, 2, 3, 7, 8]:
            e.set_params({'x_a_model': mode, 'x_b_model': mode, 'sp_capture_a': mode, 'sp_capture_b': mode})
            render(e, signal(sr, .05, 440, corrupt=True), ('missing-material', sr, mode))
            edge_cases += 1
        e.close()
        missing_accesses['reads'] += lib.stress_reads() - outside_before[0]
        missing_accesses['writes'] += lib.stress_writes() - outside_before[1]
    groups.append({'name': 'short/missing samples, mismatched metadata, wavetable frame/grid endpoints and missing material',
                   'passed': True, 'cases': edge_cases,
                   'short_source_lengths': [0, 1, 2, 3, 4, 31, 32, 33, 127],
                   'source_rates_hz': [8000, 384000], 'wavetable_frame_counts': [1, 2, 31, 32],
                   'guarded_outside_reads': missing_accesses['reads'], 'guarded_outside_writes': missing_accesses['writes'],
                   'note': 'Out-of-range reads/writes occur only in deliberately missing buffers and use the translator\'s guarded fallback; native Gen buffer semantics are not executed.'})

    sustained = []
    for a, b in [(2, 2), (6, 6), (7, 7), (8, 8), (7, 8)]:
        sr = 96000; e = new_engine(sr, a, b)
        parameters = boundary(True)
        parameters.update(x_a_model=a, x_b_model=b, x_a_semitones=0, x_b_semitones=0,
                          x_a_cents=0, x_b_cents=0, x_ratio=1,
                          x_a_spectral_mode=0, x_b_spectral_mode=0,
                          x_a_grain_root=45, x_b_grain_root=57,
                          x_a_grain_pitch=0, x_b_grain_pitch=0,
                          x_a_pan=-.25, x_b_pan=.25)
        e.set_params(parameters)
        for block in range(10):
            e.set_params({'sp_capture_a': block + 1, 'sp_capture_b': block + 1})
            render(e, signal(sr, 1, 110, phase=block * sr), ('sustained', a, b, block))
        e.close(); sustained.append({'a': a, 'b': b, 'sample_rate': sr, 'seconds': 10})
        print(json.dumps({'progress': 'sustained pair complete', 'a': a, 'b': b}), flush=True)
    groups.append({'name': 'sustained high-load source pairs with maximum interaction, repeated triggers and captures',
                   'passed': True, 'cases': sustained})

    assert lib.stress_reads() == missing_accesses['reads'] and lib.stress_writes() == missing_accesses['writes'], 'Valid material sustained rendering accessed outside its buffers'

    assert totals['negative_frequency_samples'] > 0
    report = {
        'status': 'passed', 'scope': 'Instrumented same-source C++ numerical stress; not native Max execution.',
        'seed': SEED, 'sample_rates_hz': list(RATES), 'numpy_version': np.__version__,
        'compilation': compilation, 'checks': groups, 'totals': totals,
        'invalid_numeric_buffer_indices': lib.stress_invalid(),
        'wall_seconds': round(time.perf_counter() - started, 3),
        'performance_note': 'Wall time includes compilation, material generation and Python checks. It is not a Max CPU, realtime deadline, latency or audio-underrun benchmark.',
        'native_max_executed': False, 'memory_scope': 'UBSan and finite-index checks cover the translated reference. Outputs/traces are checked at every sample; all History/Data cells are checked after each render call. No claim about native Max/Gen memory behavior.',
        'not_tested': ['native Gen compilation', 'native Plaits/Warps binaries', 'device drivers or ES-8',
                       'native UI rendering', 'perceptual quality or alias rejection', 'real-time CPU/underruns'],
        'source_sha256': {name: hashlib.sha256((ROOT / name).read_bytes()).hexdigest()
                          for name in ['expanded_core_v061.genexpr', 'source/expanded_schema.json', 'oscillator_materials_v061.js',
                                       'source/verify_expanded_dsp.py', 'source/stress_dsp.py']}
    }
    destination = ROOT / 'verification_stress_dsp.json'
    destination.write_text(json.dumps(report, indent=2) + '\n')
    print(json.dumps({'status': 'passed', 'report': str(destination), **totals,
                      'wall_seconds': report['wall_seconds']}), flush=True)


if __name__ == '__main__':
    main()
