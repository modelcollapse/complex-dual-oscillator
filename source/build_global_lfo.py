#!/usr/bin/env python3
"""Generate the shared audio-rate LFOs and assignable ADSR envelopes."""
from pathlib import Path
import json
from global_motion_codegen import FUNCTIONS, SPEC

ROOT = Path(__file__).resolve().parents[1]
LFO_INDICES = [source['index'] for source in SPEC['sources'] if source['kind'] == 'lfo']
ENV_INDICES = [source['index'] for source in SPEC['sources'] if source['kind'] == 'envelope']
OUTPUT_COUNT = 1 + max(max(source['value_output'], source['phase_output']) for source in SPEC['sources'])


def envelope(index):
    p = f'gm_env{index}'
    return f'''
{p}_state=h_{p}_state;
{p}_level=h_{p}_level;
{p}_position=h_{p}_position;
{p}_start=h_{p}_start;
if (gm_rise || gm_gate_rise) {{
    {p}_state=1;{p}_start={p}_level;{p}_position=0;
}}
if (!gm_gate && {p}_state!=0 && {p}_state!=4) {{
    {p}_state=4;{p}_start={p}_level;{p}_position=0;
}}
if ({p}_state==1) {{
    {p}_position=min(1,{p}_position+1000/(samplerate*clamp(gm_safe({p}_attack,1000000),1,20000)));
    {p}_level={p}_start+(1-{p}_start)*{p}_position;
    if ({p}_position>=1) {{ {p}_state=2;{p}_start=1;{p}_position=0; }}
}} else if ({p}_state==2) {{
    {p}_position=min(1,{p}_position+1000/(samplerate*clamp(gm_safe({p}_decay,1000000),1,20000)));
    {p}_level={p}_start+(clamp(gm_safe({p}_sustain,1000000),0,1)-{p}_start)*{p}_position;
    if ({p}_position>=1) {{ {p}_state=3;{p}_position=0; }}
}} else if ({p}_state==3) {{
    {p}_level=clamp(gm_safe({p}_sustain,1000000),0,1);
}} else if ({p}_state==4) {{
    {p}_position=min(1,{p}_position+1000/(samplerate*clamp(gm_safe({p}_release,1000000),1,30000)));
    {p}_level={p}_start*(1-{p}_position);
    if ({p}_position>=1) {{ {p}_state=0;{p}_level=0;{p}_position=0; }}
}} else {{ {p}_level=0; }}
{p}_level=clamp({p}_level,0,1);
'''


