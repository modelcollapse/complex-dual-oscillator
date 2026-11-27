#!/usr/bin/env python3
"""Guard Gen's pass-comparison tokens, which the C++ reference cannot parse.

Gen recognizes <p, >p, <=p, >=p, ==p and !=p before ordinary comparisons.
For example, p<pw means p <p w, whereas p < pw compares p with pw.
Require whitespace after comparison operators before identifiers starting in p.
"""
from pathlib import Path
import hashlib
import json
import re

ROOT = Path(__file__).resolve().parents[1]
AMBIGUOUS_COMPARISON = re.compile(r'(?:<=|>=|==|!=|<|>)p(?=[A-Za-z_0-9])')
COMMENTS_AND_STRINGS = re.compile(r'//[^\n]*|/\*[\s\S]*?\*/|"(?:\\.|[^"\\])*"')


def inspect(code, name):
    # Preserve offsets and line numbers while ignoring comments and strings.
    clean = COMMENTS_AND_STRINGS.sub(
        lambda match: ''.join('\n' if c == '\n' else ' ' for c in match.group()), code)
    errors = []
    for match in AMBIGUOUS_COMPARISON.finditer(clean):
        line = clean.count('\n', 0, match.start()) + 1
        errors.append(f'{name}:{line}: ambiguous pass-comparison token {match.group()!r}; '
                      'add whitespace before the operand')
    return errors


def codeboxes(patcher):
    for entry in patcher.get('boxes', []):
        box = entry['box']
        if box.get('maxclass') == 'codebox':
            yield box.get('code', '')
        if 'patcher' in box:
            yield from codeboxes(box['patcher'])


def main():
    checked = {}
    errors = []
    embedded = 0
    for path in sorted(ROOT.glob('*.genexpr')):
        code = path.read_text()
        errors.extend(inspect(code, path.name))
        checked[path.name] = hashlib.sha256(path.read_bytes()).hexdigest()
        patch = path.with_suffix('.gendsp')
        if patch.exists():
            bodies = list(codeboxes(json.loads(patch.read_text())['patcher']))
            assert bodies == [code], f'{patch.name}: embedded code differs from {path.name}'
            errors.extend(inspect(bodies[0], patch.name))
            checked[patch.name] = hashlib.sha256(patch.read_bytes()).hexdigest()
            embedded += 1
    assert checked, 'No delivered GenExpr files found'
    assert not errors, '\n'.join(errors)
    report = {'status': 'passed',
              'scope': 'Gen pass-comparison lexical ambiguity and exact embedded-source parity; '
                       'native Gen compilation is checked separately.',
              'genexpr_files_checked': len(list(ROOT.glob('*.genexpr'))),
              'embedded_codeboxes_checked': embedded,
              'source_sha256': checked}
    (ROOT / 'verification_gen_lexing.json').write_text(json.dumps(report, indent=2) + '\n')
    print(json.dumps(report))


if __name__ == '__main__':
    main()
