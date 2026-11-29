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
VERSION = '0.10.0'
STEM = 'Complex_Dual_Oscillator_v0_10_0'
OFFLINE_SUITE_COUNT = 42
NATIVE_CASE_COUNT = 114
NATIVE_CHECK_COUNT = 214
NATIVE_WORD_IDS = list(range(92)) + [0, 1, 90, 91]
NATIVE_SCREENSHOTS = [
    'media/images/screenshots/17-speech-word-browser.jpg',
    'media/images/screenshots/18-speech-phrases.jpg',
    'media/images/screenshots/19-speech-global-motion.jpg',
]
NATIVE_SCREENSHOT_MANIFEST = 'media/images/screenshots/manifest_v010.json'


def digest(data):
    return hashlib.sha256(data).hexdigest()


def native_plan():
    plan = [{'id': 'startup', 'expected_checks': 1}]
    plan += [{'id': 'word/' + str(index), 'expected_checks': 2, 'global_word_id': ident}
             for index, ident in enumerate(NATIVE_WORD_IDS)]
    plan += [{'id': 'mode/' + str(index), 'expected_checks': 1} for index in range(6)]
    plan += [{'id': 'lpg/' + str(index), 'expected_checks': 1} for index in range(4)]
    plan += [{'id': 'global', 'expected_checks': 1}, {'id': 'persistence', 'expected_checks': 3},
             {'id': 'phrase/two-banks', 'expected_checks': 1}, {'id': 'phrase/stop-loop', 'expected_checks': 1},
             {'id': 'phrase/stop-queued', 'expected_checks': 1}, {'id': 'phrase/unsupported', 'expected_checks': 2},
             {'id': 'cleanup', 'expected_checks': 2}]
    return plan


def finite(value):
    return type(value) in (int, float) and math.isfinite(value)


