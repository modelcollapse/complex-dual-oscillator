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
VERSION = '0.6.0'
STEM = 'Complex_Dual_Oscillator_v0_6_0'


def digest(data):
    return hashlib.sha256(data).hexdigest()


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--output', type=Path, default=ROOT / 'dist' / (STEM + '.zip'))
    args = parser.parse_args()
    output = args.output.resolve()
    report = json.loads((ROOT / 'verification_release.json').read_text())
    assert report['status'] == 'passed', 'Run python3 source/verify_all.py successfully before packaging.'
    assert source_hashes() == report['source_sha256'], 'Source inputs changed or were added/removed since verification.'
    bundle_check()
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
                'status': 'Offline release verification passed; native Max execution remains unverified.',
                'native_max_executed': False, 'native_ui_rendered': False, 'hardware_connected': False,
                'layout_preview': 'UX_Overview.png', 'sound_format': 'dual-oscillator/3',
                'sound_parameters': 196, 'expanded_sound_parameters': 125, 'factory_sounds': 18,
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
                      'sha256': checksum, 'verified': True}))


if __name__ == '__main__':
    main()
