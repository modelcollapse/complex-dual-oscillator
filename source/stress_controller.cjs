/* Seeded hostile event scheduling against the delivered controller.
 * Reuses the exact deterministic Max API harness from validate_controller.cjs.
 * This is not native Max, audio-device, or UI rendering verification.
 */
const fs=require('node:fs'),path=require('node:path'),assert=require('node:assert/strict'),crypto=require('node:crypto');
const root=path.resolve(__dirname,'..');
const verifier=fs.readFileSync(path.join(__dirname,'validate_controller.cjs'),'utf8');
const marker=verifier.indexOf('\ntest(');assert(marker>0,'Controller harness boundary not found');
const harnessSource=verifier.slice(0,marker);
const {instrument,specification:spec,plain}=new Function('require','process','__dirname',harnessSource+'\nreturn {instrument,specification,plain};')(
 require,{argv:['node','stress_controller.cjs',root]},__dirname);
const seed=0x6c0d2026;let randomState=seed,operations=0,maxLiveTasks=0;
const checks=[],counts={};
function random(){randomState^=randomState<<13;randomState^=randomState>>>17;randomState^=randomState<<5;return (randomState>>>0)/4294967296;}
function integer(n){return Math.floor(random()*n);}
function choose(a){return a[integer(a.length)];}
function call(fn){operations++;return fn();}
function check(name,fn){const before=operations;const detail=fn()||{};checks.push({name,passed:true,operations:operations-before,...detail});}
function setup(start=10,id='stress'){
 const h=instrument().initialize(start),bus=[],measure={duck:1,gate:h.c.lastGate};
 const original=h.c.outlet;
 h.c.outlet=(outlet,value)=>{if(outlet===0)measure.duck=value;if(outlet===2)measure.gate=value;original(outlet,value);};
 h.c.jsarguments=['oscillator_presets.js',id];h.c.messnamed=(...args)=>bus.push(args);
 h.c.Date=function(){this.getTime=()=>1000+h.now;};
 return Object.assign(h,{bus,measure});
}
function live(h){return h.tasks.filter(t=>t.valid);}
function phraseStateFeedback(event,id){
 if(event.length!==3||event[0]!==id+'-speech-phrase-state'||event[1]!=='phrase_state'||typeof event[2]!=='string')return false;
 let state;try{state=JSON.parse(event[2]);}catch{return false;}
 const keys=['side','gap','loop','length','draft','dirty','applied','running','position','ready','status','playing'];
 return state&&Object.keys(state).length===keys.length&&keys.every(key=>Object.hasOwn(state,key))&&
  ['a','b'].includes(state.side)&&Number.isFinite(state.gap)&&state.gap>=0&&state.gap<=2000&&
  [0,1].includes(state.loop)&&Number.isInteger(state.length)&&state.length>=1&&state.length<=16&&
  typeof state.draft==='string'&&state.draft.length<=512&&typeof state.applied==='string'&&
  ['dirty','running','ready','playing'].every(key=>typeof state[key]==='boolean')&&
  Number.isInteger(state.position)&&state.position>=0&&state.position<=16&&typeof state.status==='string';
}
function speechContextFeedback(event,id){
 if(event.length!==4||event[0]!==id+'-global-motion-state'||event[1]!=='context'||!Number.isInteger(event[3]))return false;
 if(['a_speech_word_bank','b_speech_word_bank'].includes(event[2]))return event[3]>=-1&&event[3]<=4;
 if(event[2]==='effective_mode')return event[3]>=0&&event[3]<=2;
 return ['a_lpg_active','b_lpg_active','external_input'].includes(event[2])&&[0,1].includes(event[3]);
}
function stoppedSequenceFeedback(event,id){
 if(event.length!==3||event[0]!==id+'-sequencer-ui'||event[1]!=='state'||typeof event[2]!=='string')return false;
 let state;try{state=JSON.parse(event[2]);}catch{return false;}
 const keys=['version','running','enabled','step','tick','epoch','note','gate','velocity','lanes','status','articulation','articulation_help','parameters'];
 if(!state||Array.isArray(state)||typeof state!=='object'||Object.keys(state).length!==keys.length||!keys.every(key=>Object.hasOwn(state,key)))return false;
 if(state.version!=='0.12.0'||state.running!==false||typeof state.enabled!=='boolean'||state.step!==0||state.gate!==0)return false;
 if(!Number.isSafeInteger(state.tick)||state.tick<0||!Number.isSafeInteger(state.epoch)||state.epoch<0)return false;
 if(!Number.isFinite(state.note)||state.note<12||state.note>108||!Number.isFinite(state.velocity)||state.velocity<0||state.velocity>1)return false;
 if(!Array.isArray(state.lanes)||state.lanes.length!==2||state.lanes.some(value=>value!==0))return false;
 if(!['Drone','Gated'].includes(state.articulation)||typeof state.status!=='string'||state.status.length>512||typeof state.articulation_help!=='string'||state.articulation_help.length>512)return false;
 const parameters=state.parameters;
 if(!parameters||Array.isArray(parameters)||typeof parameters!=='object'||Object.keys(parameters).length!==spec.sequencer_parameters.length)return false;
 for(const key of spec.sequencer_parameters){
  const [low,high,integer]=spec.schema[key],value=parameters[key];
  if(!Object.hasOwn(parameters,key)||!Number.isFinite(value)||value<low||value>high||(integer&&!Number.isInteger(value)))return false;
 }
 return state.enabled===(parameters.seq_enabled>0);
}
function stoppedSequenceSignal(event,id){
 return event.length===3&&event[0]===id+'-sequencer-signal'&&
  ['seq_active','seq_lane1','seq_lane2'].includes(event[1])&&event[2]===0;
}
function bounded(h){
 for(const [key,[lo,hi,int]]of Object.entries(spec.schema)){
  const v=h.values[key];assert(Number.isFinite(v)&&v>=lo&&v<=hi,key+' invalid '+v);if(int)assert(Number.isInteger(v),key);
 }
 assert(Number.isFinite(h.c.lastVelocity)&&h.c.lastVelocity>=0&&h.c.lastVelocity<=1);
 assert([0,1].includes(h.c.lastGate));maxLiveTasks=Math.max(maxLiveTasks,live(h).length);
}
function settled(h){
 h.flush();bounded(h);assert.equal(h.c.transitionPhase,'idle');assert.equal(h.c.pendingValues,null);
 assert.equal(h.c.applyTask,null);assert.equal(h.c.releaseTask,null);assert.equal(h.measure.duck,1);
 assert.equal(live(h).length,0,'Native Task peers remain after settling');
 const page=h.c.currentPage,engine=h.values.engine;
 assert(page===({0:0,1:2,2:3})[engine]||(page===1&&engine===0),'Visible page differs from committed engine');
}
function parameterValue(key){const[lo,hi,int]=spec.schema[key];const v=choose([lo,hi,lo+(hi-lo)*random()]);return int?Math.round(v):v;}
function materialManager(h){
 let material={tag:'initial'},serial=0;const requests=[];
 const g={busy:0,restore_status:'idle',restore_error:'',stall:false,
  snapshot(){if(this.busy)throw Error('busy');return JSON.stringify(material);},
  validate_state(s){const d=JSON.parse(s);return typeof d.tag==='string'&&d.tag!=='invalid'?'':'invalid material';},
  resolve_state(s){return s;},prepare_save(filename,s){return s;},
  restore_state(s){
   if(this.rejectBeforePending)throw Error('Wait for the timed-out source decoder callback to finish');
   const d=JSON.parse(s),token=++serial;this.busy=1;this.restore_status='pending';this.restore_error='';requests.push(d.tag);
   if(this.stall)return;
   h.c.scheduleOnce(()=>{assert.equal(token,serial,'Overlapping material restores');this.busy=0;
    if(d.fail){this.restore_status='error';this.restore_error='decoder rejected '+d.tag;}
    else{material=plain(d);this.restore_status='success';}h.c.materials_changed(1);
   },d.delay||75);
  }
 };
 const expectedName='dualosc_assets_'+h.c.jsarguments[1];
 h.c.Global=function(name){assert.equal(name,expectedName,'Material manager instance crossed');return g;};h.c.materials_changed(1);
 return {g,requests,get current(){return plain(material);},edit(value){assert(!g.busy);material=plain(value);h.c.materials_changed(1);}};
}

