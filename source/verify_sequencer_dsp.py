#!/usr/bin/env python3
"""Execute the delivered Gen lane sums; native clock/Plaits checks are separate."""
from pathlib import Path
import hashlib
import json
import math

import numpy as np
import dsp_reference as core
import verify_expanded_dsp as expanded
import verify_global_motion as motion
import global_motion_codegen as gm
from verify_sequencer_engine import check_sequence_engine

ROOT = Path(__file__).resolve().parents[1]


def main():
    core_targets, expanded_targets = motion.extended_references()
    checks = []
    assert len(core.INPUT_NAMES) == expanded.INPUT_COUNT == 14
    assert core.INPUT_NAMES[-2:] == ('sequencer_lane1', 'sequencer_lane2')
    assert gm.SPEC['route_count'] == 16 and len(gm.SPEC['targets']) == 139
    for make, targets, prefix, sr, label in [
        (lambda: core.Core(192000), core_targets, 's_', 192000, 'Coupled'),
        (lambda: expanded.engine(mode=0), expanded_targets, 's', 48000, 'Expanded'),
    ]:
        x = np.zeros((int(sr * .15), 14))
        x[:, 0], x[:, 3] = 220, 1 if label == 'Coupled' else 0
        x[:, 12], x[:, 13], x[:, 11] = .75, -.4, -.2
        e = make()
        for target in targets:
            key = target['key']
            base = math.sqrt(target['low'] * target['high']) if target['scale'] == 'log' else (target['low'] + target['high']) / 2
            settings = {key: base, 'seq_lane1_target': target['id'], 'seq_lane1_amount': .2,
                        'seq_lane2_target': target['id'], 'seq_lane2_amount': -.1,
                        'gm_route16_source': 6, 'gm_route16_target': target['id'],
                        'gm_route16_amount': .15}
            e.set_params(settings)
            y, trace = e.render(x, traces=True)
            want = motion.expected_value(target, base, .75 * .2 + (-.4) * (-.1) + (-.2) * .15)
            got = trace[prefix + key][-1]
            assert np.isfinite(y).all() and abs(got - want) < max(1e-8, abs(want) * 1e-9), (label, key, got, want)
            if label == 'Coupled':
                assert e.parameters[key] == base, 'Modulation must not rewrite base values'
            # The existing global bypass leaves the two dedicated lanes intact.
            e.set_params({'gm_bypass': 1})
            y, trace = e.render(x, traces=True)
            want = motion.expected_value(target, base, .19)
            assert np.isfinite(y).all() and abs(trace[prefix + key][-1] - want) < max(1e-8, abs(want) * 1e-9), key
            e.set_params({'gm_bypass': 0})
        e.close()
        checks.append({'name': label + ' all declared target scales sum both independent lanes and route16 without changing bases', 'passed': True, 'targets': len(targets)})

        for key in (('c_fold_a', 'c_ratio') if label == 'Coupled' else ('x_a_position', 'x_ratio')):
            target = gm.TARGETS[key]
            e = make()
            base = math.sqrt(target['low'] * target['high']) if target['scale'] == 'log' else (target['low'] + target['high']) / 2
            e.set_params({key: base, 'seq_lane1_target': target['id'], 'seq_lane1_amount': 1,
                          'seq_lane2_target': target['id'], 'seq_lane2_amount': 1})
            for value, expected in ((100000, target['high']), (-100000, target['low'])):
                x[:, 12:] = value
                y, trace = e.render(x, traces=True)
                assert np.isfinite(y).all() and abs(trace[prefix + key][-1] - expected) < 1e-8
            x[:, 12:] = 0
            _, trace = e.render(x, traces=True)
            assert abs(trace[prefix + key][-1] - base) < max(1e-8, abs(base) * 1e-9)
            e.close()
        checks.append({'name': label + ' lane saturation is finite for linear/log targets and zero signals restore retained bases', 'passed': True})

        for target in (0, targets[0]['id']):
            a, b = make(), make()
            b.set_params({'seq_lane1_target': target, 'seq_lane1_amount': 1 if target == 0 else 0,
                          'seq_lane2_target': target, 'seq_lane2_amount': -1 if target == 0 else 0})
            x[:, 12] = np.linspace(-1, 1, len(x))
            x[:, 13] = np.linspace(1, -1, len(x))
            assert np.array_equal(a.render(x[:, :12]), b.render(x)), 'Off/zero-amount lanes must be bit-exactly neutral'
            a.close(); b.close()
        checks.append({'name': label + ' off targets and zero amounts are bit-identically neutral; legacy12 inputs zero-pad', 'passed': True})

    checks.extend(check_sequence_engine())
    report = {'version': '0.12.0', 'passed': True, 'scope': 'Mechanical C++ execution of exact delivered Coupled/Expanded target sums and sample-clock sequencer Gen equations; not native Max/Gen compiler or Plaits.',
              'checks': checks, 'checks_passed': len(checks), 'route_rows_preserved': 16, 'dedicated_lanes': 2,
              'source_sha256': {name: hashlib.sha256((ROOT/name).read_bytes()).hexdigest() for name in
                                ['coupled_core.genexpr', 'expanded_core_v061.genexpr', 'source/global_motion_codegen.py',
                                 'source/global_motion_host.py', 'source/verify_sequencer_dsp.py', 'source/verify_sequencer_engine.py',
                                 'source/sequencer_reference.py', 'source/build_sequencer_core.py', 'sequencer_core.genexpr', 'sequencer_core.gendsp']}}
    (ROOT/'verification_sequencer_dsp.json').write_text(json.dumps(report, indent=2)+'\n')
    print(json.dumps({'passed': True, 'checks': len(checks), 'dedicated_lanes': 2}))


if __name__ == '__main__':
    main()