def native_cases(report):
    """Reject partial pilots, invented plans and weak expected/wrong-word evidence."""
    plan = native_plan()
    assert report.get('acceptance_complete_plan') is True, 'A Speech browser pilot is not complete native release evidence.'
    assert report.get('planned_case_count') == len(plan) == NATIVE_CASE_COUNT
    assert report.get('planned_check_count') == NATIVE_CHECK_COUNT
    assert report.get('planned_word_identities') == len(NATIVE_WORD_IDS)
    assert report.get('planned_cases') == plan, 'Native planned cases differ from the full acceptance plan.'
    cases, checks = report.get('cases', []), report.get('checks', [])
    assert len(cases) == NATIVE_CASE_COUNT and len(checks) == NATIVE_CHECK_COUNT, 'Incomplete native case/assertion count.'
    assert [case.get('id') for case in cases] == [case['id'] for case in plan], 'Missing, duplicate or reordered native cases.'
    assert all(check.get('passed') is True and check.get('name') for check in checks), 'Native assertions did not all pass.'
    assert set(check.get('case_id') for check in checks) == {case['id'] for case in plan}, 'Orphaned native assertions.'
    for case, expected in zip(cases, plan):
        actual = [check for check in checks if check['case_id'] == case['id']]
        assert case.get('passed') is True and case.get('checks') == len(actual) == expected['expected_checks'], 'Incomplete native case: ' + case['id']
    catalog = json.loads((ROOT / 'source/speech_catalog.json').read_text())
    assert catalog.get('version') == VERSION and catalog.get('word_count') == 92 and len(catalog.get('banks', [])) == 5
    flat = [(bank, word) for bank in catalog['banks'] for word in bank['words']]
    assert len(flat) == 92
    identities = report.get('identities', [])
    assert len(identities) == len(NATIVE_WORD_IDS), 'Incomplete native word-identity coverage.'
    sample_rate = report.get('native_sample_rate')
    assert finite(sample_rate) and sample_rate >= 8000, 'Actual native sample rate is required.'
    by_id = {case['id']: case for case in cases}
    for index, (identity, global_id) in enumerate(zip(identities, NATIVE_WORD_IDS)):
        bank, word = flat[global_id]
        assert identity.get('global_word_id') == global_id and identity.get('side') in ('a', 'b')
        assert identity.get('bank') == bank['index'] and identity.get('word') == word['index'] and identity.get('name') == word['name']
        assert identity.get('expected_reference_word') == word['index']
        assert identity.get('negative_reference_word') == (word['index'] + 1) % len(bank['words']), 'Adjacent wrong-word reference differs.'
        assert identity.get('identity_passed') is True and identity.get('control_errors') == []
        assert finite(identity.get('bank_pot_settle_observed_ms')) and identity['bank_pot_settle_observed_ms'] >= 0
        expected_distance, negative_distance = identity.get('expected_distance'), identity.get('negative_distance')
        assert finite(expected_distance) and finite(negative_distance) and 0 <= expected_distance < .35
        assert negative_distance > expected_distance + .015, 'Expected word does not beat the negative reference.'
        assert identity.get('admissible_thresholds') == {'expected_distance_less_than': .35, 'negative_distance_exceeds_expected_by': .015}, 'Native identity thresholds were changed.'
        audio = identity.get('audio', {})
        assert audio.get('finite') is True and type(audio.get('frames')) is int and audio['frames'] >= 512
        assert audio.get('capture_guard_ms') == 50 and finite(audio.get('capture_elapsed_ms')) and audio['capture_elapsed_ms'] > 50
        assert finite(audio.get('capture_measured_ms')) and audio['capture_measured_ms'] == audio['capture_elapsed_ms'] - 50
        assert audio['frames'] == math.floor(sample_rate * audio['capture_measured_ms'] / 1000) and audio['frames'] <= math.ceil(sample_rate * 8), 'Native reference capture is incomplete or truncated.'
        assert all(finite(audio.get(key)) and 1e-5 < audio[key] < 10 for key in ('actual_peak', 'reference_peak', 'negative_peak'))
        assert finite(audio.get('actual_rms')) and 0 < audio['actual_rms'] <= audio['actual_peak']
        case_id = 'word/' + str(index)
        assert by_id[case_id].get('details') == identity
        assert all(check.get('details') == identity for check in checks if check['case_id'] == case_id), 'Word evidence differs between case and assertions.'
    assert {identity['side'] for identity in identities} == {'a', 'b'}
    assert by_id['startup'].get('details', {}).get('play') == 0, 'Fresh native startup must be stopped.'
    modes = report.get('control_cases', [])
    assert len(modes) == 6 and {(case.get('mode'), case.get('routing')) for case in modes} == {(mode, routing) for mode in range(3) for routing in range(2)}
    assert all(case.get('mapping') in ('word', 'frame') for case in modes)
    callbacks = report.get('widget_callback_counts', {})
    assert all(type(callbacks.get(side + '_' + suffix)) is int and callbacks[side + '_' + suffix] > 0
               for side in ('a', 'b') for suffix in ('speech_bank', 'speech_word', 'lpg_colour')), 'Actual native menu/LPG callbacks were not observed.'
    opened = by_id['phrase/two-banks'].get('details', {}).get('window_open', {})
    assert opened.get('requested_via') == 'controller.speech_phrase_open(a) -> receive/open/pcontrol'
    assert opened.get('before_visible') is False and opened.get('after_visible') is True, 'Native Phrase window did not visibly open through the actual host path.'
    assert opened.get('timed_out') is False and opened.get('error') is None
    assert finite(opened.get('open_elapsed_ms')) and opened['open_elapsed_ms'] >= 0
    assert isinstance(opened.get('title'), str) and opened['title'].strip(), 'Actual native Phrase window title is required.'
    phrase_check = next(check for check in checks if check['case_id'] == 'phrase/two-banks')
    assert phrase_check.get('details', {}).get('window_open') == opened, 'Native opening evidence differs between case and assertion.'
    closed = report.get('phrase_window_cleanup', {})
    assert closed.get('requested_via') == 'speech_phrase_pcontrol.close'
    assert closed.get('before_visible') is True and closed.get('after_visible') is False and closed.get('closed') is True, 'Native Phrase window was not closed after verification.'
    assert closed.get('timed_out') is False and closed.get('error') is None
    assert finite(closed.get('close_elapsed_ms')) and closed['close_elapsed_ms'] >= 0
    cleanup_details = by_id['cleanup'].get('details', {})
    assert cleanup_details.get('window_close') == closed, 'Native cleanup visibility differs between report and case.'
    window_checks = [check for check in checks if check['case_id'] == 'cleanup' and 'window_close' in (check.get('details') or {})]
    assert len(window_checks) == 1 and window_checks[0]['details']['window_close'] == closed
    assert window_checks[0]['details'].get('widget_callback_counts') == callbacks, 'Native cleanup assertion must retain actual widget callback evidence.'
    assert report.get('cleanup_pending') is False
    restore = report.get('dsp_restore', {})
    assert type(report.get('initial_dsp')) is int and report['initial_dsp'] in (0, 1)
    assert restore.get('requested') == restore.get('observed') == report['initial_dsp'] and restore.get('fresh_reply') is True
    assert type(restore.get('reply_count')) is int and restore['reply_count'] > 0 and finite(restore.get('elapsed_ms')) and restore['elapsed_ms'] >= 0, 'Fresh native DSP restoration is incomplete.'
    assert cleanup_details.get('dsp_restore') == restore, 'Native cleanup case must bind the actual fresh DSP restoration.'
    return len(identities)


