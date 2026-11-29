"""Check saved host wiring, shared modulation inputs and Expanded editor layouts."""
import hashlib,json,re
from pathlib import Path
from audit_host import audit_patch, graph_helpers, SignalGraph, validated_motion_overlays
ROOT=Path(__file__).resolve().parents[1]
def read(name):return json.loads((ROOT/name).read_text())['patcher']
def named(p):return {b['box']['varname']:b['box'] for b in p['boxes'] if b['box'].get('varname')}
def rectangle_overlap(a,b):
    x,y,w,h=a;u,v,k,l=b
    return min(x+w,u+k)>max(x,u) and min(y+h,v+l)>max(y,v)
def run():
    motion=json.loads((ROOT/'source/global_motion_spec.json').read_text())
    sources=sorted(motion['sources'],key=lambda source:source['id'])
    output_count=1+max(max(source['value_output'],source['phase_output']) for source in sources)
    files=['Complex_Dual_Oscillator.maxpat','Expanded_Oscillators_v061.maxpat','expanded_core_v061.gendsp','Monitor.maxpat','monitor_core.gendsp','recording_counter.gendsp','Expanded_Performance.maxpat','Monitor_Strip.maxpat']
    patches=[audit_patch(ROOT/f) for f in files]
    main=read(files[0]);expanded=read(files[1]);mn=named(main);en=named(expanded)
    mg=SignalGraph(main);eg=SignalGraph(expanded)
    assert mn['expanded_engine']['text']=='Expanded_Oscillators_v061 #0'
    assert len([b for b in mg.boxes.values() if b.get('text')=='Expanded_Oscillators_v061 #0'])==1
    performance=read('Expanded_Performance.maxpat');pg=SignalGraph(performance);pn=named(performance)
    for name,filename,size in [('expanded_performance','Expanded_Performance.maxpat',[1240,440]),('monitor_strip','Monitor_Strip.maxpat',[730,90])]:
        assert mn[name]['maxclass']=='bpatcher' and mn[name]['name']==filename
        assert mn[name]['args']==['#0'] and mn[name]['embed']==0
        assert mn[name]['presentation_rect'][2:]==size and read(filename)['rect'][2:]==size
        assert read(filename)['openinpresentation']==1
    assert not any(b['maxclass'] in ('inlet','outlet') for b in pg.boxes.values())
    assert not any(re.match(r'^(gen~|poly~|buffer~|record~|adc~|dac~|groove~)(?: |$)',b.get('text','')) for b in pg.boxes.values())
    command_order=mn['editor_open_order']
    assert command_order['text']=='t b l' and mg.direct(mn['editor_request']['id'],command_order['id'])
    commands=mg.chain(command_order['id'],['prepend open_editor','s #0-expanded-editor-command'],outlet=1)
    assert len(commands)==1
    opening=mg.chain(command_order['id'],['open','pcontrol'])
    assert len(opening)==1 and mg.direct(opening[0],mn['expanded_engine']['id'])
    editor_receive=next(b for b in eg.boxes.values() if b.get('text')=='r #1-expanded-editor-command')
    assert eg.direct(editor_receive['id'],en['expanded_ui']['id'])
    assert mn['expanded_engine']['numinlets']==6+len(sources) and mn['expanded_engine']['numoutlets']==6
    assert en['expanded_gen']['numinlets']==8+len(sources) and en['expanded_gen']['numoutlets']==6
    ex=mn['expanded_engine']['id'];ge=en['expanded_gen']['id']
    core=mn['coupled_engine']['id'];flux=mg.bridge_outputs(mn['flux_bridge']['id'],7)
    audition=mg.chain(mn['frame_audition_runtime']['id'],['pack 0. 8','line~ 0.0'])
    assert len(audition)==1
    core_hz=mg.signal_input(core);base_hz=mg.signal_input(core_hz[0])
    mg.assert_xfade(mg.signal_input(ex),core_hz,base_hz,audition[0])
    assert mg.signal_input(ex,1)==(mn['legacy_trigger']['id'],0)
    assert mg.signal_input(ex,2)==flux[4] and mg.signal_input(ex,3)==flux[5]
    for side,inlet in [('a',4),('b',5)]:assert eg.signal_input(ge,inlet)==(en['analysis_selector_'+side]['id'],0)
    shared_motion=mg.bridge_outputs(mn['global_lfo']['id'],output_count)
    for index,source in enumerate(sources):
        output=source['value_output']
        assert mg.signal_input(ex,4+index)==shared_motion[output]
        inlet=next(b for b in eg.boxes.values() if b['maxclass']=='inlet' and b.get('index')==5+index)
        assert eg.signal_input(ge,6+index)==(inlet['id'],0)
    for lane in (1,2):
        assert mg.signal_input(ex,3+len(sources)+lane)==(mn[f'sequencer_lane{lane}_signal']['id'],0)
        inlet=next(b for b in eg.boxes.values() if b['maxclass']=='inlet' and b.get('index')==4+len(sources)+lane)
        assert eg.signal_input(ge,5+len(sources)+lane)==(inlet['id'],0)
    spec=json.loads((ROOT/'source/expanded_schema.json').read_text())
    sound=json.loads((ROOT/'instrument_spec.json').read_text())
    gen_code=(ROOT/'expanded_core_v061.genexpr').read_text()
    params=set(re.findall(r'\bParam\s+(\w+)\s*\(',gen_code))
    assert params==set(spec['schema'])|set(spec['runtime_parameters'])
    send=next(b for b in mg.boxes.values() if b.get('text')=='s #0-expanded-params')
    for key in spec['schema']:
        assert key in mn and key in en
        assert 'ui_'+key in pn
        assert pg.following(pn['ui_'+key]['id'],'prepend param '+key)
        assert key in sound['schema']
        routes=mg.following(mn[key]['id'],'prepend '+key)
        assert len([route for route in routes if mg.direct(route['id'],send['id'])])==1
        assert eg.following(en[key]['id'],'prepend param '+key)
    assert spec['buffers']['auditionWT']==[22528,1]
    assert set(spec['runtime_parameters'])>= {'audition_on','audition_side'}
    assert not {'audition_on','audition_side'} & set(sound['schema'])
    for name in spec['buffers']:
        assert en['buffer_'+name]['text'].startswith('buffer~ #1-'+name+' ')
        bindings=[b for b in eg.boxes.values() if b.get('text')=='loadmess '+name+' #1-'+name]
        assert len(bindings)==1 and eg.direct(bindings[0]['id'],ge)
    route_keys={key for key in motion['schema'] if key.startswith('gm_route') or key=='gm_bypass'}
    assert len(route_keys)==1+4*motion['route_count']
    lane_keys={f'seq_lane{lane}_{field}' for lane in (1,2) for field in ('target','amount')}
    assert set(spec['runtime_parameters'])&set(sound['schema'])==route_keys|lane_keys
    material_runtime=set(spec['runtime_parameters'])-route_keys-lane_keys
    assert material_runtime.isdisjoint(sound['schema'])
    assert all(spec['runtime_parameters'][key][:2]==motion['schema'][key][:2] for key in route_keys)
    for key in lane_keys:
        assert spec['runtime_parameters'][key][:2]==sound['schema'][key][:2]
        routes=mg.following(mn[key]['id'],'prepend '+key)
        assert len([route for route in routes if mg.direct(route['id'],send['id'])])==1
    assert spec['inputs']==['frequency_hz','trigger','gesture1','gesture2','audioA','audioB']+[
        'global_'+('env' if source['kind']=='envelope' else 'lfo')+str(source['index']) for source in sources]+['sequencer_lane1','sequencer_lane2']
    assert mn['monitor']['text']=='Monitor #0'
    assert len([b for b in mg.boxes.values() if b.get('text')=='Monitor #0'])==1
    assert mg.signal_input(mn['monitor']['id'],0)==mg.signal_input(mn['audio_out']['id'],0)
    assert mg.signal_input(mn['monitor']['id'],1)==mg.signal_input(mn['audio_out']['id'],1)
    for side in range(2):assert mg.signal_input(mn['monitor_strip']['id'],side)==mg.signal_input(mn['audio_out']['id'],side)
    monitor_request=next(b for b in mg.boxes.values() if b.get('text')=='r #0-monitor-open')
    opening=mg.chain(monitor_request['id'],['open','pcontrol'])
    assert len(opening)==1 and mg.direct(opening[0],mn['monitor']['id'])
    for side in range(2):
        clip=mg.signal_input(mn['audio_out']['id'],side)
        assert mg.signal_input(mn['monitor']['id'],2+side)==mg.signal_input(clip[0])
    js=(ROOT/'expanded_ui.js').read_text()
    thumbs=en['wave_bank_thumbnails']
    assert thumbs['maxclass']=='jsui' and thumbs['filename']=='wave_bank_thumbnails.js'
    assert (ROOT/thumbs['filename']).is_file()
    assert eg.chain(thumbs['id'],['prepend thumbnail_frame'])
    route=eg.following(thumbs['id'],'prepend thumbnail_frame')
    assert len(route)==1 and eg.direct(route[0]['id'],en['expanded_ui']['id'])
    assert thumbs['presentation_rect'][1]+thumbs['presentation_rect'][3]<=en['mat_points']['presentation_rect'][1]
    groups=json.loads(re.search(r'var pageGroups=(\{.*\});\n',js).group(1))
    grouped={n for names in groups.values() for n in names}
    ui=[b['box'] for b in expanded['boxes'] if b['box'].get('presentation')]
    width,height=expanded['rect'][2:]
    for b in ui:
        x,y,w,h=b['presentation_rect'];assert x>=0 and y>=0 and x+w<=width and y+h<=height,b.get('varname')
    contexts=[]
    for a in range(9):
        for b in range(9):contexts.append((0,a,b))
    contexts.extend([(1,0,0),(2,0,0),(3,0,0)])
    counts=[]
    overlays=validated_motion_overlays(expanded)
    for page,a,b in contexts:
        allowed=set(groups['page'+str(page)])
        if page==0:allowed.update(groups['model_a_'+str(a)]);allowed.update(groups['model_b_'+str(b)])
        visible=[x for x in ui if x['maxclass']!='panel' and x['id'] not in overlays and (x.get('varname') not in grouped or x.get('varname') in allowed)]
        for i,x in enumerate(visible):
            for y in visible[i+1:]:
                assert not rectangle_overlap(x['presentation_rect'],y['presentation_rect']),(page,a,b,x.get('varname',x['id']),y.get('varname',y['id']))
        counts.append(len(visible))
    return {'status':'passed','scope':'Serialized patch wiring, shared audio-rate LFO inputs, embedded UI-only performance/monitor panels, ordered direct editor opening, frame-thumbnail navigation, instance-scoped buffers, all parameter routes, passive monitor taps, and 84 companion presentation contexts; not native Max execution.',
        'patches':patches,'expanded_sound_parameters':len(spec['schema']),'runtime_parameters':len(spec['runtime_parameters']),
        'source_modes':spec['modes'],'independent_source_pairs_checked':81,'presentation_contexts_checked':len(contexts),
        'all_visible_foreground_rectangles_nonoverlapping':True,'monitor_uses_actual_output_and_pre_guard_taps':True,
        'numeric_host_state_matches_expanded_ui':True,'runtime_buffer_sizes_excluded_from_sound_knobs':True,
        'main_expanded_ui_only':True,'main_monitor_passive':True,'editor_side_selected_before_open':True,
        'shared_lfo_inputs_checked':motion['lfo_count'],'shared_envelope_inputs_checked':motion['envelope_count'],'saved_global_route_parameters':len(route_keys),'material_runtime_values_excluded_from_presets':len(material_runtime),
        'thumbnail_dependency_and_navigation_checked':True,
        'source_sha256':{f:hashlib.sha256((ROOT/f).read_bytes()).hexdigest() for f in files+['expanded_ui.js','wave_bank_thumbnails.js','oscillator_presets.js','performance_ui.js','monitor_strip.js','monitor.js']}}
if __name__=='__main__':
    result=run();(ROOT/'verification_expanded_host.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
