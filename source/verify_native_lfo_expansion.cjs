/* Deterministic acceptance-analysis tests. These are not native Max evidence. */
const fs=require('fs'),vm=require('vm'),assert=require('assert');
const suite=fs.readFileSync('source/native_lfo_expansion_suite.js','utf8');
const motion=JSON.parse(fs.readFileSync('source/global_motion_spec.json','utf8'));
const c={patcher:{getnamed(){return {message(){}};}},jsarguments:['suite','test','/tmp'],arrayfromargs:a=>Array.from(a)};
vm.createContext(c);vm.runInContext(suite,c);
c.motion=motion;c.sampleRate=48000;c.write=()=>{};
const plan=JSON.parse(JSON.stringify(c.acceptancePlan(4,16)));
assert.equal(plan.length,43);assert.equal(plan.reduce((n,k)=>n+k.expected_checks,0),56);
assert.equal(new Set(plan.map(k=>k.id)).size,43);
assert.deepEqual(plan.slice(0,5),[{id:'startup',expected_checks:1},...Array.from({length:4},(_,i)=>({id:'free/'+(i+1),expected_checks:2}))]);
assert.deepEqual(plan.slice(-3),[{id:'persistence',expected_checks:3},{id:'paging',expected_checks:3},{id:'cleanup',expected_checks:2}]);
assert.equal(c.acceptancePlan(6,16).length,47,'The helper must not silently freeze a four-source loop');

const sr=48000,count=48000,phase=Array.from({length:count},(_,i)=>(i*8/sr)%1);
assert(Math.abs(c.phaseRate(phase,sr)-8)<1e-10);
const wrongRate=Array.from({length:count},(_,i)=>(i*13/sr)%1);
assert(Math.abs(c.phaseRate(wrongRate,sr)-8)>.008,'A wrong actual rate must fail the native rate threshold');
assert(Number.isNaN(c.phaseRate([0,0],sr)));
for(let wave=0;wave<5;wave++){
 const a=phase.map(p=>c.waveAt(wave,p));
 assert(c.shapeEvidence(a,phase,wave).passed,'Correct deterministic shape '+wave);
 assert(!c.shapeEvidence(a.map(v=>-v),phase,wave).passed,'Wrong phase/polarity rejected '+wave);
 assert(!c.shapeEvidence(a.map(v=>2*v),phase,wave).passed,'Out of bounds rejected '+wave);
}
const edge=1000,trigger=Array(count).fill(0);trigger[edge]=1;
const resetPhase=Array.from({length:count},(_,i)=>i<edge?((i+2000)*8/sr)%1:((i-edge)*8/sr)%1);
for(let seed=1;seed<=4;seed++)for(const wave of [5,6]){
 const a=resetPhase.map((p,i)=>{const cycle=i<edge?0:Math.floor((i-edge)*8/sr),held=c.proceduralRandom(cycle,seed),future=c.proceduralRandom(cycle+1,seed);return wave===5?held:held+(future-held)*p*p*(3-2*p);});
 const evidence=c.shapeEvidence(a,resetPhase,wave,trigger,seed);
 assert(evidence.passed,'Native random analysis accepts its recorded reset and correct independent seed');
 assert(evidence.procedural_random.frames_checked>40000);
 assert(!c.shapeEvidence(a,resetPhase,wave,trigger,seed+1).passed,'Wrong independent random seed rejected');
 assert(!c.shapeEvidence(a,resetPhase,wave,Array(count).fill(0),seed).passed,'Missing actual reset edge rejected');
 assert(!c.shapeEvidence(phase.map(p=>2*p-1),phase,wave,trigger,seed).passed,'A substituted ramp cannot pass as a random shape');
}

c.provenance={lanes:{trigger:11,gate:12,pitch_hz:13,coupled_audio:14,expanded_audio:15,plaits_audio:16,plaits_timbre_delta:17},capture_channels:17};
const lanes=Array.from({length:17},()=>Array(4800).fill(0));
lanes[0]=Array.from({length:4800},(_,i)=>Math.sin(2*Math.PI*3*i/sr));
lanes[6]=Array.from({length:4800},(_,i)=>Math.sin(2*Math.PI*7*i/sr));
lanes[12]=lanes[6].map(v=>220*Math.pow(2,v*.25));
const capture={lanes,frames:4800,finite:true,capture_index:1};
assert(c.pitchEvidence(capture,5,.25).passed);
assert(!c.pitchEvidence(capture,1,.25).passed,'Wrong source cannot pass a route identity check');
assert(!c.pitchEvidence(capture,5,-.25).passed,'Wrong signed amount cannot pass');
assert(!c.pitchEvidence({...capture,finite:false},5,.25).passed,'Nonfinite/missing capture rejected');
const missing=lanes.slice();missing[6]=undefined;
assert.throws(()=>c.pitchEvidence({...capture,lanes:missing},5,.25),'A missing required signal lane cannot become a pass');

let clock=0,scheduled=[],captured;
c.now=()=>clock;c.later=(fn,ms)=>scheduled.push({fn,ms});
c.raw={send(){},framecount:()=>192000,peek:(ch,offset,n)=>Array(n).fill(ch/100)};
c.capture(200,result=>captured=result);clock=250;scheduled.shift().fn();
assert(captured.finite);assert.equal(captured.frames,9600);assert.equal(captured.capture_guard_ms,50);assert.equal(captured.capture_measured_ms,200);assert.equal(captured.lanes.length,17);
c.raw.peek=(ch,offset,n)=>ch===17?[]:Array(n).fill(0);
c.capture(200,result=>captured=result);clock=500;scheduled.shift().fn();
assert(!captured.finite,'Missing capture channel must reject the entire acquisition');
let overBudgetPeeks=0;c.raw.peek=()=>{overBudgetPeeks++;return [];};
c.capture(200,()=>{throw Error('An over-budget acquisition must not finish as valid');});clock=5500;
assert.throws(()=>scheduled.shift().fn(),/four-second buffer budget/);
assert.equal(overBudgetPeeks,0,'A delayed capture must reject before any unbounded read/allocation');