def native_evidence():
    """Only the full current Speech browser run can qualify this release."""
    name = 'verification_native_speech_browser.json'
    path = ROOT / name
    if not path.is_file():
        return None
    report = json.loads(path.read_text())
    alias = ROOT / 'verification_native_ux.json'
    assert alias.is_file() and alias.read_bytes() == path.read_bytes(), 'Current native UX alias must match the Speech browser report byte for byte.'
    assert report.get('version') == VERSION and report.get('status') == 'passed' and report.get('native') is True
    assert not report.get('error') and report.get('started_at') and report.get('finished_at'), 'Native run did not complete successfully.'
    identities = native_cases(report)
    checks = report['checks']
    assert report.get('checks_passed') == report.get('automated_checks_passed') == len(checks) == NATIVE_CHECK_COUNT
    assert report.get('mouse_click_checks') == [] and report.get('mouse_checks_passed') == 0
    assert report.get('native_checks_total') == len(checks) and not report.get('mouse_evidence_import'), 'Historical mouse observations are not current native checks.'
    assert report.get('speaker_routes_muted') == 2 and report.get('capture_guard_ms') == 50 and report.get('fixture_only_reference_engines') == 2
    hashes = report.get('source_sha256', {})
    runtime_names = {p.name for p in ROOT.iterdir() if p.is_file() and p.suffix in {'.js', '.cjs', '.maxpat', '.gendsp', '.genexpr'}}
    assert len(hashes) == len(runtime_names) == 43 and set(hashes) == runtime_names, 'Bind all 43 current delivered runtime files.'
    assert {'speech_catalog.js', 'speech_phrase_ui.js', 'Speech_Phrases.maxpat'}.issubset(hashes)
    for relative, expected in hashes.items():
        source = ROOT / relative
        assert source.is_file() and digest(source.read_bytes()) == expected, f'Native evidence is stale: {relative}'
    provenance = report.get('provenance', {})
    assert provenance.get('runtime_source_sha256') == hashes and provenance.get('runtime_files_hashed') == 43
    assert provenance.get('read_only_event_observers') == 7
    bindings = {'suite_source_sha256': 'source/native_speech_browser_suite.js',
                'fixture_generator_sha256': 'source/native_speech_browser_fixture.py',
                'catalog_sha256': 'source/speech_catalog.json', 'catalog_js_sha256': 'speech_catalog.js'}
    for key, relative in bindings.items():
        assert provenance.get(key) == digest((ROOT / relative).read_bytes()), 'Stale native suite/catalog/generator: ' + relative
    expected_suite = (ROOT / 'speech_catalog.js').read_bytes() + b'\n' + (ROOT / 'source/native_speech_browser_suite.js').read_bytes()
    assert provenance.get('suite_sha256') == digest(expected_suite), 'Executed native suite must include the current catalog prefix.'
    fixture = report.get('fixture', {})
    assert fixture.get('generator') == 'source/native_speech_browser_fixture.py' and fixture.get('suite') == 'source/native_speech_browser_suite.js'
    fixture_sha = provenance.get('fixture_sha256', '')
    assert isinstance(fixture_sha, str) and len(fixture_sha) == 64 and all(character in '0123456789abcdef' for character in fixture_sha)
    assert fixture.get('fixture_sha256') == fixture_sha and fixture.get('suite_sha256') == provenance['suite_sha256'], 'Native fixture identity differs.'
    return {'report': name, 'sha256': digest(path.read_bytes()), 'checks_passed': len(checks),
            'mouse_checks_passed': 0, 'native_checks_total': len(checks), 'cases_passed': NATIVE_CASE_COUNT,
            'word_identity_captures': identities, 'scope': report.get('scope', ''),
            'max_version': report.get('max_version'), 'native_ui_rendered': bool(report.get('native_ui_rendered', False)),
            'speakers_muted': bool(report.get('speakers_muted', False)),
            'native_output_audio_captured': bool(report.get('native_output_audio_captured', False))}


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
    assert len(captures) == len(required), 'Expected all three current Speech browser/phrase/motion screenshots'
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
    assert report.get('version') == VERSION and len(suites) == OFFLINE_SUITE_COUNT, 'Expected the complete v0.10.0 42-suite run.'
    if report.get('status') == 'passed':
        assert len(passed) == len(suites), 'A passed gate contains an incomplete suite.'
        return {'status': 'passed', 'passed': len(passed), 'total': len(suites), 'environment_blocked': []}
    assert allow_environment_blocked, 'Full gate did not pass. The explicit environment-block exception was not requested.'
    other = [suite for suite in suites if suite not in passed]
    assert len(passed) == OFFLINE_SUITE_COUNT - 1 and len(other) == 1, 'Environment exception requires exactly 41 passed suites and one blocked suite.'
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
                        help='Allow only the disclosed macOS UBSan loader block after 41 other suites and current full native Speech checks pass.')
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
                           'Offline gate incomplete: 41/42 suites passed; DSP stress could not run because macOS blocked the UBSan runtime; ')+
                          ('native UX fixture checks passed within the recorded scope.' if native else 'no current native UX report supplied.'),
                'native_max_executed': native is not None,
                'native_ui_rendered': native['native_ui_rendered'] if native else False,
                'native_evidence': native, 'hardware_connected': False,
                'offline_verification_report': 'verification_release.json',
                'offline_verification_sha256': digest((ROOT / 'verification_release.json').read_bytes()),
                'offline_evidence': offline,
                'historical_evidence': [name for name in ['verification_native_fix4.json', 'verification_drone_defaults.json',
                                        'verification_native_voices_v090.json', 'verification_native_autoplay.json',
                                        'verification_native_autoplay_v091.json', 'verification_native_ux_v091.json',
                                        'verification_native_mouse_capture_v091.json',
                                        'verification_native_mouse_capture_provenance_v091.json',
                                        'verification_native_mouse_state_checks_v091.json'] if (ROOT / name).is_file()],
                'historical_screenshot_manifests': ['media/images/screenshots/manifest_v090.json',
                                                  'media/images/screenshots/manifest_v091.json'],
                'layout_preview': 'UX_Overview.png', 'layout_preview_version': '0.6.2',
                'native_interface_screenshots': NATIVE_SCREENSHOTS,
                'native_screenshot_evidence': screenshots,
                'sound_format': 'dual-oscillator/7',
                'sound_parameters': 282, 'phrase_parameters': 20, 'speech_words': 92, 'speech_word_banks': 5, 'expanded_sound_parameters': 125, 'global_motion_parameters': 54,
                'global_lfos': 2, 'global_envelopes': 2, 'global_motion_routes': 8, 'global_motion_destinations': 138, 'factory_sounds': 30,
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
