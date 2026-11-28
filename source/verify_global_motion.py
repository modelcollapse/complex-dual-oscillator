#!/usr/bin/env python3
"""Execute the delivered global LFO and routing Gen equations offline.

Mechanical C++ translation verifies arithmetic, shared-source routing and base
history behavior. This is not the native Gen compiler or Plaits/Warps execution.
"""
from pathlib import Path
import ctypes
import hashlib
import json
import math
import os
import subprocess
import tempfile

import numpy as np
import dsp_reference as core_ref
import verify_expanded_dsp as expanded_ref
import global_motion_codegen as gm

ROOT = Path(__file__).resolve().parents[1]
CHECKS = []


def record(name, **details):
    CHECKS.append({'name': name, 'passed': True, **({'details': details} if details else {})})


class LFO:
    """Use the existing scalar translator on the exact shared six-output body."""
    lib = None

    def __init__(self, sr=48000):
        if LFO.lib is None:
            original_inputs, original_traces = core_ref.INPUT_NAMES, core_ref.TRACE_NAMES
            try:
                core_ref.INPUT_NAMES, core_ref.TRACE_NAMES = ('trigger','gate'), ()
                # The coupled reference ABI has seven output slots. The final
                # three constants are test-only padding after the exact source.
                source = (ROOT/'global_lfo.genexpr').read_text()
                cpp = core_ref.translate_source(source+'\nout7=0;\n')
            finally:
                core_ref.INPUT_NAMES, core_ref.TRACE_NAMES = original_inputs, original_traces
            directory = Path(tempfile.mkdtemp(prefix='global_lfo_reference_'))
            path, shared = directory/'global.cpp', directory/'global.so'
            path.write_text(cpp)
            result = subprocess.run([os.environ.get('CXX', 'c++'), '-std=c++17', '-O2', '-shared', '-fPIC', str(path), '-o', str(shared)], capture_output=True, text=True)
            assert result.returncode == 0, result.stderr
            lib = ctypes.CDLL(str(shared)); ptr = ctypes.c_void_p; double = ctypes.c_double
            dp = ctypes.POINTER(double)
            lib.core_new.argtypes = [double]; lib.core_new.restype = ptr
            lib.core_free.argtypes = [ptr]
            lib.core_set.argtypes = [ptr, ctypes.c_char_p, double]; lib.core_set.restype = ctypes.c_int
            lib.core_render.argtypes = [ptr, dp, dp, dp, ctypes.c_size_t]
            LFO.lib = lib
        self.sr, self.lib = sr, LFO.lib
        self.handle = self.lib.core_new(sr)

    def set(self, **values):
        for key, value in values.items():
            assert np.isfinite(value) and self.lib.core_set(self.handle, key.encode(), float(value)), key
        return self

    def render(self, count=None, trigger=None, gate=None):
        if count is None: count=len(trigger) if trigger is not None else len(gate)
        t=np.zeros(count) if trigger is None else np.asarray(trigger,dtype=np.float64)
        g=np.zeros(count) if gate is None else np.broadcast_to(np.asarray(gate,dtype=np.float64),count)
        x=np.ascontiguousarray(np.column_stack((t,g)));y=np.empty((len(x),7),dtype=np.float64)
        dp = ctypes.POINTER(ctypes.c_double)
        self.lib.core_render(self.handle, x.ctypes.data_as(dp), y.ctypes.data_as(dp), None, len(x))
        return y[:, :6]

    def close(self):
        if getattr(self,'handle',None):
            self.lib.core_free(self.handle); self.handle = None

    def __del__(self):
        self.close()


def measured_rate(phases, sr, warm=.2):
    increments = np.diff(phases[int(warm*sr):])
    increments[increments < 0] += 1
    return float(np.mean(increments)*sr)


