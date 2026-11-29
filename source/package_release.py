#!/usr/bin/env python3
"""Package the verified working tree, preserving third-party bundles and notices."""
from __future__ import annotations

import argparse
import hashlib
import json
import math
from pathlib import Path
import stat
import zipfile

from verify_all import bundle_check, source_hashes

ROOT = Path(__file__).resolve().parents[1]
VERSION = '0.11.0'
STEM = 'Complex_Dual_Oscillator_v0_11_0'
OFFLINE_SUITE_COUNT = 43
NATIVE_CASE_COUNT = 43
NATIVE_CHECK_COUNT = 56
NATIVE_SCREENSHOTS = [
    'media/images/screenshots/20-global-lfos-1-2.jpg',
    'media/images/screenshots/21-global-lfos-3-4.jpg',
]
NATIVE_SCREENSHOT_MANIFEST = 'media/images/screenshots/manifest_v011.json'
PRE_POLICY_FIX_REPORT = 'verification_release_before_packaging_policy_fix.json'
PRE_POLICY_FIX_REPORT_SHA256 = '2bd11c2a62f00da987c67ef081d33893bcc3f52b21a45a866d42740b27ba950a'
PRE_POLICY_FIX_SOURCE_SHA256 = '02be6fb0e07eb04154669cda3dd79c4fa60aacf9e9c26b2a5b131dd5d4d1ef0a'
PRE_POLICY_FIX_NATIVE_RAW_SHA256 = '142b0c4382b68063c8cfb8d5fe24e95d6cd7fd5cf0e42b394e63d0fd97833bf0'


def digest(data):
    return hashlib.sha256(data).hexdigest()


def native_plan():
    plan = [{'id': 'startup', 'expected_checks': 1}]
    plan += [{'id': 'free/' + str(i), 'expected_checks': 2} for i in range(1, 5)]
    plan += [{'id': 'sync/' + str(i), 'expected_checks': 1} for i in range(1, 5)]
    plan += [{'id': 'wave/' + str(i), 'expected_checks': 1} for i in range(7)]
    plan += [{'id': 'retrigger', 'expected_checks': 1}, {'id': 'slew', 'expected_checks': 1}]
    plan += [{'id': 'envelope/' + str(i), 'expected_checks': 1} for i in range(1, 3)]
    plan += [{'id': 'route/' + str(i), 'expected_checks': 1} for i in range(1, 17)]
    plan += [{'id': 'bypass-stacking', 'expected_checks': 2}]
    plan += [{'id': 'engine/' + str(i), 'expected_checks': 2} for i in range(3)]
    plan += [{'id': 'persistence', 'expected_checks': 3}, {'id': 'paging', 'expected_checks': 3},
             {'id': 'cleanup', 'expected_checks': 2}]
    return plan


def finite(value):
    return type(value) in (int, float) and math.isfinite(value)


def complete_offline_report(path):
    data = path.read_bytes()
    report = json.loads(data)
    suites = report.get('suites', [])
    assert report.get('version') == VERSION and report.get('status') == 'passed' and not report.get('error')
    assert len(suites) == OFFLINE_SUITE_COUNT and report.get('suites_passed') == OFFLINE_SUITE_COUNT
    assert all(suite.get('status') == 'passed' and suite.get('exit_code') == 0 for suite in suites)
    assert len({suite.get('name') for suite in suites}) == OFFLINE_SUITE_COUNT
    return report, data


def packaging_policy_lineage():
    """Describe the one approved post-native packaging-validator correction.

    This never relabels the native run as executing the new validator. The exact
    original full offline run stays byte-pinned and its 150-source snapshot may
    differ from the new full offline run only in this packaging policy file.
    """
    before, before_bytes = complete_offline_report(ROOT / PRE_POLICY_FIX_REPORT)
    assert digest(before_bytes) == PRE_POLICY_FIX_REPORT_SHA256, 'The original native-run offline report changed.'
    current, current_bytes = complete_offline_report(ROOT / 'verification_release.json')
    old_map, new_map = before.get('source_sha256', {}), current.get('source_sha256', {})
    assert new_map == source_hashes(), 'Current post-policy-fix gate is stale.'
    assert len(old_map) == len(new_map) == 150 and set(old_map) == set(new_map)
    changed = {name for name in old_map if old_map[name] != new_map[name]}
    assert changed == {'source/package_release.py'}, 'The approved lineage permits only the packaging-validator correction.'
    assert old_map['source/package_release.py'] == PRE_POLICY_FIX_SOURCE_SHA256
    assert new_map['source/package_release.py'] == digest((ROOT / 'source/package_release.py').read_bytes())
    assert [(suite['name'], suite['command']) for suite in before['suites']] == [(suite['name'], suite['command']) for suite in current['suites']], 'The post-fix gate must run the same complete 43 suites.'
    return {
        'version': 1,
        'recorded_after_native_run': True,
        'reason': 'Packaging validator corrected to use the versioned route 16 source default; runtime and native acceptance are unchanged.',
        'native_raw_report_sha256': PRE_POLICY_FIX_NATIVE_RAW_SHA256,
        'native_run_offline_report': {'report': PRE_POLICY_FIX_REPORT, 'sha256': digest(before_bytes), 'passed_suites': 43, 'source_files': 150},
        'current_offline_report': {'report': 'verification_release.json', 'sha256': digest(current_bytes), 'passed_suites': 43, 'source_files': 150},
        'changed_sources': {'source/package_release.py': {'before_sha256': old_map['source/package_release.py'], 'after_sha256': new_map['source/package_release.py']}},
        'runtime_or_native_harness_changed': False,
        'native_provenance_unchanged': True,
    }