check('Rapid preset, engine, mode, source and live-knob storms retain the latest accepted target',()=>{
 const h=setup(),expanded=Object.keys(spec.schema).filter(k=>k.startsWith('x_'));
 const main=spec.v2_parameters.filter(k=>!['engine','mode','note'].includes(k));
 let expected=plain(h.state());
 for(let round=0;round<320;round++){
  const f=integer(spec.factories.length);call(()=>h.c.factory(f));expected=plain(h.c.factoryValues(f));
  for(let j=0;j<18;j++){
   const type=integer(8);
   if(type===0){const k=choose(expanded),v=parameterValue(k);call(()=>h.c.expanded_edit(k,v));expected[k]=v;}
   else if(type===1){const k=choose(main),v=parameterValue(k);call(()=>h.named[k].message(spec.schema[k][2]?'int':'float',v));expected[k]=v;}
   else if(type===2){const engine=integer(3);call(()=>h.c.page([0,2,3][engine]));expected.engine=engine;}
   else if(type===3){const mode=integer(3);call(()=>h.named.mode.message('int',mode));expected.mode=mode;}
   else if(type===4){const pitch=integer(128);call(()=>h.c.midi(pitch,80+integer(48),1));expected.note=Math.max(12,Math.min(108,pitch));}
   else if(type===5){const next=integer(spec.factories.length);call(()=>h.c.factory(next));expected=plain(h.c.factoryValues(next));}
   else if(type===6)call(()=>h.advance(integer(12)));
   else{const before=JSON.stringify(h.c.pendingValues);call(()=>h.c.expanded_edit('x_a_model',NaN));call(()=>h.c.live_edit('note',Infinity));assert.equal(JSON.stringify(h.c.pendingValues),before);}
   bounded(h);
  }
  settled(h);assert.deepEqual(h.state(),expected,'Latest target mismatch in round '+round);
  call(()=>h.c.expanded_command('panic'));assert.equal(h.c.lastGate,0);assert.equal(h.values.play,0);h.clear();
 }
 counts.mixed_rounds=320;return {rounds:320,live_parameters:196};
});

