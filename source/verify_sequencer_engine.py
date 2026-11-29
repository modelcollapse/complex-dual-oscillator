"""Sample-domain acceptance of the exact delivered Gen sequencer equations."""
from pathlib import Path
import json
import numpy as np
from build_sequencer_core import code, OUTPUT_NAMES, SPEC
from sequencer_reference import Sequencer

ROOT = Path(__file__).resolve().parents[1]


def starts(y):
    return np.flatnonzero(np.r_[y[0, 8] > 0, np.diff(y[:, 8]) > .5])


def active(sr=48000, **params):
    return Sequencer(sr).set(seq_enabled=1, seq_active=1, seq_epoch=1, **params)


def check_sequence_engine():
    checks = []
    def record(name, **details):
        checks.append({'name': name, 'passed': True, **({'details': details} if details else {})})

    assert (ROOT / 'sequencer_core.genexpr').read_text() == code()
    patch = json.loads((ROOT / 'sequencer_core.gendsp').read_text())['patcher']
    box = next(b['box'] for b in patch['boxes'] if b['box']['maxclass'] == 'codebox')
    assert box['code'] == code() and box['numinlets'] == 0 and box['numoutlets'] == len(OUTPUT_NAMES) == 12
    for key in SPEC['schema']:
        assert 'Param ' + key + '(' in box['code']
    record('Exact regenerated Gen body has106 retained configuration parameters, zero signal inputs and12 authoritative outputs')

    max_error = 0
    for sr in (44100, 48000, 96000):
        for tempo in (30, 120, 137, 300):
            for swing in (0, .5, .75):
                e = active(sr, seq_tempo=tempo, seq_swing=swing)
                y = e.render(sr * 3)
                assert np.isfinite(y).all()
                frames = starts(y)
                assert len(frames) >= 5
                ideal = np.array([sr * 15 / tempo * (1 + (1 if n % 2 == 0 else -1) * swing) for n in range(len(frames))])
                expected = np.r_[0, np.cumsum(ideal[:-1])]
                error = np.max(abs(frames - expected))
                assert error <= .50000001, (sr, tempo, swing, error)
                max_error = max(max_error, error)
                assert np.array_equal(y[frames, 8], np.arange(1, len(frames) + 1))
                assert np.array_equal(y[frames, 9], np.arange(len(frames)) % 2)
                assert np.array_equal(np.diff(frames), y[frames[:-1], 10])
                assert np.array_equal(np.flatnonzero(y[:, 2] > .5), frames)
                e.close()
    record('Audio-clock boundaries/one-sample triggers carry fractional remainder across all tempo/swing extremes and three sample rates', configurations=36, max_cumulative_error_samples=float(max_error))

    for direction in (0, 1, 2):
        for length in (1, 7, 16):
            e = active(seq_tempo=300, seq_length=length, seq_direction=direction)
            y = e.render(48000 * 3)
            frames = starts(y)
            expected, rng = [], 1
            for n in range(len(frames)):
                if direction == 2:
                    rng = (rng * 1664525 + 1013904223) % 2**32
                    expected.append(rng * length // 2**32 + 1)
                else:
                    expected.append(n % length + 1 if direction == 0 else length - n % length)
            assert np.array_equal(y[frames, 7], expected), (direction, length)
            e.set(seq_epoch=2)
            reset = e.render(48000)
            assert reset[0, 8] == 1 and reset[0, 7] == expected[0] and reset[0, 11] == 2
            assert np.array_equal(reset[:, 7:11], y[:48000, 7:11])
            e.close()
    record('Forward/Reverse and independently calculated32-bit LCG Random traverse lengths1/7/16 and restart deterministically on epoch change')

    e = Sequencer()
    seeds = [0, 1, 65535, 65536, 65537, 2**31-1, 2**31, 2**32-2, 2**32-1]
    seed = 1
    for _ in range(2048):
        seed = (seed * 1103515245 + 12345) % 2**32
        seeds.append(seed)
    for seed in seeds:
        assert e.lcg(seed) == (seed * 1664525 + 1013904223) % 2**32, seed
        lo, hi = seed % 65536, seed // 65536
        low_product = lo * 26125 + 62303
        high_product = hi * 26125 + lo * 25 + 15470 + low_product // 65536
        assert 0 <= low_product <= 2147483647 and 0 <= high_product <= 2147483647
    e.close()
    record('Exact delivered16-bit LCG decomposition matches independent uint32 modulo arithmetic across signed boundaries and2057 seed vectors', seed_vectors=len(seeds))

    e = active(seq_length=4, seq_step1_pitch=60, seq_step1_velocity=64, seq_step1_gate=.01,
               seq_step2_state=2, seq_step2_pitch=90, seq_step2_velocity=127, seq_step2_gate=.01,
               seq_step3_state=0, seq_step4_state=2, seq_base_note=53)
    y = e.render(24000)
    assert np.all(y[:12000, 1] == 1), 'Note lookahead + Tie must hold two whole steps even with both saved Gates1%'
    assert np.all(y[12000:, 1] == 0), 'Rest and following leading Tie cannot invent a held note'
    assert np.all(y[:, 0] == 60) and np.all(y[:, 3] == 64 / 127)
    assert np.array_equal(np.flatnonzero(y[:, 2]), [0])
    e.close()
    for kind in (0, 2):
        e = active(seq_length=1, seq_step1_state=kind, seq_base_note=53)
        y = e.render(12000)
        assert np.all(y[:, 0] == 53) and not y[:, 1:3].any() and np.all(y[:, 3] == 1)
        e.close()
    record('Note lookahead and Tie hold through full steps without retrigger; Rest and leading Tie preserve base pitch with no gate/trigger')

    for sr in (44100, 48000, 96000):
        for fraction in (.01, .25, 1):
            e = active(sr, seq_length=1, seq_step1_gate=fraction)
            y = e.render(sr)
            frames = starts(y)
            for frame in frames[:-1]:
                duration = int(y[frame, 10])
                expected = max(1, int(np.floor(duration * fraction + .5)))
                assert np.sum(y[frame:frame + duration, 1]) == expected
                assert np.all(y[frame:frame + expected, 1] == 1) and np.all(y[frame + expected:frame + duration, 1] == 0)
            e.close()
    record('Every Gate closes at its integer sample deadline, including1%,25% and100% at three sample rates')

    e = active(seq_length=1, seq_step1_pitch=60, seq_step1_velocity=64, seq_step1_gate=.25, seq_lane1_step1=.25)
    prefix = e.render(2000)
    assert np.all(prefix[1500:, 1] == 0)
    e.set(seq_step1_pitch=72, seq_step1_velocity=127, seq_step1_gate=1, seq_lane1_step1=-.5, seq_tempo=300)
    rest = e.render(4000)
    assert np.all(rest[:, 0] == 60) and np.all(rest[:, 3] == 64 / 127) and np.all(rest[:, 4] == .25)
    assert np.all(rest[:, 1] == 0), 'Increasing saved Gate mid-step must never reopen an expired gate'
    next_step = e.render(2400)
    assert next_step[0, 8] == 2 and np.all(next_step[:, 0] == 72) and np.all(next_step[:, 3] == 1)
    assert np.all(next_step[:, 4] == -.5) and np.all(next_step[:, 1] == 1) and np.all(next_step[:, 10] == 2400)
    e.close()
    record('Pitch/velocity/Gate/lanes/tempo latch at boundaries; late edits never move an existing deadline or reopen a released note')

    e = active(seq_tempo=300, seq_transpose=48)
    settings = {}
    for n in range(1, 17):
        settings.update({f'seq_step{n}_pitch': 108 if n % 2 else 12,
                         f'seq_step{n}_velocity': 127 if n % 2 else 1,
                         f'seq_lane1_step{n}': (n - 8) / 8,
                         f'seq_lane2_step{n}': (9 - n) / 8})
    e.set(**settings)
    y = e.render(16 * 2400)
    assert y[:, 0].min() >= 12 and y[:, 0].max() <= 108
    frames = starts(y)
    assert np.array_equal(y[frames, 4], [(n - 8) / 8 for n in range(1, 17)])
    assert np.array_equal(y[frames, 5], [(9 - n) / 8 for n in range(1, 17)])
    assert np.array_equal(y[frames, 3], [1 if n % 2 else 1 / 127 for n in range(1, 17)])
    e.set(seq_transpose=-48, seq_epoch=2)
    z = e.render(16 * 2400)
    assert z[:, 0].min() == 12 and z[:, 0].max() == 60
    # Disabled or stopped engine is neutral on every performance selection,
    # gate/trigger/lane and playhead outlet. It keeps only base pitch/epoch.
    for field in ('seq_active', 'seq_enabled'):
        e.set(**{field: 0})
        stopped = e.render(512)
        assert not stopped[:, [1, 2, 4, 5, 6, 7, 8, 9, 10]].any()
        e.set(**{field: 1}, seq_epoch=3 if field == 'seq_active' else 4)
        assert e.render(1)[0, 8] == 1
    e.close()
    record('Two independent signed lanes, pitch/velocity limits and disabled/stopped neutrality hold at every sample')

    # A native parameter message can be separated from the following message
    # by DSP processing or UI work. Exercise those adverse interleavings rather
    # than assuming several setter calls behave as an atomic transaction.
    neutral_columns = [1, 2, 4, 5, 6, 7, 8, 9, 10]
    for gap in (1, 64, 1024, 6000):
        e = active(seq_length=4)
        assert e.render(6500)[-1, 8] == 2
        e.set(seq_active=0)
        before_metadata = e.render(gap)
        e.set(seq_epoch=2, seq_base_note=72)
        after_metadata = e.render(gap)
        assert not before_metadata[:, neutral_columns].any()
        assert not after_metadata[:, neutral_columns].any(), 'Stopped epoch/base updates must never create another tick or trigger'
        assert np.all(after_metadata[:, 11] == 2) and np.all(after_metadata[:, 0] == 72)
        e.set(seq_epoch=3, seq_active=1)
        restart = e.render(1)
        assert restart[0, 8] == 1 and restart[0, 2] == 1 and restart[0, 11] == 3
        e.close()
    old_order = active(seq_length=4)
    old_order.render(6500)
    old_order.set(seq_epoch=2, seq_base_note=72)
    phantom = old_order.render(1024)
    assert phantom[0, 6] == 1 and phantom[0, 8] == 1 and phantom[0, 2] == 1 and phantom[0, 11] == 2, 'Negative control must reproduce the observed epoch-first restart while Active is still1'
    old_order.set(seq_active=0)
    assert not old_order.render(64)[:, neutral_columns].any()
    old_order.close()
    record('Active0 precedes epoch/base changes under1/64/1024/6000-sample interleavings; an epoch-first negative control reproduces the native phantom restart', interleaving_gaps_samples=[1,64,1024,6000])

    a, b = active(), active(seq_lane1_target=138, seq_lane1_amount=1, seq_lane2_target=1, seq_lane2_amount=-1)
    assert np.array_equal(a.render(12000), b.render(12000)), 'Dedicated lane routing/amounts belong to downstream target sums, not the sequence clock'
    a.close(); b.close()
    record('Retained target/amount parameters cannot disturb clock/order/raw-lane outputs or mutate any base sound value')
    return checks


if __name__ == '__main__':
    result = check_sequence_engine()
    print(json.dumps({'passed': True, 'checks': len(result), 'scope': 'Mechanical exact Gen arithmetic; native Max compiler/audio verified separately', 'evidence': result}, indent=2))
