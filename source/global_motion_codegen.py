"""Shared, bounded GenExpr routing generated from the versioned target catalog.

The LFOs are generated once by the host. These fragments consume their signal
values; they never advance an independent phase or write to stored sound knobs.
"""
from pathlib import Path
import json
import math

ROOT = Path(__file__).resolve().parents[1]
SPEC = json.loads((ROOT / 'source/global_motion_spec.json').read_text())
TARGETS = {entry['key']: entry for entry in SPEC['targets'] if entry['key']}
ROUTE_KEYS = ['gm_bypass'] + [key for key in SPEC['schema'] if key.startswith('gm_route')]

FUNCTIONS = '''
gm_safe(value, limit) {
    result = 0;
    if (value == value && abs(value) < limit) { result = value; }
    return result;
}
'''


def route_parameters():
    """Return route settings and bypass needed by each consuming engine."""
    return [(key, *SPEC['schema'][key][:2], SPEC['defaults'][key], bool(SPEC['schema'][key][2]))
            for key in ROUTE_KEYS]


def route_declarations():
    return ''.join(f'Param {key}({default}, min={lo}, max={hi});\n'
                   for key, lo, hi, default, _ in route_parameters())


def route_histories():
    return ''.join(f'History h_gm_amount{index}(0);\n'
                   for index in range(1, SPEC['route_count'] + 1))


def route_body(alpha, input1='in7', input2='in8', input3='in9', input4='in10'):
    chunks = [f'gm_signal1=clamp(gm_safe({input1},1000000),-1,1);\n',
              f'gm_signal2=clamp(gm_safe({input2},1000000),-1,1);\n',
              f'gm_signal3=clamp(gm_safe({input3},1000000),0,1);\n',
              f'gm_signal4=clamp(gm_safe({input4},1000000),0,1);\n']
    for index in range(1, SPEC['route_count'] + 1):
        chunks.append(f'''gm_source{index}=floor(clamp(gm_safe(gm_route{index}_source,1000000),1,4)+.5);
gm_target{index}=floor(clamp(gm_safe(gm_route{index}_target,1000000),0,{len(SPEC['targets'])-1})+.5);
gm_want_amount{index}=gm_bypass<.5 && gm_route{index}_enabled>=.5 ? clamp(gm_safe(gm_route{index}_amount,1000000),-1,1) : 0;
gm_amount{index}=h_gm_amount{index}+{alpha}*(gm_want_amount{index}-h_gm_amount{index});
gm_value{index}=(gm_source{index}==1 ? gm_signal1 : gm_source{index}==2 ? gm_signal2 : gm_source{index}==3 ? gm_signal3 : gm_signal4)*gm_amount{index};
''')
    return ''.join(chunks)


def target_sum(key):
    target = TARGETS[key]
    return '+'.join(f'(gm_target{index}=={target["id"]} ? gm_value{index} : 0)'
                    for index in range(1, SPEC['route_count'] + 1))


def apply_target(key, base, effective):
    """Modulate one smoothed base once; a zero sum is exactly the old value."""
    target = TARGETS.get(key)
    if target is None:
        return f'{effective}={base};\n'
    sum_name = f'gm_sum{target["id"]}'
    if target['scale'] == 'log':
        value = f'{base}*exp({math.log(target["high"] / target["low"]):.17g}*{sum_name})'
    else:
        value = f'{base}+{target["span"]:.17g}*{sum_name}'
    return (f'{sum_name}={target_sum(key)};\n{effective}={base};\n'
            f'if ({sum_name}!=0) {{ {effective}=clamp({value},{target["low"]},{target["high"]}); }}\n')


def route_commits():
    return ''.join(f'h_gm_amount{index}=gm_amount{index};\n'
                   for index in range(1, SPEC['route_count'] + 1))