check('Ten thousand MIDI, HIT, HOLD, input-switch and PANIC events never leave a stuck gate or stale hit',()=>{
 const h=setup(),notes=[];let manual=false,hitUntil=-1,external=false,expectedPitch=h.values.note;
 function clear(){notes.length=0;manual=false;hitUntil=-1;}
 function midi(p,v,ch){
  call(()=>h.c.midi(p,v,ch));if(external)return;
  if(![p,v,ch].every(Number.isFinite)||p<0||p>127||v<0||v>127||ch<1||ch>16)return;
  hitUntil=-1;const previous=notes.at(-1);for(let i=notes.length-1;i>=0;i--)if(notes[i].pitch===p&&notes[i].channel===ch)notes.splice(i,1);
  if(v){notes.push({pitch:p,velocity:v,channel:ch});expectedPitch=Math.max(12,Math.min(108,p));}
  else{const next=notes.at(-1);if(next&&(!previous||next.pitch!==previous.pitch||next.channel!==previous.channel))expectedPitch=Math.max(12,Math.min(108,next.pitch));}
 }
 for(let i=0;i<10000;i++){
  const kind=integer(10);
  if(kind<=1)midi(integer(128),1+integer(127),1+integer(16));
  else if(kind===2){const n=notes.length?choose(notes):{pitch:60,channel:1};midi(n.pitch,0,n.channel);}
  else if(kind===3){call(()=>h.c.hit());if(!external)hitUntil=h.now+120;}
  else if(kind===4){const v=integer(2);call(()=>h.c.manual_gate(v));if(!external){manual=!!v;hitUntil=-1;}}
  else if(kind===5){call(()=>h.c.expanded_command('panic'));clear();assert.equal(h.values.play,0);}
  else if(kind===6){const v=!!integer(2);call(()=>h.c.external_input(v?1:0));if(v!==external)clear();external=v;}
  else if(kind===7){call(()=>h.named.mode.message('int',integer(3)));hitUntil=-1;}
  else if(kind===8)call(()=>h.advance(integer(181)));
  else midi(...choose([[NaN,90,1],[60,Infinity,1],[128,90,1],[60,90,17],[-1,90,1],[60,90,0]]));
  const hit=hitUntil>h.now;assert.equal(h.c.lastGate,notes.length||manual||hit?1:0,'Gate mismatch '+i);
  assert.deepEqual(plain(h.c.heldNotes),notes,'Note-stack mismatch '+i);
  assert.equal(new Set(notes.map(n=>n.channel+':'+n.pitch)).size,notes.length);
  assert.equal(h.values.note,expectedPitch,'Held pitch mismatch '+i);bounded(h);
  if(i%100===0)h.clear();
 }
 call(()=>h.c.expanded_command('panic'));h.advance(500);settled(h);assert.equal(h.c.lastGate,0);
 assert(h.bus.every(e=>e[0]==='stress-expanded-cancel-recording'||e[0]==='stress-expanded-editor-command'||e[0]==='stress-transport-output'||(e[0]==='stress-workspace-command'&&e[1]==='changed')||phraseStateFeedback(e,'stress')||speechContextFeedback(e,'stress')||stoppedSequenceFeedback(e,'stress')||stoppedSequenceSignal(e,'stress')));
 const feedback=h.bus.find(e=>phraseStateFeedback(e,'stress'));assert(feedback,'Phrase companion feedback was not exercised');
 assert(!phraseStateFeedback(feedback,'another-instance'),'Cross-instance phrase feedback accepted');
 assert(!phraseStateFeedback([feedback[0],'phrase_command',feedback[2]],'stress'),'Phrase command accepted as feedback');
 assert(!phraseStateFeedback([feedback[0],feedback[1],'{invalid'],'stress'),'Malformed phrase feedback accepted');
 assert(!phraseStateFeedback([feedback[0],feedback[1],JSON.stringify({...JSON.parse(feedback[2]),unexpected:true})],'stress'),'Unknown phrase feedback shape accepted');
 assert(h.bus.some(e=>speechContextFeedback(e,'stress')),'Speech context feedback was not exercised');
 assert(!speechContextFeedback(['stress-global-motion-state','context','a_speech_word_bank',5],'stress'),'Invalid speech bank accepted');
 assert(!speechContextFeedback(['stress-global-motion-state','context','a_lpg_active',-1],'stress'),'Invalid LPG state accepted');
 assert(!speechContextFeedback(['stress-global-motion-state','context','engine',1],'stress'),'Unrelated context key accepted');
 assert(!speechContextFeedback(['another-instance-global-motion-state','context','external_input',1],'stress'),'Cross-instance context accepted');
 assert(!speechContextFeedback(['stress-global-motion-state','context','effective_mode',3],'stress'),'Invalid effective articulation accepted');
 assert(!speechContextFeedback(['stress-global-motion-state','context','effective_mode',1.5],'stress'),'Fractional effective articulation accepted');
 counts.midi_events=10000;
 return {events:10000,reference_model:'Independent channel/pitch note stack, manual gate and 120 ms HIT deadline'};
});

