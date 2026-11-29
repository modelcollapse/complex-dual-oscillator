"""Mechanical C++ execution of the exact Gen source; not native Max execution."""
from pathlib import Path
import ctypes
import hashlib
import os
import subprocess
import tempfile

import numpy as np
import dsp_reference as reference
from build_sequencer_core import OUTPUT_NAMES

ROOT = Path(__file__).resolve().parents[1]


class Sequencer:
    library = None

    def __init__(self, sample_rate=48000):
        if Sequencer.library is None:
            source = (ROOT / 'sequencer_core.genexpr').read_text()
            inputs, traces = reference.INPUT_NAMES, reference.TRACE_NAMES
            try:
                # The generic translator has one inert adapter input. The
                # actual delivered Gen patch has zero signal inputs, and the
                # equation body never reads this adapter value.
                reference.INPUT_NAMES, reference.TRACE_NAMES = ('unused_adapter',), ()
                cpp = reference.translate_source(source, output_count=len(OUTPUT_NAMES))
                cpp += '\nextern "C" double sequencer_lcg_reference(double seed) { return seq_lcg(seed); }\n'
            finally:
                reference.INPUT_NAMES, reference.TRACE_NAMES = inputs, traces
            directory = Path(tempfile.gettempdir()) / 'dualosc_sequencer_reference' / hashlib.sha256(cpp.encode()).hexdigest()
            directory.mkdir(parents=True, exist_ok=True)
            src, shared = directory / 'sequence.cpp', directory / 'sequence.so'
            if not shared.is_file():
                src.write_text(cpp)
                process = subprocess.run([os.environ.get('CXX', 'c++'), '-std=c++17', '-O2', '-shared', '-fPIC', str(src), '-o', str(shared)], capture_output=True, text=True)
                assert process.returncode == 0, process.stderr
            library = ctypes.CDLL(str(shared))
            pointer, scalar = ctypes.c_void_p, ctypes.c_double
            library.core_new.argtypes, library.core_new.restype = [scalar], pointer
            library.core_free.argtypes = [pointer]
            library.core_set.argtypes, library.core_set.restype = [pointer, ctypes.c_char_p, scalar], ctypes.c_int
            library.core_render.argtypes = [pointer, ctypes.POINTER(scalar), ctypes.POINTER(scalar), ctypes.POINTER(scalar), ctypes.c_size_t]
            library.core_source_sha256.restype = ctypes.c_char_p
            library.sequencer_lcg_reference.argtypes = [scalar]
            library.sequencer_lcg_reference.restype = scalar
            assert library.core_source_sha256().decode() == hashlib.sha256(source.encode()).hexdigest()
            Sequencer.library = library
        self.sample_rate = sample_rate
        self.handle = self.library.core_new(sample_rate)

    def set(self, **values):
        for name, value in values.items():
            assert np.isfinite(value) and self.library.core_set(self.handle, name.encode(), float(value)), name
        return self

    def render(self, frames):
        adapter = np.zeros(frames, dtype=np.float64)
        result = np.empty((frames, len(OUTPUT_NAMES)), dtype=np.float64)
        pointer = ctypes.POINTER(ctypes.c_double)
        self.library.core_render(self.handle, adapter.ctypes.data_as(pointer), result.ctypes.data_as(pointer), None, frames)
        return result

    def lcg(self, seed):
        return self.library.sequencer_lcg_reference(float(seed))

    def close(self):
        if getattr(self, 'handle', None):
            self.library.core_free(self.handle)
            self.handle = None

    def __del__(self):
        self.close()
