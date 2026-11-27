#!/usr/bin/env python3
"""Check lexical scope in the delivered GenExpr subset, without C++ hoisting.

Cycling '74 documents Gen variables as local to their containing scope. This
checker reads the original statements in order, creating a binding on its first
assignment and discarding bindings when a block ends. It is a focused source
gate, NOT the native Gen parser/compiler, and does not validate DSP operators.

References:
https://docs.cycling74.com/userguide/gen/gen_genexpr/
https://cycling74.com/tutorials/gen~-for-beginners-part-5-the-codebox-operator
"""
from __future__ import annotations

from dataclasses import dataclass
import hashlib
import json
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]
LEXER = re.compile(r'(?P<space>\s+)|(?P<comment>//[^\n]*|/\*[\s\S]*?\*/)|'
                   r'(?P<string>"(?:\\.|[^"\\])*")|'
                   r'(?P<number>(?:\d+(?:\.\d*)?|\.\d+)(?:[eE][+-]?\d+)?)|'
                   r'(?P<identifier>[A-Za-z_]\w*)|'
                   r'(?P<operator>==|!=|<=|>=|\+=|-=|\*=|/=|&&|\|\||\^\^|[{}()\[\],;?:+*/%!=<>.\-])')
IDENTIFIER = re.compile(r'^[A-Za-z_]\w*$')
CONSTANTS = {'samplerate', 'pi', 'twopi', 'halfpi', 'e', 'true', 'false'}
DECLARATIONS = {'Param', 'History', 'Data', 'Buffer', 'Delay'}
ASSIGNMENTS = {'=', '+=', '-=', '*=', '/='}


@dataclass
class Token:
    value: str
    line: int


class Scope:
    def __init__(self, parent=None, ports=False):
        self.parent = parent
        self.names = set()
        self.ports = ports

    def contains(self, name):
        if name in self.names or name in CONSTANTS:
            return True
        if self.ports and re.fullmatch(r'(?:in|out)\d*', name):
            return True
        return self.parent is not None and self.parent.contains(name)