def native_offline_binding(report):
    current, _ = complete_offline_report(ROOT / 'verification_release.json')
    current_map = current.get('source_sha256', {})
    assert current_map == source_hashes(), 'Current offline source binding is stale.'
    native_map = report.get('provenance', {}).get('offline_source_sha256')
    if native_map == current_map:
        assert 'packaging_policy_lineage' not in report, 'A current-source native run must not claim a post-run correction lineage.'
        return None
    lineage = packaging_policy_lineage()
    before = json.loads((ROOT / PRE_POLICY_FIX_REPORT).read_text())
    assert native_map == before['source_sha256'], 'Native provenance differs from its exact original 150-source gate.'
    assert report.get('packaging_policy_lineage') == lineage, 'Missing or altered disclosure of the post-native packaging-only correction.'
    return lineage


def native_measurements(report, cases, checks):
    """Validate measured acceptance details rather than trusting passed/counts."""
    motion = json.loads((ROOT / 'source/global_motion_spec.json').read_text())
    sources = sorted(motion['sources'], key=lambda source: source['id'])
    lfos = [source for source in sources if source['kind'] == 'lfo']
    pitch = next(target['id'] for target in motion['targets'] if target['key'] == 'pitch')
    assert report.get('lfo_count') == 4 and report.get('route_count') == 16
    assert report.get('sources') == sources and report.get('global_output_count') == 10
    assert report.get('capture_channels') == 17
    assert report.get('lanes') == {'trigger': 11, 'gate': 12, 'pitch_hz': 13,
                                 'coupled_audio': 14, 'expanded_audio': 15,
                                 'plaits_audio': 16, 'plaits_timbre_delta': 17}
    sr = report.get('native_sample_rate')
    assert finite(sr) and 8000 <= sr <= 384000
    captures = report.get('captures', [])
    assert len(captures) == 44, 'Every independent capture in the full plan is required.'
    for index, capture in enumerate(captures):
        assert type(capture.get('index')) is int and capture['index'] == index
        assert capture.get('finite') is True and capture.get('channels') == 17
        elapsed, measured = capture.get('capture_elapsed_ms'), capture.get('capture_measured_ms')
        assert finite(elapsed) and finite(measured) and 0 < measured <= 4000
        assert capture.get('capture_guard_ms') == 50 and measured == elapsed - 50
        frames = capture.get('frames')
        assert type(frames) is int and 512 <= frames <= math.ceil(sr * 4)
        assert frames == math.floor(sr * measured / 1000), 'Native frame count differs from its elapsed/sample-rate proof.'
        if index in {33, 38, 39, 40, 41, 42, 43}:
            settled = capture.get('settled_after_hit_ms')
            assert finite(settled) and 100 <= settled <= 1000, 'Steady HIT capture must start after a measured, bounded DSP settle.'
        else:
            assert 'settled_after_hit_ms' not in capture, 'Dynamic rate/shape/reset captures must retain their original acquisition timing.'

    by_id = {case['id']: case for case in cases}
    grouped = {case['id']: [check for check in checks if check['case_id'] == case['id']] for case in cases}

    def one(case_id):
        detail = by_id[case_id].get('details')
        assert isinstance(detail, dict), 'Missing measured case details: ' + case_id
        for check in grouped[case_id]:
            assert check.get('details') == detail, 'Case/check measured evidence differs: ' + case_id
        return detail

    def stats(detail, low=None, high=None):
        assert isinstance(detail, dict) and detail.get('finite') is True
        assert all(finite(detail.get(key)) for key in ('low', 'high', 'peak', 'rms', 'max_step'))
        assert detail['low'] <= detail['high'] and 0 <= detail['rms'] <= detail['peak'] + 1e-8
        assert detail['peak'] >= 0 and detail['max_step'] >= 0
        assert abs(detail['peak'] - max(abs(detail['low']), abs(detail['high']))) < 1e-7
        if low is not None: assert detail['low'] >= low
        if high is not None: assert detail['high'] <= high
        return detail

    def shape(detail, wave, source, capture_index, random=False):
        assert detail.get('passed') is True and detail.get('wave') == wave
        assert finite(detail.get('low')) and finite(detail.get('high')) and -1.00001 <= detail['low'] <= detail['high'] <= 1.00001
        assert finite(detail.get('max_step')) and detail['max_step'] >= 0
        if not random:
            assert finite(detail.get('max_phase_wave_error')) and 0 <= detail['max_phase_wave_error'] < .0001
        else:
            proof = detail.get('procedural_random', {})
            assert proof.get('passed') is True and proof.get('seed') == source['index']
            assert finite(proof.get('max_error')) and 0 <= proof['max_error'] < .003
            assert type(proof.get('trigger_edge_frame')) is int and 1 <= proof['trigger_edge_frame'] < captures[capture_index]['frames']
            assert type(proof.get('frames_checked')) is int and proof['frames_checked'] == captures[capture_index]['frames'] - proof['trigger_edge_frame'] >= 512
            assert type(proof.get('cycles_observed')) is int and proof['cycles_observed'] >= 1
            assert detail['high'] - detail['low'] > .02
            assert detail['max_phase_wave_error'] is None
            assert detail['max_step'] > .05 if wave == 5 else detail['max_step'] < .02

    def pitch_proof(detail, source, amount, capture_index):
        assert detail.get('passed') is True and detail.get('source_id') == source['id']
        assert detail.get('source_kind') == source['kind'] and detail.get('source_output') == source['value_output']
        assert detail.get('amount') == amount and detail.get('capture_index') == capture_index
        assert finite(detail.get('max_relative_error')) and 0 <= detail['max_relative_error'] < .006
        stats(detail.get('pitch_range'), 1e-9)
        stats(detail.get('source_range'), 0 if source['kind'] == 'envelope' else -1.00001, 1.00001)

    startup = grouped['startup'][0].get('details', {})
    assert startup == {'play': 0, 'lfos': 4, 'routes': 16, 'outputs': 10, 'channels': 17}
    for source, expected_rate in zip(lfos, (2, 3, 5, 7)):
        index = source['index']
        detail = one('free/' + str(index))
        assert detail.get('lfo') == index and detail.get('source_id') == source['id']
        assert detail.get('value_output') == source['value_output'] and detail.get('phase_output') == source['phase_output']
        assert detail.get('expected_rate') == expected_rate and detail.get('capture_index') == 0
        assert finite(detail.get('measured_rate')) and abs(detail['measured_rate'] - expected_rate) < .006
        shape(detail.get('shape', {}), index - 1, source, 0)
        detail = one('sync/' + str(index))
        division = index + 3
        expected = 120 / (60 * motion['divisions'][division]['beats'])
        assert detail.get('lfo') == index and detail.get('source_id') == source['id'] and detail.get('division') == division
        assert detail.get('expected_rate') == expected and detail.get('ignored_free_rate') == 13 + index * 3 and detail.get('capture_index') == 1
        assert finite(detail.get('measured_rate')) and abs(detail['measured_rate'] - expected) < .008
    for wave in range(7):
        detail = one('wave/' + str(wave))
        assert detail.get('wave') == wave and detail.get('capture_index') == wave + 2
        observations = detail.get('lfos', [])
        assert len(observations) == 4
        for source, observation in zip(lfos, observations):
            assert observation.get('lfo') == source['index'] and observation.get('source_id') == source['id']
            shape(observation, wave, source, wave + 2, wave >= 5)
    detail = one('retrigger')
    for key, enabled, capture_index in [('on', True, 9), ('off', False, 10)]:
        proof = detail.get(key, {})
        assert proof.get('passed') is True and proof.get('retrigger') is enabled and proof.get('capture_index') == capture_index
        edge = proof.get('trigger_edge_frame')
        assert type(edge) is int and 1 <= edge < captures[capture_index]['frames']
        observations = proof.get('lfos', [])
        assert len(observations) == 4
        for source, observation, rate in zip(lfos, observations, (2, 3, 5, 7)):
            assert observation.get('lfo') == source['index'] and observation.get('passed') is True
            phase, previous, expected = (observation.get(key) for key in ('phase', 'previous_phase', 'expected_phase'))
            assert all(finite(value) and 0 <= value < 1 for value in (phase, previous, expected))
            assert expected == (0 if enabled else (previous + rate / sr) % 1)
            difference = abs(phase - expected)
            difference = min(difference, 1 - difference)
            assert finite(observation.get('phase_error')) and abs(observation['phase_error'] - difference) < 1e-12 and difference < .0002
    slew_checks = grouped['slew'][0].get('details', {})
    assert slew_checks.get('direct_capture') == 11 and slew_checks.get('slewed_capture') == 12
    assert by_id['slew'].get('details', {}).get('lfos') == slew_checks.get('lfos')
    observations = slew_checks.get('lfos', [])
    assert len(observations) == 4
    for source, observation in zip(lfos, observations):
        assert observation.get('lfo') == source['index'] and observation.get('passed') is True
        assert all(finite(observation.get(key)) for key in ('direct_max_step', 'slewed_max_step', 'slewed_span'))
        assert observation['direct_max_step'] > 1.9 and 0 <= observation['slewed_max_step'] < .01 and observation['slewed_span'] > .05
    for index, expected in [(1, .35), (2, .65)]:
        detail = one('envelope/' + str(index))
        source = sources[index + 1]
        held_index, release_index = 11 + index * 2, 12 + index * 2
        assert detail.get('legacy_source_id') == source['id'] and detail.get('envelope') == index and detail.get('expected_sustain') == expected
        assert detail.get('held_capture') == held_index and detail.get('released_capture') == release_index
        held, released = stats(detail.get('held'), 0, 1), stats(detail.get('released'), 0, 1)
        assert abs(held['rms'] - expected) < .012 and released['peak'] < .002
        pitch_proof(detail.get('pitch', {}), source, .25, held_index)
    for index in range(1, 17):
        detail = one('route/' + str(index))
        source = sources[(index - 1) % len(sources)]
        pitch_proof(detail, source, .25 if index % 2 else -.2, 16 + index)
        assert detail.get('route') == index and detail.get('saved_source') == source['id'] and detail.get('saved_target') == pitch
        assert detail.get('other_route_targets') == []

    def constant(detail, expected, capture_index):
        assert detail.get('passed') is True and finite(detail.get('expected_hz')) and abs(detail['expected_hz']-expected)<1e-10 and detail.get('capture_index') == capture_index
        observed = stats(detail.get('pitch_range'), 1e-9)
        assert abs(observed['low'] - expected) / expected < .006 and abs(observed['high'] - expected) / expected < .006

    bypass, stacking = [check.get('details', {}) for check in grouped['bypass-stacking']]
    assert bypass.get('settings_retained') is True and stacking.get('maximum_semitones') == 48
    for key, expected, capture_index in [('active', 220 * 2 ** .3, 33), ('master_bypass', 220, 34), ('route_bypass', 220, 35)]:
        constant(bypass.get(key, {}), expected, capture_index)
    constant(stacking.get('opposite_routes', {}), 220, 36)
    constant(stacking.get('sixteen_routes', {}), 3520, 37)
    for engine, key in [(0, 'c_level_a'), (1, 'a_timbre'), (2, 'x_a_level')]:
        detail = one('engine/' + str(engine))
        assert detail.get('engine') == engine and detail.get('target') == key and detail.get('route') == 16 and detail.get('source_id') == (5 if engine == 1 else 6)
        assert detail.get('base_capture') == 38 + engine * 2 and detail.get('modulated_capture') == 39 + engine * 2
        before, after = stats(detail.get('base_audio')), stats(detail.get('modulated_audio'))
        assert before['rms'] > 1e-5 and after['rms'] > 1e-5 and before['peak'] < 10 and after['peak'] < 10
        ratio = detail.get('audio_rms_ratio')
        assert finite(ratio) and abs(ratio - after['rms'] / max(1e-12, before['rms'])) < 1e-10
        if engine == 1:
            assert detail.get('expected_level_ratio') is None
            control = stats(detail.get('actual_timbre_delta'))
            assert control['low'] > .394 and control['high'] < .406
        else:
            assert detail.get('expected_level_ratio') == .65 / .25 and abs(ratio - .65 / .25) < .1
    persistence = [check.get('details', {}) for check in grouped['persistence']]
    saved, old, added = persistence
    assert saved.get('save_status') == 'saved' and saved.get('format') == 'dual-oscillator/8' and saved.get('parameter_count') == 326
    assert saved.get('scene_a_equal') is True and saved.get('scene_b_equal') is True and saved.get('new_lfo_rates') == [.317, 3.17] and saved.get('route16_source') == 6
    assert old.get('old_values_checked') == 846 and old.get('old_mismatches') == []
    assert added.get('new_default_values_checked') == 132 and added.get('mismatches') == [] and added.get('legacy_source_ids') == [1, 1]
    assert added.get('new_route16') == {field: motion['defaults']['gm_route16_' + field] for field in ('source', 'target', 'amount')}
    assert by_id['persistence'].get('details') == {'old_numeric_values': 846, 'new_defaults': 132, 'saved_round_trip': True}
    paging = by_id['paging'].get('details', {})
    opened, page, selected = [check.get('details', {}) for check in grouped['paging']]
    assert paging == {'window_open': opened, 'page': page, 'source_selection': selected} and report.get('motion_window_open') == opened
    assert opened.get('before_visible') is False and opened.get('after_visible') is True and opened.get('error') is None and opened.get('title')
    assert finite(opened.get('elapsed_ms')) and 0 <= opened['elapsed_ms'] <= 30000
    assert opened.get('requested_via') == 'global-motion-open -> focus/open/pcontrol'
    assert page.get('lfo_bank') == page.get('route_page') == 1 and page.get('all_parameters_unchanged') is True
    assert type(page.get('undo_length_before')) is int and 0 <= page['undo_length_before'] == page.get('undo_length_after')
    assert selected.get('source_menu_ids') == [1, 2, 5, 6, 3, 4] and selected.get('selected_menu_index') == 3 and selected.get('accepted_source_id') == 6
    assert selected.get('route') == 16 and selected.get('target') == pitch and selected.get('lfo_bank') == selected.get('route_page') == 1 and selected.get('focus_target') == 'pitch'
    closed = report.get('motion_window_cleanup', {})
    assert closed.get('requested_via') == 'connected production Global Motion pcontrol.close'
    assert closed.get('before_visible') is True and closed.get('after_visible') is False and closed.get('closed') is True and closed.get('error') is None
    assert finite(closed.get('elapsed_ms')) and 0 <= closed['elapsed_ms'] <= 3000
    assert grouped['cleanup'][0].get('details') == closed and grouped['cleanup'][1].get('details') == report.get('dsp_restore')
    assert by_id['cleanup'].get('details') == {'window_close': closed, 'dsp_restore': report.get('dsp_restore')}


