#!/usr/bin/env python3
"""Run the delivered offline gate; this does not launch or validate native Max."""
from __future__ import annotations

import hashlib
import json
from pathlib import Path
import platform
import shutil
import subprocess
import sys
import time

ROOT = Path(__file__).resolve().parents[1]


def source_hashes():
    suffixes = {'.py', '.cjs', '.js', '.maxpat', '.gendsp', '.genexpr'}
    names = {'instrument_spec.json', 'parameter_schema.json', 'requirements-test.txt', 'dependency_manifest.json'}
    result = {}
    for p in sorted(ROOT.rglob('*')):
        rel = p.relative_to(ROOT)
        if not p.is_file() or any(part in {'.git', 'dist', '__pycache__', '.venv'} for part in rel.parts):
            continue
        if (p.suffix in suffixes or p.name in names or rel.as_posix() == 'source/BUILD_CONTRACT.md'
                or (rel.parts[0] == '.github' and p.suffix in {'.yml', '.yaml'})
                or (rel.parts[0] == 'source' and p.suffix == '.json' and not p.name.endswith('_validation.json'))):
            result[rel.as_posix()] = hashlib.sha256(p.read_bytes()).hexdigest()
    return result


def bundle_check():
    manifest = json.loads((ROOT / 'dependency_manifest.json').read_text())
    for entry in manifest['files']:
        p = ROOT / entry['path']
        assert p.is_file(), f"Missing third-party file: {entry['path']}"
        assert hashlib.sha256(p.read_bytes()).hexdigest() == entry['sha256'], f"Third-party hash mismatch: {entry['path']}"
    count = 0
    for p in ROOT.rglob('*'):
        if p.is_file() and p.suffix in {'.maxpat', '.gendsp', '.maxhelp'}:
            json.loads(p.read_text())
            count += 1
    return {'third_party_files': len(manifest['files']), 'patch_json_files': count}


