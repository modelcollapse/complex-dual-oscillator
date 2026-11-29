#!/usr/bin/env python3
"""Package only the current, fully verified native Max release."""
from __future__ import annotations
import argparse
import ast
import hashlib
import json
import math
from pathlib import Path
import stat
import zipfile
from verify_all import bundle_check, source_hashes

ROOT=Path(__file__).resolve().parents[1]
VERSION='0.12.0'
STEM='Complex_Dual_Oscillator_v0_12_0'
OFFLINE_SUITE_COUNT=47
NATIVE_CASE_COUNT=39
NATIVE_CHECK_COUNT=67
NATIVE_CAPTURE_COUNT=38
RUNTIME_FILE_COUNT=51
NATIVE_SCREENSHOTS=['media/images/screenshots/22-tactile-panel.jpg','media/images/screenshots/23-tactile-perform.jpg','media/images/screenshots/24-step-sequencer.jpg']
NATIVE_SCREENSHOT_MANIFEST='media/images/screenshots/manifest_v012.json'
NORMAL_ENTRYPOINT_REPORT='verification_native_normal_entrypoint_v012.json'

def digest(data):return hashlib.sha256(data).hexdigest()
def finite(value):return type(value) in (int,float) and math.isfinite(value)
def sha(value):return isinstance(value,str) and len(value)==64 and all(c in '0123456789abcdef' for c in value)
def runtime_hashes():
    return {p.name:digest(p.read_bytes()) for p in sorted(ROOT.iterdir()) if p.is_file() and p.suffix in {'.js','.cjs','.maxpat','.gendsp','.genexpr'}}

def offline_plan():
    tree=ast.parse((ROOT/'source/verify_all.py').read_text())
    function=next(n for n in tree.body if isinstance(n,ast.FunctionDef) and n.name=='main')
    node=next(n.value for n in function.body if isinstance(n,ast.Assign) and any(isinstance(t,ast.Name) and t.id=='suites' for t in n.targets))
    def literal(n):
        if isinstance(n,ast.Constant):return n.value
        if isinstance(n,ast.Name) and n.id=='py':return 'python3'
        if isinstance(n,(ast.List,ast.Tuple)):return [literal(x) for x in n.elts]
        raise AssertionError('Unsupported offline plan expression')
    plan=literal(node)
    assert len(plan)==OFFLINE_SUITE_COUNT
    return [(name,command) for name,command,_ in plan]

def complete_offline_report(path):
    data=path.read_bytes();report=json.loads(data);suites=report.get('suites',[])
    assert report.get('version')==VERSION and report.get('status')=='passed' and not report.get('error')
    assert report.get('synthetic_fixture',False) is False
    assert len(suites)==OFFLINE_SUITE_COUNT and report.get('suites_passed')==OFFLINE_SUITE_COUNT
    assert [(s.get('name'),s.get('command')) for s in suites]==offline_plan(),'Full exact offline suite plan is required'
    assert all(s.get('status')=='passed' and s.get('exit_code')==0 for s in suites)
    assert report.get('source_sha256')==source_hashes(),'Offline evidence no longer binds current source'
    return report,data

def native_plan():
    plan=[('startup',2),('order/forward',2),('order/reverse',2),('order/random',2),('length/1',1),('length/7',1),('length/16',1),('gate/short',2),('gate/tie-rest',3),('gate/leading-tie',1),('transpose/low',1),('transpose/high',1),('timing/straight',1),('timing/swing',2),('articulation/drone',2),('articulation/keys',1),('articulation/pulse',1)]
    plan += [('engine/'+str(i),2) for i in range(3)]
    plan += [('lanes/1',2),('lanes/2',2),('lanes/add',1),('lanes/zero-off',2),('lanes/bounds',1),('lanes/context',2),('persistence',4),('takeover/midi',2),('takeover/hold',2),('takeover/hit',2),('takeover/stop',2),('takeover/panic',2),('interlock/held',1),('interlock/flux',1),('interlock/materials',1),('ui/window',2),('ui/proxies',2),('ui/paging',2),('cleanup',2)]
    assert len(plan)==NATIVE_CASE_COUNT and sum(n for _,n in plan)==NATIVE_CHECK_COUNT
    return [{'id':name,'expected_checks':count} for name,count in plan]

def native_offline_binding(report):
    offline,_=complete_offline_report(ROOT/'verification_release.json')
    provenance=report.get('provenance',{})
    assert provenance.get('offline_source_sha256')==offline['source_sha256'],'Native run must bind the complete current offline source map'
    assert provenance.get('source_snapshot_sha256')==offline['source_sha256'],'Native source snapshot differs from the current full gate'
    assert 'packaging_policy_lineage' not in report,'No post-native source-drift exception applies to 0.12.0'
    return None

def native_runtime_binding(report):
    hashes=report.get('source_sha256',{});current=runtime_hashes()
    assert len(current)==RUNTIME_FILE_COUNT and hashes==current,'Native evidence must bind all51 current runtime files'
    provenance=report.get('provenance',{})
    assert provenance.get('runtime_source_sha256')==hashes and provenance.get('runtime_files_hashed')==RUNTIME_FILE_COUNT
    return hashes

def measured_stats(value,low=None,high=None):
    assert isinstance(value,dict) and value.get('finite') is True
    assert all(finite(value.get(k)) for k in ('low','high','peak','rms'))
    assert value['low']<=value['high'] and 0<=value['rms']<=value['peak']+1e-8
    assert abs(value['peak']-max(abs(value['low']),abs(value['high'])))<1e-7
    if low is not None:assert value['low']>=low
    if high is not None:assert value['high']<=high
    return value

def validate_tie_carry(proof):
    assert isinstance(proof,dict) and proof.get('passed') is True
    assert type(proof.get('samples_checked')) is int and proof['samples_checked']>100
    assert proof.get('sample_stride')==11 and proof.get('low_gate_samples')==0
    assert proof.get('expected_pitch')==57 and finite(proof.get('expected_velocity'))
    assert abs(proof['expected_velocity']-100/127)<1e-12

def validate_dsp_enable(proof):
    assert isinstance(proof,dict) and proof.get('requested')==proof.get('observed')==1 and proof.get('fresh_reply') is True
    assert type(proof.get('reply_count')) is int and proof['reply_count']>0
    assert finite(proof.get('elapsed_ms')) and 0<=proof['elapsed_ms']<=30000

def validate_native_captures(report):
    assert report.get('capture_channels')==21
    lanes={'seq_note':1,'seq_active':2,'pitch_hz':3,'gate':4,'trigger':5,'velocity':6,'lane1':7,'lane2':8,'coupled_l':9,'coupled_r':10,'expanded_l':11,'expanded_r':12,'plaits_a':13,'plaits_b':14,'output_l':15,'output_r':16,'step':17,'tick_count':18,'phase':19,'interval_samples':20,'epoch':21}
    assert report.get('lanes')==lanes
    rate=report.get('native_sample_rate');assert finite(rate) and 8000<=rate<=384000
    captures=report.get('captures',[]);assert len(captures)==NATIVE_CAPTURE_COUNT,'The complete measured capture plan is required'
    for index,capture in enumerate(captures):
        assert type(capture.get('index')) is int and capture['index']==index
        assert capture.get('finite') is True and capture.get('channels')==21
        elapsed,measured=capture.get('capture_elapsed_ms'),capture.get('capture_measured_ms')
        assert finite(elapsed) and finite(measured) and 0<measured<=4000
        assert capture.get('capture_guard_ms')==50 and measured==elapsed-50
        assert type(capture.get('frames')) is int and 512<=capture['frames']<=math.ceil(rate*4)
        assert capture['frames']==math.floor(rate*measured/1000)
    return captures