def native_cases(report):
    """Require the complete focused LFO acceptance plan, never a partial pilot."""
    plan = native_plan()
    assert report.get('acceptance_complete_plan') is True
    assert report.get('planned_case_count') == len(plan) == NATIVE_CASE_COUNT
    assert report.get('planned_check_count') == NATIVE_CHECK_COUNT
    assert report.get('planned_cases') == plan, 'Native planned cases differ from full acceptance.'
    cases, checks = report.get('cases', []), report.get('checks', [])
    assert len(cases) == NATIVE_CASE_COUNT and len(checks) == NATIVE_CHECK_COUNT
    assert [case.get('id') for case in cases] == [case['id'] for case in plan]
    assert all(check.get('passed') is True and check.get('name') for check in checks)
    assert set(check.get('case_id') for check in checks) == {case['id'] for case in plan}
    for case, expected in zip(cases, plan):
        actual = [check for check in checks if check['case_id'] == case['id']]
        assert case.get('passed') is True and case.get('checks') == len(actual) == expected['expected_checks'], case['id']
    assert report.get('cleanup_pending') is False
    restore = report.get('dsp_restore', {})
    assert type(report.get('initial_dsp')) is int and report['initial_dsp'] in (0, 1)
    assert restore.get('requested') == restore.get('observed') == report['initial_dsp'] and restore.get('fresh_reply') is True
    assert type(restore.get('reply_count')) is int and restore['reply_count'] > 0
    assert finite(restore.get('elapsed_ms')) and restore['elapsed_ms'] >= 0
    assert restore['elapsed_ms'] <= 3000
    native_measurements(report, cases, checks)
    return len(cases)


