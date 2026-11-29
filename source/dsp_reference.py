#!/usr/bin/env python3
"""Numerically execute the exact scalar body of coupled_core.genexpr.

This is a restricted, mechanical GenExpr-to-C++ translator for THIS source.
It is not Max, the Gen compiler, or an emulator for arbitrary Gen patchers.
The generated reference uses double precision; Max's internal implementation
and poly~ resampling must still be checked in native Max on the target OS.

Dependencies: Python 3, numpy, and a C++17 compiler (CXX, c++, or g++).
Render inputs are N x 10 INTERNAL-rate samples: Hz, gate, trigger, velocity,
gesture 1, gesture 2, shared LFO 1, shared LFO 2, shared envelopes 1/2. Legacy N x 4, N x 6 and N x 8
arrays are accepted with missing gestures/LFO signals set to zero.
No input/output resampler is hidden in this runner.

Example:
    from dsp_reference import Core
    core = Core(sample_rate=192000)
    core.set_params({'mode': 1, 'c_wave_a': 2})
    outputs, traces = core.render(inputs, traces=True)
"""
from __future__ import annotations
from pathlib import Path
import ctypes
import hashlib
import json
import os
import re
import shutil
import subprocess
import tempfile
import numpy as np

ROOT = Path(__file__).resolve().parents[1]
SOURCE_PATH = ROOT / 'coupled_core.genexpr'
CONTRACT = json.loads((ROOT / 'source' / 'core_parameter_contract.json').read_text()) if (ROOT / 'source' / 'core_parameter_contract.json').exists() else None
PARAMS = dict(CONTRACT['parameters']) if CONTRACT else {}
PARAMS.update(CONTRACT.get('runtime_parameters', {}) if CONTRACT else {})
INPUT_NAMES = tuple(CONTRACT['inputs']) if CONTRACT else ()
TRACE_NAMES = tuple(CONTRACT['traces']) if CONTRACT else ()
OUTPUT_NAMES = tuple(CONTRACT['outputs']) if CONTRACT else ()
_LIBRARY = None


def _assigned_names(body):
    return set(re.findall(r'^\s*([A-Za-z_]\w*)\s*=(?!=)', body, re.M))


def _rewrite_builtins(code):
    for name in ('min', 'max', 'clamp', 'abs'):
        code = re.sub(r'\b' + name + r'\s*\(', 'ref_' + name + '(', code)
    return code


