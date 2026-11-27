#!/usr/bin/env python3
"""Mechanical numerical runner for the project's flux_input.genexpr only.

The source's function bodies, equations, branches and final History writes are
translated to scalar C++ with explicit local-variable declarations. This is not
Max, a Gen compiler, or a generic Gen emulator. It does not reproduce scheduling,
audio drivers, audio buffers or external hardware. Four input samples produce
the twelve source outputs at the specified host sample rate.
"""
from __future__ import annotations

import ctypes
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile

import numpy as np


ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / 'flux_input.genexpr'
CONTRACT = json.loads((ROOT / 'source/flux_dsp_contract.json').read_text())
PARAMETERS = CONTRACT['parameters']
INPUTS = CONTRACT['inputs']
OUTPUTS = CONTRACT['outputs']
_LIBRARY = None


def assigned_names(text):
    return set(re.findall(r'^\s*([A-Za-z_]\w*)\s*=(?!=)', text, re.M))


def builtins(text):
    for name in ('min', 'max', 'clamp', 'abs'):
        text = re.sub(r'\b' + name + r'\s*\(', 'ref_' + name + '(', text)
    return text


def translate(source):
    clean = re.sub(r'/\*.*?\*/', '', source, flags=re.S)
    clean = re.sub(r'//[^\n]*', '', clean)
    functions, cursor = [], 0
    pattern = re.compile(r'\s*([A-Za-z_]\w*)\s*\(([A-Za-z0-9_,\s]*)\)\s*\{')
    while True:
        match = pattern.match(clean, cursor)
        if not match:
            break
        name, arguments = match.groups()
        arguments = [part.strip() for part in arguments.split(',') if part.strip()]
        begin, depth, end = match.end(), 1, match.end()
        while end < len(clean) and depth:
            depth += (clean[end] == '{') - (clean[end] == '}')
            end += 1
        if depth:
            raise ValueError('Unclosed source function ' + name)
        body = clean[begin:end-1]
        variables = sorted(assigned_names(body) - set(arguments))
        declarations = '\n'.join('    double ' + v + ' = 0.;' for v in variables)
        signature = ', '.join('double ' + a for a in arguments)
        functions.append(f'inline double {name}({signature}) {{\n{declarations}\n{builtins(body)}\n}}')
        cursor = end
    main = clean[cursor:]
    param_re = re.compile(r'^\s*Param\s+(\w+)\(([-+.0-9eE]+),\s*min=([-+.0-9eE]+),\s*max=([-+.0-9eE]+)\);', re.M)
    history_re = re.compile(r'^\s*History\s+(\w+)\(([-+.0-9eE]+)\);', re.M)
    params = [m.groups() for m in param_re.finditer(main)]
    histories = [m.groups() for m in history_re.finditer(main)]
    assert {row[0] for row in params} == set(PARAMETERS), 'Contract/source parameter mismatch'
    for name, default, lo, hi in params:
        assert dict(default=float(default), min=float(lo), max=float(hi)) == PARAMETERS[name]
    main = history_re.sub('', param_re.sub('', main))
    if re.search(r'\b(?:History|Param)\b', main):
        raise ValueError('Untranslated declaration; update the restricted runner explicitly')
    input_names = [f'in{i+1}' for i in range(len(INPUTS))]
    assert set(re.findall(r'\bin\d+\b', main)) == set(input_names)
    assert set(re.findall(r'\bout\d+\b', main)) == {f'out{i+1}' for i in range(len(OUTPUTS))}
    declared = set(input_names) | {'samplerate'} | {p[0] for p in params} | {h[0] for h in histories}
    locals_ = sorted(assigned_names(main) - declared)
    fields = '\n'.join(f'    double {name} = {initial};' for name, initial, *_ in params + histories)
    declarations = '\n'.join(f'        double {name} = 0.;' for name in locals_)
    setters = '\n'.join(f'        if (std::strcmp(name, "{name}") == 0) {{ {name} = ref_clamp(value, {lo}, {hi}); return 1; }}'
                        for name, initial, lo, hi in params)
    history_setters = '\n'.join(f'        if (std::strcmp(name, "{name}") == 0) {{ {name} = value; return 1; }}'
                                for name, initial in histories)
    outputs = '\n'.join(f'        output[{i}] = out{i+1};' for i in range(len(OUTPUTS)))
    signature = ', '.join(f'double {name}' for name in input_names)
    arguments = ', '.join(f'input[{len(INPUTS)} * i + {j}]' for j in range(len(INPUTS)))
    digest = hashlib.sha256(source.encode()).hexdigest()
    return f'''// Generated directly from flux_input.genexpr, SHA256 {digest}.
#include <cmath>
#include <cstddef>
#include <cstring>
using std::exp; using std::pow;
inline double ref_min(double a, double b) {{ return a < b ? a : b; }}
inline double ref_max(double a, double b) {{ return a > b ? a : b; }}
inline double ref_clamp(double x, double lo, double hi) {{ return ref_min(hi, ref_max(lo, x)); }}
inline double ref_abs(double x) {{ return std::abs(x); }}
{chr(10).join(functions)}
struct FluxReference {{
    double samplerate;
{fields}
    explicit FluxReference(double rate) : samplerate(rate) {{}}
    int set(const char* name, double value) {{
{setters}
        return 0;
    }}
    int seed_history(const char* name, double value) {{
{history_setters}
        return 0;
    }}
    void step({signature}, double* output) {{
{declarations}
{builtins(main)}
{outputs}
    }}
}};
extern "C" {{
    void* flux_new(double rate) {{ return new FluxReference(rate); }}
    void flux_free(void* handle) {{ delete static_cast<FluxReference*>(handle); }}
    int flux_set(void* handle, const char* name, double value) {{ return static_cast<FluxReference*>(handle)->set(name, value); }}
    int flux_seed_history(void* handle, const char* name, double value) {{ return static_cast<FluxReference*>(handle)->seed_history(name, value); }}
    const char* flux_source_sha256() {{ return "{digest}"; }}
    void flux_render(void* handle, const double* input, double* output, std::size_t count) {{
        auto* core = static_cast<FluxReference*>(handle);
        for (std::size_t i = 0; i < count; i++) {{
            core->step({arguments}, output + {len(OUTPUTS)} * i);
        }}
    }}
}}
'''