def native_evidence():
    name = 'verification_native_lfo_expansion.json'
    path = ROOT / name
    assert path.is_file(), 'Current hash-bound native LFO evidence is required.'
    report = json.loads(path.read_text())
    alias = ROOT / 'verification_native_ux.json'
    assert alias.is_file() and alias.read_bytes() == path.read_bytes()
    assert report.get('version') == VERSION and report.get('status') == 'passed' and report.get('native') is True
    assert report.get('synthetic_fixture', False) is False, 'Synthetic policy fixtures are not native evidence.'
    assert not report.get('error') and report.get('started_at') and report.get('finished_at')
    native_cases(report)
    checks = report['checks']
    assert report.get('checks_passed') == report.get('automated_checks_passed') == len(checks) == NATIVE_CHECK_COUNT
    assert report.get('mouse_click_checks') == [] and report.get('mouse_checks_passed') == 0
    assert report.get('native_checks_total') == len(checks)
    assert report.get('speaker_routes_muted') == 2 and report.get('native_output_audio_captured') is True
    hashes = report.get('source_sha256', {})
    runtime_names = {p.name for p in ROOT.iterdir() if p.is_file() and p.suffix in {'.js', '.cjs', '.maxpat', '.gendsp', '.genexpr'}}
    assert len(hashes) == len(runtime_names) == 43 and set(hashes) == runtime_names
    for relative, expected in hashes.items():
        source = ROOT / relative
        assert source.is_file() and digest(source.read_bytes()) == expected, f'Stale native evidence: {relative}'
    provenance = report.get('provenance', {})
    assert provenance.get('runtime_source_sha256') == hashes and provenance.get('runtime_files_hashed') == len(hashes)
    bindings = {'suite_source_sha256': 'source/native_lfo_expansion_suite.js',
                'fixture_generator_sha256': 'source/native_lfo_expansion_fixture.py',
                'base_fixture_generator_sha256': 'source/native_voice_fixture.py',
                'motion_spec_sha256': 'source/global_motion_spec.json'}
    for key, relative in bindings.items():
        assert provenance.get(key) == digest((ROOT / relative).read_bytes()), 'Stale native source: ' + relative
    fixture = report.get('fixture', {})
    assert fixture.get('generator') == 'source/native_lfo_expansion_fixture.py' and fixture.get('suite') == 'source/native_lfo_expansion_suite.js'
    fixture_sha = provenance.get('fixture_sha256', '')
    assert isinstance(fixture_sha, str) and len(fixture_sha) == 64 and all(c in '0123456789abcdef' for c in fixture_sha)
    assert fixture.get('fixture_sha256') == fixture_sha and fixture.get('suite_sha256') == provenance.get('suite_sha256')
    assert provenance.get('suite_sha256') == provenance.get('suite_source_sha256'), 'Native fixture must execute the exact current suite bytes.'
    lineage = native_offline_binding(report)
    return {'report': name, 'sha256': digest(path.read_bytes()), 'checks_passed': len(checks),
            'mouse_checks_passed': 0, 'native_checks_total': len(checks), 'cases_passed': NATIVE_CASE_COUNT,
            'scope': report.get('scope', ''), 'max_version': report.get('max_version'),
            'native_ui_rendered': bool(report.get('native_ui_rendered', False)),
            'speakers_muted': bool(report.get('speakers_muted', False)),
            'native_output_audio_captured': bool(report.get('native_output_audio_captured', False)),
            'packaging_policy_lineage': lineage}


