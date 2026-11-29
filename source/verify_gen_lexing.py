#!/usr/bin/env python3
"""Guard native Gen lexical differences that the C++ reference cannot prove.

Gen recognizes <p, >p, <=p, >=p, ==p and !=p before ordinary comparisons.
For example, p<pw means p <p w, whereas p < pw compares p with pw.
Require whitespace after comparison operators before identifiers starting in p.
Native probes also observed signed32 truncation of oversized whole-valued bare
and decimal.0 constants. Conservatively prohibit all oversized integral-valued
forms, including untested scientific spellings, rather than rely on notation.
"""
from pathlib import Path
import hashlib
import json
import math
import re

ROOT = Path(__file__).resolve().parents[1]
AMBIGUOUS_COMPARISON = re.compile(r'(?:<=|>=|==|!=|<|>)p(?=[A-Za-z_0-9])')
COMMENTS_AND_STRINGS = re.compile(r'//[^\n]*|/\*[\s\S]*?\*/|"(?:\\.|[^"\\])*"')
NUMBER = re.compile(r'(?<![\w.])(?:\d+(?:\.\d*)?|\.\d+)(?:[eE][+-]?\d+)?(?![\w.])')


def inspect(code, name):
    # Preserve offsets and line numbers while ignoring comments and strings.
    clean = COMMENTS_AND_STRINGS.sub(
        lambda match: ''.join('\n' if c == '\n' else ' ' for c in match.group()), code)
    errors = []
    for match in AMBIGUOUS_COMPARISON.finditer(clean):
        line = clean.count('\n', 0, match.start()) + 1
        errors.append(f'{name}:{line}: ambiguous pass-comparison token {match.group()!r}; '
                      'add whitespace before the operand')
    for match in NUMBER.finditer(clean):
        value = float(match.group())
        if not math.isfinite(value) or (value.is_integer() and abs(value)>2147483647):
            line = clean.count('\n', 0, match.start()) + 1
            errors.append(f'{name}:{line}: nonportable Gen numeric literal {match.group()!r}; '
                          'use finite fractional constants or bounded dynamic arithmetic')
    return errors


def codeboxes(patcher):
    for entry in patcher.get('boxes', []):
        box = entry['box']
        if box.get('maxclass') == 'codebox':
            yield box.get('code', '')
        if 'patcher' in box:
            yield from codeboxes(box['patcher'])


def main():
    rejected = ['out1=1000000000000000;', 'out1=4294967296;',
                'out1=1000000000000000.0;', 'out1=4294967296.0;',
                'out1=1e15;', 'out1=4.294967296e9;', 'out1=1e309;']
    for text in rejected:
        assert inspect(text,'negative'), text
    for text in ['out1=2147483647;', 'out1=2.3283064365386963e-10;',
                 'identifier4294967296=1; // 1000000000000000\nout1=1;',
                 'value=in1;out1=floor(value/65536)*65536; /*4294967296*/']:
        assert not inspect(text,'positive'), text
    assert inspect('out1=p<pw;','pass-comparison-negative')
    assert not inspect('out1=p < pw;','pass-comparison-positive')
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
    # Also inspect codeboxes that are embedded without a sibling .genexpr.
    for path in sorted([*ROOT.glob('*.gendsp'), *ROOT.glob('*.maxpat')]):
        if path.name in checked:
            continue
        bodies = list(codeboxes(json.loads(path.read_text())['patcher']))
        for index,body in enumerate(bodies):
            errors.extend(inspect(body,f'{path.name}/codebox{index+1}'))
        if bodies:
            checked[path.name]=hashlib.sha256(path.read_bytes()).hexdigest()
            embedded+=len(bodies)
    assert checked, 'No delivered GenExpr files found'
    assert not errors, '\n'.join(errors)
    report = {'status': 'passed',
              'scope': 'Gen pass-comparison ambiguity, conservative integral-literal portability and exact embedded-source parity; '
                       'native Gen compilation is checked separately.',
              'numeric_lexical_negative_controls':len(rejected),
              'genexpr_files_checked': len(list(ROOT.glob('*.genexpr'))),
              'embedded_codeboxes_checked': embedded,
              'source_sha256': checked}
    (ROOT / 'verification_gen_lexing.json').write_text(json.dumps(report, indent=2) + '\n')
    print(json.dumps(report))


if __name__ == '__main__':
    main()
