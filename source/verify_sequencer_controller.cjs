/* Adapter/data checks. Musical behavior executes from delivered Gen equations. */
const fs=require('node:fs'),path=require('node:path'),assert=require('node:assert/strict');
const {execFileSync}=require('node:child_process');
const root=path.resolve(__dirname,'..'),harness=fs.readFileSync(path.join(__dirname,'validate_controller.cjs'),'utf8');
const end=harness.indexOf('\ntest('),ms=harness.indexOf('\nfunction attachMaterialManager('),me=harness.indexOf('\ntest(',ms);
assert(end>0&&ms>end&&me>ms);
const {instrument,plain,attachMaterialManager}=new Function('require','process','__dirname',harness.slice(0,end)+harness.slice(ms,me)+'\nreturn {instrument,plain,attachMaterialManager};')(require,{argv:['node','verify_sequencer_controller.cjs',root]},__dirname);
const spec=JSON.parse(fs.readFileSync(path.join(root,'instrument_spec.json'))),frozen=JSON.parse(fs.readFileSync(path.join(__dirname,'format8_contract.json'))),sequence=JSON.parse(fs.readFileSync(path.join(__dirname,'sequencer_spec.json')));
const checks=[];function test(name,fn){fn();checks.push({name,passed:true});}
function setup(mode=1){const h=instrument().initialize(10);h.c.setControl('mode',mode);h.c.sequencer_edit('seq_enabled',1);h.flush();h.clear();return h;}
function edit(h,k,v){assert.equal(h.c.sequencer_edit(k,v),true);}
function snapshot(h){return JSON.parse(h.c.sequencer_query());}
function commands(h){return h.outputs(5).map(plain);}
function observe(h,overrides={}){const v={note:60,gate:1,trigger:0,velocity:100/127,lane1:.5,lane2:-.25,active:1,step:1,tickCount:1,phase:0,intervalSamples:6000,epoch:h.c.sequencerState.epoch,...overrides};return h.c.sequencer_telemetry(...Object.values(v));}
function project(v,keys){return Object.fromEntries(keys.map(k=>[k,v[k]]));}