def check_lfos():
    for sr in (44100, 48000, 96000):
        lfo = LFO(sr).set(gm_lfo1_rate=3.1, gm_lfo2_rate=.7)
        y = lfo.render(int(sr*.6))
        assert np.isfinite(y).all() and np.max(abs(y[:, :2])) <= 1
        assert np.all((y[:, 2:4] >= 0) & (y[:, 2:4] < 1))
        assert abs(measured_rate(y[:, 2], sr)-3.1) < 1e-9
        assert abs(measured_rate(y[:, 3], sr)-.7) < 1e-9
        lfo.close()
    record('Two independent shared oscillators preserve their rates and finite bipolar/phase bounds across sample rates')

    for index, division in enumerate(gm.SPEC['divisions']):
        lfo = LFO().set(gm_tempo=123, gm_lfo1_sync=1, gm_lfo1_division=index)
        y = lfo.render(24000)
        expected = 123/(60*division['beats'])
        assert abs(measured_rate(y[:, 2], 48000)-expected) < 1e-8, division
        lfo.close()
    record('All nine tempo divisions, including triplets, use the declared beats at 123 BPM')

    for wave in range(len(gm.SPEC['waveforms'])):
        lfo = LFO().set(gm_lfo1_wave=wave, gm_lfo1_rate=8, gm_lfo2_wave=wave, gm_lfo2_rate=8)
        y = lfo.render(48000)
        assert np.isfinite(y).all() and np.max(abs(y[:, :2])) <= 1
        phase = y[:, 2]
        if wave == 0: expected = np.sin(2*np.pi*phase)
        elif wave == 1: expected = 1-4*abs(phase-.5)
        elif wave == 2: expected = 2*phase-1
        elif wave == 3: expected = 1-2*phase
        elif wave == 4: expected = np.where(phase < .5, 1, -1)
        elif wave == 5:
            wraps = np.flatnonzero(np.diff(phase) < 0)+1
            changes = np.flatnonzero(np.diff(y[:, 0]) != 0)+1
            assert np.array_equal(wraps, changes)
            assert len(np.unique(y[:, 0])) >= 7
            assert not np.array_equal(y[:, 0], y[:, 1]), 'Each LFO needs an independent deterministic random stream'
            expected = y[:, 0]
        else:
            cycles=np.cumsum(np.r_[0,np.diff(phase)<0])
            def random(cycle,seed):
                raw=math.sin(cycle*12.9898+seed*78.233)*43758.5453
                return 2*(raw-math.floor(raw))-1
            first=np.array([random(int(c),1) for c in cycles]);following=np.array([random((int(c)+1)%1048576,1) for c in cycles])
            blend=phase*phase*(3-2*phase);expected=first+(following-first)*blend
            assert np.max(abs(np.diff(y[:,0])))<.003
            assert not np.array_equal(y[:,0],y[:,1])
        assert np.max(abs(y[:, 0]-expected)) < 1e-12
        if wave == 5:
            again = LFO().set(gm_lfo1_wave=wave, gm_lfo1_rate=8, gm_lfo2_wave=wave, gm_lfo2_rate=8)
            assert np.array_equal(y, again.render(48000)); again.close()
        lfo.close()
    record('All seven waveforms match their phase equations; held and smooth random streams are independent and reproducible')

    lfo = LFO().set(gm_lfo1_rate=2, gm_lfo2_rate=2, gm_lfo1_retrigger=1)
    lfo.render(12000)
    trigger = np.ones(7200)
    y = lfo.render(trigger=trigger)
    assert y[0, 2] == 0 and .49 < y[0, 3] < .51
    assert .29 < y[-1, 2] < .31, 'A held trigger must not pin the phase at reset'
    lfo.render(1200)
    reset = lfo.render(trigger=np.ones(1))
    assert reset[0, 2] == 0
    lfo.close()
    lfo = LFO().set(gm_lfo1_wave=5, gm_lfo1_rate=8, gm_lfo1_retrigger=1)
    first = lfo.render(1)[0, 0]; lfo.render(14000)
    reset = lfo.render(trigger=np.ones(1))
    assert reset[0, 0] == first and reset[0, 2] == 0
    lfo.close()
    record('Retrigger is a rising-edge option per LFO; held notes advance and sample-and-hold resets to its seeded start')

    lfo = LFO()
    x = np.resize(np.array([np.nan, np.inf, -np.inf, 0., 1.]), 1000)
    y = lfo.render(trigger=x)
    assert np.isfinite(y).all()
    lfo.close()
    record('Nonfinite trigger inputs cannot contaminate oscillator phases or outputs')