def main():
    if not shutil.which('node') or not (shutil.which('g++') or shutil.which('c++')):
        raise SystemExit('Required: Node.js and a C++17 compiler with UBSan support (g++ recommended).')
    try:
        import numpy
    except ImportError:
        raise SystemExit('Install the numerical dependency: python3 -m pip install -r requirements-test.txt')
    py = sys.executable
    suites = [
        ('coupled DSP', [py, 'source/verify_dsp.py'], None),
        ('core CV', [py, 'source/verify_core_cv.py', '--output', 'verification_core_cv.json'], None),
        ('FLUX DSP', [py, 'source/verify_flux_dsp.py'], None),
        ('trigger', [py, 'source/verify_trigger.py'], None),
        ('Gen lexical safety', [py, 'source/verify_gen_lexing.py'], None),
        ('Expanded DSP', [py, 'source/verify_expanded_dsp.py'], None),
        ('Global Motion DSP', [py, 'source/verify_global_motion.py'], None),
        ('sequencer modulation DSP', [py, 'source/verify_sequencer_dsp.py'], None),
        ('sample, spectral and monitor DSP', [py, 'source/verify_sample_spectral.py'], None),
        ('recording counter', [py, 'source/verify_recording_counter.py'], None),
        ('atomic portable sound saves', ['node', 'source/verify_save_safety.cjs'], None),
        ('workspace recovery paths', ['node', 'source/verify_workspace_paths.cjs'], None),
        ('workspace recovery', ['node', 'source/verify_workspace_recovery.cjs'], None),
        ('selected frame audition', ['node', 'source/verify_frame_audition.cjs'], None),
        ('motion indicators', ['node', 'source/verify_global_motion_indicators.cjs'], None),
        ('main controller', ['node', 'source/validate_controller.cjs'], 'source/controller_validation.json'),
        ('selection auto-play', ['node', 'source/verify_auto_play.cjs'], None),
        ('compiled speech catalog', [py, 'source/verify_speech_catalog.py'], None),
        ('native speech fixture contract', ['node', 'source/verify_native_speech_browser.cjs'], None),
        ('native LFO fixture contract', ['node', 'source/verify_native_lfo_expansion.cjs'], None),
        ('native sequencer fixture contract', ['node', 'source/verify_native_sequencer.cjs'], None),
        ('sequencer controller', ['node', 'source/verify_sequencer_controller.cjs'], None),
        ('tactile and sequencer UI', ['node', 'source/verify_synth_ui.cjs'], None),
        ('speech browser controls', ['node', 'source/verify_speech_browser.cjs'], None),
        ('speech phrase reader', ['node', 'source/verify_speech_phrases.cjs'], None),
        ('Global Motion controller', ['node', 'source/verify_global_motion_controller.cjs'], None),
        ('Global Motion UI', ['node', 'source/verify_global_motion_ui.cjs'], None),
        ('FLUX controller', ['node', 'source/validate_flux_controller.cjs'], 'source/flux_controller_validation.json'),
        ('materials', ['node', 'source/verify_materials.cjs'], None),
        ('materials message selectors', ['node', 'source/verify_materials_messages.cjs'], None),
        ('material drafts and history', ['node', 'source/verify_material_ux.cjs'], None),
        ('transaction playback', ['node', 'source/verify_transport_ux.cjs'], 'verification_transport_ux.json'),
        ('sound history', ['node', 'source/verify_sound_history.cjs'], 'verification_sound_history.json'),
        ('Expanded UI', ['node', 'source/verify_expanded_ui.cjs'], None),
        ('performance UI', ['node', 'source/verify_performance_ui.cjs'], None),
        ('every Expanded voice context', ['node', 'source/verify_expanded_context.cjs'], None),
        ('vocal controls and compatibility', ['node', 'source/verify_vocal_controls.cjs'], None),
        ('monitor UI', ['node', 'source/verify_monitor.cjs'], None),
        ('monitor strip', ['node', 'source/verify_monitor_strip.cjs'], None),
        ('main graph', [py, 'source/audit_host.py', '--output', 'verification_host.json'], None),
        ('FLUX graph', [py, 'source/audit_flux_host.py', '--output', 'verification_flux_host.json'], None),
        ('control UI graph', [py, 'source/audit_control_ui.py', '--output', 'verification_control_ui.json'], None),
        ('Global Motion host', [py, 'source/verify_global_motion_host.py'], None),
        ('Expanded graph', [py, 'source/audit_expanded_host.py'], None),
        ('DSP stress', [py, 'source/stress_dsp.py'], None),
        ('controller stress', ['node', 'source/stress_controller.cjs'], None),
        ('material and recording stress', ['node', 'source/stress_materials.cjs'], None),
    ]
    start = time.perf_counter()
    report = {'status': 'running', 'version': '0.12.0',
              'scope': 'Offline numerical references, deterministic Max API mocks and serialized graph audits.',
              'native_max_executed': False, 'native_externals_executed': False,
              'hardware_tested': False, 'realtime_cpu_tested': False,
              'python_version': platform.python_version(), 'numpy_version': numpy.__version__,
              'source_sha256': source_hashes(), 'suites': []}
    destination = ROOT / 'verification_release.json'
    destination.write_text(json.dumps(report, indent=2) + '\n')
    try:
        report['bundle_integrity'] = bundle_check()
        for name, command, stdout_report in suites:
            began = time.perf_counter()
            completed = subprocess.run(command, cwd=ROOT, text=True, capture_output=True)
            entry = {'name': name, 'command': ['python3' if v == py else v for v in command],
                     'exit_code': completed.returncode, 'seconds': round(time.perf_counter() - began, 3),
                     'status': 'passed' if completed.returncode == 0 else 'failed'}
            if completed.returncode == 0 and stdout_report:
                parsed = json.loads(completed.stdout)
                (ROOT / stdout_report).write_text(json.dumps(parsed, indent=2) + '\n')
            if completed.returncode:
                entry['output_tail'] = (completed.stdout + '\n' + completed.stderr)[-8000:]
                # macOS can reject Apple's UBSan dylib before this suite runs
                # any cases. Record that exact host limitation and still run
                # the remaining suites; it must never count as a passing gate.
                output = entry['output_tail']
                if (name == 'DSP stress'
                        and 'OSError: dlopen(' in output
                        and 'lib = ctypes.CDLL(str(shared))' in output
                        and 'Library not loaded: @rpath/libclang_rt.ubsan_osx_dynamic.dylib' in output
                        and 'Sanitizer load violates platform policy' in output):
                    entry['status'] = 'environment-blocked'
                    entry['reason'] = 'macOS refused to load the UBSan runtime before DSP stress cases could execute.'
            report['suites'].append(entry)
            print(json.dumps(entry), flush=True)
            if completed.returncode and entry['status'] != 'environment-blocked':
                raise RuntimeError(f'{name} failed')
        assert source_hashes() == report['source_sha256'], 'Source changed while verification was running'
        report['status'] = 'environment-blocked' if any(s['status'] == 'environment-blocked' for s in report['suites']) else 'passed'
    except Exception as exc:
        report['status'] = 'failed'
        report['error'] = f'{type(exc).__name__}: {exc}'
    report['elapsed_seconds'] = round(time.perf_counter() - start, 3)
    report['suites_passed'] = sum(s['status'] == 'passed' for s in report['suites'])
    report['suites_blocked'] = sum(s['status'] == 'environment-blocked' for s in report['suites'])
    destination.write_text(json.dumps(report, indent=2) + '\n')
    print(json.dumps({'status': report['status'], 'suites_passed': report['suites_passed'],
                      'suites_blocked': report['suites_blocked'],
                      'elapsed_seconds': report['elapsed_seconds'], 'report': destination.name,
                      **({'error': report['error']} if 'error' in report else {})}), flush=True)
    raise SystemExit(0 if report['status'] == 'passed' else 1)


if __name__ == '__main__':
    main()