def translate_source(source: str, output_count=None) -> str:
    """Translate shared function bodies, declarations and scalar sample body.

    History writes must occur in the final STATE COMMITS block and must not
    affect another history read afterward. This discipline makes ordinary
    scalar execution match Gen's one-sample history semantics.
    """
    clean = re.sub(r'/\*.*?\*/', '', source, flags=re.S)
    clean = re.sub(r'//[^\n]*', '', clean)
    functions = []
    cursor = 0
    function_pattern = re.compile(r'\s*([A-Za-z_]\w*)\s*\(([A-Za-z0-9_,\s]*)\)\s*\{')
    while True:
        m = function_pattern.match(clean, cursor)
        if not m:
            break
        name, args_text = m.groups()
        args = [arg.strip() for arg in args_text.split(',') if arg.strip()]
        begin = m.end()
        depth = 1
        end = begin
        while end < len(clean) and depth:
            depth += (clean[end] == '{') - (clean[end] == '}')
            end += 1
        if depth:
            raise ValueError(f'Unclosed GenExpr function {name}')
        body = clean[begin:end - 1]
        variables = sorted(_assigned_names(body) - set(args))
        declarations = '\n'.join(f'    double {v} = 0.0;' for v in variables)
        signature = ', '.join('double ' + arg for arg in args)
        functions.append(f'inline double {name}({signature}) {{\n{declarations}\n{_rewrite_builtins(body)}\n}}\n')
        cursor = end
    main = clean[cursor:]
    output_count = len(OUTPUT_NAMES) if output_count is None else int(output_count)
    actual_outputs = set(map(int, re.findall(r'\bout([0-9]+)\s*=', main)))
    if output_count < 1 or actual_outputs != set(range(1, output_count + 1)):
        raise ValueError(f'Output ABI does not match source: {output_count} slots, source {sorted(actual_outputs)}')
    parameters = []
    histories = []
    param_re = re.compile(r'^\s*Param\s+(\w+)\(([-+.0-9eE]+),\s*min=([-+.0-9eE]+),\s*max=([-+.0-9eE]+)\);', re.M)
    history_re = re.compile(r'^\s*History\s+(\w+)\(([-+.0-9eE]+)\);', re.M)
    for m in param_re.finditer(main):
        name, default, lo, hi = m.groups()
        parameters.append((name, default, lo, hi))
    for m in history_re.finditer(main):
        histories.append(m.groups())
    main = param_re.sub('', main)
    main = history_re.sub('', main)
    if re.search(r'\b(?:Param|History)\b', main):
        raise ValueError('Untranslated declaration; reference requires explicit extension.')
    declared = {'samplerate'} | {f'in{i+1}' for i in range(len(INPUT_NAMES))} | {p[0] for p in parameters} | {h[0] for h in histories}
    variables = sorted(_assigned_names(main) - declared)
    trace_missing = set(TRACE_NAMES) - set(variables) - declared
    if trace_missing:
        raise ValueError(f'Missing trace variables: {trace_missing}')
    fields = '\n'.join(f'    double {name} = {default};' for name, default, *_ in parameters + histories)
    locals_text = '\n'.join(f'        double {name} = 0.0;' for name in variables)
    setters = '\n'.join(f'        if (std::strcmp(name, "{name}") == 0) {{ {name} = ref_clamp(value, {lo}, {hi}); return 1; }}' for name, default, lo, hi in parameters)
    outputs = '\n'.join(f'        outputs[{i}] = out{i + 1};' for i in range(output_count))
    traces = '\n'.join(f'            traces[{i}] = {name};' for i, name in enumerate(TRACE_NAMES))
    input_signature = ', '.join(f'double in{i+1}' for i in range(len(INPUT_NAMES)))
    input_arguments = ', '.join(f'inputs[{len(INPUT_NAMES)}*i+{j}]' for j in range(len(INPUT_NAMES)))
    digest = hashlib.sha256(source.encode()).hexdigest()
    return f'''// Generated mechanically from coupled_core.genexpr. Do not hand edit.
// GenExpr SHA256: {digest}
#include <cmath>
#include <cstddef>
#include <cstring>
using std::sin; using std::exp; using std::pow; using std::floor; using std::ceil;
inline double ref_min(double a, double b) {{ return a < b ? a : b; }}
inline double ref_max(double a, double b) {{ return a > b ? a : b; }}
inline double ref_clamp(double x, double lo, double hi) {{ return ref_min(hi, ref_max(lo, x)); }}
inline double ref_abs(double x) {{ return std::abs(x); }}
{''.join(functions)}
struct RefCore {{
    double samplerate;
{fields}
    explicit RefCore(double sr) : samplerate(sr) {{}}
    int set_param(const char* name, double value) {{
{setters}
        return 0;
    }}
    void step({input_signature}, double* outputs, double* traces) {{
{locals_text}
{_rewrite_builtins(main)}
{outputs}
        if (traces) {{
{traces}
        }}
    }}
}};
extern "C" {{
    void* core_new(double rate) {{ return new RefCore(rate); }}
    void core_free(void* p) {{ delete static_cast<RefCore*>(p); }}
    int core_set(void* p, const char* name, double value) {{ return static_cast<RefCore*>(p)->set_param(name, value); }}
    const char* core_source_sha256() {{ return "{digest}"; }}
    void core_render(void* p, const double* inputs, double* outputs, double* traces, std::size_t n) {{
        RefCore* core = static_cast<RefCore*>(p);
        for (std::size_t i = 0; i < n; i++) {{
            core->step({input_arguments}, outputs+{output_count}*i, traces ? traces+{len(TRACE_NAMES)}*i : nullptr);
        }}
    }}
}}
'''


def build_reference():
    source = SOURCE_PATH.read_text()
    cpp = translate_source(source)
    digest = hashlib.sha256(cpp.encode()).hexdigest()
    cache = Path(tempfile.gettempdir()) / 'dual_oscillator_v03_reference' / digest
    cache.mkdir(parents=True, exist_ok=True)
    cpp_path = cache / 'coupled_reference.cpp'
    library_path = cache / 'libcoupled_reference.so'
    if not library_path.exists():
        cpp_path.write_text(cpp)
        compiler = os.environ.get('CXX') or shutil.which('c++') or shutil.which('g++')
        if not compiler:
            raise RuntimeError('A C++17 compiler is required for the numerical reference.')
        subprocess.run([compiler, '-std=c++17', '-O3', '-fPIC', '-shared', str(cpp_path), '-o', str(library_path)], check=True, capture_output=True, text=True)
    return library_path