def extended_references():
    core_targets = [t for t in gm.SPEC['targets'] if t['key'] in core_ref.PARAMS and not t['key'].startswith('gm_')]
    expanded_schema = json.loads((ROOT/'source/expanded_schema.json').read_text())['schema']
    expanded_targets = [t for t in gm.SPEC['targets'] if t['key'] in expanded_schema]
    core_ref.TRACE_NAMES += tuple('s_'+t['key'] for t in core_targets)
    expanded_ref.TRACE_NAMES += ['s'+t['key'] for t in expanded_targets]
    # Each program compiles once with read-only traces of effective controls.
    assert core_ref._LIBRARY is None and expanded_ref._LIB is None
    return core_targets, expanded_targets


def check_new_sources():
    # Compare the delivered slew directly against its one-pole recurrence, using
    # an independently rendered raw square wave with exactly the same phase.
    raw=LFO().set(gm_lfo1_wave=4,gm_lfo1_rate=8)
    smooth=LFO().set(gm_lfo1_wave=4,gm_lfo1_rate=8,gm_lfo1_slew=100)
    a=raw.render(18000)[:,0];b=smooth.render(18000)[:,0]
    alpha=1-math.exp(-1000/(48000*100));expected=np.empty(len(a));expected[0]=a[0]
    for i in range(1,len(a)):expected[i]=expected[i-1]+alpha*(a[i]-expected[i-1])
    assert np.max(abs(b-expected))<1e-12 and np.max(abs(np.diff(b)))<=2*alpha+1e-12
    assert np.max(abs(np.diff(a)))==2
    raw.close();smooth.close()
    record('Slew follows its millisecond one-pole time constant and bounds square-wave transitions')

    for sr in (44100,48000,96000):
        e=LFO(sr).set(gm_env1_attack=20,gm_env1_decay=30,gm_env1_sustain=.25,gm_env1_release=40,
                      gm_env2_attack=40,gm_env2_decay=10,gm_env2_sustain=.6,gm_env2_release=80)
        held=e.render(int(sr*.1),gate=1)
        assert np.isfinite(held).all() and np.min(held[:,4:])>=0 and np.max(held[:,4:])<=1
        assert abs(held[int(sr*.02)-1,4]-1)<1e-10
        assert abs(held[-1,4]-.25)<1e-12 and abs(held[-1,5]-.6)<1e-12
        released=e.render(int(sr*.02),gate=0);last=released[-1,4]
        assert .12<last<.13 and np.max(np.diff(released[:,4]))<=0
        restarted=e.render(1,gate=1,trigger=np.ones(1))[0,4]
        assert abs(restarted-(last+(1-last)*1000/(sr*20)))<1e-12
        e.render(int(sr*.1),gate=1);tail=e.render(int(sr*.1),gate=0)
        assert np.max(abs(tail[-int(sr*.015):,4:]))==0
        e.close()
    record('Two independent ADSRs meet attack, sustain and release times across sample rates and retrigger continuously from the current level')


def expected_value(target, base, total):
    value = base*math.exp(math.log(target['high']/target['low'])*total) if target['scale'] == 'log' else base+target['span']*total
    return min(target['high'], max(target['low'], value))