class Checker:
    def __init__(self, source):
        self.tokens = []
        offset = 0
        line = 1
        for match in LEXER.finditer(source):
            if match.start() != offset:
                raise ValueError(f'Unsupported GenExpr token at line {line}: {source[offset:match.start()]!r}')
            value = match.group()
            if match.lastgroup not in {'space', 'comment'}:
                self.tokens.append(Token(value, line))
            line += value.count('\n')
            offset = match.end()
        if offset != len(source):
            raise ValueError(f'Unsupported trailing GenExpr token: {source[offset:]!r}')
        self.index = 0
        self.errors = []
        self.functions = 0
        self.blocks = 0
        self.assignments = 0
        self.main_parameters = []

    def peek(self, offset=0):
        at = self.index + offset
        return self.tokens[at].value if at < len(self.tokens) else ''

    def expect(self, text):
        if self.peek() != text:
            raise ValueError(f'Expected {text!r}, found {self.peek()!r} at token {self.index}')
        self.index += 1

    def parenthesized(self):
        self.expect('(')
        start = self.index
        depth = 1
        while self.index < len(self.tokens):
            value = self.peek()
            depth += (value == '(') - (value == ')')
            if depth == 0:
                result = self.tokens[start:self.index]
                self.index += 1
                return result
            self.index += 1
        raise ValueError('Unclosed parentheses')

    def expression(self, tokens, scope):
        for i, token in enumerate(tokens):
            name = token.value
            if not IDENTIFIER.fullmatch(name):
                continue
            following = tokens[i + 1].value if i + 1 < len(tokens) else ''
            previous = tokens[i - 1].value if i else ''
            # Calls are operators or previously declared functions. Attribute
            # keys (e.g. min=) are not variables; their values still are.
            if following == '(' or following == '=' or previous == '.':
                continue
            if not scope.contains(name):
                self.errors.append({'line': token.line, 'variable': name,
                                    'reason': 'read before assignment in this lexical scope'})

    def simple(self, tokens, scope):
        if not tokens:
            return
        depth = 0
        at = None
        for i, token in enumerate(tokens):
            depth += (token.value == '(') - (token.value == ')')
            if depth == 0 and token.value in ASSIGNMENTS:
                at = i
                break
        if at is None:
            self.expression(tokens, scope)
            return
        left, right = tokens[:at], tokens[at + 1:]
        names = [token for token in left if token.value != ',']
        if not names or any(not IDENTIFIER.fullmatch(token.value) for token in names):
            raise ValueError(f'Unsupported assignment at line {tokens[0].line}')
        self.expression(right, scope)
        if tokens[at].value != '=':
            self.expression(names, scope)
        for token in names:
            if not scope.contains(token.value):
                scope.names.add(token.value)
        self.assignments += 1

    def until_semicolon(self):
        start = self.index
        depth = 0
        while self.index < len(self.tokens):
            value = self.peek()
            if value == ';' and depth == 0:
                result = self.tokens[start:self.index]
                self.index += 1
                return result
            if value in {'{', '}'} and depth == 0:
                raise ValueError(f'Missing semicolon before {value}')
            depth += (value == '(') - (value == ')')
            self.index += 1
        raise ValueError('Missing terminal semicolon')

    def statement(self, scope):
        kind = self.peek()
        if kind == ';':
            self.index += 1
        elif kind == '{':
            self.expect('{'); self.blocks += 1
            inner = Scope(scope)
            while self.peek() and self.peek() != '}':
                self.statement(inner)
            self.expect('}')
        elif kind == 'if':
            self.index += 1
            self.expression(self.parenthesized(), scope)
            self.statement(scope)
            if self.peek() == 'else':
                self.index += 1
                self.statement(scope)
        elif kind in {'for', 'while'}:
            self.index += 1
            header = self.parenthesized()
            loop = Scope(scope)
            if kind == 'while':
                self.expression(header, loop)
            else:
                segments = [[]]
                for token in header:
                    if token.value == ';':
                        segments.append([])
                    else:
                        segments[-1].append(token)
                if len(segments) != 3:
                    raise ValueError('Expected three for-loop header expressions')
                self.simple(segments[0], loop)
                self.expression(segments[1], loop)
                self.simple(segments[2], loop)
            self.statement(loop)
        elif kind in DECLARATIONS:
            self.index += 1
            name = self.peek(); self.index += 1
            self.expression(self.parenthesized(), scope)
            self.expect(';')
            scope.names.add(name)
            if kind == 'Param' and scope is self.main:
                self.main_parameters.append(name)
        elif kind in {'return', 'break', 'continue'}:
            self.index += 1
            self.expression(self.until_semicolon(), scope)
        else:
            self.simple(self.until_semicolon(), scope)

    def check(self):
        main = Scope(ports=True)
        self.main = main
        # Function definitions form the leading section of this delivered
        # subset. Their argument/local namespace is separate from main code.
        while (IDENTIFIER.fullmatch(self.peek() or ' ') and self.peek(1) == '('
               and self.peek() not in {'if', 'for', 'while'}):
            saved = self.index
            self.index += 1
            arguments = self.parenthesized()
            if self.peek() != '{':
                self.index = saved
                break
            function = Scope()
            function.names.update(t.value for t in arguments if t.value != ',')
            self.functions += 1
            self.statement(function)
        while self.peek():
            self.statement(main)
        return {'errors': self.errors, 'functions': self.functions,
                'blocks': self.blocks, 'assignments': self.assignments,
                'main_parameters': self.main_parameters}


def check_source(source):
    return Checker(source).check()


def self_checks():
    cases = [
        ('branch escape', 'if(in1>0){w=1;} out1=w;', {'w'}),
        ('sibling branch read', 'if(in1>0){w=1;}else{out1=w;}', {'w'}),
        ('loop body escape', 'for(i=0;i<4;i+=1){w=i;}out1=w;', {'w'}),
        ('loop counter escape', 'for(i=0;i<4;i+=1){out1=i;}out2=i;', {'i'}),
        ('function branch return', 'f(x){if(x){w=1;}return w;}out1=f(in1);', {'w'}),
        ('function namespace', 'f(x){w=x;return w;}g(x){return w;}out1=g(in1);', {'w'}),
        ('self use before assignment', 'w=w+1;out1=w;', {'w'}),
        ('predeclared branch result', 'w=0;if(in1>0){w=1;}else{w=2;}out1=w;', set()),
        ('predeclared loop accumulator', 'w=0;for(i=0;i<4;i+=1){w+=i;}out1=w;', set()),
        ('helper outer local', 'f(x){w=max(x,.01);v=0;if(x<w){v=x/w;}return v;}out1=f(in1);', set()),
        ('native parameter declaration', 'Param cv_target1(0,min=0,max=16);out1=cv_target1;', set()),
    ]
    results = []
    for name, source, expected in cases:
        observed = {e['variable'] for e in check_source(source)['errors']}
        assert observed == expected, (name, observed, expected)
        results.append({'name': name, 'passed': True, 'expected_rejected_names': sorted(expected)})
    return results


