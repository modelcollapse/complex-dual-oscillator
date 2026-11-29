#!/usr/bin/env python3
"""Package the verified working tree, preserving third-party bundles and notices."""
from __future__ import annotations

import argparse
import hashlib
import json
from pathlib import Path
import stat
import zipfile

from verify_all import bundle_check, source_hashes

ROOT = Path(__file__).resolve().parents[1]
VERSION = '0.9.1'
STEM = 'Complex_Dual_Oscillator_v0_9_1'
NATIVE_SCREENSHOTS = ['media/images/screenshots/16-auto-play-selection.jpg']
NATIVE_SCREENSHOT_MANIFEST = 'media/images/screenshots/manifest_v091.json'


def digest(data):
    return hashlib.sha256(data).hexdigest()


def native_evidence():
    """Use only current, hash-bound native UX evidence; older reports are historical."""
    name = 'verification_native_autoplay.json'
    path = ROOT / name
    if not path.is_file():
        return None
    report = json.loads(path.read_text())
    alias = ROOT / 'verification_native_ux.json'
    assert alias.is_file() and alias.read_bytes() == path.read_bytes(), 'Current native UX alias must match the auto-play report byte for byte.'
    assert report.get('version') == VERSION, 'Native UX report belongs to an earlier instrument version.'
    assert report.get('status') == 'passed' and report.get('native'), 'Native UX report did not pass.'
    checks = report.get('checks', [])
    assert checks and all(check.get('passed') for check in checks), 'Native UX checks are incomplete.'
    mouse_checks = report.get('mouse_click_checks', [])
    assert len(mouse_checks) == 6 and all(check.get('passed') is True for check in mouse_checks), 'Verify both mouse directions of Auto Play, Play/Stop and Hold/Release.'
    assert report.get('automated_checks_passed') == len(checks) and report.get('mouse_checks_passed') == len(mouse_checks), 'Native automated and physical mouse counts must remain separate.'
    assert report.get('native_checks_total') == len(checks) + len(mouse_checks), 'Incomplete combined native check count.'
    hashes = report.get('source_sha256', {})
    assert hashes, 'Native UX report must bind the tested runtime files by SHA-256.'
    required = {'Complex_Dual_Oscillator.maxpat', 'oscillator_presets.js',
                'Global_Motion.maxpat', 'global_motion_ui.js', 'global_motion_meter.js',
                'global_lfo.gendsp', 'global_lfo.genexpr', 'wave_bank_thumbnails.js',
                'oscillator_materials_v061.js', 'Expanded_Oscillators_v061.maxpat', 'expanded_ui.js',
                'coupled_core.gendsp', 'expanded_core_v061.gendsp',
                'save_bundle_node.js', 'save_bundle_store.cjs', 'workspace_paths.cjs',
                'workspace_recovery.js', 'frame_audition.js', 'global_motion_indicators.js',
                'global_motion_range.js', 'global_motion_badge.js',
                'Expanded_Performance.maxpat', 'performance_ui.js'}
    assert required.issubset(hashes), 'Native UX report must bind the current modulation and thumbnail runtime files.'
    for relative, expected in hashes.items():
        source = ROOT / relative
        assert source.is_file() and digest(source.read_bytes()) == expected, f'Native UX evidence is stale: {relative}'
    return {'report': name, 'sha256': digest(path.read_bytes()), 'checks_passed': len(checks),
            'mouse_checks_passed': len(mouse_checks), 'native_checks_total': len(checks) + len(mouse_checks),
            'scope': report.get('scope', ''), 'max_version': report.get('max_version'),
            'native_ui_rendered': bool(report.get('native_ui_rendered', False)),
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
    assert evidence.get('observed_visual_checks_passed') == report.get('visual_checks_passed') == len(visual), 'Screenshot/native visual-check count differs'
    assert report.get('native_ui_rendered') is True, 'Native UI observations are required for current screenshots'
    hashes = manifest.get('runtime_sha256', {})
    assert hashes and hashes == report.get('source_sha256'), 'Screenshot runtime map differs from native verification'
    for relative, expected in hashes.items():
        source = ROOT / relative
        assert source.is_file() and digest(source.read_bytes()) == expected, f'Screenshot runtime evidence is stale: {relative}'
    captures = manifest.get('screenshots', [])
    required = {Path(relative).name: relative for relative in NATIVE_SCREENSHOTS}
    assert len(captures) == len(required), 'Expected the current selection-auto-play native screenshot'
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
    assert report.get('version') == VERSION and len(suites) == 38, 'Expected the complete v0.9.1 38-suite run.'
    if report.get('status') == 'passed':
        assert len(passed) == len(suites), 'A passed gate contains an incomplete suite.'
        return {'status': 'passed', 'passed': len(passed), 'total': len(suites), 'environment_blocked': []}
    assert allow_environment_blocked, 'Full gate did not pass. The explicit environment-block exception was not requested.'
    other = [suite for suite in suites if suite not in passed]
    assert len(passed) == 37 and len(other) == 1, 'Environment exception requires exactly 37 passed suites and one blocked suite.'
    blocked = other[0]
    tail = blocked.get('output_tail', '')
    assert blocked.get('name') == 'DSP stress' and blocked.get('status') in {'blocked', 'environment-blocked'}, 'Only the recognized DSP stress environment block is eligible.'
    assert 'Sanitizer load violates platform policy' in tail and 'libclang_rt.ubsan_osx_dynamic.dylib' in tail, 'DSP failure is not the recognized macOS UBSan loader block.'
    assert native and native['checks_passed'] >= 19, 'Environment exception requires current hash-bound native UX evidence.'
    stress = json.loads((ROOT / 'verification_stress_dsp.json').read_text())
    assert stress.get('status') == 'blocked' and stress.get('stress_cases_executed') == 0 and stress.get('undefined_behavior_sanitizer_executed') is False, 'DSP stress report must disclose that no instrumented cases ran.'
    assert 'Sanitizer load violates platform policy' in stress.get('reason', ''), 'DSP stress report lacks the platform block reason.'
    hashes = stress.get('source_sha256', {})
    assert hashes, 'Blocked DSP report must bind the current source.'
    for relative, expected in hashes.items():
        source = ROOT / relative
        assert source.is_file() and digest(source.read_bytes()) == expected, f'Blocked DSP evidence is stale: {relative}'
    return {'status': 'incomplete', 'passed': 37, 'total': 38,
            'environment_blocked': [{'suite': 'DSP stress', 'reason': stress['reason'], 'cases_executed': 0,
                                     'report': 'verification_stress_dsp.json'}]}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--output', type=Path, default=ROOT / 'dist' / (STEM + '.zip'))
    parser.add_argument('--allow-environment-blocked', action='store_true',
                        help='Allow only the disclosed macOS UBSan loader block after 37 other suites and current native UX checks pass.')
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
                           'Offline gate incomplete: 37/38 suites passed; DSP stress could not run because macOS blocked the UBSan runtime; ')+
                          ('native UX fixture checks passed within the recorded scope.' if native else 'no current native UX report supplied.'),
                'native_max_executed': native is not None,
                'native_ui_rendered': native['native_ui_rendered'] if native else False,
                'native_evidence': native, 'hardware_connected': False,
                'offline_verification_report': 'verification_release.json',
                'offline_verification_sha256': digest((ROOT / 'verification_release.json').read_bytes()),
                'offline_evidence': offline,
                'historical_evidence': ['verification_native_fix4.json', 'verification_drone_defaults.json',
                                        'verification_native_voices_v090.json'],
                'historical_screenshot_manifests': ['media/images/screenshots/manifest_v090.json'],
                'layout_preview': 'UX_Overview.png', 'layout_preview_version': '0.6.2',
                'native_interface_screenshots': NATIVE_SCREENSHOTS,
                'native_screenshot_evidence': screenshots,
                'sound_format': 'dual-oscillator/6',
                'sound_parameters': 260, 'expanded_sound_parameters': 125, 'global_motion_parameters': 54,
                'global_lfos': 2, 'global_envelopes': 2, 'global_motion_routes': 8, 'global_motion_destinations': 132, 'factory_sounds': 30,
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