def _library():
    global _LIBRARY
    if _LIBRARY is None:
        lib = ctypes.CDLL(str(build_reference()))
        pointer = ctypes.c_void_p
        double_pointer = ctypes.POINTER(ctypes.c_double)
        lib.core_new.argtypes = [ctypes.c_double]
        lib.core_new.restype = pointer
        lib.core_free.argtypes = [pointer]
        lib.core_free.restype = None
        lib.core_set.argtypes = [pointer, ctypes.c_char_p, ctypes.c_double]
        lib.core_set.restype = ctypes.c_int
        lib.core_render.argtypes = [pointer, double_pointer, double_pointer, double_pointer, ctypes.c_size_t]
        lib.core_render.restype = None
        lib.core_source_sha256.argtypes = []
        lib.core_source_sha256.restype = ctypes.c_char_p
        expected = hashlib.sha256(SOURCE_PATH.read_bytes()).hexdigest()
        if lib.core_source_sha256().decode() != expected:
            raise RuntimeError('Reference binary does not match the current GenExpr source.')
        _LIBRARY = lib
    return _LIBRARY


class Core:
    def __init__(self, sample_rate=192000):
        self.sample_rate = float(sample_rate)
        if not np.isfinite(self.sample_rate) or not 8000 <= self.sample_rate <= 1536000:
            raise ValueError('Internal sample rate must be finite and between 8kHz and 1.536MHz.')
        self.lib = _library()
        self.handle = self.lib.core_new(self.sample_rate)
        self.parameters = {name: p['default'] for name, p in PARAMS.items()}

    def close(self):
        if getattr(self, 'handle', None):
            self.lib.core_free(self.handle)
            self.handle = None

    def __del__(self):
        self.close()

    def set_params(self, values):
        checked = {}
        for name, value in values.items():
            if name not in PARAMS:
                raise KeyError(name)
            value = float(value)
            if not np.isfinite(value):
                raise ValueError(f'{name} must be finite')
            spec = PARAMS[name]
            checked[name] = min(spec['max'], max(spec['min'], value))
        for name, value in checked.items():
            if not self.lib.core_set(self.handle, name.encode(), value):
                raise KeyError(name)
            self.parameters[name] = value
        return self

    def render(self, inputs, traces=False):
        if not self.handle:
            raise RuntimeError('Core has been closed')
        data = np.ascontiguousarray(inputs, dtype=np.float64)
        if data.ndim != 2 or data.shape[1] not in (4, 6, 8, 10, 12, len(INPUT_NAMES)):
            raise ValueError(f'Inputs must be N x {len(INPUT_NAMES)} internal-rate samples, or legacy N x 4/N x 6/N x 8/N x 10/N x 12')
        if data.shape[1] < len(INPUT_NAMES):
            data = np.pad(data, ((0, 0), (0, len(INPUT_NAMES) - data.shape[1])))
        if not np.isfinite(data).all():
            raise ValueError('All input samples must be finite')
        outputs = np.empty((len(data), 7), dtype=np.float64)
        trace_data = np.empty((len(data), len(TRACE_NAMES)), dtype=np.float64) if traces else None
        ptr = ctypes.POINTER(ctypes.c_double)
        self.lib.core_render(self.handle, data.ctypes.data_as(ptr), outputs.ctypes.data_as(ptr),
                             trace_data.ctypes.data_as(ptr) if traces else None, len(data))
        if traces:
            return outputs, {name: trace_data[:, i] for i, name in enumerate(TRACE_NAMES)}
        return outputs


if __name__ == '__main__':
    core = Core()
    stimulus = np.zeros((192000, 4))
    stimulus[:, 0] = 110
    stimulus[:, 3] = 1
    audio, debug = core.render(stimulus, traces=True)
    print(json.dumps({'source_sha256': core.lib.core_source_sha256().decode(),
                      'internal_sample_rate': core.sample_rate,
                      'frames': len(audio), 'outputs': list(OUTPUT_NAMES),
                      'finite': bool(np.isfinite(audio).all()),
                      'stereo_difference_max': float(np.max(np.abs(audio[:, 0] - audio[:, 1]))),
                      'output_peak': float(np.max(np.abs(audio[:, :2]))),
                      'nominal_a_final': float(debug['nominal_a'][-1]),
                      'nominal_b_final': float(debug['nominal_b'][-1])}, indent=2))