def validate_audio_clock_timing(detail,capture,rate):
    config=detail['config'];ticks=detail.get('ticks',[])
    assert detail.get('event_source')=='capture channels17–21 plus actual performance signals'
    assert detail.get('audio_event_errors')==[] and ticks==detail.get('events') and ticks
    assert type(detail.get('epoch')) is int and detail['epoch']>0
    remainder=0;latched=[];ideal=[];interval_errors=[]
    for n,event in enumerate(ticks):
        assert event.get('event')=='tick' and event.get('source')=='recorded Gen DSP signals'
        assert event.get('state_source')=='configured state at captured step'
        assert event.get('epoch')==detail['epoch'] and event.get('tick')==n and event.get('tick_count')==n+1
        assert event.get('native_phase')==n%2
        frame=event.get('at_sample');assert type(frame) is int and 0<=frame<capture['frames']
        assert event.get('left_censored') is (frame==0)
        assert finite(event.get('at_ms')) and abs(event['at_ms']-frame*1000/rate)<1e-8
        if n:assert frame>ticks[n-1]['at_sample']
        want=rate*15/config['tempo']*(1+(1 if n%2==0 else -1)*config['swing'])
        rounded=max(1,math.floor(want+remainder+.5));remainder=want+remainder-rounded
        assert type(event.get('interval_samples')) is int and event['interval_samples']==rounded
        assert finite(event.get('interval_ms')) and abs(event['interval_ms']-rounded*1000/rate)<1e-8
        assert event.get('trigger') in (0,1)
        ideal.append(want);latched.append(rounded);interval_errors.append(abs(rounded-want))
    first=1 if ticks[0]['left_censored'] else 0
    deltas=[];errors=[];longs=[];shorts=[];cumulative=0;boundary_errors=[];span_errors=[]
    for n in range(first,len(ticks)-1):
        span=ticks[n+1]['at_sample']-ticks[n]['at_sample']
        elapsed=span*1000/rate;error=abs(span-ideal[n])*1000/rate
        deltas.append(elapsed);errors.append(error)
        (longs if ticks[n]['native_phase']==0 else shorts).append(elapsed)
        span_errors.append(abs(span-latched[n]));cumulative+=ideal[n]
        boundary_errors.append(abs(ticks[n+1]['at_sample']-ticks[first]['at_sample']-cumulative))
    assert len(deltas)>=5 and max(span_errors)==0 and max(boundary_errors)<=1.00001 and max(interval_errors)<=1.00001
    assert max(errors)<=20 and sum(errors)/len(errors)<=8
    proof=detail.get('timing',{});assert proof.get('passed') is True and proof.get('native_interval_errors')==[]
    assert proof.get('timing_source')=='actual recorded sample offsets / native sample rate'
    assert proof.get('first_interval_excluded') is (first==1) and proof.get('expected_latched_intervals')==latched
    assert proof.get('actual_deltas_ms')==deltas
    computed={'max_actual_error_ms':max(errors),'mean_actual_error_ms':sum(errors)/len(errors),
        'long_mean_ms':sum(longs)/max(1,len(longs)),'short_mean_ms':sum(shorts)/max(1,len(shorts)),
        'max_interval_error_samples':max(interval_errors),'max_boundary_error_samples':max(boundary_errors),
        'max_latched_span_error_samples':max(span_errors)}
    for key,value in computed.items():assert finite(proof.get(key)) and abs(proof[key]-value)<1e-8,key