check('Overlapping material loads retain numeric gating, latest edits, failure rollback and newer requests',()=>{
 let loads=0;
 for(let round=0;round<120;round++){
  const h=setup(10,'material-'+round),m=materialManager(h),before=h.state(),base=plain(h.c.factoryValues(integer(18)));
  const a={format:spec.format,parameters:base,materials:{tag:'a-'+round,delay:40+integer(180),fail:round%4===0}};
  h.values.play=1;call(()=>h.loadDocument(a));loads++;call(()=>h.advance(25));assert.equal(h.values.play,0);
  // Inspect committed values directly; public capture must remain blocked.
  assert.throws(()=>h.c.capture(),/being applied/);assert.equal(h.values.engine,before.engine);
  const expected=plain(base);expected.x_a_model=8;expected.x_b_model=7;expected.c_attack=89;expected.note=81;
  call(()=>h.c.expanded_edit('x_a_model',8));call(()=>h.c.expanded_edit('x_b_model',7));
  call(()=>h.named.c_attack.message('float',89));call(()=>h.c.midi(81,90,1));
  h.files.invalid='{';const pending=JSON.stringify(h.c.pendingValues);call(()=>h.c.load_from('invalid'));assert.equal(JSON.stringify(h.c.pendingValues),pending);
  const outcome=round%3;
  if(outcome===0){
   const newer=plain(h.c.factoryValues(0));call(()=>h.c.factory(0));h.flush();
   assert.deepEqual(plain(h.c.capture()),newer,'New factory lost to obsolete restore failure');
  }else if(outcome===1){
   const target=plain(h.c.factoryValues(12));target.note=67;
   call(()=>h.loadDocument({format:spec.format,parameters:target,materials:{tag:'b-'+round,delay:30+integer(80)}}));loads++;
   h.flush();assert.deepEqual(plain(h.c.capture()),target);assert.equal(m.current.tag,'b-'+round);
  }else{
   h.flush();
   if(a.materials.fail){
    assert.equal(h.values.engine,before.engine);assert.equal(m.current.tag,'initial');
    assert.equal(h.values.x_a_model,before.x_a_model);assert.equal(h.values.c_attack,89);assert.equal(h.values.note,81);
   }else{assert.deepEqual(plain(h.c.capture()),expected);assert.equal(m.current.tag,a.materials.tag);}
  }
  settled(h);assert.equal(h.values.play,0);call(()=>h.c.panic());
 }
 counts.material_rounds=120;counts.material_load_requests=loads;
 return {rounds:120,load_requests:loads,failed_obsolete_requests_do_not_cancel_newer_targets:true};
});

