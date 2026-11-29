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
SOURCES = sorted(SPEC['sources'], key=lambda source: source['id'])
assert [source['id'] for source in SOURCES] == list(range(1, len(SOURCES) + 1))
SEQUENCER_INPUT_NAMES = ['sequencer_lane1', 'sequencer_lane2']
SEQUENCER_PARAMETERS = [(f'seq_lane{lane}_{field}', lo, hi, default, integer)
                        for lane in (1, 2)
                        for field, lo, hi, default, integer in
                        [('target', 0, len(SPEC['targets'])-1, 0, True),
                         ('amount', -1, 1, 0, False)]]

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
            for key in ROUTE_KEYS] + SEQUENCER_PARAMETERS


def route_declarations():
    return ''.join(f'Param {key}({default}, min={lo}, max={hi});\n'
                   for key, lo, hi, default, _ in route_parameters())


def route_histories():
    return (''.join(f'History h_gm_amount{index}(0);\n'
                    for index in range(1, SPEC['route_count'] + 1)) +
            ''.join(f'History h_seq_amount{index}(0);\n' for index in (1, 2)))


def route_body(alpha):
    # IDs 1..4 retain the original LFO1/LFO2/Env1/Env2 signal ports.
    # Added LFOs append ports, so old callers can append zeros unchanged.
    chunks = []
    for source in SOURCES:
        index = source['id']
        low = 0 if source['kind'] == 'envelope' else -1
        chunks.append(f'gm_signal{index}=clamp(gm_safe(in{index+6},1000000),{low},1);\n')
    selection = f'gm_signal{SOURCES[-1]["id"]}'
    for source in reversed(SOURCES[:-1]):
        selection = f'(gm_source{{index}}=={source["id"]} ? gm_signal{source["id"]} : {selection})'
    for index in range(1, SPEC['route_count'] + 1):
        chunks.append(f'''gm_source{index}=floor(clamp(gm_safe(gm_route{index}_source,1000000),1,{len(SOURCES)})+.5);
gm_target{index}=floor(clamp(gm_safe(gm_route{index}_target,1000000),0,{len(SPEC['targets'])-1})+.5);
gm_want_amount{index}=gm_bypass<.5 && gm_route{index}_enabled>=.5 ? clamp(gm_safe(gm_route{index}_amount,1000000),-1,1) : 0;
gm_amount{index}=h_gm_amount{index}+{alpha}*(gm_want_amount{index}-h_gm_amount{index});
gm_value{index}={selection.format(index=index)}*gm_amount{index};
''')
    # Dedicated held lanes append inputs after the frozen global-source ports.
    # They neither consume existing route rows nor write to stored base knobs.
    # Global Motion's bypass affects its own routes; sequencing has its own stop.
    for lane in (1, 2):
        port = 6 + len(SOURCES) + lane
        chunks.append(f'''seq_signal{lane}=clamp(gm_safe(in{port},1000000),-1,1);
seq_target{lane}=floor(clamp(gm_safe(seq_lane{lane}_target,1000000),0,{len(SPEC['targets'])-1})+.5);
seq_want_amount{lane}=clamp(gm_safe(seq_lane{lane}_amount,1000000),-1,1);
seq_amount{lane}=h_seq_amount{lane}+{alpha}*(seq_want_amount{lane}-h_seq_amount{lane});
seq_value{lane}=seq_signal{lane}*seq_amount{lane};
''')
    return ''.join(chunks)


def target_sum(key):
    target = TARGETS[key]
    return '+'.join([f'(gm_target{index}=={target["id"]} ? gm_value{index} : 0)'
                     for index in range(1, SPEC['route_count'] + 1)] +
                    [f'(seq_target{lane}=={target["id"]} ? seq_value{lane} : 0)'
                     for lane in (1, 2)])


def apply_target(key, base, effective):
    """Modulate one smoothed base once; a zero sum is exactly the old value."""
    target = TARGETS.get(key)
    if target is None:
        return f'{effective}={base};\n'
    sum_name = f'gm_sum{target["id"]}'
    if target['scale'] == 'log':
        # For a base inside [low, high], totals outside [-1,1] already
        # saturate at an endpoint. Bound before exp to avoid float overflow
        # when many same-target rows add together.
        value = f'{base}*exp({math.log(target["high"] / target["low"]):.17g}*clamp({sum_name},-1,1))'
    else:
        value = f'{base}+{target["span"]:.17g}*{sum_name}'
    return (f'{sum_name}={target_sum(key)};\n{effective}={base};\n'
            f'if ({sum_name}!=0) {{ {effective}=clamp({value},{target["low"]},{target["high"]}); }}\n')


def route_commits():
    return (''.join(f'h_gm_amount{index}=gm_amount{index};\n'
                    for index in range(1, SPEC['route_count'] + 1)) +
            ''.join(f'h_seq_amount{lane}=seq_amount{lane};\n' for lane in (1, 2)))