def native_measurements(report,cases,checks):
    captures=validate_native_captures(report)
    grouped={c['id']:[v for v in checks if v['case_id']==c['id']] for c in cases}
    by_id={c['id']:c for c in cases}
    clock_ids=[p['id'] for p in native_plan() if p['id'].startswith(('order/','length/','gate/','transpose/','timing/','articulation/'))]
    startup=grouped['startup']
    assert startup[0]['details']=={'play':0,'running':False,'gate':0,'lanes':[0,0]}
    clock=startup[1]['details'];assert clock.get('audio_clock_class')=='gen~'
    assert clock.get('declared_audio_clock_outlets')==12 and clock.get('suite_direct_tick_calls')==0
    assert clock.get('output_count_evidence')=='source-bound Gen graph; ABI exercised by captured signals'
    graph=clock.get('native_clock_graph',{});assert graph.get('audio_clock') is True and str(graph.get('object','')).startswith('gen~ ')
    assert graph.get('outputs')==12 and graph.get('signal_inputs')==0 and graph.get('suite_advances_steps_directly') is False
    assert graph.get('observed_boundary_lanes')==['step','tick_count','phase','interval_samples','epoch']
    for name,case in by_id.items():
        if not name.startswith(('order/','length/','gate/','transpose/','timing/','articulation/')):continue
        d=case.get('details');assert isinstance(d,dict) and d.get('accepted') is True and d.get('base_unchanged') is True,name
        assert all(check.get('details')==d for check in grouped[name]),name
        index=d.get('capture_index');assert type(index) is int and index==clock_ids.index(name)
        config=d.get('config',{});length=config.get('length');assert type(length) is int and 1<=length<=16
        assert finite(config.get('tempo')) and 30<=config['tempo']<=300
        assert finite(config.get('swing')) and 0<=config['swing']<=.75
        assert type(config.get('direction')) is int and config['direction'] in (0,1,2)
        assert type(config.get('mode')) is int and config['mode'] in (0,1,2)
        assert type(config.get('transpose')) is int and -48<=config['transpose']<=48
        for key,lo,hi,integer in [('pitches',12,108,True),('velocities',1,127,True),('gates',.01,1,False),('states',0,2,True)]:
            values=config.get(key,[]);assert len(values)==16
            assert all(finite(v) and lo<=v<=hi and (not integer or type(v) is int) for v in values)
        validate_audio_clock_timing(d,captures[index],report['native_sample_rate'])
        events=d.get('events',[]);ticks=d.get('ticks',[])
        assert len(events)>0 and ticks and ticks==[e for e in events if e.get('event')=='tick']
        rng=1
        for n,event in enumerate(ticks):
            assert event.get('epoch')==d.get('epoch') and event.get('tick')==n and event.get('native_phase')==n%2
            direction=config['direction']
            if direction==2:rng=(rng*1664525+1013904223)%4294967296;wanted=1+min(length-1,math.floor(rng/4294967296*length))
            else:wanted=length-n%length if direction==1 else 1+n%length
            assert event.get('step')==wanted and event.get('state')==config['states'][wanted-1]
            assert finite(event.get('at_ms')) and event.get('gate') in (0,1)
            assert finite(event.get('velocity')) and 0<=event['velocity']<=1
            if event['state']==1:
                assert event.get('note')==max(12,min(108,config['pitches'][wanted-1]+config['transpose']))
                assert abs(event['velocity']-config['velocities'][wanted-1]/127)<1e-7
                assert event.get('trigger')==1
            else:assert event.get('trigger')==0
        signal=d.get('signal',{});assert signal.get('passed') is True and signal.get('capture_index')==index
        assert type(signal.get('active_frames_checked')) is int and signal['active_frames_checked']>100
        assert finite(signal.get('max_pitch_relative_error')) and 0<=signal['max_pitch_relative_error']<.006
        measured_stats(signal.get('velocity'),0,1.00001);measured_stats(signal.get('gate'),0,1.00001)
        recorded=d.get('recorded',{});assert isinstance(recorded,dict) and recorded.get('notes') and recorded.get('velocities')
        assert type(recorded.get('trigger_count')) is int and recorded['trigger_count']>=0 and recorded['trigger_count']==signal.get('trigger_edges')
        assert all(finite(n) and 12<=n<=108 for n in recorded['notes'])
        assert all(finite(v) and 0<=v<=1.00001 for v in recorded['velocities'])
        assert finite(recorded.get('gate_high_fraction')) and 0<=recorded['gate_high_fraction']<=1
        order=d.get('order',{});assert order.get('passed') is True and order.get('errors')==[]
        assert order.get('actual_steps')==[t['step'] for t in ticks] and order.get('events')==ticks
        assert len(ticks)>=min(5,length+1)
        assert d.get('semantics')=={'passed':True,'errors':[]}
        if name.startswith('order/'):
            assert config['direction']=={'order/forward':0,'order/reverse':1,'order/random':2}[name]
            assert recorded.get('trigger_count',0)>=8 and len(recorded['notes'])>=3 and len(recorded['velocities'])>=3
        if name.startswith('length/'):
            assert length==int(name.split('/')[1]) and len(ticks)>=length+1
        if name=='gate/short':
            widths=recorded.get('gate_widths_ms',[]);assert len(widths)>=6 and all(finite(w) and w>0 for w in widths)
            error=max(abs(w-31.25) for w in widths)
            assert d.get('gate_width_expected_ms')==31.25 and finite(d.get('gate_width_max_error_ms')) and abs(d['gate_width_max_error_ms']-error)<1e-8 and error<=8
            sample_error=error*report['native_sample_rate']/1000
            assert finite(d.get('gate_width_max_error_samples')) and abs(d['gate_width_max_error_samples']-sample_error)<1e-8 and sample_error<=2.00001
            assert .15<recorded['gate_high_fraction']<.4
        if name=='gate/tie-rest':
            assert config['gates'][1]==.25
            validate_tie_carry(d.get('tie_carry'))
            ties=[t for t in ticks if t['step']==2];rests=[t for t in ticks if t['step']==4]
            assert len(ties)>=2 and all(t['note']==57 and t['gate']==1 and abs(t['velocity']-100/127)<1e-7 for t in ties)
            assert len(rests)>=2 and all(t['gate']==0 for t in rests)
            assert 84 not in recorded['notes'] and 5<=recorded.get('trigger_count',0)<=8
        if name=='gate/leading-tie':
            assert all(t['gate']==0 for t in ticks) and recorded.get('trigger_count')==0
            assert measured_stats(d.get('audio'))['peak']<1e-6
        if name.startswith('transpose/'):
            expected=12 if name.endswith('/low') else 108
            assert all(t['note']==expected for t in ticks) and expected in recorded['notes']
        if name.startswith('timing/'):
            timing=d['timing']
            if name.endswith('/swing'):assert config['swing']==.5 and timing['long_mean_ms']>timing['short_mean_ms']*2
            else:assert config['swing']==0
        if name.startswith('articulation/'):
            mode={'articulation/drone':0,'articulation/keys':1,'articulation/pulse':2}[name]
            assert config['mode']==mode and d.get('articulation')==('Drone' if mode==0 else 'Gated')
            audio=measured_stats(d.get('audio'))
            if mode==0:assert audio['peak']>1e-5 and audio['rms']>1e-7
            else:assert audio['peak']<1e-6 and recorded.get('trigger_count')==0 and recorded['gate_high_fraction']==0
    # Additional engine/lane/persistence/interlock/UI measured guards are defined
    # below against the complete suite's stable evidence fields.
    native_feature_measurements(report,by_id,grouped,captures)

def native_feature_measurements(report,by_id,grouped,captures):
    motion=json.loads((ROOT/'source/global_motion_spec.json').read_text())
    targets={target['key']:target['id'] for target in motion['targets']}
    saved,old,added,recovered=[c['details'] for c in grouped['persistence']]
    assert saved.get('save_status')=='saved' and saved.get('error')=='' and saved.get('format')=='dual-oscillator/9' and saved.get('parameter_count')==432
    for key in ('scene_a_equal','scene_b_equal','scenes_distinct','current_values_equal','complete_materials_equal'):assert saved.get(key) is True,key
    assert old.get('old_values_checked')==978 and old.get('old_mismatches')==[] and old.get('scene_count')==2 and old.get('complete_materials_equal') is True
    assert added.get('new_defaults_checked')==318 and added.get('new_parameter_count')==106 and added.get('default_mismatches')==[]
    assert added.get('seq_enabled')==0 and added.get('lane_targets')==[0,0] and added.get('lane_amounts')==[0,0]
    assert recovered.get('read_method')=='actual workspace_recovery.readCheckpoint / File'
    assert recovered.get('restore_method')=='actual beginRecovery / load_from / finishRecovery'
    assert recovered.get('scope_view')==5 and recovered.get('panel_view')==recovered.get('missing_panel_view_defaults_to')==recovered.get('play')==0
    assert recovered.get('running') is False and recovered.get('current_mismatches')==[]
    assert recovered.get('scene_numeric_exact') is True and recovered.get('material_exact') is True
    assert str(recovered.get('recovery_status','')).startswith('Workspace recovered')
    assert by_id['persistence'].get('details')=={'save_status':'saved','parameter_count':432,'old_fields_checked':978,'new_defaults_checked':318,'legacy_scope_view':5,'legacy_panel_view':0}
    opened,controls=[c['details'] for c in grouped['ui/window']]
    assert report.get('sequence_window_open')==opened
    assert opened.get('requested_via')=='actual main sequence_button -> production open/pcontrol'
    assert opened.get('before_visible') is False and opened.get('after_visible') is True and opened.get('error') is None and opened.get('title')
    assert finite(opened.get('elapsed_ms')) and 0<=opened['elapsed_ms']<=30000
    assert controls.get('steps')==16 and controls.get('step_fields')==64 and controls.get('lane_editors')==2
    for key in ('missing','hidden','wrong_classes'):assert controls.get(key)==[]
    validate_fractional_gate_roundtrip(controls.get('fractional_gate_roundtrip'))
    assert by_id['ui/window'].get('details')=={'window_open':opened,'missing_controls':[],'hidden_controls':[],'wrong_classes':[],
        'fractional_gate_values_checked':16,'all432_restored':True}
    widgets,lanes=[c['details'] for c in grouped['ui/proxies']]
    assert widgets.get('widget_values')=={'seq_step16_pitch':65,'seq_step16_velocity':111,'seq_step16_gate':.375,'seq_step16_state':2}
    assert widgets.get('accepted_values')=={'pitch':65,'velocity':111,'gate':.375,'state':2} and widgets.get('unexpected_changes')==[]
    validate_velocity_boundary_roundtrip(widgets.get('velocity_boundary_roundtrip'))
    assert lanes.get('targets')==[targets['x_a_position'],targets['x_b_pan']] and lanes.get('amounts')==[.25,-.375]
    assert lanes.get('accepted_lane_values')==[[(n-8)/16 for n in range(1,17)],[(9-n)/16 for n in range(1,17)]]
    assert lanes.get('unexpected_changes')==lanes.get('old326_mismatches')==[]
    for proof in (widgets,lanes):assert proof.get('play')==0 and proof.get('running') is False
    validate_perform_native_readouts(lanes.get('perform_native_readouts'))
    validate_lane_inbound_readback(lanes.get('lane_inbound_readback'))
    validate_sequencer_dependency_audibility(lanes.get('sequencer_dependency_audibility'))
    assert by_id['ui/proxies'].get('details')=={'step_values':widgets['widget_values'],'lane_targets':lanes['targets'],'lane_amounts':lanes['amounts'],'old_values_unchanged':True,
        'perform_native_fields_checked':192,'perform_native_display_mismatches':[],'perform_restore_mismatches':[],
        'lane_inbound_values_checked':64,'lane_inbound_mismatches':[],
        'velocity_boundary_values_checked':64,'velocity_boundary_mismatches':[],'velocity_all432_restored':True,
        'sequencer_dependency_stages':24,'sequencer_dependency_fields_checked':162,'sequencer_dependency_mismatches':[],'sequencer_dependency_all432_restored':True}
    navigation,sequence=[c['details'] for c in grouped['ui/paging']]
    assert navigation.get('all432_unchanged') is True and navigation.get('scope_view')==5
    assert type(navigation.get('undo_before')) is int and 0<=navigation['undo_before']==navigation.get('undo_after')
    perform,panel=navigation.get('perform',{}),navigation.get('panel',{})
    assert perform=={'panel_view':1,'perform_visible':True,'expanded_hidden':True}
    assert panel=={'panel_view':0,'expanded_visible':True,'perform_hidden':True}
    assert sequence.get('sequence_window',{}).get('visible') is True and sequence['sequence_window'].get('error') is None
    assert sequence.get('all_step_widgets_visible') is True and sequence.get('step_widget_mismatches')==[] and sequence.get('all106_sequence_values_unchanged') is True
    assert sequence.get('running') is False and sequence.get('play')==0
    assert by_id['ui/paging'].get('details')=={'perform':perform,'panel':panel,'all432_unchanged':True,'undo_unchanged':True,'scope_view':5,'sequence_widgets_unchanged':True}
    assert grouped['cleanup'][0]['details']==report['sequence_window_cleanup']
    assert grouped['cleanup'][1]['details']==report['dsp_restore']
    native_signal_feature_measurements(report,by_id,grouped,captures)