check('Rapid scene boundary crossings settle at exact endpoints with the corresponding material',()=>{
 const h=setup(),m=materialManager(h);
 h.c.factory(10);h.flush();m.edit({tag:'scene-a'});h.c.capture_scene(0);const a=plain(h.c.sceneA);
 h.c.factory(17);h.flush();m.edit({tag:'scene-b'});h.c.capture_scene(1);const b=plain(h.c.sceneB);
 for(let i=0;i<2000;i++){
  call(()=>h.c.morph(choose([0,.499999,.5,.500001,1,random()])));call(()=>h.advance(integer(9)));bounded(h);
  if(i%50===0)h.clear();
 }
 call(()=>h.c.morph(0));settled(h);assert.deepEqual(h.state(),a);assert.equal(m.current.tag,'scene-a');
 call(()=>h.c.morph(1));settled(h);assert.deepEqual(h.state(),b);assert.equal(m.current.tag,'scene-b');assert.equal(h.values.play,0);
 counts.scene_morph_requests=2002;return {morph_requests:2002,exact_endpoints:true};
});

check('Material timeout recovers output duck and later controls without resuming PLAY',()=>{
 const h=setup(),m=materialManager(h);m.g.stall=true;
 call(()=>h.loadDocument({format:spec.format,parameters:plain(h.c.factoryValues(17)),materials:{tag:'never-finishes'}}));
 for(let i=0;i<63;i++)call(()=>h.advance(500));
 assert.equal(h.c.transitionPhase,'idle');assert.equal(h.measure.duck,1);assert.equal(h.values.play,0);assert.equal(live(h).length,0);
 assert.match(h.last(1),/timed out/);
 m.g.stall=false;m.g.busy=0;m.g.restore_status='error';
 call(()=>h.c.factory(0));settled(h);assert.deepEqual(h.state(),plain(h.c.factoryValues(0)));
 return {simulated_stall_seconds:31.5};
});