def check_routes():
    core_targets, expanded_targets = extended_references()
    engines = [(core_ref.Core(192000), core_targets, 's_', 192000),
               (expanded_ref.engine(mode=0), expanded_targets, 's', 48000)]
    for engine, targets, prefix, sr in engines:
        x = np.zeros((int(sr*.15), 8)); x[:, 0] = 220; x[:, 3] = 1 if prefix == 's_' else 0
        x[:, 6], x[:, 7] = .75, -.4
        for target in targets:
            base = math.sqrt(target['low']*target['high']) if target['scale'] == 'log' else .5*(target['low']+target['high'])
            engine.set_params({target['key']: base,
                               'gm_route1_source': 1, 'gm_route1_target': target['id'], 'gm_route1_amount': .25,
                               'gm_route2_source': 2, 'gm_route2_target': target['id'], 'gm_route2_amount': -.1})
            y, traces = engine.render(x, traces=True)
            actual = traces[prefix+target['key']][-1]
            expected = expected_value(target, base, .25*.75+(-.1)*(-.4))
            assert np.isfinite(y).all() and abs(actual-expected) < max(1e-8, abs(expected)*1e-9), (target['key'], actual, expected)
        engine.close()
        record(('Coupled' if prefix == 's_' else 'Expanded')+' consumes the same two shared signals with summed independent signed route amounts and bounded linear/log scales', targets_executed=len(targets))

    # Two destinations from one source, and a second source acting at the same
    # time, must affect independent effective controls in the real core body.
    engine = core_ref.Core(192000)
    engine.set_params({'gm_route1_source': 1, 'gm_route1_target': gm.TARGETS['c_fold_a']['id'], 'gm_route1_amount': .2,
                       'gm_route2_source': 1, 'gm_route2_target': gm.TARGETS['c_fold_b']['id'], 'gm_route2_amount': -.1,
                       'gm_route3_source': 2, 'gm_route3_target': gm.TARGETS['c_detune']['id'], 'gm_route3_amount': .1,
                       'c_fold_b': 1})
    x = np.zeros((48000, 8)); x[:, 0] = 220; x[:, 3] = 1; x[:, 6] = 1; x[:, 7] = -.5
    _, traces = engine.render(x, traces=True)
    assert abs(traces['effective_fold_a'][-1]-.8) < 1e-9
    assert abs(traces['effective_fold_b'][-1]-.6) < 1e-9
    assert abs(traces['effective_base_detune'][-1]+5) < 1e-9
    for _ in range(8): engine.render(x)
    engine.set_params({'gm_route1_amount': 0, 'gm_route2_amount': 0, 'gm_route3_amount': 0})
    _, traces = engine.render(x, traces=True)
    assert abs(traces['effective_fold_a'][-1]) < 1e-9
    assert abs(traces['effective_fold_b'][-1]-1) < 1e-9
    assert abs(traces['effective_base_detune'][-1]) < 1e-9
    engine.close()
    record('One source drives multiple destinations independently; disabling sustained modulation restores unchanged bases without drift')

    for constructor, prefix, sr, keys in [
            (lambda: core_ref.Core(192000), 's_', 192000, ('c_fold_a', 'c_ratio')),
            (lambda: expanded_ref.engine(mode=0), 's', 48000, ('x_a_position', 'x_ratio'))]:
        engine = constructor()
        x = np.zeros((int(sr*.15), 8)); x[:, 0] = 220
        if prefix == 's_':x[:, 3] = 1
        for key in keys:
            target = gm.TARGETS[key]
            base = math.sqrt(target['low']*target['high']) if target['scale'] == 'log' else .5*(target['low']+target['high'])
            settings = {key: base}
            for route in range(1, 9):
                settings.update({f'gm_route{route}_source': 2,
                                 f'gm_route{route}_target': target['id'],
                                 f'gm_route{route}_amount': 1})
            engine.set_params(settings)
            for value, expected in [(100000, target['high']), (-100000, target['low'])]:
                x[:, 7] = value
                y, traces = engine.render(x, traces=True)
                assert np.isfinite(y).all()
                assert abs(traces[prefix+key][-1]-expected) < 1e-9, (key, value)
        engine.close()
    record('All eight route rows work together; large finite LFO inputs clamp before linear/log targets saturate at both safe endpoints')

    for constructor, columns in [(lambda: core_ref.Core(192000), 6), (lambda: expanded_ref.engine(mode=0), 6)]:
        a, b = constructor(), constructor()
        x = np.zeros((12000, columns)); x[:, 0] = 220
        if isinstance(a, core_ref.Core):x[:, 3] = 1
        b.set_params({'gm_route1_source': 2, 'gm_route1_target': 0, 'gm_route1_amount': 1})
        full = np.pad(x, ((0, 0), (0, 2))); full[:, 6:] = np.column_stack((np.linspace(-1, 1, len(x)), np.linspace(1, -1, len(x))))
        assert np.array_equal(a.render(x), b.render(full)), 'Off destinations must be exactly neutral despite moving LFO signals'
        a.close(); b.close()
        a, b = constructor(), constructor()
        assert np.array_equal(a.render(x), b.render(np.pad(x, ((0, 0), (0, 2))))), 'Missing new inputs must be zero, preserving legacy callers'
        a.close(); b.close()
    record('Off routes are bit-identically neutral and legacy six-input callers equal explicit zero-LFO inputs in both engines')

    for constructor,key,prefix,sr in [
            (lambda:core_ref.Core(192000),'c_fold_a','s_',192000),
            (lambda:expanded_ref.engine(mode=1),'x_a_position','s',48000)]:
        e=constructor();t=gm.TARGETS[key];base=.4*(t['high']-t['low'])+t['low']
        e.set_params({key:base,'gm_route1_source':3,'gm_route1_target':t['id'],'gm_route1_amount':.2,
                      'gm_route2_source':4,'gm_route2_target':t['id'],'gm_route2_amount':-.1})
        x=np.zeros((int(sr*.15),10));x[:,0]=220;x[:,3]=1 if prefix=='s_' else 0;x[:,8]=.6;x[:,9]=.25
        def actual():return e.render(x,traces=True)[1][prefix+key][-1]
        expected=expected_value(t,base,.2*.6-.1*.25)
        assert abs(actual()-expected)<1e-9
        e.set_params({'gm_route1_enabled':0});assert abs(actual()-expected_value(t,base,-.1*.25))<1e-9
        e.set_params({'gm_bypass':1});assert abs(actual()-base)<1e-9
        e.set_params({'gm_route1_enabled':1,'gm_bypass':0});assert abs(actual()-expected)<1e-9
        x[:,8:]=[-10,10];assert abs(actual()-expected_value(t,base,-.1))<1e-9
        e.close()
    record('Both engines consume unipolar envelopes, retain signed route amounts through row/global bypass and restore the same effective controls')


def main():
    check_lfos();check_new_sources();check_routes()
    files = ['global_lfo.genexpr', 'global_lfo.gendsp', 'coupled_core.genexpr', 'expanded_core_v061.genexpr',
             'source/global_motion_spec.json', 'source/global_motion_codegen.py', 'source/build_global_lfo.py',
             'source/dsp_reference.py', 'source/verify_expanded_dsp.py', 'source/verify_global_motion.py']
    report = {'status': 'passed', 'version': '0.8.0',
              'scope': 'Exact delivered Gen arithmetic mechanically translated to C++; not native Max/Gen, host oversampling, Plaits/Warps or perceptual listening.',
              'checks': CHECKS, 'source_sha256': {name: hashlib.sha256((ROOT/name).read_bytes()).hexdigest() for name in files}}
    (ROOT/'verification_global_motion.json').write_text(json.dumps(report, indent=2)+'\n')
    print(json.dumps(report))


if __name__ == '__main__':
    main()