def jpeg_dimensions(data):
    """Read native JPEG frame dimensions without requiring an image library."""
    assert data.startswith(b'\xff\xd8') and data.endswith(b'\xff\xd9'), 'Truncated or non-JPEG screenshot'
    at = 2
    start_of_frame = {0xc0, 0xc1, 0xc2, 0xc3, 0xc5, 0xc6, 0xc7,
                      0xc9, 0xca, 0xcb, 0xcd, 0xce, 0xcf}
    while at < len(data) - 2:
        assert data[at] == 0xff, 'Invalid JPEG marker before frame header'
        while at < len(data) and data[at] == 0xff:
            at += 1
        assert at < len(data), 'Truncated JPEG marker'
        marker = data[at]
        at += 1
        assert marker not in {0x00, 0xd8, 0xd9, 0xda}, 'JPEG has no valid frame header'
        if marker == 0x01 or 0xd0 <= marker <= 0xd7:
            continue
        assert at + 2 <= len(data), 'Truncated JPEG segment'
        length = int.from_bytes(data[at:at + 2], 'big')
        assert length >= 2 and at + length <= len(data) - 2, 'Invalid JPEG segment length'
        if marker in start_of_frame:
            assert length >= 8, 'Truncated JPEG frame header'
            height = int.from_bytes(data[at + 3:at + 5], 'big')
            width = int.from_bytes(data[at + 5:at + 7], 'big')
            components = data[at + 7]
            assert width > 0 and height > 0 and components > 0 and length == 8 + 3 * components, 'Invalid JPEG dimensions/components'
            return width, height
        at += length
    raise AssertionError('JPEG frame header is missing')