check('Synchronous decoder quarantine rejection rolls back each target and permits recovery',()=>{
 for(let i=0;i<80;i++){
  const h=setup(integer(18),'quarantine-'+i),m=materialManager(h),before=h.state(),scenes=h.scenes();
  const target=plain(h.c.factoryValues(integer(18))),doc={format:spec.format,parameters:target,materials:{tag:'recovered-'+i}};
  m.g.rejectBeforePending=true;m.g.restore_status='error';m.g.restore_error='decoder timed out';h.values.play=1;
  call(()=>h.loadDocument(doc));settled(h);assert.deepEqual(h.state(),before);assert.deepEqual(h.scenes(),scenes);
  assert.equal(h.c.materialRestoreSignature,null);assert.equal(h.values.play,0);assert.equal(m.current.tag,'initial');
  assert.match(h.last(1),/timed-out source decoder/);
  call(()=>h.c.factory(0));settled(h);assert.deepEqual(h.state(),plain(h.c.factoryValues(0)));
  m.g.rejectBeforePending=false;call(()=>h.loadDocument(doc));settled(h);
  assert.deepEqual(h.state(),target);assert.equal(m.current.tag,'recovered-'+i);assert.equal(h.values.play,0);
 }
 counts.decoder_quarantine_rounds=80;return {rounds:80,synchronous_restore_throws:80};
});

check('Four instrument instances stay isolated and stale callbacks cannot survive reinitialization/deletion',()=>{
 const instances=Array.from({length:4},(_,i)=>setup(10,'instance-'+i));
 for(let i=0;i<600;i++){
  const which=integer(4),h=instances[which],others=instances.map(x=>JSON.stringify(x.values));
  call(()=>h.c.factory(integer(18)));call(()=>h.c.hit());call(()=>h.c.expanded_edit('x_a_model',integer(9)));
  h.flush();for(let j=0;j<4;j++)if(j!==which)assert.equal(JSON.stringify(instances[j].values),others[j]);
  h.clear();
 }
 for(const h of instances){
  call(()=>h.c.factory(0));call(()=>h.c.hit());const pending=[h.c.applyTask,h.c.hitTask].filter(Boolean);
  call(()=>h.c.init(10));h.flush();const state=JSON.stringify(h.values);
  for(const t of pending){call(()=>t.fn.call(t.scope));assert.equal(JSON.stringify(h.values),state);}
  settled(h);call(()=>h.c.factory(17));call(()=>h.c.hit());const retiring=[h.c.applyTask,h.c.hitTask].filter(Boolean);
  call(()=>h.c.notifydeleted());const after=JSON.stringify(h.values);
  for(const t of retiring)call(()=>t.fn.call(t.scope));assert.equal(JSON.stringify(h.values),after);assert.equal(live(h).length,0);
  assert(h.bus.every(e=>e[0]===h.c.jsarguments[1]+'-expanded-cancel-recording'||e[0]===h.c.jsarguments[1]+'-expanded-editor-command'||e[0]===h.c.jsarguments[1]+'-transport-output'||phraseStateFeedback(e,h.c.jsarguments[1])||speechContextFeedback(e,h.c.jsarguments[1])||stoppedSequenceFeedback(e,h.c.jsarguments[1])||stoppedSequenceSignal(e,h.c.jsarguments[1])));
 }
 counts.isolated_instruments=4;counts.interleaved_instance_rounds=600;return {instruments:4,rounds:600};
});

