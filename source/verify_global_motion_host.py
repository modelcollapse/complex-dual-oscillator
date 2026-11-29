"""Verify shared modulation routing and meters from the serialized Max graph.

This checks actual cords and accepted-state UI routes. It does not execute Max,
render the meter, compile Gen, or establish audible modulation quality.
"""
from __future__ import annotations
import hashlib
import json
import re
from pathlib import Path
from audit_host import SignalGraph, audit_patch, clean_code

ROOT=Path(__file__).resolve().parents[1]


def named(patcher):
    return {entry['box']['varname']:entry['box'] for entry in patcher['boxes']
            if entry['box'].get('varname')}


def read(name):
    return json.loads((ROOT/name).read_text())['patcher']


def run():
    spec=json.loads((ROOT/'source/global_motion_spec.json').read_text())
    sound=json.loads((ROOT/'instrument_spec.json').read_text())
    assert spec['instrument_version']=='0.10.0' and spec['sound_format']=='dual-oscillator/7'
    assert spec['route_count']==8 and len(spec['schema'])==54
    assert len(spec['targets'])==139
    assert [target['id'] for target in spec['targets']]==list(range(139))
    assert len({target['key'] for target in spec['targets']})==len(spec['targets'])
    route_keys={f'gm_route{i}_{field}' for i in range(1,9) for field in ['source','target','amount','enabled']}
    assert {key for key in spec['schema'] if key.startswith('gm_route')}==route_keys
    routing_keys=route_keys|{'gm_bypass'}
    lfo_keys=set(spec['schema'])-routing_keys
    for index in range(1,9):
        assert spec['schema'][f'gm_route{index}_source']==[1,4,1]
        assert spec['schema'][f'gm_route{index}_target']==[0,138,1]
        assert spec['schema'][f'gm_route{index}_amount']==[-1,1,0]
        assert sound['defaults'][f'gm_route{index}_target']==0
        assert sound['defaults'][f'gm_route{index}_amount']==0
        assert spec['schema'][f'gm_route{index}_enabled']==[0,1,1] and sound['defaults'][f'gm_route{index}_enabled']==1
    for target in spec['targets'][1:]:
        if target.get('virtual'):
            assert target['key']=='pitch' and target['span']==12
            continue
        assert target['key'] in sound['schema']
        assert sound['schema'][target['key']][2]==0, 'Discrete actions/models are not continuous modulation targets'
        assert sound['schema'][target['key']][:2]==[target['low'],target['high']]
        assert target['scale'] in {'linear','log'}
        assert target['low']<target['high']
        if target['scale']=='log':assert target['low']>0
    for key in spec['schema']:
        assert sound['schema'][key]==spec['schema'][key]
        assert sound['defaults'][key]==spec['defaults'][key]

    main=read('Complex_Dual_Oscillator.maxpat');motion=read('Global_Motion.maxpat')
    graph=SignalGraph(main);ui_graph=SignalGraph(motion);mn=named(main);un=named(motion)
    details=[audit_patch(ROOT/name) for name in ['Global_Motion.maxpat','global_lfo.gendsp']]
    window=next(box for box in graph.boxes.values() if box.get('text')=='Global_Motion #0')
    assert window['numinlets']==1 and window['numoutlets']==0
    assert mn['global_motion_button'].get('presentation') and not mn['global_motion_button'].get('hidden',0)
    open_paths=graph.chain(mn['global_motion_button']['id'],['open','pcontrol'])
    assert len(open_paths)==1 and graph.direct(open_paths[0],window['id'])
    edit=next(box for box in graph.boxes.values() if box.get('text')=='r #0-global-motion-edit')
    edit_paths=graph.chain(edit['id'],['prepend global_edit'])
    assert len(edit_paths)==1 and graph.direct(edit_paths[0],mn['controller']['id'])

    gen=mn['global_lfo']
    assert gen['text']=='gen~ global_lfo' and gen['numinlets']==2 and gen['numoutlets']==6
    values=graph.bridge_outputs(gen['id'],6)
    trigger_edge=mn['global_trigger_edge'];trigger_click=mn['global_trigger_click']
    assert trigger_edge['text']=='edge~' and trigger_edge['numinlets']==1 and trigger_edge['numoutlets']==2
    assert trigger_edge['outlettype']==['bang','bang']
    assert graph.signal_input(trigger_edge['id'])==(mn['legacy_trigger']['id'],0)
    assert trigger_click['text']=='click~' and trigger_click['numinlets']==1 and trigger_click['numoutlets']==1
    assert trigger_click['outlettype']==['signal']
    assert graph.direct(trigger_edge['id'],trigger_click['id'],outlet=0)
    assert not graph.direct(trigger_edge['id'],trigger_click['id'],outlet=1), 'Only the rising edge may restart the global LFO'
    assert not graph.signal_inputs(trigger_click['id']), 'A bang boundary must break the Core/LFO sample-rate dependency'
    assert graph.signal_input(gen['id'])==(trigger_click['id'],0)
    assert not graph.signal_cycle(), 'The shared LFO graph must not recurse through Core Pulse output'
    gate_edge=mn['global_gate_edge'];gate=mn['global_envelope_gate']
    assert gate_edge['text']=='edge~' and gate_edge['outlettype']==['bang','bang']
    core_outputs=graph.bridge_outputs(mn['coupled_engine']['id'],7)
    assert graph.signal_input(gate_edge['id'])==core_outputs[6]
    assert gate['text']=='sig~ 0.' and graph.signal_input(gen['id'],1)==(gate['id'],0)
    assert not graph.signal_inputs(gate['id']), 'Envelope gate return must cross a control boundary'
    for outlet,text in [(0,'1'),(1,'0')]:
        messages=[box for box in graph.boxes.values() if box['maxclass']=='message' and box.get('text')==text and graph.direct(gate_edge['id'],box['id'],outlet=outlet)]
        assert len(messages)==1 and graph.direct(messages[0]['id'],gate['id'])
    global_gen=read('global_lfo.gendsp');code=next(e['box'] for e in global_gen['boxes'] if e['box']['maxclass']=='codebox')
    assert code['numinlets']==2 and code['numoutlets']==6
    assert code['code'].strip()==(ROOT/'global_lfo.genexpr').read_text().strip()
    stripped=clean_code(code['code'])
    assert set(map(int,re.findall(r'\bin([0-9]+)\b',stripped)))=={1,2}
    assert set(map(int,re.findall(r'\bout([0-9]+)\b',stripped)))==set(range(1,7))
    assert set(re.findall(r'\bParam\s+(\w+)\s*\(',stripped))==lfo_keys

    # Re-create the precise native failure in memory. The old direct cord
    # closes a sample-rate cycle through Core's effective gate and must fail
    # regardless of the Gen abstractions' internal histories.
    rejected=json.loads(json.dumps(main))
    rejected['lines']=[edge for edge in rejected['lines'] if edge['patchline']['destination']!=[gen['id'],0]]
    rejected['lines'].append({'patchline':{'source':[mn['legacy_trigger']['id'],0],'destination':[gen['id'],0]}})
    recursive=SignalGraph(rejected).signal_cycle()
    assert recursive and gen['id'] in recursive and mn['coupled_engine']['id'] in recursive, 'Direct-trigger regression no longer detects the native Core/LFO cycle'
    for key in lfo_keys:
        route=graph.following(mn[key]['id'],'prepend '+key)
        assert len(route)==1 and graph.direct(route[0]['id'],gen['id'])
    core_sender=next(box for box in graph.boxes.values() if box.get('text')=='s #0-core-params')
    expanded_sender=next(box for box in graph.boxes.values() if box.get('text')=='s #0-expanded-params')
    for key in routing_keys:
        routes=graph.following(mn[key]['id'],'prepend '+key)
        assert any(graph.direct(route['id'],core_sender['id']) for route in routes)
        assert any(graph.direct(route['id'],expanded_sender['id']) for route in routes)
    def only(items):
        assert len(items)==1,items
        return items[0]
    def summed_terms(ref):
        node=graph.boxes[ref[0]]
        if ref[1]==0 and node.get('text')=='+~':return summed_terms(graph.signal_input(node['id']))+summed_terms(graph.signal_input(node['id'],1))
        return [ref]
    master=only(graph.chain(mn['gm_bypass']['id'],['< 1','pack 0. 10','line~ 1.0']))
    for row in range(1,9):
        expected=[]
        for choice,source in enumerate([0,1,4,5],1):
            initial='1.0' if spec['defaults'][f'gm_route{row}_source']==choice else '0.0'
            ramp=only(graph.chain(mn[f'gm_route{row}_source']['id'],['== '+str(choice),'pack 0. 10','line~ '+initial]))
            product=only([b for b in graph.following(ramp,'*~',inlet=1) if graph.signal_input(b['id'])==values[source]])
            expected.append((product['id'],0))
        amount=only(graph.chain(mn[f'gm_route{row}_amount']['id'],['pack 0. 10','line~ 0.0']))
        amount_product=only(graph.following(amount,'*~',inlet=1))
        assert set(summed_terms(graph.signal_input(amount_product['id'])))==set(expected)
        enabled=only(graph.chain(mn[f'gm_route{row}_enabled']['id'],['pack 0. 10','line~ 1.0']))
        enabled_product=only([b for b in graph.following(enabled,'*~',inlet=1) if graph.signal_input(b['id'])==(amount_product['id'],0)])
        assert len([b for b in graph.following(master,'*~',inlet=1) if graph.signal_input(b['id'])==(enabled_product['id'],0)])==1
    for target in spec['targets'][1:]:
        if target.get('virtual'):continue
        assert not graph.signal_inputs(mn[target['key']]['id']), 'Live modulation must not feed back into stored base controls'
    for index,output in enumerate([0,1,4,5]):
        assert graph.signal_input(mn['coupled_engine']['id'],6+index)==values[output]
        assert graph.signal_input(mn['expanded_engine']['id'],4+index)==values[output]

    def incoming(destination,inlet=0):
        sources=[tuple(edge['source']) for edge in graph.lines if edge['destination']==[destination,inlet]]
        assert len(sources)==1,(destination,inlet,sources)
        return sources[0]

    meter_count=0
    for index in [1,2,3,4]:
        pre=next(box for box in graph.boxes.values() if box.get('text')=='prepend meter '+str(index))
        state_sender=mn['global_motion_state_send']
        assert state_sender['text']=='s #0-global-motion-state'
        assert graph.direct(pre['id'],state_sender['id'])
        pair_ref=incoming(pre['id']);pair=graph.boxes[pair_ref[0]]
        assert pair_ref[1]==0 and pair['text']=='pack 0. 0.'
        value_ref=incoming(pair['id']);phase_ref=incoming(pair['id'],1)
        value=graph.boxes[value_ref[0]];phase=graph.boxes[phase_ref[0]]
        assert value_ref[1]==phase_ref[1]==0 and value['text']==phase['text']=='snapshot~'
        source=index-1 if index<=2 else index+1
        cycle=index+1 if index<=2 else source
        assert graph.signal_input(value['id'])==values[source]
        assert graph.signal_input(phase['id'])==values[cycle]
        order=next(box for box in graph.boxes.values() if box.get('text')=='t b b'
                   and graph.direct(box['id'],value['id']) and graph.direct(box['id'],phase['id'],outlet=1))
        clock_ref=incoming(order['id']);clock=graph.boxes[clock_ref[0]]
        assert clock_ref[1]==0 and clock['text']=='qmetro 50'
        assert graph.following(next(box['id'] for box in graph.boxes.values()
                                    if box.get('text')=='loadmess 1' and graph.direct(box['id'],clock['id'])),
                               'qmetro 50')
        meter_count+=1

    assert un['global_motion_ui']['text']=='js global_motion_ui.js #1'
    assert un['accepted_motion_state']['text']=='r #1-global-motion-state'
    assert ui_graph.direct(un['accepted_motion_state']['id'],un['global_motion_ui']['id'])
    assert un['accepted_transport_state']['text']=='r #1-expanded-editor-command'
    assert ui_graph.direct(un['accepted_transport_state']['id'],un['global_motion_ui']['id'])
    assert ui_graph.direct(un['host_commands']['id'],un['global_motion_ui']['id'])
    for key in spec['schema']:
        control=un['ui_'+key]
        assert control.get('presentation') and control.get('parameter_enable')==0
        pre=ui_graph.following(control['id'],'prepend param '+key)
        assert len(pre)==1 and ui_graph.direct(pre[0]['id'],un['global_motion_ui']['id'])
    forbidden=r'^(?:gen~|poly~|buffer~|record~|adc~|dac~|groove~|cycle~|phasor~|snapshot~|qmetro)(?: |$)'
    assert not any(re.match(forbidden,box.get('text','')) for box in ui_graph.boxes.values())
    for index in [1,2,3,4]:
        meter=un['motion_meter_'+str(index)]
        assert meter['maxclass']=='jsui' and meter['filename']=='global_motion_meter.js'
        assert meter['numoutlets']==0 and meter.get('ignoreclick')==1
        assert not ui_graph.lines or not any(edge['source'][0]==meter['id'] for edge in ui_graph.lines)
    width,height=motion['rect'][2:]
    visible=[box for box in ui_graph.boxes.values() if box.get('presentation')]
    for box in visible:
        x,y,w,h=box['presentation_rect']
        assert x>=0 and y>=0 and x+w<=width and y+h<=height,box.get('varname')
    foreground=[box for box in visible if box['maxclass']!='panel']
    for i,first in enumerate(foreground):
        x,y,w,h=first['presentation_rect']
        for second in foreground[i+1:]:
            a,b,c,d=second['presentation_rect']
            assert not(min(x+w,a+c)>max(x,a) and min(y+h,b+d)>max(y,b)),(first.get('varname'),second.get('varname'))
    hashes=['Complex_Dual_Oscillator.maxpat','Global_Motion.maxpat','global_lfo.gendsp','global_lfo.genexpr',
            'global_motion_ui.js','global_motion_meter.js','source/global_motion_spec.json']
    return {'status':'passed','scope':'Serialized Max cords, saved schema/catalog, UI proxy and transport routes, actual audio-engine value/phase snapshot meters, stored-base separation and presentation bounds; not native Max or perceptual verification.',
            'native_max_executed':False,'gen_compiler_executed':False,'patches':details,
            'saved_global_parameters':len(spec['schema']),'independent_routes':spec['route_count'],
            'continuous_destinations':len(spec['targets'])-1,'shared_audio_lfo_inputs_checked':2,'shared_audio_envelope_inputs_checked':2,'four_source_selector_branches_checked':32,'envelope_gate_control_boundary_checked':True,
            'rising_edge_control_boundary_checked':True,'signal_only_msp_graph_acyclic':True,
            'direct_trigger_cycle_regression_rejected':True,
            'actual_dsp_value_and_phase_meters_checked':meter_count,'ui_dsp_objects':0,
            'no_signal_feedback_into_stored_base_controls':True,'all_ui_parameters_reach_parent':True,
            'all_visible_foreground_rectangles_nonoverlapping':True,
            'source_sha256':{name:hashlib.sha256((ROOT/name).read_bytes()).hexdigest() for name in hashes}}


if __name__=='__main__':
    result=run()
    (ROOT/'verification_global_motion_host.json').write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result,indent=2))