assert(suite.includes("getnamed('motion_lfo_bank_1'),'bang'")&&suite.includes("getnamed('motion_route_page_1'),'bang'"),'Momentary native page controls use documented bang input');
// Steady-state capture cannot race the HIT scheduler handoff or wait forever.
const captureImplementation=c.capture,events=[];let steadyResult,recordStarts=0;
c.controller={hit(){events.push('hit');}};
c.capture=(ms,done,during,requested)=>{events.push('record');recordStarts++;const index=c.report.captures.length,settled=clock-requested;c.report.captures.push({index,settled_after_hit_ms:settled});done({capture_index:index,settled_after_hit_ms:settled});};
clock=6000;scheduled=[];c.steadyHitCapture(350,result=>steadyResult=result);
assert.deepEqual(events,['hit']);assert.equal(recordStarts,0);assert.equal(scheduled.length,1);assert.equal(scheduled[0].ms,100);
clock=6105;scheduled.shift().fn();assert.equal(recordStarts,1);assert.equal(steadyResult.settled_after_hit_ms,105);assert.equal(c.report.captures[steadyResult.capture_index].settled_after_hit_ms,105);
clock=7000;c.steadyHitCapture(350,()=>{throw Error('A delayed HIT settle must not complete');});clock=8001;
assert.throws(()=>scheduled.shift().fn(),/one-second budget/);assert.equal(recordStarts,1,'Over-delay rejection must precede record start');
c.capture=captureImplementation;
// The saved settle measurement includes buffer clearing before record start.
clock=9000;scheduled=[];let actualRecordStarts=0;
c.p={getnamed:()=>({message(command){if(command===1)actualRecordStarts++;}})};
c.raw={send(){clock+=5;},framecount:()=>192000,peek:(ch,offset,n)=>Array(n).fill(0)};
c.capture(200,result=>captured=result,null,8900);assert.equal(actualRecordStarts,1);clock=9250;scheduled.shift().fn();
assert.equal(captured.settled_after_hit_ms,105);assert.equal(c.report.captures[captured.capture_index].settled_after_hit_ms,105);
clock=10000;assert.throws(()=>c.capture(200,()=>{},null,9004),/one-second budget/);assert.equal(actualRecordStarts,1,'An over-budget buffer clear must reject before record start');

assert(suite.includes('child.wind'),'Visibility is read from the actual native child');
assert(suite.includes("+'-global-motion-open','pitch'"),'Opening and focusing use the actual application path');
assert(suite.includes("send(p.getnamed('lfo_motion_pcontrol'),'close')"),'Cleanup uses the connected production pcontrol');
assert(!/\.visible\s*=(?!=)/.test(suite),'Acceptance must never assign Wind.visible');
let visible=true;const wind={title:'Native window'};Object.defineProperty(wind,'visible',{get:()=>visible,set(){throw Error('Read-only visibility assigned');}});
c.p={getnamed:()=>({subpatcher:()=>({wind})})};assert.equal(c.windowState().visible,true);
visible=false;assert.equal(c.windowState().visible,false);

// A failed native cleanup must terminate with failure, not hang or invent a pass.
clock=0;scheduled=[];c.finished=false;c.tasks=[];c.initialDSP=1;c.currentDSP=0;c.dspReplies=0;
c.report={version:'0.11.0',native:true,status:'running',checks:[],cases:[],captures:[]};
c.parent=()=>{};c.controller={manual_gate(){}};c.windowState=()=>({visible:true,title:'Stuck window',error:null});
c.p={getnamed:name=>({message(command){if(name==='voicecheck_dsp'&&command==='bang')c.status_dsp(0);}})};
c.Task=function(fn){this.valid=true;this.schedule=ms=>scheduled.push({fn,ms});this.freepeer=()=>{};this.cancel=()=>{};};
c.finish();let turns=0;while(scheduled.length&&turns++<200){const call=scheduled.shift();clock+=call.ms;call.fn();}
assert(turns<200);assert(clock>=3000&&clock<=3025);assert.equal(c.report.status,'failed');assert.equal(c.report.cleanup_pending,false);assert.equal(c.report.checks.length,2);assert(c.report.checks.every(k=>k.passed===false));
assert.equal(c.report.motion_window_cleanup.closed,false);assert.equal(c.report.dsp_restore.observed,0);assert.equal(c.report.dsp_restore.requested,1);

console.log(JSON.stringify({passed:true,scope:'Deterministic acceptance-analysis and failure-path tests, not native Max evidence',planned_cases:43,planned_checks:56,source_identity_negative_controls:true,all_seven_waveform_analyses:true,random_seed_and_reset_negative_controls:true,missing_signal_capture_rejected:true,actual_elapsed_capture_guard_ms:50,over_budget_capture_read_prevented:true,steady_hit_settle_measured_before_record:true,steady_hit_delay_bound_ms:1000,native_visibility_read_only:true,cleanup_failure_bound_ms:clock,physical_mouse_claims:0}));
