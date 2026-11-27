#!/usr/bin/env python3
"""Generate the two shared audio-rate LFOs from the motion specification."""
from pathlib import Path
import json

from global_motion_codegen import FUNCTIONS, SPEC

ROOT = Path(__file__).resolve().parents[1]


def code():
    chunks = ['// Original shared LFOs. Trigger input; value 1/2 and phase 1/2 outputs.\n', FUNCTIONS,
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
        if not key.startswith('gm_route'):
            chunks.append(f'Param {key}({SPEC["defaults"][key]}, min={lo}, max={hi});\n')
    chunks.append('History h_gm_trigger(0);\nHistory h_gm_init(0);\n')
    for index in (1, 2):
        chunks.append(f'''History h_gm_phase{index}(0);
History h_gm_rate{index}({SPEC['defaults'][f'gm_lfo{index}_rate']});
History h_gm_cycle{index}(0);
History h_gm_hold{index}(0);
''')
    chunks.append('''
gm_trigger=gm_safe(in1,1000000)>.5;
gm_rise=gm_trigger && !h_gm_trigger;
gm_tempo_value=clamp(gm_safe(gm_tempo,1000000),20,300);
gm_alpha=1-exp(-1/(samplerate*.005));
''')
    for index in (1, 2):
        prefix = f'gm_lfo{index}'
        beats = str(SPEC['divisions'][-1]['beats'])
        for division in reversed(range(len(SPEC['divisions']) - 1)):
            beats = f'(gm_division{index}=={division} ? {SPEC["divisions"][division]["beats"]} : {beats})'
        chunks.append(f'''
gm_wave{index}=floor(clamp(gm_safe({prefix}_wave,1000000),0,5)+.5);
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
gm_next_phase{index}=gm_phase(gm_phase{index}+gm_rate{index}/samplerate);
gm_wrap{index}=gm_next_phase{index} < gm_phase{index};
gm_next_cycle{index}=gm_wrap{index} ? gm_phase((gm_cycle{index}+1)/1048576)*1048576 : gm_cycle{index};
gm_next_hold{index}=gm_wrap{index} ? gm_random(gm_next_cycle{index},{index}) : gm_hold{index};
''')
    chunks.append('''
out1=clamp(gm_output1,-1,1);
out2=clamp(gm_output2,-1,1);
out3=gm_phase1;
out4=gm_phase2;
// STATE COMMITS: all history reads precede these writes.
h_gm_trigger=gm_trigger;h_gm_init=1;
''')
    for index in (1, 2):
        chunks.append(f'''h_gm_phase{index}=gm_next_phase{index};
h_gm_rate{index}=gm_rate{index};
h_gm_cycle{index}=gm_next_cycle{index};
h_gm_hold{index}=gm_next_hold{index};
''')
    return ''.join(chunks)


def build():
    from patch_build import Patch
    src = code()
    (ROOT / 'global_lfo.genexpr').write_text(src)
    patch = Patch()
    inlet = patch.obj('in 1', ins=0, rect=[20, 20, 70, 22])
    box = patch.box('codebox', [20, 80, 900, 600], ins=1, outs=4,
                    types=['']*4, code=src, fontname='Menlo', fontsize=11)
    patch.wire(inlet, box)
    for index in range(4):
        outlet = patch.obj('out '+str(index+1), outs=0, rect=[20+index*180, 720, 70, 22])
        patch.wire(box, outlet, so=index)
    result = {'patcher': {'fileversion': 1, 'appversion': {'major': 8, 'minor': 6, 'revision': 5, 'architecture': 'x64', 'modernui': 1},
                           'classnamespace': 'dsp.gen', 'rect': [0, 0, 960, 780], 'boxes': patch.boxes, 'lines': patch.lines}}
    (ROOT / 'global_lfo.gendsp').write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps({'global_lfos': 2, 'waveforms': len(SPEC['waveforms']), 'inputs': 1, 'outputs': 4}))


if __name__ == '__main__':
    build()