def native_screenshot_evidence(native):
    """Bind every current capture to its bytes and the current native report."""
    assert native, 'Current screenshot evidence requires the native UX report'
    path = ROOT / NATIVE_SCREENSHOT_MANIFEST
    assert path.is_file(), 'Missing current native screenshot manifest'
    manifest = json.loads(path.read_text())
    assert manifest.get('version') == VERSION, 'Screenshot manifest belongs to an earlier release'
    evidence = manifest.get('native_evidence', {})
    assert evidence.get('report') == '../../../' + native['report'], 'Screenshot manifest must bind the current focused native report'
    report_path = ROOT / native['report']
    report = json.loads(report_path.read_text())
    assert evidence.get('sha256') == native['sha256'] == digest(report_path.read_bytes()), 'Screenshot/native report binding is stale'
    assert evidence.get('automated_checks_passed') == native['checks_passed'], 'Screenshot/native automated-check count differs'
    assert evidence.get('mouse_checks_passed') == native['mouse_checks_passed'], 'Screenshot/native mouse-check count differs'
    assert evidence.get('native_checks_total') == native['native_checks_total'], 'Screenshot/native combined count differs'
    assert evidence.get('visual_checks_are_separate_from_automated_count') is True, 'Visual and automated checks must remain separate'
    visual = report.get('visual_checks', [])
    assert visual and all(check.get('passed') is True for check in visual), 'Observed native visual checks are incomplete'
    assert set(NATIVE_SCREENSHOTS).issubset({check.get('evidence') for check in visual}), 'Each current screenshot needs a separately recorded native observation'
    assert evidence.get('observed_visual_checks_passed') == report.get('visual_checks_passed') == len(visual), 'Screenshot/native visual-check count differs'
    assert report.get('native_ui_rendered') is True, 'Native UI observations are required for current screenshots'
    hashes = manifest.get('runtime_sha256', {})
    assert hashes and hashes == report.get('source_sha256'), 'Screenshot runtime map differs from native verification'
    for relative, expected in hashes.items():
        source = ROOT / relative
        assert source.is_file() and digest(source.read_bytes()) == expected, f'Screenshot runtime evidence is stale: {relative}'
    captures = manifest.get('screenshots', [])
    required = {Path(relative).name: relative for relative in NATIVE_SCREENSHOTS}
    assert len(captures) == len(required), 'Expected both current LFO bank screenshots'
    seen = set()
    for capture in captures:
        name = capture.get('path')
        assert isinstance(name, str) and name in required and name not in seen, 'Unexpected or duplicate screenshot path'
        seen.add(name)
        data = (ROOT / required[name]).read_bytes()
        assert capture.get('format') == 'JPEG' and capture.get('image_modified') is False, f'Screenshot must retain original JPEG bytes: {name}'
        assert capture.get('bytes') == len(data) and capture.get('sha256') == digest(data), f'Screenshot bytes/hash differ: {name}'
        dimensions = jpeg_dimensions(data)
        assert (capture.get('width'), capture.get('height')) == dimensions, f'Screenshot dimensions differ: {name}'
        assert isinstance(capture.get('state', {}).get('playing'), bool), f'Screenshot playback state is required: {name}'
    assert seen == set(required), 'A required native screenshot is missing'
    return {'manifest': NATIVE_SCREENSHOT_MANIFEST, 'sha256': digest(path.read_bytes()),
            'images_verified': len(seen), 'native_report_sha256': native['sha256'],
            'runtime_files_verified': len(hashes), 'observed_visual_checks_passed': len(visual)}