def main():
    report = {'scope': 'Lexical scope in the delivered GenExpr subset, independently of the hoisting C++ numerical translators.',
              'native_gen_compiler_executed': False,
              'references': ['https://docs.cycling74.com/userguide/gen/gen_genexpr/',
                             'https://cycling74.com/tutorials/gen~-for-beginners-part-5-the-codebox-operator'],
              'regressions': self_checks(), 'files': []}
    for path in sorted(ROOT.glob('*.genexpr')):
        result = check_source(path.read_text())
        result.update(file=path.name, sha256=hashlib.sha256(path.read_bytes()).hexdigest())
        companion = path.with_suffix('.gendsp')
        if companion.exists():
            patch = json.loads(companion.read_text())['patcher']
            codes = [b['box']['code'] for b in patch['boxes'] if b['box'].get('maxclass') == 'codebox']
            assert codes == [path.read_text()], f'Embedded GenExpr differs: {companion.name}'
            result['embedded_code_matches'] = True
        report['files'].append(result)
    # Restore the actual pre-fix branch leaks in memory. The gate must reject
    # those real source mutations, not just synthetic language examples.
    expanded = (ROOT / 'expanded_core.genexpr').read_text()
    table_pattern = (r'^wtF00([AB])=0; wtF10\1=0; wtF01\1=0; '
                     r'wtF11\1=0; wtFX\1=0; wtFY\1=0;$')
    table_mutant, table_count = re.subn(table_pattern, '', expanded, flags=re.M)
    assert table_count == 2, 'Missing explicit A/B wavetable join declarations'
    table_names = {f'wt{suffix}{side}' for side in 'AB' for suffix in ['F00', 'F10', 'F01', 'F11', 'FX', 'FY']}
    table_errors = check_source(table_mutant)['errors']
    assert {e['variable'] for e in table_errors} == table_names
    spectral_mutant, spectral_count = re.subn(r'^\s*spNeighbor[AB] = 0;', '', expanded, flags=re.M)
    assert spectral_count == 2, 'Missing explicit A/B spectral join declarations'
    spectral_errors = check_source(spectral_mutant)['errors']
    assert {e['variable'] for e in spectral_errors} == {'spNeighborA', 'spNeighborB'}
    report['regressions'] += [
        {'name': 'actual source without wavetable join declarations is rejected', 'passed': True,
         'rejected_names': sorted(table_names), 'read_error_count': len(table_errors)},
        {'name': 'actual source without spectral neighbor join declarations is rejected', 'passed': True,
         'rejected_names': ['spNeighborA', 'spNeighborB'], 'read_error_count': len(spectral_errors)},
    ]
    core = (ROOT / 'coupled_core.genexpr').read_text()
    core_result = next(f for f in report['files'] if f['file'] == 'coupled_core.genexpr')
    for key in ['cv_target1', 'cv_target2']:
        assert len(re.findall(r'Param\s+' + key + r'\(0,\s*min=0,\s*max=16\);', core)) == 1
        assert core_result['main_parameters'].count(key) == 1, f'{key} is not a main-body Param'
    report['runtime_cv_parameters'] = {'cv_target1': [0, 16, 0], 'cv_target2': [0, 16, 0]}
    report['error_count'] = sum(len(f['errors']) for f in report['files'])
    report['status'] = 'failed' if report['error_count'] else 'passed'
    report['checker_sha256'] = hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
    (ROOT / 'verification_gen_scopes.json').write_text(json.dumps(report, indent=2) + '\n')
    print(json.dumps({'status': report['status'], 'genexpr_files': len(report['files']),
                      'scope_regressions': len(report['regressions']), 'errors': report['error_count'],
                      'report': 'verification_gen_scopes.json'}))
    raise SystemExit(1 if report['error_count'] else 0)


if __name__ == '__main__':
    main()
