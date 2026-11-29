/* Analysis contracts and negative controls. This is not native Max evidence. */
const fs=require('fs'),vm=require('vm'),assert=require('assert');
const text=fs.readFileSync('source/native_sequencer_suite.js','utf8');
const c={patcher:{getnamed(){return {message(){}};}},jsarguments:['suite','test','/tmp','pilot'],arrayfromargs:a=>Array.from(a)};
vm.createContext(c);vm.runInContext(text,c);c.write=()=>{};
const plain=x=>JSON.parse(JSON.stringify(x));
const pilot=plain(c.acceptancePlan('pilot')),full=plain(c.acceptancePlan('full'));
assert.equal(pilot.length,5);assert.equal(pilot.reduce((n,v)=>n+v.expected_checks,0),10);
assert.equal(full.length,39);assert.equal(full.reduce((n,v)=>n+v.expected_checks,0),67);
assert.equal(new Set(full.map(v=>v.id)).size,39);
assert.deepEqual(pilot.map(v=>v.id),['startup','order/forward','pilot/audio','ui/window','cleanup']);
const events=Array.from({length:9},(_,i)=>({event:'tick',epoch:2,tick:i,step:1+i%3,note:[48,55,60][i%3],native_phase:i%2,interval_ms:62.5,at_ms:i*62.5}));
assert(c.orderEvidence(events,3,0,6).passed);
assert(!c.orderEvidence(events.slice(0,2),3,0,6).passed,'A partial clock run cannot qualify');
let wrong=plain(events);wrong[4].step=3;assert(!c.orderEvidence(wrong,3,0,6).passed,'Wrong native sequence order is rejected');
wrong=plain(events);delete wrong[1].native_phase;assert(!c.orderEvidence(wrong,3,0,6).passed,'Unstamped JS-manufactured clock events are rejected');
const reverse=events.map((e,i)=>({...e,step:3-i%3}));assert(c.orderEvidence(reverse,3,1,6).passed);
assert(!c.orderEvidence(events.map(e=>({...e,step:7})),3,2,6).passed,'Random traversal must remain inside sequence length');
c.provenance={capture_channels:21,lanes:{seq_note:1,seq_active:2,pitch_hz:3,gate:4,trigger:5,velocity:6,lane1:7,lane2:8,coupled_l:9,coupled_r:10,expanded_l:11,expanded_r:12,plaits_a:13,plaits_b:14,output_l:15,output_r:16,step:17,tick_count:18,phase:19,interval_samples:20,epoch:21}};
const lanes=Array.from({length:21},()=>Array(4800).fill(0));lanes[0].fill(57);lanes[1].fill(1);lanes[2].fill(220);lanes[3].fill(1);lanes[5].fill(100/127);lanes[4][100]=1;
const capture={capture_index:0,finite:true,lanes};assert(c.performanceEvidence(capture).passed);
lanes[2].fill(330);assert(!c.performanceEvidence(capture).passed,'A disconnected/wrong sequencer pitch path cannot pass');lanes[2].fill(220);
lanes[5].fill(1.2);assert(!c.performanceEvidence(capture).passed,'Velocity output must be bounded');lanes[5].fill(100/127);
assert(!c.performanceEvidence({...capture,finite:false}).passed,'Missing/nonfinite acquisition cannot pass');
assert(!/controller\.sequencer_tick\s*\(/.test(text),'Native suite must never advance steps with a direct JS call');
assert(!/controller\.sequencer_gate_off\s*\(/.test(text),'Native gate deadlines must come from delay');
assert(text.includes('child.wind')&&!/\.visible\s*=(?!=)/.test(text),'Window visibility is observed, never assigned');
assert(text.includes("+'-sequencer-open','bang'"),'Sequence window uses its production entry point');
let clock=0,scheduled=[],result,peeks=0;c.sampleRate=48000;c.now=()=>clock;c.later=(fn,ms)=>scheduled.push({fn,ms});
c.raw={send(){},framecount:()=>192000,peek:(ch,at,n)=>{peeks++;return Array(n).fill(0);}};
c.capture(200,r=>result=r);clock=250;scheduled.shift().fn();assert(result.finite);assert.equal(result.frames,9600);assert.equal(c.report.captures[0].capture_guard_ms,50);
c.capture(200,()=>{throw Error('Over-budget callback must not run');});clock=5250;const before=peeks;assert.throws(()=>scheduled.shift().fn(),/four-second/);assert.equal(peeks,before,'Reject late captures before allocation/Buffer.peek');
const pilotOnly=process.argv.includes('--pilot');
if(!pilotOnly)assert(!text.includes('Full sequencer acceptance is still being implemented'),'Full acceptance implementation is incomplete');
console.log(JSON.stringify({passed:true,scope:'Deterministic native-analysis contracts, not Max execution',pilot_contract_ready:true,pilot_cases:5,pilot_checks:10,full_cases:39,full_checks:67,full_implementation_required:!pilotOnly,wrong_order_pitch_velocity_and_partial_capture_rejected:true,native_clock_only:true,window_visibility_read_only:true,capture_guard_ms:50}));
// These deterministic probes validate the analysis, not native execution.
let rng=1;const random=events.map((e,i)=>{rng=(rng*1664525+1013904223)%4294967296;return {...e,step:1+Math.floor(rng/4294967296*3)};});
assert(c.orderEvidence(random,3,2,6).passed);wrong=plain(random);wrong[2].step=wrong[2].step%3+1;assert(!c.orderEvidence(wrong,3,2,6).passed,'Random traversal is bound to the independently computed seeded LCG');
c.sampleRate=48000;
const swingTicks=Array.from({length:12},(_,i)=>({tick:i,native_phase:i%2,interval_samples:i%2?3000:9000,at_sample:100+Math.floor(i/2)*12000+(i%2?9000:0),left_censored:false}));
assert(c.timingEvidence(swingTicks,{seq_tempo:120,seq_swing:.5}).passed);
wrong=plain(swingTicks);wrong[5].at_sample+=2;assert(!c.timingEvidence(wrong,{seq_tempo:120,seq_swing:.5}).passed,'A two-sample actual boundary error fails');
wrong=plain(swingTicks);wrong[5].interval_samples+=2;assert(!c.timingEvidence(wrong,{seq_tempo:120,seq_swing:.5}).passed,'Wrong latched DSP duration fails');
wrong=plain(swingTicks);wrong[5].native_phase=0;assert(!c.timingEvidence(wrong,{seq_tempo:120,seq_swing:.5}).passed,'Incorrect actual swing parity fails');
wrong=plain(swingTicks);wrong.forEach(e=>e.at_ms=Math.random()*1e12);assert(c.timingEvidence(wrong,{seq_tempo:120,seq_swing:.5}).passed,'Deferred JavaScript timestamps cannot influence DSP timing proof');
c.sampleRate=48000;c.controller={globalTargets:[{key:'pitch',id:1}]};
const lv={seq_lane1_target:1,seq_lane2_target:1,seq_lane1_amount:.2,seq_lane2_amount:.3,seq_lane1_step1:.6,seq_lane2_step1:-.4,gm_bypass:0};
const ll=Array.from({length:21},()=>Array(19200).fill(0));ll[0].fill(57);ll[1].fill(1);ll[2].fill(220);ll[6].fill(.6);ll[7].fill(-.4);
const lc={capture_index:1,finite:true,accepted:true,lanes:ll,extra:{base_unchanged:true}};
assert(c.laneEvidence(lc,lv).passed,'Independent signed amounts correctly cancel');
ll[7].fill(.4);assert(!c.laneEvidence(lc,lv).passed,'Wrong lane polarity or routing fails');ll[7].fill(-.4);
ll[2].fill(330);assert(!c.laneEvidence(lc,lv).passed,'Wrong destination result fails');ll[2].fill(220);
assert(!c.laneEvidence({...lc,extra:{base_unchanged:false}},lv).passed,'Mutated canonical bases cannot qualify');
ll[6].fill(1.1);assert(!c.laneEvidence(lc,lv).passed,'Out-of-bound lane output fails');ll[6].fill(.6);
const tie={config:{mode:1,transpose:0,states:[1,2,1,0],pitches:[57,84,64,57],velocities:[100,5,50,100]},ticks:[{step:1,state:1,note:57,velocity:100/127,gate:1,next_step:2},{step:2,state:2,note:57,velocity:100/127,gate:1,next_step:3},{step:3,state:1,note:64,velocity:50/127,gate:1,next_step:4},{step:4,state:0,note:64,velocity:50/127,gate:0,next_step:1}]};
assert(c.tickSemantics(tie).passed);wrong=plain(tie);wrong.ticks[1].note=84;assert(!c.tickSemantics(wrong).passed,'Tie cannot invent its stored pitch');wrong=plain(tie);wrong.ticks[3].gate=1;assert(!c.tickSemantics(wrong).passed,'Rest must release the sequenced gate');
const fixture=fs.readFileSync('source/native_sequencer_fixture.py','utf8'),helper=fs.readFileSync('source/native_sequencer_ui_cases.js','utf8');
assert(fixture.includes("suite_source.read_text() + '\\n' + suite_helper.read_text()"));assert(fixture.includes("'suite_helper_sha256': digest(suite_helper)"));
assert(helper.includes('oldKeys.length*3')&&helper.includes('newKeys.length*3')&&helper.includes('parameterRestored'));
assert(helper.includes("send(p.getnamed('sequence_button'),'bang')")&&helper.includes("send(p.getnamed('perform_view_button'),'bang')"));
assert(!/\.visible\s*=(?!=)/.test(helper),'UI cases cannot synthesize native window visibility');
console.log(JSON.stringify({analysis_negative_groups:7,seeded_random:true,native_clock_deadlines:true,two_independent_lane_polarities:true,tie_rest_semantics:true,full_suite_and_ui_helper_bound:true}));
// Traverse the real registration/control flow with stub acquisitions. This only
// checks scheduling/count contracts; no stub result is written as native proof.
const f={patcher:{getnamed(){return {message(){}};}},jsarguments:['suite','dry','/tmp','full'],arrayfromargs:a=>Array.from(a)};
vm.createContext(f);vm.runInContext(text+'\n'+helper,f);f.write=()=>{};f.later=fn=>fn();f.sampleRate=48000;
f.provenance=c.provenance;f.report.checks=[];f.report.cases=[];f.report.captures=[];f.target=key=>({pitch:1,c_level_a:10,x_a_position:61}[key]||1);
f.baseline=engine=>{let v={engine,mode:1,seq_length:4,seq_tempo:240,seq_swing:0,seq_transpose:0,seq_direction:0,gm_bypass:0};for(let i=1;i<=16;i++)Object.assign(v,{['seq_step'+i+'_pitch']:57,['seq_step'+i+'_velocity']:100,['seq_step'+i+'_gate']:.7,['seq_step'+i+'_state']:1});for(let n=1;n<=2;n++){v['seq_lane'+n+'_target']=0;v['seq_lane'+n+'_amount']=0;for(let i=1;i<=16;i++)v['seq_lane'+n+'_step'+i]=0;}return v;};
const dryStats={low:0,high:0,peak:0,rms:0,finite:true};let dryEpoch=0;
function newCapture(){const index=f.report.captures.length;f.report.captures.push({index,frames:19200,finite:true,channels:16});return index;}
f.clockCase=(v,ms,n,done)=>{const capture_index=newCapture();for(let i=0;i<n;i++)f.check('dry scheduling only',true,{capture_index});done({capture_index});};
f.laneRun=(v,done,globalOctaves)=>{const d={capture_index:newCapture(),passed:true,targets:[v.seq_lane1_target,v.seq_lane2_target],amounts:[v.seq_lane1_amount,v.seq_lane2_amount],values:[v.seq_lane1_step1,v.seq_lane2_step1],gm_bypass:v.gm_bypass,global_octaves:globalOctaves||0,lane_stats:[dryStats,dryStats]};done(d);};
f.audioEvents=(capture,config)=>({events:capture.extra&&capture.extra.snapshot?capture.extra.snapshot.events:[],ticks:capture.extra&&capture.extra.snapshot?capture.extra.snapshot.events:[],errors:[]});
f.run=(v,ms,done)=>{const epoch=++dryEpoch;const ticks=Array.from({length:10},(_,i)=>({event:'tick',epoch,tick:i,step:1+i%4,native_phase:i%2,interval_ms:62.5}));done({capture_index:newCapture(),accepted:true,epoch,finite:true,lanes:Array.from({length:21},()=>Array(19200).fill(0)),extra:{base_unchanged:true,snapshot:{events:ticks}}});};
f.quietCapture=done=>done({capture_index:newCapture(),finite:true,audio:dryStats,state:{running:false,gate:0,lanes:[0,0]},play:0});
f.takeoverCase=(kind,done)=>{const capture_index=newCapture();f.check('dry takeover scheduling only',true);f.check('dry takeover scheduling only',true);done({kind,capture_index});};
f.apply=(v,done)=>done();f.idle=done=>done();f.ownership=()=>({running:false,gate:0,lanes:[0,0],play:0,held_notes:0,manual_held:false,hit_held:false});
f.controller={sequencer_start:()=>false,sequencerState:{epoch:0},panic(){},midi(){},manual_gate(){},hit(){},external_input(){this.externalInput=true;},externalInput:false};
f.snapshot=()=>({running:false,events:[]});f.g={busy:true};f.manager={source_file(){}};f.sequenceUI={sequenceSpec:{targets:Array.from({length:139},(_,id)=>({id}))},sequenceTargetState:()=>({inactive:'dry only'})};
f.capture=(ms,done,during,beforeRead)=>{if(during)during();const extra=beforeRead?beforeRead():null;done({capture_index:newCapture(),finite:true,lanes:Array.from({length:21},()=>Array(19200).fill(0)),extra});};
for(const [name,count]of [['nativeSequencePersistence',4],['nativeSequenceWindow',2],['nativeSequenceProxies',2],['nativeSequencePaging',2]])f[name]=done=>{for(let i=0;i<count;i++)f.check('dry helper scheduling only',true);done({});};
let completed=false;f.finish=()=>{completed=true;};f.full();assert(completed,'Full registration flow must terminate');
assert.equal(f.report.captures.length,38,'The exact full flow schedules38 actual acquisition calls');
assert.deepEqual(plain(f.report.cases.map(v=>({id:v.id,expected_checks:v.checks}))),full.filter(v=>!['startup','cleanup'].includes(v.id)));
console.log(JSON.stringify({full_control_flow_traversed:true,registered_body_cases:f.report.cases.length,planned_acquisitions:f.report.captures.length,not_native_evidence:true}));

// A terminal Tie must ignore its Gate value and preserve the actual held gate.
ll[0].fill(57);ll[5].fill(100/127);ll[3].fill(1);assert(c.tieCarryEvidence(lc).passed);
ll[3].fill(0,9000,13000);assert(!c.tieCarryEvidence(lc).passed,'A short terminal-Tie gate creates a detectable held-pitch gate hole');ll[3].fill(1);
assert(text.includes('v.seq_step2_gate=.25;'),'Native Tie probe must retain a short saved Gate to prove it is ignored');
// Run the production refresh body with the documented native set/setlist
// distinction. The native helper must detect the former flat-display bug.
function inboundReadbackProof(brokenSet){
 const spec=JSON.parse(fs.readFileSync('source/sequencer_spec.json','utf8')),targets=JSON.parse(fs.readFileSync('source/global_motion_spec.json','utf8')).targets;
 let helperContext;const widgets={};for(let lane=1;lane<=2;lane++){const name='sequence_lane_values_'+lane;widgets[name]={values:Array(16).fill(0),getvalueof(){return vm.runInContext(JSON.stringify(this.values),helperContext);},message(selector,...args){if(selector==='setlist')this.values=args.slice();else if(selector==='set'&&Number.isInteger(args[0])&&args[0]>=1&&args[0]<=16)this.values[args[0]-1]=args[1];}};}
 const patcher={getnamed(name){return widgets[name]||{message(){}};}},u={patcher,jsarguments:['ui','test'],sequenceSpec:{...spec,targets},sequenceTargetState:()=>({inactive:''}),messnamed(){},arrayfromargs:a=>Array.from(a)};
 vm.createContext(u);let body=fs.readFileSync('source/sequence_ui_body.js','utf8');if(brokenSet)body=body.replace("['setlist'].concat(values)","['set'].concat(values)");vm.runInContext(body,u);
 const h={patcher,jsarguments:['suite','test','/tmp','full'],arrayfromargs:a=>Array.from(a)};vm.createContext(h);helperContext=h;vm.runInContext(text+'\n'+helper,h);h.sequencePatch=patcher;h.later=fn=>fn();h.baseline=()=>plain(spec.defaults);
 let accepted={};function reflect(){u.state(JSON.stringify({parameters:accepted,step:0,running:false,status:'test'}));}
 h.controller={capture:()=>plain(accepted),sequencer_edit(k,v){accepted[k]=v;reflect();}};h.apply=(v,done)=>{accepted=plain(v);reflect();done();};let proof;h.nativeSequenceInboundLanes(v=>proof=plain(v));return proof;
}
const inboundCorrect=inboundReadbackProof(false);assert.equal(inboundCorrect.values_checked,64);assert.equal(inboundCorrect.evidence.length,2);assert.deepEqual(inboundCorrect.mismatches,[]);
for(const stage of inboundCorrect.evidence){assert.deepEqual(stage.expected,stage.accepted);assert.deepEqual(stage.expected,stage.actual);assert(stage.actual.every(v=>v.length===16&&v.some(n=>n<0)&&v.some(n=>n>0)));}
const inboundStale=inboundReadbackProof(true);assert(inboundStale.mismatches.length>0,'The native helper must reject stale inbound multislider values when set is wrongly used for a full list');
console.log(JSON.stringify({inbound_lane_native_api_contract:true,values_checked:64,stages:2,wrong_set_flat_widget_rejected:true,not_native_execution:true}));
// Current Max exposes flonum as the number family. A family match alone must
// never permit integer formatting to pass the Gate acceptance requirement.
function fractionalGateProof(format){
 const spec=JSON.parse(fs.readFileSync('instrument_spec.json','utf8'));let values=plain(spec.defaults);const objects={};
 for(let i=1;i<=16;i++){const key='seq_step'+i+'_gate',state='seq_step'+i+'_state';values[state]=i%2?0:2;objects['ui_'+state]={getvalueof:()=>values[state],message(selector,v){if(selector==='int')values[state]=v;}};objects['ui_'+key]={maxclass:'number',getattr:k=>k==='format'?format:null,getvalueof:()=>values[key],message(selector,v){if(selector==='float'&&values[state]===1)values[key]=format===6?v:Math.trunc(v);}};}
 const recovery={parameterRestored:(c,k,a,b)=>a===b},patcher={getnamed(name){return name==='workspace_recovery'?{js:recovery}:{getvalueof:()=>values[name]};}};
 const h={patcher,jsarguments:['suite','test','/tmp','full'],arrayfromargs:a=>Array.from(a)};vm.createContext(h);vm.runInContext(text+'\n'+helper,h);h.sequencePatch={getnamed:name=>objects[name]};h.controller={schema:spec.schema,capture:()=>plain(values),sequencer_query(){}};h.wait=(test,done,label)=>{if(!test())throw Error('Native fractional Gate requirement rejected: '+label);done();};let proof;h.nativeSequenceGateRoundtrip(v=>proof=plain(v));return proof;
}
const gates=fractionalGateProof(6);assert.equal(gates.values_checked,16);assert.deepEqual(gates.expected,gates.accepted);assert.deepEqual(gates.expected,gates.actual);assert.deepEqual(gates.native_formats,Array(16).fill(6));assert(gates.all432_restored);assert.deepEqual(gates.restore_expected,gates.restore_actual);assert.deepEqual(gates.restore_expected,gates.restore_accepted);assert.deepEqual(gates.restore_mismatches,[]);assert.deepEqual(gates.note_states_during,Array(16).fill(1));assert.deepEqual(gates.note_states_before,gates.restore_states);assert(gates.note_states_before.includes(0)&&gates.note_states_before.includes(2));
assert.throws(()=>fractionalGateProof(3),/fractional Gate requirement rejected/,'Binary/integer Gate fields must fail despite the same native number-family class');
console.log(JSON.stringify({fractional_gate_roundtrip_contract:true,fields_checked:16,restores_all432:true,number_family_integer_format_rejected:true,not_native_execution:true}));
// Audio-domain observations are authoritative; no UI event log supplies these.
c.sampleRate=48000;const nframes=20000,al=Array.from({length:21},()=>Array(nframes).fill(0)),ac={capture_index:9,finite:true,epoch:2,lanes:al},cfg={states:Array(16).fill(1)};
for(let i=100;i<nframes;i++){const tick=Math.floor((i-100)/2400),step=1+tick%4;al[0][i]=[48,52,55,60][step-1];al[1][i]=1;al[2][i]=440*2**((al[0][i]-69)/12);al[3][i]=(i-100)%2400<1680?1:0;al[4][i]=(i-100)%2400===0?1:0;al[5][i]=(30+20*step)/127;al[16][i]=step;al[17][i]=tick+1;al[18][i]=tick%2;al[19][i]=2400;al[20][i]=2;}
let observed=plain(c.audioEvents(ac,cfg));assert.deepEqual(observed.errors,[]);assert.equal(observed.events.length,9);assert(c.orderEvidence(observed.events,4,0,6).passed);assert(c.timingEvidence(observed.events,{seq_tempo:300,seq_swing:0}).passed);
const savedEpoch=al[20][2500];al[20][2500]=3;assert(c.audioEvents(ac,cfg).errors.length,'Wrong recorded DSP epoch must fail');al[20][2500]=savedEpoch;
al[17][2500]=7;assert(c.audioEvents(ac,cfg).errors.length,'Missing/jumped actual audio ticks must fail');al[17][2500]=2;
al[16][2600]=16;assert(c.audioEvents(ac,cfg).errors.length,'Step cannot change between recorded boundaries');al[16][2600]=2;
al[18][2500]=0;assert(c.audioEvents(ac,cfg).errors.length,'Wrong captured parity must fail');al[18][2500]=1;
let fractional=[],position=100,carry=0;c.sampleRate=44100;for(let i=0;i<12;i++){const ideal=2756.25,duration=Math.floor(ideal+carry+.5);carry+=ideal-duration;fractional.push({tick:i,native_phase:i%2,at_sample:position,interval_samples:duration,left_censored:false});position+=duration;}
assert(c.timingEvidence(fractional,{seq_tempo:240,seq_swing:0}).passed,'Fractional sample duration carry remains bounded');wrong=plain(fractional);wrong[3].interval_samples+=1;assert(!c.timingEvidence(wrong,{seq_tempo:240,seq_swing:0}).passed,'An incorrect latched duration cannot hide inside millisecond tolerance');
assert(text.includes("p.getnamed('sequencer_audio_core')")&&fixture.includes("'phase': 19, 'interval_samples': 20, 'epoch': 21"),'Native fixture must capture the actual Gen ABI');
console.log(JSON.stringify({gen_audio_observation_contract:true,channels:21,actual_sample_clock:true,wrong_tick_epoch_phase_and_latched_duration_rejected:true,fractional_sample_carry:true,not_native_execution:true}));
c.sampleRate=48000;for(let i=16000;i<nframes;i++){al[1][i]=0;al[16][i]=0;al[17][i]=0;}
assert(c.audioStoppedEvidence(ac).passed);al[17][17000]=1;assert(!c.audioStoppedEvidence(ac).passed,'An old sequencer tick after actual release must fail');al[17][17000]=0;

const consecutive=plain(tie);consecutive.config.states=[1,2,2,0];consecutive.ticks[2]={step:3,state:2,note:57,velocity:100/127,gate:1};consecutive.ticks[3]={step:4,state:0,note:57,velocity:100/127,gate:0};assert(c.tickSemantics(consecutive).passed,'Successive Ties preserve the actual held pitch/velocity until Rest');

// Model the documented native attribute readers while executing the real
// asynchronous helper. These are analysis controls, never native evidence.
function dependencyAudibilityProof(fault){
 const spec=JSON.parse(fs.readFileSync('instrument_spec.json','utf8')),targets=JSON.parse(fs.readFileSync('source/global_motion_spec.json','utf8')).targets;
 let values=plain(spec.defaults),h,proof;values.engine=2;
 const original=plain(values),performUI={state:plain(values)},parentObjects={},performObjects={};
 const id=key=>targets.find(t=>t.key===key).id;
 function moving(key){
  if(fault==='ignore-sequencer'||fault==='gm-bypass'&&values.gm_bypass)return false;
  for(let lane=1;lane<=2;lane++)if((values.seq_enabled||fault==='ignore-enabled')&&(values['seq_lane'+lane+'_amount']!==0||fault==='ignore-amount')&&(values['seq_lane'+lane+'_target']===id(key)||fault==='ignore-target'))return true;
  return false;
 }
 function dependent(){if(values.a_model===6)return moving('a_aux');if(values.a_model===7)return moving('a_aux')||moving('a_harmonics');return true;}
 function native(surface,name){return {maxclass:name.endsWith('_value')?'number':'live.dial',get hidden(){return fault==='hidden-widget'&&surface==='Perform'?1:0;},get ignoreclick(){if(name==='warps_freeze'||name==='warps_pre_gain')return moving('algorithm')?0:1;return surface==='Perform'&&!dependent()?1:0;},getattr(attr){if(attr==='active')return fault==='stale-perform'&&surface==='Perform'?0:dependent()?1:0;if(attr==='cantchange')return fault==='locked-number'?1:dependent()?0:1;throw Error('Unexpected attribute '+attr);},getboxattr(attr){assert.equal(attr,'hint');const active=moving('wet')&&fault!=='stale-hint';return name==='balance'?(active?'Balances A/B in the dry mix only.':'Dry balance is inaudible at Processed=1; retained for the dry mix.'):(active?'Stereo width of the dry mix only; Warps processing is mono.':'Dry width is inaudible at Processed=1; retained for the dry mix.');}};}
 const recovery={parameterRestored:(c,k,a,b)=>spec.schema[k][2]?a===b:Math.abs(a-b)<=8*Number.EPSILON*Math.max(1,Math.abs(a),Math.abs(b))};
 const performPatch={getnamed(name){if(name==='synth_perform_ui')return {js:performUI};return performObjects[name]||(performObjects[name]=native('Perform',name));}};
 const patcher={getnamed(name){if(name==='workspace_recovery')return {js:recovery};if(name==='synth_perform')return {subpatcher:()=>performPatch,get hidden(){return h.controller.panelView===0?1:0;}};if(name==='panel_view_button'||name==='perform_view_button')return {message(){h.controller.panelView=name==='panel_view_button'?0:1;}};if(['tab_core','tab_motion','tab_plaits','tab_expanded'].includes(name))return {message(){h.controller.currentPage=['tab_core','tab_motion','tab_plaits','tab_expanded'].indexOf(name);}};return parentObjects[name]||(parentObjects[name]=native('Panel',name));}};
 h={patcher,jsarguments:['suite','test','/tmp','full'],arrayfromargs:a=>Array.from(a)};vm.createContext(h);vm.runInContext(text+'\n'+helper,h);
 h.p=patcher;h.controller={schema:spec.schema,currentPage:3,panelView:0,capture:()=>plain(values),updatePage(v){this.currentPage=v;},panel_view(v){this.panelView=v;}};
 h.value=name=>name==='play'?0:values[name];h.snapshot=()=>({running:false});h.target=id;h.later=fn=>fn();h.wait=(test,done,label)=>{assert(test(),label);done();};
 function reflect(){performUI.state=plain(values);if(fault==='lost-lane2-context')performUI.state.seq_lane2_amount=0;}
 h.sequencePatch={getnamed(name){assert(name.startsWith('ui_seq_'));return {message(selector,v){assert(selector==='int'||selector==='float');values[name.slice(3)]=v;reflect();}};}};
 h.baseline=engine=>{const v=plain(spec.defaults);v.engine=engine;v.seq_enabled=1;for(let lane=1;lane<=2;lane++){v['seq_lane'+lane+'_target']=v['seq_lane'+lane+'_amount']=0;for(let step=1;step<=16;step++)v['seq_lane'+lane+'_step'+step]=0;}return v;};
 h.apply=(v,done)=>{values=plain(v);if(fault==='restore-drift'&&v.engine===2)values.x_a_position+=1e-8;reflect();done();};
 h.nativeSequenceAudibility(v=>proof=plain(v));
 if(!fault)assert.deepEqual(values,original,'The audibility helper must restore the complete432-field snapshot');
 return proof;
}
const audibility=dependencyAudibilityProof();assert.equal(audibility.stages,24);assert.equal(audibility.fields_checked,162);assert.deepEqual(audibility.mismatches,[]);assert.deepEqual(audibility.restore_mismatches,[]);assert(audibility.all432_restored&&audibility.view_restored);
for(const row of audibility.evidence){assert(row.gm_bypass===1&&!row.running&&row.play===0&&row.lane_values_zero);assert(row.panel_visible&&row.perform_visible);assert.deepEqual(row.context,row.perform_context);assert(row.readouts.every(v=>v.matched&&v.expected===v.actual&&v.hidden===0));}
const faults=['ignore-sequencer','gm-bypass','ignore-enabled','ignore-amount','ignore-target','stale-perform','locked-number','stale-hint','hidden-widget','lost-lane2-context','restore-drift'];
for(const fault of faults){const bad=dependencyAudibilityProof(fault);assert(bad.mismatches.length||bad.restore_mismatches.length||!bad.all432_restored,'Audibility helper must reject '+fault);}
// Independently pinned Python package expectations reject internally consistent
// wrong readbacks as well as omitted negatives and missing restoration.
const python=require('child_process').execFileSync('python3',['-c',String.raw`
import copy,json,sys
sys.path.insert(0,'source');import package_release as p
proof=json.load(sys.stdin);p.validate_sequencer_dependency_audibility(proof)
checks=0
def reject(label,mutate):
 global checks
 bad=copy.deepcopy(proof);mutate(bad)
 try:p.validate_sequencer_dependency_audibility(bad)
 except AssertionError:checks+=1
 else:raise AssertionError('Package accepted '+label)
def change_attr(b,row,attribute,value):
 item=next(r for r in b['evidence'][row]['readouts'] if r['attribute']==attribute)
 item['actual']=item['expected']=value
reject('missing family',lambda b:b['evidence'].pop())
reject('omitted target-off negative',lambda b:b['evidence'].__setitem__(2,copy.deepcopy(b['evidence'][1])))
reject('GM bypass omitted',lambda b:b['evidence'][1].__setitem__('gm_bypass',0))
reject('always enabled inactive panel',lambda b:change_attr(b,0,'active',1))
reject('disabled armed Panel',lambda b:change_attr(b,1,'active',0))
reject('locked active Perform numeric',lambda b:change_attr(b,1,'cantchange',1))
reject('wrong armed ignoreclick',lambda b:change_attr(b,1,'ignoreclick',1))
reject('stale wet hint',lambda b:change_attr(b,19,'hint','Dry balance is inaudible at Processed=1; retained for the dry mix.'))
reject('hidden widget',lambda b:b['evidence'][1]['readouts'][0].__setitem__('hidden',1))
reject('wrong target accepted',lambda b:b['evidence'][1]['context'].__setitem__('seq_lane1_target',0))
reject('lost second lane',lambda b:b['evidence'][7]['perform_context'].__setitem__('seq_lane2_amount',0))
reject('running probe',lambda b:b['evidence'][1].__setitem__('running',True))
reject('nonzero lane steps',lambda b:b['evidence'][1].__setitem__('lane_values_zero',False))
reject('unrestored original parameters',lambda b:b.__setitem__('all432_restored',False))
reject('unrestored original view',lambda b:b.__setitem__('view_restored',False))
reject('nonfinite native attribute',lambda b:b['evidence'][1]['readouts'][0].__setitem__('actual',float('nan')))
print(json.dumps({'package_independent_positive':True,'package_negative_controls':checks}))
`],{input:JSON.stringify(audibility),encoding:'utf8'});assert(JSON.parse(python).package_negative_controls===16);
console.log(JSON.stringify({sequencer_dependency_native_read_contract:true,stages:24,attributes_checked:162,helper_negative_controls:faults.length,...JSON.parse(python),all_previous_ui_counts_retained:true,not_native_execution:true}));