test('All326 original keys/ranges/defaults/factories/targets remain frozen and106 additions start neutral',()=>{
 assert.equal(frozen.parameters.length,326);assert.equal(Object.keys(sequence.schema).length,106);assert.equal(Object.keys(spec.schema).length,432);assert.equal(spec.format,'dual-oscillator/9');assert.equal(spec.version,'0.12.0');assert.deepEqual(spec.v8_parameters,frozen.parameters);
 for(const k of frozen.parameters){assert.deepEqual(spec.schema[k],frozen.schema[k],k);assert.equal(spec.defaults[k],frozen.defaults[k],k);}assert.deepEqual(spec.factories,frozen.factories);assert.deepEqual(JSON.parse(fs.readFileSync(path.join(__dirname,'global_motion_spec.json'))).targets,frozen.global_targets);
 assert.equal(spec.defaults.seq_enabled,0);for(const n of [1,2]){assert.equal(spec.defaults['seq_lane'+n+'_target'],0);assert.equal(spec.defaults['seq_lane'+n+'_amount'],0);}
});
test('Epoch-tagged start/stop commands never alter saved values/history and restart cannot coalesce into an old epoch',()=>{
 const h=setup(),before=h.state(),undo=h.c.soundUndoStack.length;assert(h.c.sequencer_start());const epoch=h.c.sequencerState.epoch;assert.deepEqual(commands(h).at(-1),['run',1,epoch,before.note]);assert(h.c.sequencer_start());assert.equal(commands(h).filter(c=>c[0]==='run'&&c[1]===1).length,1);assert.deepEqual(h.state(),before);assert.equal(h.c.soundUndoStack.length,undo);assert(h.c.sequencer_stop());assert.deepEqual(commands(h).at(-1),['run',0,epoch+1,before.note]);assert.equal(h.values.play,0);assert.deepEqual(snapshot(h).lanes,[0,0]);assert.equal(snapshot(h).tick,0);assert.equal(snapshot(h).step,0);h.c.sequencer_start();assert(h.c.sequencerState.epoch>epoch+1);
});
test('Pulse startup arms gated mode before accepted PLAY and starts Gen before UI work; rejected PLAY leaves no running engine',()=>{
 const h=setup(2);h.c.jsarguments=['oscillator_presets.js',902];h.clear();assert(h.c.sequencer_start());
 const arm=h.events.findIndex(e=>e.kind==='outlet'&&e.outlet===5&&e.value[0]==='arm');
 const play=h.events.findIndex(e=>e.kind==='control'&&e.name==='play'&&e.type==='int'&&e.value===1);
 const run=h.events.findIndex(e=>e.kind==='outlet'&&e.outlet===5&&e.value[0]==='run'&&e.value[1]===1);
 const ui=h.events.findIndex(e=>e.kind==='named'&&String(e.bus).endsWith('-sequencer-ui')&&e.args[0]==='state');
 assert(arm>=0&&arm<play&&play<run&&run<ui);assert.equal(h.c.sequencerTransportStarting,0);
 const denied=setup(2);denied.c.transportRequest=function(){denied.values.play=0;};assert.equal(denied.c.sequencer_start(),false);assert.equal(denied.c.sequencerState.running,false);assert.equal(denied.c.sequencerTransportStarting,0);assert.equal(commands(denied).at(-1)[1],0);assert(!commands(denied).some(c=>c[0]==='run'&&c[1]===1));
});
test('Telemetry is UI-only: no widget reads, stored edits, musical signals, gate deadlines or trigger output',()=>{
 const h=setup();h.c.jsarguments=['oscillator_presets.js',902];h.c.sequencer_start();const before=h.state();h.clear();let reads=0;for(const k of spec.sequencer_parameters){const o=h.named[k],r=o.getvalueof;o.getvalueof=function(){reads++;return r.call(this);};}
 for(let n=1;n<=20;n++)assert(observe(h,{tickCount:n,step:(n-1)%16+1,phase:(n-1)%2}));assert.equal(reads,0);assert.deepEqual(h.state(),before);for(let n=0;n<7;n++)assert.equal(h.outputs(n).length,0);
 const feedback=h.events.filter(e=>e.kind==='named'&&String(e.bus).endsWith('-sequencer-ui'));assert.equal(feedback.length,20);for(const e of feedback){assert.equal(e.args[0],'progress');assert(!('parameters'in JSON.parse(e.args[1])));}assert.equal(h.c.sequencer_tick(h.c.sequencerState.epoch,125,0),false);assert.equal(h.c.sequencer_gate_off(0),false);assert.equal(h.outputs(5).length,0);
 h.named.seq_step1_pitch.message('set',79);assert.equal(snapshot(h).parameters.seq_step1_pitch,79);assert(reads>=106);
});
test('Invalid/stale/inactive telemetry cannot overwrite accepted UI state',()=>{
 const h=setup();h.c.sequencer_start();assert(observe(h));const before=snapshot(h);for(const d of [{epoch:before.epoch-1},{active:0},{note:NaN},{gate:2},{trigger:2},{velocity:-1},{lane1:1.01},{step:0},{tickCount:1.5},{phase:2},{intervalSamples:0}]){assert.equal(observe(h,d),false);assert.deepEqual(snapshot(h),before);}h.c.sequencer_stop();const stopped=snapshot(h);assert.equal(observe(h),false);assert.deepEqual(snapshot(h),stopped);
});
test('Explicit STOP/PANIC mute accepted playback before restoring Pulse mode; manual takeover keeps playback',()=>{
 for(const action of[h=>h.c.sequencer_stop(),h=>h.c.panic(),h=>h.c.transport_stop(),h=>h.named.play.message('int',0)]){
  const h=setup(2);h.c.jsarguments=['oscillator_presets.js',902];h.c.sequencer_start();h.clear();action(h);
  const mute=h.events.findIndex(e=>e.kind==='named'&&e.bus==='902-transport-output'&&e.args[0]==='int'&&e.args[1]===0);
  const stop=h.events.findIndex(e=>e.kind==='outlet'&&e.outlet===5&&e.value[0]==='run'&&e.value[1]===0);
  assert(mute>=0&&mute<stop);assert.equal(h.values.play,0);assert.equal(h.c.sequencerState.running,false);
 }
 for(const action of[h=>h.c.midi(72,93,2),h=>h.c.manual_gate(1),h=>h.c.hit()]){
  const h=setup(2);h.c.jsarguments=['oscillator_presets.js',902];h.c.sequencer_start();h.clear();action(h);
  assert(!h.events.some(e=>e.kind==='named'&&e.bus==='902-transport-output'&&e.args[1]===0));assert.equal(h.values.play,1);
  h.clear();assert.equal(h.c.sequencer_stop(),false);assert.equal(h.values.play,1);assert.equal(h.events.length,0,'A late sequence Stop cannot mute the newer manual owner');
 }
});
test('All106 canonical settings accept valid edits/writes; no JavaScript clock/deadline implementation remains',()=>{
 const h=setup();for(const[k,[lo,hi,i]]of Object.entries(sequence.schema)){const v=i?Math.round((lo+hi)/2):lo+(hi-lo)*.375;edit(h,k,v);assert.equal(h.values[k],v);}const v=h.state();v.seq_step1_pitch=76;h.c.writeValues(v,null);assert.equal(snapshot(h).parameters.seq_step1_pitch,76);const before=h.state();assert.equal(h.c.sequencer_edit('seq_step1_pitch',NaN),false);assert.equal(h.c.sequencer_edit('note',60),false);assert.deepEqual(h.state(),before);assert(commands(h).every(c=>c[0]==='run'&&c[1]===0));
 const body=fs.readFileSync(path.join(__dirname,'sequencer_body.js'),'utf8');assert(!/new\s+Task\b|scheduleOnce\s*\(|setTimeout\s*\(|setInterval\s*\(/.test(body));assert(!/sequencerClock\(['"](?:clock|period|gate|cancel|epoch)['"]/.test(body));
});
test('Armed independent lanes keep Plaits and Warps dependencies editable before playback',()=>{
 const h=setup(),id=k=>h.c.globalTargets.find(t=>t.key===k).id;h.c.setControl('engine',1);h.c.setControl('a_model',6);h.c.setControl('a_aux',1);h.c.setControl('gm_bypass',1);edit(h,'seq_enabled',0);assert.equal(h.named.a_harmonics.attributes.active,0);
 edit(h,'seq_lane1_target',id('a_aux'));edit(h,'seq_lane1_amount',-.2);assert.equal(h.named.a_harmonics.attributes.active,0);edit(h,'seq_enabled',1);assert.equal(h.named.a_harmonics.attributes.active,1);assert.equal(h.c.sequencerState.running,false);assert(h.c.motionMayMove('a_aux'));for(let i=1;i<=16;i++)assert.equal(h.values['seq_lane1_step'+i],0,'Prepared zero steps must not prevent editing');
 for(const [key,value]of[['seq_enabled',0],['seq_lane1_amount',0],['seq_lane1_target',0]]){const before=h.values[key];edit(h,key,value);assert.equal(h.named.a_harmonics.attributes.active,0,key);edit(h,key,before);assert.equal(h.named.a_harmonics.attributes.active,1,key);}
 h.c.setControl('a_model',7);h.c.setControl('a_harmonics',0);h.c.setControl('a_depth',0);edit(h,'seq_lane1_target',id('a_harmonics'));edit(h,'seq_lane1_amount',.2);assert.equal(h.named.a_timbre.attributes.active,1);assert.equal(h.named.a_morph.attributes.active,1);edit(h,'seq_enabled',0);assert.equal(h.named.a_timbre.attributes.active,0);assert.equal(h.named.a_morph.attributes.active,0);
 h.addObject('warps_freeze');h.c.setControl('algorithm',0);edit(h,'seq_enabled',1);edit(h,'seq_lane1_target',id('algorithm'));assert.equal(h.named.warps_freeze.attributes.ignoreclick,0);assert.equal(h.named.warps_pre_gain.attributes.ignoreclick,0);edit(h,'seq_lane1_amount',0);assert.equal(h.named.warps_freeze.attributes.ignoreclick,1);assert.equal(h.named.warps_pre_gain.attributes.ignoreclick,1);
 h.c.setControl('wet',1);assert(h.named.balance.attributes.hint.includes('inaudible'));edit(h,'seq_lane1_target',id('wet'));edit(h,'seq_lane1_amount',-.2);assert(!h.named.balance.attributes.hint.includes('inaudible'));assert(!h.named.width.attributes.hint.includes('inaudible'));edit(h,'seq_enabled',0);assert(h.named.balance.attributes.hint.includes('inaudible'));
 h.addObject('a_speech_live_note');edit(h,'seq_lane1_target',id('a_morph'));edit(h,'seq_lane1_amount',.2);h.c.setControl('a_speech_words',1);h.c.setControl('a_harmonics',h.c.speechCatalog.banks[0].harmonics);edit(h,'seq_enabled',1);assert(h.values.a_speech_live_note.includes('word motion active'));edit(h,'seq_enabled',0);assert(!h.values.a_speech_live_note.includes('word motion active'));
});
test('Drone stays Drone and Keys/Pulse use gated articulation without changing saved mode',()=>{
 for(const mode of [0,1,2]){const h=setup(mode);h.c.sequencer_start();assert.equal(h.values.mode,mode);assert.equal(h.c.performanceMode(),mode===0?0:1);assert.equal(snapshot(h).articulation,mode===0?'Drone':'Gated');h.c.sequencer_stop();assert.equal(h.c.performanceMode(),mode);}
});
test('Occupied sources/materials/auditions refuse start; manual MIDI/HOLD/HIT takeover preserves accepted playback',()=>{
 for(const action of [h=>h.c.midi(60,100,1),h=>h.c.manual_gate(1),h=>h.c.hit(),h=>h.c.external_input(1),h=>{h.c.transitionPhase='waiting';},h=>{h.c.frameAudition={token:'real-editor'};},h=>{h.c.speechPhraseRunning=true;}]){const h=setup();action(h);assert.equal(h.c.sequencer_start(),false);assert.equal(h.c.sequencerState.running,false);assert(!commands(h).some(c=>c[1]===1));}const busy=setup(),m=attachMaterialManager(busy);m.g.busy=true;assert.equal(busy.c.sequencer_start(),false);
 for(const action of [h=>h.c.midi(72,93,2),h=>h.c.manual_gate(1),h=>h.c.hit()]){const h=setup();h.c.sequencer_start();const epoch=h.c.sequencerState.epoch;observe(h);action(h);assert.equal(h.c.sequencerState.running,false);assert.equal(h.values.play,1);assert.equal(h.last(2),1);assert.equal(observe(h,{epoch}),false);assert.deepEqual(snapshot(h).lanes,[0,0]);}
});
test('Stop/Panic/disable/replacement stop native playback and old callbacks cannot revive it',()=>{
 for(const action of [h=>h.c.sequencer_stop(),h=>h.c.panic(),h=>h.c.transport_stop(),h=>h.c.external_input(1),h=>edit(h,'seq_enabled',0),h=>{h.c.factory(0);h.flush();}]){const h=setup();h.c.sequencer_start();const epoch=h.c.sequencerState.epoch;observe(h);action(h);assert.equal(h.c.sequencerState.running,false);assert(commands(h).some(c=>c[0]==='run'&&c[1]===0&&c[2]>epoch));assert.equal(observe(h,{epoch}),false);assert.equal(h.c.sequencer_tick(epoch),false);assert.equal(h.c.sequencer_gate_off(0),false);}
});
test('Every original current/scene field migrates exactly and old format8 cannot inject future sequence fields',()=>{
 const h=setup(),v={};for(const[k,[lo,hi,i]]of Object.entries(frozen.schema))v[k]=i?Math.round((lo+hi)/2):lo+(hi-lo)*.317;const a=plain(v),b=plain(v);a.note=51;b.note=80;for(const x of[v,a,b]){x.seq_enabled=1;x.seq_lane1_target=1;x.seq_tempo='future';}h.loadDocument({format:'dual-oscillator/8',parameters:v,scene_a:a,scene_b:b});h.flush();assert.deepEqual(project(h.state(),frozen.parameters),project(v,frozen.parameters));assert.deepEqual(project(h.scenes().a,frozen.parameters),project(a,frozen.parameters));assert.deepEqual(project(h.scenes().b,frozen.parameters),project(b,frozen.parameters));for(const x of[h.state(),h.scenes().a,h.scenes().b])assert.deepEqual(project(x,spec.sequencer_parameters),sequence.defaults);assert.equal(h.c.sequencerState.running,false);assert.equal(h.values.play,0);
});
test('Incomplete old/new scenes reject atomically; complete pattern/scenes/Undo round-trip stopped',()=>{
 const h=setup(),before=h.state(),old=project(before,frozen.parameters);for(const field of['parameters','scene_a','scene_b']){const d={format:'dual-oscillator/8',parameters:plain(old),scene_a:plain(old),scene_b:plain(old)};delete d[field].gm_route16_amount;h.loadDocument(d);h.flush();assert.deepEqual(h.state(),before);assert.match(h.last(1),/Missing version 8 parameter/);const cur={format:spec.format,parameters:plain(before),scene_a:plain(before),scene_b:plain(before)};delete cur[field].seq_lane2_step16;h.loadDocument(cur);h.flush();assert.deepEqual(h.state(),before);assert.match(h.last(1),/Missing parameter: seq_lane2_step16/);}
 edit(h,'seq_lane2_step16',-.73);edit(h,'seq_step16_state',2);h.flush();h.c.capture_scene(0);edit(h,'seq_lane1_amount',.64);h.flush();h.c.capture_scene(1);const state=h.state(),scenes=h.scenes();h.c.sequencer_start();observe(h);h.c.save_to('sequence.json');const saved=JSON.parse(h.files['sequence.json']);assert.equal(saved.format,'dual-oscillator/9');assert.deepEqual(saved.parameters,state);assert(!('sequencerState'in saved));h.c.load_from('sequence.json');h.flush();assert.deepEqual(h.state(),state);assert.deepEqual(h.scenes(),scenes);assert.equal(h.c.sequencerState.running,false);edit(h,'seq_step2_pitch',74);h.flush();h.c.undo_sound();h.flush();assert.equal(h.values.seq_step2_pitch,state.seq_step2_pitch);h.c.redo_sound();h.flush();assert.equal(h.values.seq_step2_pitch,74);assert.equal(h.c.sequencerState.running,false);
});
test('Perform preserves waveform scope5/history; telemetry observation history is bounded',()=>{
 const h=setup();h.values.view=5;h.addObject('test_engine_control');h.addObject('test_perform_panel');h.c.register_page(3,'test_engine_control');h.c.register_page(4,'test_perform_panel');const before=h.state(),undo=h.c.soundUndoStack.length,page=h.c.currentPage;h.c.panel_view(1);assert.equal(h.named.test_engine_control.hidden,true);assert.equal(h.named.test_perform_panel.hidden,false);h.c.panel_view(0);assert.equal(h.c.panelView,0);assert.equal(h.values.view,5);assert.equal(h.c.currentPage,page);assert.deepEqual(h.state(),before);assert.equal(h.c.soundUndoStack.length,undo);h.c.sequencer_start();for(let n=1;n<=400;n++)observe(h,{tickCount:n,step:(n-1)%16+1,phase:(n-1)%2});assert.equal(snapshot(h).events.length,256);
});
test('Serialized native host sends all106 settings to12-output Gen and polls telemetry without a JS musical clock',()=>{
 const script="import json,sys;sys.path.insert(0,'source');from patch_build import Patch;import sequencer_host as s;p=Patch();c=p.obj('js oscillator_presets.js #0',outs=7);controls={k:p.obj('f 0.') for k in ['mode','note']+list(json.load(open('source/sequencer_spec.json'))['schema'])};s.SequencerHost(p,c,controls);print(json.dumps({'boxes':p.boxes,'lines':p.lines}))";
 const g=JSON.parse(execFileSync('python3',['-c',script],{cwd:root,encoding:'utf8'})),boxes=g.boxes.map(e=>e.box),named=Object.fromEntries(boxes.filter(b=>b.varname).map(b=>[b.varname,b])),names=boxes.map(b=>b.varname).filter(Boolean);assert.equal(new Set(names).size,names.length);assert(named.sequencer_audio_core.text.startsWith('gen~ sequencer_core'));assert.equal(named.sequencer_audio_core.numoutlets,12);assert(!boxes.some(b=>/^metro |^delay /.test(b.text||'')));for(const k of spec.sequencer_parameters)assert(boxes.some(b=>b.text==='prepend '+k),k);assert(boxes.some(b=>b.text==='prepend sequencer_telemetry'));
});
console.log(JSON.stringify({version:'0.12.0',scope:'deterministic command/UI adapter and host graph; exact musical state/deadlines execute from delivered Gen source in the DSP suite',checks,passed:checks.length,failed:0},null,2));