def validate_fractional_gate_roundtrip(proof):
    assert isinstance(proof,dict) and proof.get('values_checked')==16
    expected=[.375 if n%2 else .625 for n in range(1,17)]
    for key in ('expected','accepted','actual'):
        values=proof.get(key,[]);assert values==expected and len(values)==16 and all(finite(v) for v in values)
    classes,formats=proof.get('native_classes',[]),proof.get('native_formats',[])
    assert len(classes)==16 and all(c in ('number','flonum') for c in classes)
    assert len(formats)==16 and all(type(f) is int and f==6 for f in formats)
    states=proof.get('note_states_before',[])
    assert len(states)==16 and all(type(s) is int and s in (0,1,2) for s in states)
    assert proof.get('note_states_during')==[1]*16 and all(type(s) is int for s in proof['note_states_during'])
    assert proof.get('restore_states')==states and all(type(s) is int for s in proof['restore_states'])
    assert proof.get('restore_mismatches')==[] and proof.get('all432_restored') is True
    restored=[proof.get(k,[]) for k in ('restore_expected','restore_accepted','restore_actual')]
    assert all(len(values)==16 and all(finite(v) and .01<=v<=1 for v in values) for values in restored)
    for i in range(16):
        original=restored[0][i]
        assert all(abs(values[i]-original)<=8*2.220446049250313e-16*max(1,abs(values[i]),abs(original)) for values in restored[1:])

def validate_velocity_boundary_roundtrip(proof):
    assert isinstance(proof,dict) and proof.get('steps')==16 and proof.get('stages')==4 and proof.get('values_checked')==64
    assert proof.get('mismatches')==proof.get('restore_mismatches')==[] and proof.get('all432_restored') is True
    requested=[[v]*16 for v in (1,111,127,0)];expected=[[v]*16 for v in (1,111,127,1)]
    for key,pattern in [('requested',requested),('expected',expected),('accepted',expected),('actual',expected)]:
        matrix=proof.get(key,[]);assert matrix==pattern and len(matrix)==4
        assert all(len(row)==16 and all(type(v) is int for v in row) for row in matrix)
    assert proof.get('native_classes')==['slider']*16 and proof.get('native_offsets')==[0]*16 and proof.get('native_sizes')==[128]*16
    assert proof.get('zero_baseline_accepted')==proof.get('zero_baseline_actual')==[1]*16
    states=proof.get('note_states_before',[]);assert len(states)==16 and all(type(s) is int and s in (0,1,2) for s in states)
    assert proof.get('note_states_during')==[1]*16 and proof.get('restore_states')==proof.get('restore_state_actual')==states
    restored=[proof.get(k,[]) for k in ('restore_expected','restore_accepted','restore_actual')]
    assert all(len(row)==16 and all(type(v) is int and 1<=v<=127 for v in row) for row in restored)
    assert restored[0]==restored[1]==restored[2]

def validate_perform_native_readouts(proof):
    assert isinstance(proof,dict) and proof.get('stages')==12 and proof.get('fields_checked')==proof.get('expected_fields')==192
    assert proof.get('mismatches')==proof.get('restore_mismatches')==[]
    stages=['initial-wavetable','coupled','coupled-pulse','plaits','speech','expanded-return','additive-positive-minimum','spectral-positive-minimum','granular-positive-minimum','classic-unused-fields','wavetable-zero-row-column','restored-original']
    engines=[2,0,0,1,1,2,2,2,2,2,2,2]
    models=[1,0,3,0,7,1,2,7,8,0,1,1]
    rows=proof.get('evidence',[]);assert len(rows)==12
    schema=json.loads((ROOT/'instrument_spec.json').read_text())['schema']
    oldkeys=set(json.loads((ROOT/'source/format8_contract.json').read_text())['parameters'])
    widgets={f'perform_{group}_{n}_value' for group,count in [('a',6),('b',6),('mix',4)] for n in range(count)}
    total=0
    for n,row in enumerate(rows):
        engine=engines[n]
        keys=['c_wave_a','c_wave_b'] if engine==0 else ['a_model','b_model'] if engine==1 else ['x_a_model','x_b_model']
        assert row.get('stage')==stages[n] and row.get('engine')==engine and row.get('model_keys')==keys
        assert row.get('models')==[models[n],models[n]] and row.get('model_menus_match') is True
        assert row.get('fields_checked')==16 and row.get('mismatches')==[]
        readouts=row.get('readouts',[]);assert len(readouts)==16 and {r.get('widget') for r in readouts}==widgets
        for readout in readouts:
            key=readout.get('key');expected,actual=readout.get('expected'),readout.get('actual')
            assert readout.get('matched') is True and finite(expected) and finite(actual)
            if key is None:assert expected==actual==0
            else:
                assert key in oldkeys
                low,high,integer=schema[key];assert low<=expected<=high and low<=actual<=high
                if integer:assert expected==actual and type(expected) is int and type(actual) is int
                else:assert abs(actual-expected)<=8*2.220446049250313e-16*max(1,abs(actual),abs(expected))
            total+=1
    assert total==192

