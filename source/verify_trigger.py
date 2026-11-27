"""Offline event checks of the actual legacy_trigger.genexpr scalar body.

Uses the core's restricted mechanical C++ translator. Six unused zero outputs
are appended to match that translator's fixed seven-output ABI; no event/state
equations are rewritten. This is not the native Gen compiler or a test of the
unknown native poly~ resampler delay.
"""
from __future__ import annotations
import ctypes
import hashlib
import json
import os
import shutil
import subprocess
import tempfile
from pathlib import Path
import numpy as np
import dsp_reference

ROOT = Path(__file__).resolve().parents[1]


def compiled_conditioner():
    source = (ROOT/'legacy_trigger.genexpr').read_text()
    augmented = source + '\n' + '\n'.join(f'out{i} = 0;' for i in range(2, 8))
    saved = dsp_reference.TRACE_NAMES
    dsp_reference.TRACE_NAMES = ()
    try:
        cpp = dsp_reference.translate_source(augmented)
    finally:
        dsp_reference.TRACE_NAMES = saved
    digest = hashlib.sha256(cpp.encode()).hexdigest()
    cache = Path(tempfile.gettempdir())/'dual_trigger_reference'/digest
    cache.mkdir(parents=True, exist_ok=True)
    cpp_path = cache/'trigger.cpp'
    library_path = cache/'trigger.so'
    if not library_path.exists():
        cpp_path.write_text(cpp)
        compiler = os.environ.get('CXX') or shutil.which('c++') or shutil.which('g++')
        if not compiler:
            raise RuntimeError('C++17 compiler required')
        subprocess.run([compiler, '-std=c++17', '-O3', '-fPIC', '-shared',
                        str(cpp_path), '-o', str(library_path)], check=True, capture_output=True, text=True)
    lib = ctypes.CDLL(str(library_path))
    ptr = ctypes.POINTER(ctypes.c_double)
    lib.core_new.argtypes, lib.core_new.restype = [ctypes.c_double], ctypes.c_void_p
    lib.core_free.argtypes, lib.core_free.restype = [ctypes.c_void_p], None
    lib.core_render.argtypes = [ctypes.c_void_p, ptr, ptr, ptr, ctypes.c_size_t]
    lib.core_render.restype = None
    lib.core_source_sha256.argtypes, lib.core_source_sha256.restype = [], ctypes.c_char_p
    assert lib.core_source_sha256().decode() == hashlib.sha256(augmented.encode()).hexdigest()

    def render(fs, inputs):
        data = np.zeros((len(inputs), len(dsp_reference.INPUT_NAMES)), dtype=np.float64)
        data[:, :2] = inputs
        outputs = np.zeros((len(inputs), 7), dtype=np.float64)
        handle = lib.core_new(fs)
        try:
            lib.core_render(handle, data.ctypes.data_as(ptr), outputs.ctypes.data_as(ptr), None, len(data))
        finally:
            lib.core_free(handle)
        return outputs[:, 0]

    return render, hashlib.sha256(source.encode()).hexdigest()


def events(output):
    assert np.all(np.isfinite(output))
    assert set(np.unique(output)).issubset({0, 1})
    return np.flatnonzero(output > .5).tolist()


def main():
    render, digest = compiled_conditioner()
    checks = []
    for fs in [44100, 48000, 96000]:
        manual_at = round(.01 * fs)
        for milliseconds in range(10):
            inputs = np.zeros((round(.06 * fs), 2))
            inputs[manual_at, 0] = 1
            inputs[manual_at + round(milliseconds * fs / 1000), 1] = 1
            actual = events(render(fs, inputs))
            assert actual == [manual_at], (fs, milliseconds, actual)
        checks.append({'sample_rate': fs, 'case': 'Manual plus delayed reset-clock edge',
                       'delays_ms': list(range(10)), 'status': 'passed'})

        # No fresh returned clock edge exists when a HIT restarts an already-high
        # pulse quarter-cycle. The manual event must still excite the legacy voice.
        inputs = np.zeros((round(.04 * fs), 2))
        inputs[manual_at, 0] = 1
        assert events(render(fs, inputs)) == [manual_at]
        checks.append({'sample_rate': fs, 'case': 'HIT while pulse gate already high', 'status': 'passed'})

        # Separate very fast manual events remain distinct inside the clock-only
        # 10ms holdoff. A reset-clock return after the last event is suppressed.
        inputs = np.zeros((round(.04 * fs), 2))
        manual_samples = [manual_at + round(ms * fs / 1000) for ms in [0, 1, 2, 4, 7]]
        inputs[manual_samples, 0] = 1
        inputs[manual_at + round(.009 * fs), 1] = 1
        assert events(render(fs, inputs)) == manual_samples
        checks.append({'sample_rate': fs, 'case': 'Rapid distinct manual events',
                       'manual_spacing_ms': [0, 1, 2, 4, 7], 'status': 'passed'})

        inputs = np.zeros((round(1.1 * fs), 2))
        clock_samples = [round((.02 + i / 8) * fs) for i in range(9)]
        inputs[clock_samples, 1] = 1
        assert events(render(fs, inputs)) == clock_samples
        checks.append({'sample_rate': fs, 'case': 'Ordinary 8Hz clock',
                       'expected_events': len(clock_samples), 'status': 'passed'})

        inputs = np.zeros((round(.05 * fs), 2))
        inputs[manual_at, 0] = 1
        restored_clock = manual_at + round(.02 * fs)
        inputs[restored_clock, 1] = 1
        assert events(render(fs, inputs)) == [manual_at, restored_clock]
        checks.append({'sample_rate': fs, 'case': 'Clock resumes after holdoff', 'status': 'passed'})

    report = {'status': 'passed', 'scope': 'Same-source scalar C++ event simulation',
              'gen_compiler_executed': False, 'native_poly_resampling_executed': False,
              'source_sha256': digest, 'check_groups': len(checks), 'checks': checks,
              'remaining_boundary': 'Native manual-click-to-returned-gate latency must remain within 10 ms; measure in Max at target audio settings.'}
    (ROOT/'verification_trigger.json').write_text(json.dumps(report, indent=2)+'\n')
    print(json.dumps(report, indent=2))


if __name__ == '__main__':
    main()