def code():
    chunks = ['// Original shared modulation. Trigger + gate; LFO values/phases + envelope values.\n', FUNCTIONS,
              '''
gm_phase(value) {
    wrapped=value-floor(value);
    return wrapped >= 1 ? 0 : wrapped;
}
gm_random(cycle, seed) {
    raw=sin(cycle*12.9898+seed*78.233)*43758.5453;
    return 2*(raw-floor(raw))-1;
}
''']
    for key, (lo, hi, _) in SPEC['schema'].items():
        if not key.startswith('gm_route') and key != 'gm_bypass':
            chunks.append(f'Param {key}({SPEC["defaults"][key]}, min={lo}, max={hi});\n')
    chunks.append('History h_gm_trigger(0);\nHistory h_gm_gate(0);\nHistory h_gm_init(0);\n')
    for index in LFO_INDICES:
        chunks.append(f'''History h_gm_phase{index}(0);
History h_gm_rate{index}({SPEC['defaults'][f'gm_lfo{index}_rate']});
History h_gm_cycle{index}(0);
History h_gm_hold{index}(0);
History h_gm_slew{index}(0);
''')
    for index in ENV_INDICES:
        chunks.append(f'''History h_gm_env{index}_state(0);
History h_gm_env{index}_level(0);
History h_gm_env{index}_position(0);
History h_gm_env{index}_start(0);
''')
    chunks.append('''
gm_trigger=gm_safe(in1,1000000)>.5;
gm_rise=gm_trigger && !h_gm_trigger;
gm_gate=gm_safe(in2,1000000)>.5;
gm_gate_rise=gm_gate && !h_gm_gate;
gm_tempo_value=clamp(gm_safe(gm_tempo,1000000),20,300);
gm_alpha=1-exp(-1/(samplerate*.005));
''')
    for index in LFO_INDICES:
        prefix = f'gm_lfo{index}'
        beats = str(SPEC['divisions'][-1]['beats'])
        for division in reversed(range(len(SPEC['divisions']) - 1)):
            beats = f'(gm_division{index}=={division} ? {SPEC["divisions"][division]["beats"]} : {beats})'
        chunks.append(f'''
gm_wave{index}=floor(clamp(gm_safe({prefix}_wave,1000000),0,6)+.5);
gm_division{index}=floor(clamp(gm_safe({prefix}_division,1000000),0,{len(SPEC['divisions'])-1})+.5);
gm_beats{index}={beats};
gm_want_rate{index}={prefix}_sync>=.5 ? gm_tempo_value/(60*gm_beats{index}) : clamp(gm_safe({prefix}_rate,1000000),.01,40);
gm_rate{index}=h_gm_rate{index}+gm_alpha*(gm_want_rate{index}-h_gm_rate{index});
gm_reset{index}=!h_gm_init || (gm_rise && {prefix}_retrigger>=.5);
gm_phase{index}=gm_reset{index} ? 0 : h_gm_phase{index};
gm_cycle{index}=gm_reset{index} ? 0 : h_gm_cycle{index};
gm_hold{index}=gm_reset{index} ? gm_random(0,{index}) : h_gm_hold{index};
gm_output{index}=sin(6.283185307179586*gm_phase{index});
if (gm_wave{index}==1) {{ gm_output{index}=1-4*abs(gm_phase{index}-.5); }}
else if (gm_wave{index}==2) {{ gm_output{index}=2*gm_phase{index}-1; }}
else if (gm_wave{index}==3) {{ gm_output{index}=1-2*gm_phase{index}; }}
else if (gm_wave{index}==4) {{ gm_output{index}=gm_phase{index}<.5 ? 1 : -1; }}
else if (gm_wave{index}==5) {{ gm_output{index}=gm_hold{index}; }}
else if (gm_wave{index}==6) {{
    gm_blend{index}=gm_phase{index}*gm_phase{index}*(3-2*gm_phase{index});
    gm_future{index}=gm_random(gm_phase((gm_cycle{index}+1)/1048576)*1048576,{index});
    gm_output{index}=gm_hold{index}+(gm_future{index}-gm_hold{index})*gm_blend{index};
}}
gm_slew_ms{index}=clamp(gm_safe({prefix}_slew,1000000),0,2000);
gm_slew_alpha{index}=gm_slew_ms{index}>0 ? 1-exp(-1000/(samplerate*max(gm_slew_ms{index},.000001))) : 1;
gm_smoothed{index}=!h_gm_init || gm_slew_ms{index}<=0 ? gm_output{index} : h_gm_slew{index}+gm_slew_alpha{index}*(gm_output{index}-h_gm_slew{index});
gm_next_phase{index}=gm_phase(gm_phase{index}+gm_rate{index}/samplerate);
gm_wrap{index}=gm_next_phase{index} < gm_phase{index};
gm_next_cycle{index}=gm_wrap{index} ? gm_phase((gm_cycle{index}+1)/1048576)*1048576 : gm_cycle{index};
gm_next_hold{index}=gm_wrap{index} ? gm_random(gm_next_cycle{index},{index}) : gm_hold{index};
''')
    for index in ENV_INDICES:
        chunks.append(envelope(index))
    assignments = {}
    for source in SPEC['sources']:
        index = source['index']
        if source['kind'] == 'lfo':
            assignments[source['value_output']] = f'clamp(gm_smoothed{index},-1,1)'
            assignments[source['phase_output']] = f'gm_phase{index}'
        else:
            assignments[source['value_output']] = f'gm_env{index}_level'
    assert set(assignments) == set(range(OUTPUT_COUNT)), 'Every declared signal outlet must have exactly one assignment.'
    chunks.extend(f'out{outlet+1}={assignments[outlet]};\n' for outlet in range(OUTPUT_COUNT))
    chunks.append('''
// STATE COMMITS: all history reads precede these writes.
h_gm_trigger=gm_trigger;h_gm_gate=gm_gate;h_gm_init=1;
''')
    for index in LFO_INDICES:
        chunks.append(f'''h_gm_phase{index}=gm_next_phase{index};
h_gm_rate{index}=gm_rate{index};
h_gm_cycle{index}=gm_next_cycle{index};
h_gm_hold{index}=gm_next_hold{index};
h_gm_slew{index}=gm_smoothed{index};
''')
    for index in ENV_INDICES:
        chunks.append(f'''h_gm_env{index}_state=gm_env{index}_state;
h_gm_env{index}_level=gm_env{index}_level;
h_gm_env{index}_position=gm_env{index}_position;
h_gm_env{index}_start=gm_env{index}_start;
''')
    return ''.join(chunks)


def build():
    from patch_build import Patch
    src = code()
    (ROOT / 'global_lfo.genexpr').write_text(src)
    patch = Patch()
    inlets = [patch.obj('in '+str(i+1), ins=0, rect=[20+i*180, 20, 70, 22]) for i in range(2)]
    box = patch.box('codebox', [20, 80, 900, 600], ins=2, outs=OUTPUT_COUNT,
                    types=['']*OUTPUT_COUNT, code=src, fontname='Menlo', fontsize=11)
    for i, inlet in enumerate(inlets):
        patch.wire(inlet, box, di=i)
    for index in range(OUTPUT_COUNT):
        outlet = patch.obj('out '+str(index+1), outs=0, rect=[20+index*155, 720, 70, 22])
        patch.wire(box, outlet, so=index)
    result = {'patcher': {'fileversion': 1, 'appversion': {'major': 8, 'minor': 6, 'revision': 5, 'architecture': 'x64', 'modernui': 1},
                           'classnamespace': 'dsp.gen', 'rect': [0, 0, 1000, 780], 'boxes': patch.boxes, 'lines': patch.lines}}
    (ROOT / 'global_lfo.gendsp').write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps({'global_lfos': len(LFO_INDICES), 'global_envelopes': len(ENV_INDICES), 'waveforms': len(SPEC['waveforms']), 'inputs': 2, 'outputs': OUTPUT_COUNT}))


if __name__ == '__main__':
    build()