def validate_lane_inbound_readback(proof):
    assert isinstance(proof,dict) and proof.get('stages')==2 and proof.get('values_checked')==64 and proof.get('mismatches')==[]
    rows=proof.get('evidence',[]);assert len(rows)==2
    patterns=[
        [[(n-8)/16 for n in range(1,17)],[-.75,-.25,.25,.75]*4],
        [[(9-n)/16 for n in range(1,17)],[.625,-.625,.375,-.375]*4],
    ]
    for index,row in enumerate(rows):
        assert row.get('stage')==['initial','updated'][index] and row.get('values_checked')==32 and row.get('mismatches')==[]
        for field in ('expected','accepted','actual'):
            matrix=row.get(field,[]);assert matrix==patterns[index] and len(matrix)==2
            assert all(len(values)==16 and all(finite(value) and -1<=value<=1 for value in values) for values in matrix)

def validate_sequencer_dependency_audibility(proof):
    """Recompute each native attribute expectation, including bypass negatives."""
    assert isinstance(proof,dict) and proof.get('stages')==24 and proof.get('fields_checked')==162
    assert proof.get('mismatches')==proof.get('restore_mismatches')==[]
    assert proof.get('all432_restored') is True and proof.get('view_restored') is True
    targets={t['key']:t['id'] for t in json.loads((ROOT/'source/global_motion_spec.json').read_text())['targets']}
    families=[('chord-aux',6,1,'a_aux',-.5),('speech-harmonics',7,2,'a_harmonics',.5),('warps-algorithm',0,1,'algorithm',.5),('warps-wet',0,2,'wet',-.5)]
    stages=['baseline','armed','target-off','zero','disabled','rearmed']
    rows=proof.get('evidence',[]);assert len(rows)==24
    count=0
    for family_index,(family,model,lane,key,amount) in enumerate(families):
        for stage_index,stage in enumerate(stages):
            row=rows[family_index*6+stage_index];active=stage_index in (1,5)
            assert row.get('family')==family and row.get('stage')==stage and row.get('lane')==lane and row.get('target_key')==key
            assert row.get('expected_active') is active and row.get('engine')==1 and row.get('a_model')==model
            assert row.get('a_aux')==1 and row.get('a_harmonics')==row.get('a_depth')==row.get('algorithm')==0 and row.get('wet')==1
            assert row.get('gm_bypass')==1 and row.get('running') is False and row.get('play')==0 and row.get('lane_values_zero') is True
            assert row.get('panel_visible') is True and row.get('perform_visible') is True and row.get('mismatches')==[]
            context={'seq_enabled':0 if stage_index==4 else 1,'seq_lane1_target':0,'seq_lane1_amount':0,'seq_lane2_target':0,'seq_lane2_amount':0}
            context['seq_lane'+str(lane)+'_target']=0 if stage_index in (0,2) else targets[key]
            context['seq_lane'+str(lane)+'_amount']=0 if stage_index in (0,3) else amount
            assert row.get('context')==row.get('perform_context')==context
            expected=[]
            def add(surface,widget,attribute,value):expected.append((surface,widget,attribute,value))
            if family=='chord-aux':add('Panel','a_harmonics','active',int(active))
            elif family=='speech-harmonics':
                for name in ('a_timbre','a_morph'):add('Panel',name,'active',int(active))
            elif family=='warps-algorithm':
                for name in ('warps_freeze','warps_pre_gain'):add('Panel',name,'ignoreclick',int(not active))
            else:
                add('Panel','balance','hint','Balances A/B in the dry mix only.' if active else 'Dry balance is inaudible at Processed=1; retained for the dry mix.')
                add('Panel','width','hint','Stereo width of the dry mix only; Warps processing is mono.' if active else 'Dry width is inaudible at Processed=1; retained for the dry mix.')
            indices=[0] if family=='chord-aux' else [1,2] if family=='speech-harmonics' else [0] if family=='warps-algorithm' else [3]
            for index in indices:
                is_active=active if family in ('chord-aux','speech-harmonics') else True
                widget='perform_'+('a' if family in ('chord-aux','speech-harmonics') else 'mix')+'_'+str(index)
                add('Perform',widget,'active',int(is_active));add('Perform',widget,'ignoreclick',int(not is_active))
                add('Perform',widget+'_value','cantchange',int(not is_active));add('Perform',widget+'_value','ignoreclick',int(not is_active))
            observed=row.get('readouts',[]);assert len(observed)==len(expected)
            for actual,(surface,widget,attribute,value) in zip(observed,expected):
                assert actual.get('surface')==surface and actual.get('widget')==widget and actual.get('attribute')==attribute
                assert actual.get('expected')==actual.get('actual')==value and actual.get('matched') is True and actual.get('hidden')==0
                if attribute!='hint':assert type(actual.get('actual')) is int and actual['actual'] in (0,1)
                count+=1
    assert count==162