def library():
    global _LIBRARY
    if _LIBRARY is not None:
        return _LIBRARY
    cpp = translate(SOURCE.read_text())
    digest = hashlib.sha256(cpp.encode()).hexdigest()
    cache = Path(tempfile.gettempdir()) / 'dual_oscillator_flux_reference' / digest
    cache.mkdir(parents=True, exist_ok=True)
    cpp_path, lib_path = cache / 'flux_reference.cpp', cache / 'libflux_reference.so'
    if not lib_path.exists():
        cpp_path.write_text(cpp)
        compiler = os.environ.get('CXX') or shutil.which('c++') or shutil.which('g++')
        if not compiler:
            raise RuntimeError('The offline reference needs a C++17 compiler.')
        subprocess.run([compiler, '-std=c++17', '-O3', '-fPIC', '-shared', str(cpp_path), '-o', str(lib_path)],
                       check=True, capture_output=True, text=True)
    lib = ctypes.CDLL(str(lib_path))
    pointer, double_ptr = ctypes.c_void_p, ctypes.POINTER(ctypes.c_double)
    lib.flux_new.argtypes, lib.flux_new.restype = [ctypes.c_double], pointer
    lib.flux_free.argtypes, lib.flux_free.restype = [pointer], None
    for name in ['flux_set', 'flux_seed_history']:
        function = getattr(lib, name)
        function.argtypes, function.restype = [pointer, ctypes.c_char_p, ctypes.c_double], ctypes.c_int
    lib.flux_render.argtypes, lib.flux_render.restype = [pointer, double_ptr, double_ptr, ctypes.c_size_t], None
    lib.flux_source_sha256.argtypes, lib.flux_source_sha256.restype = [], ctypes.c_char_p
    assert lib.flux_source_sha256().decode() == hashlib.sha256(SOURCE.read_bytes()).hexdigest()
    _LIBRARY = lib
    return lib


class Flux:
    def __init__(self, sample_rate=48000):
        sample_rate = float(sample_rate)
        if not np.isfinite(sample_rate) or not 8000 <= sample_rate <= 384000:
            raise ValueError('Reference sample rate must be finite and between 8 and 384 kHz.')
        self.lib = library()
        self.handle = self.lib.flux_new(sample_rate)
        self.sample_rate = sample_rate

    def close(self):
        if getattr(self, 'handle', None):
            self.lib.flux_free(self.handle)
            self.handle = None

    def __del__(self):
        self.close()

    def set_params(self, values):
        checked = {}
        for key, value in values.items():
            if key not in PARAMETERS:
                raise KeyError(key)
            value = float(value)
            if not np.isfinite(value):
                raise ValueError('Reference parameter must be finite: ' + key)
            checked[key] = value
        for key, value in checked.items():
            if not self.lib.flux_set(self.handle, key.encode(), value):
                raise KeyError(key)
        return self

    def seed_history_for_test(self, key, value):
        """Set a declared History for a boundary test; not a native Gen API."""
        value = float(value)
        if not np.isfinite(value):
            raise ValueError('Test state must be finite')
        if not self.lib.flux_seed_history(self.handle, key.encode(), value):
            raise KeyError(key)
        return self

    def render(self, samples):
        if not self.handle:
            raise RuntimeError('Reference has been closed')
        samples = np.ascontiguousarray(samples, dtype=np.float64)
        if samples.ndim != 2 or samples.shape[1] != len(INPUTS):
            raise ValueError(f'Input must have {len(INPUTS)} sample columns')
        # Do not reject nonfinite ADC inputs: the source's own guards are tested.
        result = np.empty((len(samples), len(OUTPUTS)), dtype=np.float64)
        double_ptr = ctypes.POINTER(ctypes.c_double)
        self.lib.flux_render(self.handle, samples.ctypes.data_as(double_ptr),
                             result.ctypes.data_as(double_ptr), len(samples))
        return result