def offline_evidence(report, allow_environment_blocked, native):
    suites = report.get('suites', [])
    passed = [suite for suite in suites if suite.get('status') == 'passed' and suite.get('exit_code') == 0]
    assert report.get('version') == VERSION and len(suites) == OFFLINE_SUITE_COUNT, 'Expected the complete v0.11.0 43-suite run.'
    if report.get('status') == 'passed':
        assert len(passed) == len(suites), 'A passed gate contains an incomplete suite.'
        return {'status': 'passed', 'passed': len(passed), 'total': len(suites), 'environment_blocked': []}
    assert allow_environment_blocked, 'Full gate did not pass. The explicit environment-block exception was not requested.'
    other = [suite for suite in suites if suite not in passed]
    assert len(passed) == OFFLINE_SUITE_COUNT - 1 and len(other) == 1, 'Environment exception requires exactly 42 passed suites and one blocked suite.'
    blocked = other[0]
    tail = blocked.get('output_tail', '')
    assert blocked.get('name') == 'DSP stress' and blocked.get('status') in {'blocked', 'environment-blocked'}, 'Only the recognized DSP stress environment block is eligible.'
    assert 'Sanitizer load violates platform policy' in tail and 'libclang_rt.ubsan_osx_dynamic.dylib' in tail, 'DSP failure is not the recognized macOS UBSan loader block.'
    assert native and native['checks_passed'] == NATIVE_CHECK_COUNT, 'Environment exception requires current hash-bound native UX evidence.'
    stress = json.loads((ROOT / 'verification_stress_dsp.json').read_text())
    assert stress.get('status') == 'blocked' and stress.get('stress_cases_executed') == 0 and stress.get('undefined_behavior_sanitizer_executed') is False, 'DSP stress report must disclose that no instrumented cases ran.'
    assert 'Sanitizer load violates platform policy' in stress.get('reason', ''), 'DSP stress report lacks the platform block reason.'
    hashes = stress.get('source_sha256', {})
    assert hashes, 'Blocked DSP report must bind the current source.'
    for relative, expected in hashes.items():
        source = ROOT / relative
        assert source.is_file() and digest(source.read_bytes()) == expected, f'Blocked DSP evidence is stale: {relative}'
    return {'status': 'incomplete', 'passed': OFFLINE_SUITE_COUNT - 1, 'total': OFFLINE_SUITE_COUNT,
            'environment_blocked': [{'suite': 'DSP stress', 'reason': stress['reason'], 'cases_executed': 0,
                                     'report': 'verification_stress_dsp.json'}]}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--output', type=Path, default=ROOT / 'dist' / (STEM + '.zip'))
    parser.add_argument('--allow-environment-blocked', action='store_true',
                        help='Allow only the disclosed macOS UBSan loader block after 42 other suites and current full native LFO checks pass.')
    args = parser.parse_args()
    output = args.output.resolve()
    for relative in NATIVE_SCREENSHOTS:
        screenshot = ROOT / relative
        assert screenshot.is_file() and screenshot.read_bytes().startswith(b'\xff\xd8'), f'Missing native JPEG screenshot: {relative}'
    report = json.loads((ROOT / 'verification_release.json').read_text())
    assert source_hashes() == report['source_sha256'], 'Source inputs changed or were added/removed since verification.'
    bundle_check()
    native = native_evidence()
    screenshots = native_screenshot_evidence(native)
    offline = offline_evidence(report, args.allow_environment_blocked, native)
    paths = []
    excluded = {'.git', 'dist', '__pycache__', '.venv', '.pytest_cache', 'user_sounds', 'user_recordings'}
    for p in sorted(ROOT.rglob('*')):
        rel = p.relative_to(ROOT)
        if not p.is_file() or any(part in excluded for part in rel.parts):
            continue
        if p.name in {'package_manifest.json', '.DS_Store'} or p.suffix in {'.pyc', '.pyo', '.zip', '.log'} or p.resolve() == output:
            continue
        assert not p.is_symlink(), f'Unexpected symlink: {rel}'
        paths.append(p)
    manifest = {'package': STEM, 'version': VERSION,
                'repository': 'https://github.com/modelcollapse/complex-dual-oscillator',
                'main_patch': 'Complex_Dual_Oscillator.maxpat',
                'status': ('Offline release verification passed; ' if offline['status'] == 'passed' else
                           'Offline gate incomplete: 42/43 suites passed; DSP stress could not run because macOS blocked the UBSan runtime; ')+
                          ('native UX fixture checks passed within the recorded scope.' if native else 'no current native UX report supplied.'),
                'native_max_executed': native is not None,
                'native_ui_rendered': native['native_ui_rendered'] if native else False,
                'native_evidence': native, 'hardware_connected': False,
                'offline_verification_report': 'verification_release.json',
                'offline_verification_sha256': digest((ROOT / 'verification_release.json').read_bytes()),
                'offline_evidence': offline,
                'historical_evidence': [name for name in ['verification_native_fix4.json', 'verification_drone_defaults.json',
                                        'verification_native_voices_v090.json', 'verification_native_speech_browser_v010.json', 'verification_native_autoplay.json',
                                        'verification_native_autoplay_v091.json', 'verification_native_ux_v091.json',
                                        'verification_native_mouse_capture_v091.json',
                                        'verification_native_mouse_capture_provenance_v091.json',
                                        'verification_native_mouse_state_checks_v091.json'] if (ROOT / name).is_file()],
                'historical_screenshot_manifests': ['media/images/screenshots/manifest_v090.json',
                                                  'media/images/screenshots/manifest_v091.json', 'media/images/screenshots/manifest_v010.json'],
                'layout_preview': 'UX_Overview.png', 'layout_preview_version': '0.6.2',
                'native_interface_screenshots': NATIVE_SCREENSHOTS,
                'native_screenshot_evidence': screenshots,
                'sound_format': 'dual-oscillator/8',
                'sound_parameters': 326, 'phrase_parameters': 20, 'speech_words': 92, 'speech_word_banks': 5, 'expanded_sound_parameters': 125, 'global_motion_parameters': 98,
                'global_lfos': 4, 'global_envelopes': 2, 'global_motion_routes': 16, 'global_motion_destinations': 138, 'factory_sounds': 30,
                'startup_factory': 11, 'startup_engine': 'Expanded',
                'main_presentation_size': [1280, 900],
                'files': [{'path': p.relative_to(ROOT).as_posix(), 'bytes': p.stat().st_size,
                           'sha256': digest(p.read_bytes())} for p in paths]}
    (ROOT / 'package_manifest.json').write_text(json.dumps(manifest, indent=2) + '\n')
    paths.append(ROOT / 'package_manifest.json')
    output.parent.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(output, 'w', compression=zipfile.ZIP_DEFLATED, compresslevel=9) as archive:
        for p in sorted(paths):
            rel = p.relative_to(ROOT)
            info = zipfile.ZipInfo(STEM + '/' + rel.as_posix(), date_time=(2026, 11, 28, 0, 0, 0))
            info.create_system = 3
            mode = 0o755 if 'MacOS' in rel.parts else 0o644
            info.external_attr = (stat.S_IFREG | mode) << 16
            info.compress_type = zipfile.ZIP_DEFLATED
            archive.writestr(info, p.read_bytes(), compresslevel=9)
    with zipfile.ZipFile(output) as archive:
        assert archive.testzip() is None
        assert len(archive.namelist()) == len(paths)
        for item in manifest['files']:
            assert digest(archive.read(STEM + '/' + item['path'])) == item['sha256'], item['path']
    checksum = digest(output.read_bytes())
    (output.parent / 'SHA256SUMS.txt').write_text(checksum + '  ' + output.name + '\n')
    print(json.dumps({'artifact': str(output), 'files': len(paths), 'bytes': output.stat().st_size,
                      'sha256': checksum, 'archive_integrity_verified': True,
                      'offline_gate_status': offline['status'], 'offline_suites_passed': offline['passed'],
                      'native_ux_checks_passed': native['checks_passed'] if native else 0,
                      'native_mouse_checks_passed': native['mouse_checks_passed'] if native else 0,
                      'native_checks_total': native['native_checks_total'] if native else 0}))


if __name__ == '__main__':
    main()