def native_signal_feature_measurements(report,by_id,grouped,captures):
    targets={t['key']:t['id'] for t in json.loads((ROOT/'source/global_motion_spec.json').read_text())['targets']}
    def one(name):
        detail=by_id[name].get('details');assert isinstance(detail,dict)
        assert all(c.get('details')==detail for c in grouped[name]),name
        return detail
    def index(detail,expected):assert type(detail.get('capture_index')) is int and detail['capture_index']==expected
    def stopped(owner):
        assert owner.get('running') is False and owner.get('gate')==0 and owner.get('lanes')==[0,0] and owner.get('play')==0
    def audio_stopped(detail,capture_index):
        proof=detail.get('audio_stop',{});capture=captures[capture_index]
        assert proof.get('passed') is True and proof.get('active_was_seen') is True
        assert proof.get('source')=='actual active, Step and TickCount DSP signals'
        frame=proof.get('active_off_frame');assert type(frame) is int and 0<frame<capture['frames']
        assert proof.get('frames_checked_after_off')==capture['frames']-frame>512
        assert proof.get('nonzero_sequencer_samples_after_off')==0 and detail.get('audio_event_errors')==[]
        assert type(detail.get('epoch')) is int and detail['epoch']>0
        for event in detail.get('events',[]):
            assert event.get('event')=='tick' and event.get('source')=='recorded Gen DSP signals'
            assert event.get('epoch')==detail['epoch']
            assert type(event.get('at_sample')) is int and 0<=event['at_sample']<frame
    for engine in range(3):
        d=one('engine/'+str(engine));assert d.get('engine')==engine
        running,quiet=d.get('running',{}),d.get('stopped',{});index(running,16+engine*2);index(quiet,17+engine*2)
        assert running.get('accepted') is True and running.get('base_unchanged') is True and running.get('finite') is True
        audio=measured_stats(running.get('audio'));raw=measured_stats(running.get('engine_audio'))
        assert audio['peak']>1e-5 and audio['rms']>1e-7 and raw['peak']>1e-5 and raw['peak']<10
        assert quiet.get('finite') is True and measured_stats(quiet.get('audio'))['peak']<1e-6 and quiet.get('play')==0
        state=quiet.get('state',{});assert state.get('running') is False and state.get('gate')==0 and state.get('lanes')==[0,0]
        assert measured_stats(quiet.get('gate'),0,1.00001)['peak']<1e-6
        assert len(quiet.get('lanes',[]))==2 and all(measured_stats(x,-1.00001,1.00001)['peak']<1e-6 for x in quiet['lanes'])
    def lane(detail,capture_index,targets_expected,amounts,values,bypass=0,global_octaves=0):
        index(detail,capture_index)
        assert detail.get('accepted') is True and detail.get('base_unchanged') is True and detail.get('passed') is True
        assert type(detail.get('frames_checked')) is int and detail['frames_checked']>100
        assert detail.get('analysis_guard_ms')==120 and finite(detail.get('max_pitch_relative_error')) and 0<=detail['max_pitch_relative_error']<.006
        assert detail.get('targets')==targets_expected and detail.get('amounts')==amounts and detail.get('values')==values
        assert detail.get('gm_bypass')==bypass and detail.get('global_octaves')==global_octaves
        stats=detail.get('lane_stats',[]);assert len(stats)==2
        for s in stats:measured_stats(s,-1.00001,1.00001)
        error=detail.get('source_max_error',[]);assert len(error)==2 and all(finite(x) and 0<=x<.0001 for x in error)
        measured_stats(detail.get('audio'))
    pitch=targets['pitch']
    d=one('lanes/1');lane(d,22,[pitch,0],[.2,0],[.6,0]);assert d['lane_stats'][0]['peak']>.3 and d['lane_stats'][1]['peak']<.0001
    d=one('lanes/2');lane(d,23,[0,pitch],[0,.3],[0,-.4]);assert d['lane_stats'][1]['peak']>.3 and d['lane_stats'][0]['peak']<.0001
    lane(one('lanes/add'),24,[pitch,pitch],[.2,.3],[.6,-.4])
    proofs=one('lanes/zero-off').get('captures',[]);assert len(proofs)==3
    lane(proofs[0],25,[pitch,pitch],[0,0],[.6,-.4]);lane(proofs[1],26,[0,0],[.2,.3],[.6,-.4])
    lane(proofs[2],27,[pitch,pitch],[.2,0],[.6,-.4],1)
    lane(one('lanes/bounds'),28,[pitch,pitch],[1,1],[1,1],0,4)
    context=one('lanes/context').get('captures',[]);assert len(context)==3
    for n,(engine,model,inactive) in enumerate([(0,0,True),(2,0,True),(2,1,False)]):
        d=context[n];lane(d,29+n,[targets['x_a_position'],0],[.2,0],[.5,0])
        context_state=d.get('context',{}).get('inactive')
        assert isinstance(context_state,str)
        assert d.get('engine')==engine and d.get('model')==model and bool(context_state) is inactive
        assert d['lane_stats'][0]['peak']>.49
    for n,kind in enumerate(('midi','hold','hit')):
        d=one('takeover/'+kind);index(d,32+n)
        assert d.get('kind')==kind and d.get('accepted') is True and d.get('finite') is True
        at,after=d.get('at_takeover',{}),d.get('after',{})
        assert at.get('running') is False and at.get('play')==1 and at.get('gate')==1
        assert after.get('running') is False and after.get('play')==1 and after.get('lanes')==[0,0]
        assert d.get('ticks_after_takeover')==[] and finite(d.get('takeover_at_ms')) and d.get('events')
        audio_stopped(d,32+n)
        if kind=='midi':assert after.get('held_notes')==1 and after.get('note')==64 and after.get('gate')==1
        elif kind=='hold':assert after.get('manual_held') is True and after.get('gate')==1
        else:assert after.get('hit_held') is False and after.get('gate')==0
        measured_stats(d.get('audio'));measured_stats(d.get('gate'),0,1.00001)
    d=one('takeover/stop');a,b=d.get('first',{}),d.get('restarted',{});index(a,35);index(b,36);stopped(d.get('stopped',{}))
    assert d.get('same_base') is True and b.get('accepted') is True and type(a.get('epoch')) is int and b.get('epoch')>a['epoch']
    assert len(a.get('ticks',[]))>=5 and len(b.get('ticks',[]))>=5
    for n,event in enumerate(b['ticks']):assert event.get('epoch')==b['epoch'] and event.get('tick')==n and event.get('step')==1+n%4
    d=one('takeover/panic');index(d,37);assert d.get('accepted') is True and d.get('finite') is True and finite(d.get('panic_at_ms'))
    stopped(d.get('after',{}));owner=d['after']
    assert owner.get('manual_held') is False and owner.get('hit_held') is False and owner.get('held_notes')==0
    assert measured_stats(d.get('audio_tail'))['peak']<1e-6 and d.get('events')
    audio_stopped(d,37)
    owners=one('interlock/held').get('owners',[]);assert [o.get('kind') for o in owners]==['midi','hold','hit']
    for row in owners:assert row.get('accepted') is False and row.get('owner',{}).get('running') is False and row['owner'].get('gate')==1
    assert one('interlock/flux')=={'accepted':False,'external_input':True,'running':False}
    assert one('interlock/materials')=={'busy':True,'accepted':False,'running':False}

def native_cases(report):
    plan=native_plan();assert report.get('mode')=='full' and report.get('acceptance_complete_plan') is True
    assert report.get('planned_cases')==plan and report.get('planned_case_count')==NATIVE_CASE_COUNT and report.get('planned_check_count')==NATIVE_CHECK_COUNT
    cases,checks=report.get('cases',[]),report.get('checks',[])
    assert len(cases)==NATIVE_CASE_COUNT and len(checks)==NATIVE_CHECK_COUNT
    assert [c.get('id') for c in cases]==[c['id'] for c in plan]
    assert all(c.get('passed') is True and isinstance(c.get('name'),str) and c['name'] and isinstance(c.get('details'),dict) and c['details'] for c in checks)
    assert set(c.get('case_id') for c in checks)=={c['id'] for c in plan}
    for case,expected in zip(cases,plan):
        actual=[c for c in checks if c['case_id']==case['id']]
        assert case.get('passed') is True and case.get('checks')==len(actual)==expected['expected_checks']
    validate_dsp_enable(report.get('dsp_enable'))
    assert report.get('cleanup_pending') is False
    restored=report.get('dsp_restore',{});initial=report.get('initial_dsp')
    assert type(initial) is int and initial in (0,1)
    assert restored.get('requested')==restored.get('observed')==initial and restored.get('fresh_reply') is True
    assert type(restored.get('reply_count')) is int and restored['reply_count']>0
    assert finite(restored.get('elapsed_ms')) and 0<=restored['elapsed_ms']<=3000
    closed=report.get('sequence_window_cleanup',{})
    assert closed.get('before_visible') is True and closed.get('after_visible') is False and closed.get('closed') is True and closed.get('error') is None
    assert finite(closed.get('elapsed_ms')) and 0<=closed['elapsed_ms']<=30000
    assert closed.get('requested_via')=='connected production sequencer_pcontrol.close'
    native_measurements(report,cases,checks);return len(cases)

