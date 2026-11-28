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
VERSION = '0.8.0'
STEM = 'Complex_Dual_Oscillator_v0_8_0'
NATIVE_SCREENSHOTS = ['media/images/screenshots/07-expressive-motion.jpg',
                      'media/images/screenshots/08-wave-recovery-preview.jpg',
                      'media/images/screenshots/09-main-factory-motion.jpg']


def digest(data):
    return hashlib.sha256(data).hexdigest()


def native_evidence():
    """Use only current, hash-bound native UX evidence; older reports are historical."""
    name = 'verification_native_ux.json'
    path = ROOT / name
    if not path.is_file():
        return None
    report = json.loads(path.read_text())
    assert report.get('version') == VERSION, 'Native UX report belongs to an earlier instrument version.'
    assert report.get('status') == 'passed' and report.get('native'), 'Native UX report did not pass.'
    checks = report.get('checks', [])
    assert checks and all(check.get('passed') for check in checks), 'Native UX checks are incomplete.'
    hashes = report.get('source_sha256', {})
    assert hashes, 'Native UX report must bind the tested runtime files by SHA-256.'
    required = {'Complex_Dual_Oscillator.maxpat', 'oscillator_presets.js',
                'Global_Motion.maxpat', 'global_motion_ui.js', 'global_motion_meter.js',
                'global_lfo.gendsp', 'global_lfo.genexpr', 'wave_bank_thumbnails.js',
                'oscillator_materials_v061.js', 'Expanded_Oscillators_v061.maxpat', 'expanded_ui.js',
                'coupled_core.gendsp', 'expanded_core_v061.gendsp',
                'save_bundle_node.js', 'save_bundle_store.cjs', 'workspace_paths.cjs',
                'workspace_recovery.js', 'frame_audition.js', 'global_motion_indicators.js',
                'global_motion_range.js', 'global_motion_badge.js'}
    assert required.issubset(hashes), 'Native UX report must bind the current modulation and thumbnail runtime files.'
    for relative, expected in hashes.items():
        source = ROOT / relative
        assert source.is_file() and digest(source.read_bytes()) == expected, f'Native UX evidence is stale: {relative}'
    return {'report': name, 'sha256': digest(path.read_bytes()), 'checks_passed': len(checks),
            'scope': report.get('scope', ''), 'max_version': report.get('max_version'),
            'native_ui_rendered': bool(report.get('native_ui_rendered', False)),
            'speakers_muted': bool(report.get('speakers_muted', False)),
            'native_output_audio_captured': bool(report.get('native_output_audio_captured', False))}


def offline_evidence(report, allow_environment_blocked, native):
    suites = report.get('suites', [])
    passed = [suite for suite in suites if suite.get('status') == 'passed' and suite.get('exit_code') == 0]
    assert report.get('version') == VERSION and len(suites) == 35, 'Expected the complete v0.8.0 35-suite run.'
    if report.get('status') == 'passed':
        assert len(passed) == len(suites), 'A passed gate contains an incomplete suite.'
        return {'status': 'passed', 'passed': len(passed), 'total': len(suites), 'environment_blocked': []}
    assert allow_environment_blocked, 'Full gate did not pass. The explicit environment-block exception was not requested.'
    other = [suite for suite in suites if suite not in passed]
    assert len(passed) == 34 and len(other) == 1, 'Environment exception requires exactly 34 passed suites and one blocked suite.'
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
    return {'status': 'incomplete', 'passed': 34, 'total': 35,
            'environment_blocked': [{'suite': 'DSP stress', 'reason': stress['reason'], 'cases_executed': 0,
                                     'report': 'verification_stress_dsp.json'}]}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--output', type=Path, default=ROOT / 'dist' / (STEM + '.zip'))
    parser.add_argument('--allow-environment-blocked', action='store_true',
                        help='Allow only the disclosed macOS UBSan loader block after 34 other suites and current native UX checks pass.')
    args = parser.parse_args()
    output = args.output.resolve()
    for relative in NATIVE_SCREENSHOTS:
        screenshot = ROOT / relative
        assert screenshot.is_file() and screenshot.read_bytes().startswith(b'\xff\xd8'), f'Missing native JPEG screenshot: {relative}'
    report = json.loads((ROOT / 'verification_release.json').read_text())
    assert source_hashes() == report['source_sha256'], 'Source inputs changed or were added/removed since verification.'
    bundle_check()
    native = native_evidence()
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
                           'Offline gate incomplete: 34/35 suites passed; DSP stress could not run because macOS blocked the UBSan runtime; ')+
                          ('native UX fixture checks passed within the recorded scope.' if native else 'no current native UX report supplied.'),
                'native_max_executed': native is not None,
                'native_ui_rendered': native['native_ui_rendered'] if native else False,
                'native_evidence': native, 'hardware_connected': False,
                'offline_verification_report': 'verification_release.json',
                'offline_verification_sha256': digest((ROOT / 'verification_release.json').read_bytes()),
                'offline_evidence': offline,
                'historical_evidence': ['verification_native_fix4.json', 'verification_drone_defaults.json'],
                'layout_preview': 'UX_Overview.png', 'layout_preview_version': '0.6.2',
                'native_interface_screenshots': NATIVE_SCREENSHOTS,
                'sound_format': 'dual-oscillator/5',
                'sound_parameters': 250, 'expanded_sound_parameters': 125, 'global_motion_parameters': 54,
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
            info = zipfile.ZipInfo(STEM + '/' + rel.as_posix(), date_time=(2026, 11, 27, 0, 0, 0))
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
                      'native_ux_checks_passed': native['checks_passed'] if native else 0}))


if __name__ == '__main__':
    main()