check('Stopped sequencer feedback and resets cannot authorize running, commands, unknown fields or another instance',()=>{
 const h=setup(10,'feedback-check');call(()=>h.c.init(10));settled(h);
 const event=h.bus.find(e=>stoppedSequenceFeedback(e,'feedback-check'));
 assert(event,'Actual stopped sequencer state feedback was not exercised');
 assert(!stoppedSequenceFeedback(event,'another-instance'));
 assert(!stoppedSequenceFeedback([event[0],'sequencer_start',event[2]],'feedback-check'));
 assert(!stoppedSequenceFeedback([event[0],event[1],'{invalid'],'feedback-check'));
 const original=JSON.parse(event[2]);
 const mutations=[
  s=>{s.version='0.11.0';},s=>{s.running=true;},s=>{s.step=1;},s=>{s.gate=1;},
  s=>{s.lanes[0]=.1;},s=>{s.lanes.push(0);},s=>{s.velocity=Infinity;},s=>{s.unexpected=true;},
  s=>{delete s.parameters.seq_step16_state;},s=>{s.parameters.seq_step16_pitch=109;},
  s=>{s.parameters.seq_step16_pitch=60.5;},s=>{s.parameters.seq_lane2_step16='0';},
  s=>{s.parameters.seq_lane2_step16=NaN;},s=>{s.parameters.unexpected=0;},s=>{s.enabled=!s.enabled;}
 ];
 for(const mutate of mutations){const state=plain(original);mutate(state);assert(!stoppedSequenceFeedback([event[0],event[1],JSON.stringify(state)],'feedback-check'));}
 for(const name of ['seq_active','seq_lane1','seq_lane2']){
  const reset=h.bus.find(e=>e[0]==='feedback-check-sequencer-signal'&&e[1]===name);
  assert(reset&&stoppedSequenceSignal(reset,'feedback-check'),'Actual '+name+' reset missing');
  assert(!stoppedSequenceSignal(reset,'another-instance'));
  assert(!stoppedSequenceSignal([reset[0],name,1],'feedback-check'));
  assert(!stoppedSequenceSignal([reset[0],name,0,'extra'],'feedback-check'));
 }
 assert(!stoppedSequenceSignal(['feedback-check-sequencer-signal','seq_note',0],'feedback-check'));
 assert(!stoppedSequenceSignal(['feedback-check-sequencer-signal','sequencer_start',0],'feedback-check'));
 return {stopped_state_schema_parameters_checked:spec.sequencer_parameters.length,malformed_state_mutations_rejected:mutations.length,zero_only_reset_names:3};
});

check('Every retained main sound control reaches live_edit and Expanded remains on the proxy route',()=>{
 const patch=JSON.parse(fs.readFileSync(path.join(root,'Complex_Dual_Oscillator.maxpat'),'utf8')).patcher;
 const boxes=patch.boxes.map(e=>e.box),named=Object.fromEntries(boxes.filter(b=>b.varname).map(b=>[b.varname,b]));
 const lines=patch.lines.map(e=>e.patchline),direct=(a,b)=>lines.some(l=>l.source[0]===a&&l.destination[0]===b);
 for(const key of spec.v2_parameters){const callback=boxes.find(b=>b.text==='prepend live_edit '+key);assert(callback,'Missing live callback for '+key);assert(direct(named[key].id,callback.id)&&direct(callback.id,named.controller.id),key);}
 const ex=boxes.find(b=>b.text==='r #0-expanded-edit'),pre=boxes.find(b=>b.text==='prepend expanded_edit');assert(direct(ex.id,pre.id)&&direct(pre.id,named.controller.id));
 return {main_live_callbacks:spec.v2_parameters.length,expanded_proxy_route_preserved:true};
});

const hashes=['oscillator_presets.js','instrument_spec.json','Complex_Dual_Oscillator.maxpat','source/controller_body.js','source/validate_controller.cjs','source/stress_controller.cjs'];
const report={status:'passed',scope:'Deterministic Max-control API mocks with seeded hostile scheduling; no native Max, audio or UI execution.',seed:seed>>>0,operations,counts,max_live_task_peers:maxLiveTasks,checks,fixes_verified:['Pending discrete A/B edits merge without dropping the second selection.','Continuous knobs, engine/mode and newer MIDI pitch survive older queued commits.','An obsolete failed material restore cannot discard a newer valid factory/material request.'],limits:['The material-manager API is modeled; real file decoding and native Max task scheduling require native verification.','This measures control-state correctness, not CPU, audible clicks or native memory use.'],source_sha256:Object.fromEntries(hashes.map(f=>[f,crypto.createHash('sha256').update(fs.readFileSync(path.join(root,f))).digest('hex')]))};
fs.writeFileSync(path.join(root,'verification_stress_controller.json'),JSON.stringify(report,null,2)+'\n');
console.log(JSON.stringify({status:report.status,groups:checks.length,operations,max_live_task_peers:maxLiveTasks,seed:report.seed,counts}));