def native_evidence():
    name='verification_native_sequencer.json';path=ROOT/name
    assert path.is_file(),'Current complete sequencer native evidence is required'
    report=json.loads(path.read_text());alias=ROOT/'verification_native_ux.json'
    assert alias.is_file() and alias.read_bytes()==path.read_bytes()
    assert report.get('version')==VERSION and report.get('native') is True and report.get('status')=='passed'
    assert report.get('synthetic_fixture',False) is False and not report.get('error')
    assert report.get('started_at') and report.get('finished_at')
    native_cases(report)
    assert report.get('checks_passed')==report.get('automated_checks_passed')==report.get('native_checks_total')==NATIVE_CHECK_COUNT
    assert report.get('mouse_click_checks')==[] and report.get('mouse_checks_passed')==0
    assert report.get('speaker_routes_muted')==2 and report.get('native_output_audio_captured') is True
    hashes=native_runtime_binding(report)
    provenance=report.get('provenance',{})
    bindings={'suite_source_sha256':'source/native_sequencer_suite.js','suite_helper_sha256':'source/native_sequencer_ui_cases.js','fixture_generator_sha256':'source/native_sequencer_fixture.py','base_fixture_generator_sha256':'source/native_voice_fixture.py','sequencer_spec_sha256':'source/sequencer_spec.json','sequencer_body_sha256':'source/sequencer_body.js','sequencer_host_sha256':'source/sequencer_host.py','sequencer_core_generator_sha256':'source/build_sequencer_core.py','sequencer_core_genexpr_sha256':'sequencer_core.genexpr','sequencer_core_gendsp_sha256':'sequencer_core.gendsp'}
    for key,relative in bindings.items():assert provenance.get(key)==digest((ROOT/relative).read_bytes()),'Stale native source: '+relative
    fixture=report.get('fixture',{})
    assert fixture.get('generator')=='source/native_sequencer_fixture.py' and fixture.get('suite')=='source/native_sequencer_suite.js'
    assert sha(provenance.get('fixture_sha256')) and fixture.get('fixture_sha256')==provenance['fixture_sha256']
    suite_bytes=(ROOT/'source/native_sequencer_suite.js').read_bytes()+b'\n'+(ROOT/'source/native_sequencer_ui_cases.js').read_bytes()
    assert provenance.get('suite_sha256')==fixture.get('suite_sha256')==digest(suite_bytes),'Full native must execute the exact current main+UI acceptance bundle'
    native_offline_binding(report)
    return {'report':name,'sha256':digest(path.read_bytes()),'checks_passed':NATIVE_CHECK_COUNT,'native_checks_total':NATIVE_CHECK_COUNT,'cases_passed':NATIVE_CASE_COUNT,'mouse_checks_passed':0,'scope':report.get('scope',''),'native_ui_rendered':report.get('native_ui_rendered') is True,'native_output_audio_captured':True,'speakers_muted':True,'max_version':report.get('max_version')}

def normal_entrypoint_evidence():
    path=ROOT/NORMAL_ENTRYPOINT_REPORT;assert path.is_file(),'Separate unmodified canonical startup/UI proof is required'
    report=json.loads(path.read_text());validate_normal_entrypoint(report)
    return {'report':NORMAL_ENTRYPOINT_REPORT,'sha256':digest(path.read_bytes()),'scope':report.get('scope',''),'runtime_files_verified':len(report['runtime_sha256'])}

def validate_normal_entrypoint(report):
    assert report.get('version')==VERSION and report.get('status')=='passed' and report.get('native') is True
    assert report.get('synthetic_fixture',False) is False
    assert isinstance(report.get('scope'),str) and 'CUA' in report['scope']
    assert report.get('observed_at') and report.get('runtime_sha256')==runtime_hashes() and len(report['runtime_sha256'])==RUNTIME_FILE_COUNT
    entry=report.get('entrypoint',{})
    assert entry.get('filename')=='Complex_Dual_Oscillator.maxpat' and entry.get('sha256')==digest((ROOT/entry['filename']).read_bytes())
    assert entry.get('unmodified') is True and entry.get('alias') is False and entry.get('opened_via')=='Finder Open Finder item'
    assert entry.get('window_title')=='Complex_Dual_Oscillator'
    observations=report.get('observations',{})
    # The normal unmodified launcher has its own startup observation. Actual
    # native widget/pcontrol callbacks and additional rendered views are proved
    # by the separate full acceptance run and screenshot observations.
    for field in ('startup_play_stopped','startup_sequencer_stopped','normal_window_observed'):assert observations.get(field) is True,field

def validate_screenshot_state(name,capture):
    state=capture.get('state',{})
    assert state.get('playing') is False and state.get('dsp_on') is False and state.get('sequencer_running') is False, f'Stopped, DSP-off native screenshot context required: {name}'
    assert state.get('view')=={'22-tactile-panel.jpg':'panel','23-tactile-perform.jpg':'perform','24-step-sequencer.jpg':'sequence'}[name]

def jpeg_dimensions(data):
    """Read native JPEG frame dimensions without requiring an image library."""
    assert data.startswith(b'\xff\xd8') and data.endswith(b'\xff\xd9'), 'Truncated or non-JPEG screenshot'
    at = 2
    start_of_frame = {0xc0, 0xc1, 0xc2, 0xc3, 0xc5, 0xc6, 0xc7,
                      0xc9, 0xca, 0xcb, 0xcd, 0xce, 0xcf}
    while at < len(data) - 2:
        assert data[at] == 0xff, 'Invalid JPEG marker before frame header'
        while at < len(data) and data[at] == 0xff:
            at += 1
        assert at < len(data), 'Truncated JPEG marker'
        marker = data[at]
        at += 1
        assert marker not in {0x00, 0xd8, 0xd9, 0xda}, 'JPEG has no valid frame header'
        if marker == 0x01 or 0xd0 <= marker <= 0xd7:
            continue
        assert at + 2 <= len(data), 'Truncated JPEG segment'
        length = int.from_bytes(data[at:at + 2], 'big')
        assert length >= 2 and at + length <= len(data) - 2, 'Invalid JPEG segment length'
        if marker in start_of_frame:
            assert length >= 8, 'Truncated JPEG frame header'
            height = int.from_bytes(data[at + 3:at + 5], 'big')
            width = int.from_bytes(data[at + 5:at + 7], 'big')
            components = data[at + 7]
            assert width > 0 and height > 0 and components > 0 and length == 8 + 3 * components, 'Invalid JPEG dimensions/components'
            return width, height
        at += length
    raise AssertionError('JPEG frame header is missing')


def native_screenshot_evidence(native):
    """Bind every current capture to its bytes and the current native report."""
    assert native, 'Current screenshot evidence requires the native UX report'
    path = ROOT / NATIVE_SCREENSHOT_MANIFEST
    assert path.is_file(), 'Missing current native screenshot manifest'
    manifest = json.loads(path.read_text())
    assert manifest.get('version') == VERSION, 'Screenshot manifest belongs to an earlier release'
    evidence = manifest.get('native_evidence', {})
    assert evidence.get('report') == '../../../' + native['report'], 'Screenshot manifest must bind the current focused native report'
    report_path = ROOT / native['report']
    report = json.loads(report_path.read_text())
    assert evidence.get('sha256') == native['sha256'] == digest(report_path.read_bytes()), 'Screenshot/native report binding is stale'
    assert evidence.get('automated_checks_passed') == native['checks_passed'], 'Screenshot/native automated-check count differs'
    assert evidence.get('mouse_checks_passed') == native['mouse_checks_passed'], 'Screenshot/native mouse-check count differs'
    assert evidence.get('native_checks_total') == native['native_checks_total'], 'Screenshot/native combined count differs'
    assert evidence.get('visual_checks_are_separate_from_automated_count') is True, 'Visual and automated checks must remain separate'
    visual = report.get('visual_checks', [])
    assert len(visual)==3 and all(check.get('passed') is True for check in visual), 'Observed native visual checks are incomplete'
    assert set(NATIVE_SCREENSHOTS)=={check.get('evidence') for check in visual}, 'Each current screenshot needs a separately recorded native observation'
    assert evidence.get('observed_visual_checks_passed') == report.get('visual_checks_passed') == len(visual), 'Screenshot/native visual-check count differs'
    assert report.get('native_ui_rendered') is True, 'Native UI observations are required for current screenshots'
    hashes = manifest.get('runtime_sha256', {})
    assert hashes and hashes == report.get('source_sha256'), 'Screenshot runtime map differs from native verification'
    for relative, expected in hashes.items():
        source = ROOT / relative
        assert source.is_file() and digest(source.read_bytes()) == expected, f'Screenshot runtime evidence is stale: {relative}'
    captures = manifest.get('screenshots', [])
    required = {Path(relative).name: relative for relative in NATIVE_SCREENSHOTS}
    assert len(captures) == len(required), 'Expected all three current native interface screenshots'
    seen = set()
    for capture in captures:
        name = capture.get('path')
        assert isinstance(name, str) and name in required and name not in seen, 'Unexpected or duplicate screenshot path'
        seen.add(name)
        data = (ROOT / required[name]).read_bytes()
        assert capture.get('format') == 'JPEG' and capture.get('image_modified') is False, f'Screenshot must retain original JPEG bytes: {name}'
        assert capture.get('bytes') == len(data) and capture.get('sha256') == digest(data), f'Screenshot bytes/hash differ: {name}'
        dimensions = jpeg_dimensions(data)
        assert (capture.get('width'), capture.get('height')) == dimensions, f'Screenshot dimensions differ: {name}'
        validate_screenshot_state(name,capture)
    assert seen == set(required), 'A required native screenshot is missing'
    return {'manifest': NATIVE_SCREENSHOT_MANIFEST, 'sha256': digest(path.read_bytes()),
            'images_verified': len(seen), 'native_report_sha256': native['sha256'],
            'runtime_files_verified': len(hashes), 'observed_visual_checks_passed': len(visual)}


def offline_evidence(report,allow_environment_blocked,native):
    current,_=complete_offline_report(ROOT/'verification_release.json')
    assert report==current
    assert not allow_environment_blocked,'0.12.0 requires all47 offline suites genuinely passed'
    return {'status':'passed','passed':OFFLINE_SUITE_COUNT,'total':OFFLINE_SUITE_COUNT,'environment_blocked':[]}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--output', type=Path, default=ROOT / 'dist' / (STEM + '.zip'))
    parser.add_argument('--allow-environment-blocked', action='store_true',
                        help='Retained CLI option; 0.12.0 does not permit an incomplete offline gate.')
    args = parser.parse_args()
    output = args.output.resolve()
    for relative in NATIVE_SCREENSHOTS:
        screenshot = ROOT / relative
        assert screenshot.is_file() and screenshot.read_bytes().startswith(b'\xff\xd8'), f'Missing native JPEG screenshot: {relative}'
    report = json.loads((ROOT / 'verification_release.json').read_text())
    assert source_hashes() == report['source_sha256'], 'Source inputs changed or were added/removed since verification.'
    bundle_check()
    native = native_evidence()
    screenshots = native_screenshot_evidence(native)
    normal_entrypoint = normal_entrypoint_evidence()
    offline = offline_evidence(report, args.allow_environment_blocked, native)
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
                'status': '47 offline suites and 67 current native sequencer checks passed; normal canonical startup/UI and three native screenshots verified within their recorded scopes.',
                'native_max_executed': native is not None,
                'native_ui_rendered': native['native_ui_rendered'] if native else False,
                'native_evidence': native, 'normal_entrypoint_evidence': normal_entrypoint, 'hardware_connected': False,
                'offline_verification_report': 'verification_release.json',
                'offline_verification_sha256': digest((ROOT / 'verification_release.json').read_bytes()),
                'offline_evidence': offline,
                'historical_evidence': [name for name in ['verification_native_lfo_expansion.json', 'verification_native_lfo_expansion_v011.json', 'verification_native_ux_v011.json', 'verification_native_fix4.json', 'verification_drone_defaults.json',
                                        'verification_native_voices_v090.json', 'verification_native_speech_browser_v010.json', 'verification_native_autoplay.json',
                                        'verification_native_autoplay_v091.json', 'verification_native_ux_v091.json',
                                        'verification_native_mouse_capture_v091.json',
                                        'verification_native_mouse_capture_provenance_v091.json',
                                        'verification_native_mouse_state_checks_v091.json'] if (ROOT / name).is_file()],
                'historical_screenshot_manifests': ['media/images/screenshots/manifest_v011.json', 'media/images/screenshots/manifest_v090.json',
                                                  'media/images/screenshots/manifest_v091.json', 'media/images/screenshots/manifest_v010.json'],
                'layout_preview': 'UX_Overview.png', 'layout_preview_version': '0.6.2',
                'native_interface_screenshots': NATIVE_SCREENSHOTS,
                'native_screenshot_evidence': screenshots,
                'sound_format': 'dual-oscillator/9',
                'sound_parameters': 432, 'sequencer_parameters':106, 'sequencer_steps':16, 'sequencer_modulation_lanes':2, 'phrase_parameters': 20, 'speech_words': 92, 'speech_word_banks': 5, 'expanded_sound_parameters': 125, 'global_motion_parameters': 98,
                'global_lfos': 4, 'global_envelopes': 2, 'global_motion_routes': 16, 'global_motion_destinations': 138, 'factory_sounds': 30,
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
            info = zipfile.ZipInfo(STEM + '/' + rel.as_posix(), date_time=(2026, 11, 29, 0, 0, 0))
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
                      'sha256': checksum, 'archive_integrity_verified': True,
                      'offline_gate_status': offline['status'], 'offline_suites_passed': offline['passed'],
                      'native_ux_checks_passed': native['checks_passed'] if native else 0,
                      'native_mouse_checks_passed': native['mouse_checks_passed'] if native else 0,
                      'native_checks_total': native['native_checks_total'] if native else 0}))


if __name__ == '__main__':
    main()
