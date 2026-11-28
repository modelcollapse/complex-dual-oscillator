/* Delivered ES5 materials under deterministic Max API mocks. Native UI/audio
 * and the parent's transport authority are verified separately.
 */
const fs=require('node:fs'),path=require('node:path'),Module=require('node:module');
const assert=require('node:assert/strict');
const portableMaterial=require('./material_bundle_fixture.cjs');
const filename=path.join(__dirname,'verify_materials.cjs');
const harness=fs.readFileSync(filename,'utf8');
const boundary=harness.indexOf('const e=environment(),c=e.context;');
assert(boundary>0);
const m=new Module(filename,module);m.filename=filename;m.paths=Module._nodeModulePaths(__dirname);
m._compile(harness.slice(0,boundary)+'\nmodule.exports=environment;\n',filename);
const environment=m.exports,checks=[];
const plain=x=>JSON.parse(JSON.stringify(x));
function test(name,fn){fn();checks.push(name);}
function ready(){const e=environment();e.context.init();e.flush();e.events.length=0;return e;}
function tx(e){return e.events.filter(x=>x.type==='send'&&x.name==='1234-material-transport');}
function draw(e,values){e.ui.mat_points=e.into(values);e.context.draft_points(...values);}
const wave=Array.from({length:128},(_,i)=>.6*Math.sin(2*Math.PI*i/128)+.2*Math.cos(6*Math.PI*i/128));

test('Begin precedes mute and writes; success follows ready and completed buffers',()=>{
 const e=ready(),c=e.context;draw(e,wave);c.edit('apply_draw','listen');
 const begin=tx(e)[0];assert.deepEqual(begin.values,['material_begin',2,'listen']);
 assert(e.events.indexOf(begin)<e.events.findIndex(x=>x.type==='send'&&x.name==='1234-expanded-mute'));
 assert.equal(tx(e).length,1);e.advance(59);assert(!e.events.some(x=>x.type==='poke'));
 e.flush();assert.deepEqual(tx(e).map(x=>x.values[0]),['material_begin','material_success']);
 const end=e.events.indexOf(tx(e)[1]);
 assert(e.events.findIndex(x=>x.type==='send'&&x.values[0]==='x_ready'&&x.values[1]===1)<end);
 assert(e.events.findIndex(x=>x.type==='outlet'&&x.n===2&&x.values[0]==='ready'&&x.values[1]===1)<end);
 assert.equal(c.assets.busy,0);assert.equal(c.assets.undo_count,1);assert.equal(e.ui.wave_edit_status,'Applied');
});
test('Invalid Listen requests do not arm a later edit; each accepted token is unique',()=>{
 const e=ready(),c=e.context;c.edit('frame_count','listen',0);c.edit('unknown','listen');
 assert.equal(tx(e).length,0);c.frame_count(2);e.flush();
 assert.equal(tx(e)[0].values[2],'keep');c.edit('frame_count','keep',3);e.flush();
 const tokens=tx(e).filter(x=>x.values[0]==='material_begin').map(x=>x.values[1]);
 assert.deepEqual(tokens,[2,3]);
});
test('Unchanged controls do not create a dirty draft or a no-op Apply transaction',()=>{
 const e=ready(),c=e.context;c.draft_points(...plain(e.ui.mat_points));c.draft_partial('ratio',1);
 assert.equal(c.assets.wave_dirty,0);assert.equal(c.assets.partial_dirty,0);
 c.edit('apply_draw','listen');c.edit('apply_partial','listen');assert.equal(tx(e).length,0);
});
test('Wave/partial drafts survive side/frame/partial navigation and unrelated commits',()=>{
 const e=ready(),c=e.context;draw(e,wave);e.ui.mat_ratio=2.25;c.draft_partial('ratio',2.25);
 c.select_partial(3);assert.deepEqual(plain(e.ui.mat_points),wave);
 c.select_frame(1);draw(e,wave.map(v=>v*.5));c.select_side(1);draw(e,wave.map(v=>-v));
 c.set_partial(7,3,.4,.2,-.3);e.flush();c.select_side(0);c.select_frame(0);c.select_partial(0);
 assert.deepEqual(plain(e.ui.mat_points),wave);assert.equal(e.ui.mat_ratio,2.25);
 assert.equal(e.ui.wave_edit_status,'Modified · not applied');assert.equal(e.ui.partial_edit_status,'Modified · not applied');
 assert.equal(c.assets.wave_dirty,1);assert.equal(c.assets.partial_dirty,1);
 c.edit('apply_partial','keep');e.flush();assert.equal(e.ui.partial_edit_status,'Applied');assert.equal(c.assets.partial_dirty,0);
 assert.deepEqual(plain(e.ui.mat_points),wave);assert.equal(e.ui.wave_edit_status,'Modified · not applied');
 c.edit('apply_draw','keep');e.flush();assert.equal(e.ui.wave_edit_status,'Applied');assert.equal(c.assets.wave_dirty,0);
 c.select_frame(1);assert.deepEqual(plain(e.ui.mat_points),wave.map(v=>v*.5));
 c.select_side(1);c.select_frame(1);assert.deepEqual(plain(e.ui.mat_points),wave.map(v=>-v));
});
test('Navigation fallback captures unwired controls and Revert affects only selected draft',()=>{
 const e=ready(),c=e.context;e.ui.mat_points=e.into(wave);e.ui.mat_pan=.7;
 c.select_frame(2);c.select_frame(0);assert.deepEqual(plain(e.ui.mat_points),wave);assert.equal(e.ui.mat_pan,.7);
 c.revert_wave();assert.notDeepEqual(plain(e.ui.mat_points),wave);assert.equal(e.ui.mat_pan,.7);
 c.revert_partial();assert.equal(e.ui.mat_pan,0);
});
test('An edit made during Apply remains dirty after the older draft commits',()=>{
 const e=ready(),c=e.context;draw(e,wave);c.edit('apply_draw','keep');
 const newer=wave.map(v=>v*.4);draw(e,newer);e.flush();
 assert.deepEqual(plain(e.ui.mat_points),newer);assert.equal(e.ui.wave_edit_status,'Modified · not applied');
 assert(!plain(c.material).sides[0].frames[0].every((v,i)=>v===newer[i]));
});
test('Undo/Redo restore exact committed material, retain drafts, and bound history',()=>{
 const e=ready(),c=e.context,before=c.snapshot();c.set_partial(0,3,.2,.4,.5);e.flush();const after=c.snapshot();
 draw(e,wave);c.undo();e.flush();assert.equal(c.snapshot(),before);assert.deepEqual(plain(e.ui.mat_points),wave);
 c.redo();e.flush();assert.equal(c.snapshot(),after);assert.equal(c.assets.redo_count,0);
 c.undo();e.flush();c.set_partial(0,0,.2,.4,.5);assert.equal(c.assets.redo_count,1);
 c.set_partial(0,4,.2,.4,.5);e.flush();assert.equal(c.assets.redo_count,0);
 for(let i=0;i<20;i++){c.set_partial(0,1+i,.2,.4,.5);e.flush();}
 assert.equal(c.assets.undo_count,16);assert.equal(c.undoStates.length,16);
});
test('Async imports carry their own policy and undo restores cached source audio and metadata',()=>{
 const e=ready(),c=e.context,before=c.snapshot(),audio=e.buffers['1234-sourceA'].channels[0].slice();
 e.files['/new.wav']={audio:{sr:44100,channels:[Array.from({length:441},(_,i)=>.2*Math.cos(i*.1))]}};
 c.edit('source_file','listen','/new.wav');assert.equal(tx(e)[0].values[2],'listen');e.flush();
 assert.equal(tx(e).filter(x=>x.values[0]==='material_begin').length,1);
 assert.equal(tx(e).filter(x=>x.values[0]==='material_success').length,1);
 assert.equal(c.material.sides[0].source.sample_rate,44100);const imported=c.snapshot();
 c.undo();e.flush();assert.equal(c.snapshot(),before);assert.deepEqual(e.buffers['1234-sourceA'].channels[0],audio);
 c.redo();e.flush();assert.equal(c.snapshot(),imported);assert.equal(e.buffers['1234-sourceA'].channels[0].length,441);
});
test('Fresh-cache saved WAV restoration reads all frames even when native import retains its original allocation',()=>{
 const e=ready(),c=e.context,before=plain(c.material);
 draw(e,wave);c.draft_partial('ratio',2.25);const unfinished=c.draft_snapshot();
 const saved=portableMaterial(e,'/sounds/fresh.json',c.snapshot());
 assert.equal(c.draft_snapshot(),unfinished,'Saving must retain the unfinished wave and partial edits');
 const resolved=c.resolve_state(saved,'/sounds/fresh.json');
 c.audioCache={};const staging=c.buffer('sourceImport');staging.send('sizeinsamps',48,1);
 const original=staging.send;staging.send=function(message,...args){
  if(message==='import'){const t=new c.Task(()=>c.source_import_ready(),null);t.schedule(20);return;}
  return original.call(this,message,...args);
 };
 c.restore_state(resolved);e.flush();assert.equal(c.assets.restore_status,'success',c.assets.restore_error);
 assert.equal(c.draft_snapshot(),unfinished,'Fresh-cache restoration must also retain unfinished edits');
 for(let side=0;side<2;side++){
  const letter=side?'B':'A';assert.equal(c.material.sides[side].source.frames,48000);
  assert.equal(c.material.sides[side].source.sample_rate,48000);
  assert.equal(e.buffers['1234-source'+letter].channels[0].length,48000);
  assert.deepEqual(plain(c.material.sides[side].frames),before.sides[side].frames);
 }
});
test('Bounded source/table reads preserve header sample rates, fractional durations and the two-channel limit',()=>{
 const e=ready(),c=e.context,staging=c.buffer('sourceImport');staging.send('sizeinsamps',48,1);
 const length=staging.length;staging.length=function(){return Math.round(length.call(this));};
 e.files['/fractional.wav']={audio:{sr:44100,channels:[
  Array.from({length:4411},(_,i)=>.8*Math.sin(i*.07)),
  Array.from({length:4411},(_,i)=>.4*Math.sin(i*.07)),Array(4411).fill(4)]}};
 c.edit('source_file','listen','/fractional.wav');e.flush();
 assert.equal(c.material.sides[0].source.frames,4411);assert.equal(c.material.sides[0].source.sample_rate,44100);
 assert.equal(e.buffers['1234-sourceImport'].channels.length,2);
 assert(Math.abs(e.buffers['1234-sourceA'].channels[0][25]-.6*Math.sin(25*.07))<1e-12);
 e.ui.mat_import_size=12000;e.ui.mat_import_frames=4;
 e.files['/four-frames.wav']={audio:{sr:48000,channels:[Array.from({length:48000},(_,i)=>.5*Math.sin(2*Math.PI*i/12000))]}};
 c.edit('import_table','keep','/four-frames.wav');e.flush();
 assert.equal(e.buffers['1234-tableImport'].channels[0].length,48000);
 assert.equal(c.material.sides[0].frames.length,4);
 assert(c.material.sides[0].frames.every(frame=>frame.length===2048&&frame.some(v=>Math.abs(v)>.9)));
});
test('Native write failure rolls back buffers without history or success',()=>{
 const e=ready(),c=e.context,before=c.snapshot(),original=c.buffer('partialA').poke;
 let once=true;c.buffer('partialA').poke=function(...args){if(once){once=false;throw Error('Injected native write failure');}return original.apply(this,args);};
 c.edit('set_partial','listen',0,2,.7,0,0);e.flush();
 assert.equal(c.snapshot(),before);assert.equal(c.assets.undo_count,0);
 assert.deepEqual(tx(e).map(x=>x.values[0]),['material_begin','material_failure']);
 assert.equal(e.buffers['1234-partialA'].channels[0][0],1);
});
test('Final UI/parameter/ready/status callback failures restore logical state, Redo and consumed drafts',()=>{
 for(const phase of ['ui','parameter','ready','status']){
  const e=ready(),c=e.context;c.set_partial(0,2,.5,0,0);e.flush();c.undo();e.flush();
  const before=c.snapshot();assert.equal(c.assets.redo_count,1);
  draw(e,wave);e.ui.mat_ratio=3;c.draft_partial('ratio',3);
  const newer=wave.map(v=>v*.35);let fired=false;
  const inject=()=>{fired=true;draw(e,newer);throw Error('Injected final '+phase+' callback failure');};
  if(phase==='ui'){
   const original=c.refreshUI;c.refreshUI=function(){if(!fired&&c.material.sides[0].partials[0][0]===3)inject();return original();};
  }else if(phase==='parameter'){
   const original=c.messnamed;c.messnamed=function(...args){original(...args);if(!fired&&args[0]==='1234-expanded-params'&&args[1]==='x_ready'&&args[2]===1)inject();};
  }else if(phase==='ready'){
   const original=c.outlet;c.outlet=function(...args){original(...args);if(!fired&&args[0]===2&&args[1]==='ready'&&args[2]===1)inject();};
  }else{
   const original=c.status;c.status=function(message){if(!fired&&message==='Partial applied.')inject();return original(message);};
  }
  e.events.length=0;c.edit('apply_partial','listen');e.flush();assert(fired);
  assert.equal(c.snapshot(),before,phase);assert.equal(c.assets.undo_count,0,phase);assert.equal(c.assets.redo_count,1,phase);
  assert.equal(e.buffers['1234-partialA'].channels[0][0],1,phase);
  assert.deepEqual(plain(e.ui.mat_points),newer,phase);assert.equal(c.assets.wave_dirty,1,phase);
  assert.equal(e.ui.mat_ratio,3,phase);assert.equal(c.assets.partial_dirty,1,phase);
  assert.deepEqual(tx(e).map(x=>x.values[0]),['material_begin','material_failure'],phase);
 }
});
test('A failed final activation during Undo leaves its history entry available',()=>{
 const e=ready(),c=e.context;c.set_partial(0,2,.5,0,0);e.flush();const before=c.snapshot();
 const original=c.status;let fired=false;c.status=function(message){if(!fired&&String(message).startsWith('Undid:')){fired=true;throw Error('Injected Undo activation failure');}return original(message);};
 e.events.length=0;c.undo();e.flush();assert(fired);assert.equal(c.snapshot(),before);
 assert.equal(c.assets.undo_count,1);assert.equal(c.assets.redo_count,0);
 assert.deepEqual(tx(e).map(x=>x.values[0]),['material_begin','material_failure']);
 c.undo();e.flush();assert.equal(c.material.sides[0].partials[0][0],1);assert.equal(c.assets.redo_count,1);
});
test('Decoder timeout never succeeds or enters history, and late completion is isolated',()=>{
 const e=ready(),c=e.context,before=c.snapshot();
 e.files['/slow.wav']={audio:{sr:48000,channels:[Array(128).fill(.2)]}};
 const b=c.buffer('sourceImport'),original=b.send;b.send=function(message,...args){if(message!=='import'&&message!=='read')return original.call(this,message,...args);};
 c.edit('source_file','listen','/slow.wav');e.advance(15001);
 assert.equal(c.snapshot(),before);assert.equal(c.assets.undo_count,0);
 assert.deepEqual(tx(e).map(x=>x.values[0]),['material_begin','material_failure']);
 c.source_import_ready();assert.equal(tx(e).length,2);
});
test('Host restores retain drafts; recording cancellation is a terminal none-policy failure',()=>{
 const e=ready(),c=e.context,before=c.snapshot();draw(e,wave);
 c.restore_state(before);e.flush();assert.deepEqual(plain(e.ui.mat_points),wave);
 assert.equal(tx(e)[0].values[2],'none');
 e.events.length=0;assert(c.begin_recording(0,48000));c.cancel_recording();
 assert.deepEqual(tx(e).map(x=>x.values[0]),['material_begin','material_failure']);assert.equal(tx(e)[0].values[2],'none');
 const exported=c.draft_snapshot(),fresh=ready();fresh.context.restore_drafts(exported);
 assert.deepEqual(plain(fresh.ui.mat_points),wave);
});
test('Explicit workspace draft replacement removes current-only keys and restores every saved value with fresh revisions',()=>{
 const e=ready(),c=e.context;draw(e,wave);c.draft_partial('ratio',2.25);
 c.select_side(1);c.select_frame(3);draw(e,wave.map(v=>v*.5));c.select_partial(7);c.draft_partial('pan',-.35);
 const saved=JSON.parse(c.draft_snapshot()),applied=c.snapshot(),history=[c.assets.undo_count,c.assets.redo_count];
 c.select_side(0);c.select_frame(0);draw(e,wave.map(v=>-v));const obsolete=c.draftMarker('wave','0:0');
 c.select_frame(6);draw(e,wave.map(v=>v*.2));c.select_partial(12);c.draft_partial('ratio',6.5);
 const priorSerial=c.draftSerial;c.replace_drafts(JSON.stringify(saved));
 const actual=JSON.parse(c.draft_snapshot());
 for(const kind of ['waves','partials']){
  assert.deepEqual(Object.keys(actual[kind]).sort(),Object.keys(saved[kind]).sort());
  for(const key of Object.keys(saved[kind])){assert.deepEqual(actual[kind][key].values,saved[kind][key].values);assert(actual[kind][key].revision>priorSerial);}
 }
 assert(!Object.hasOwn(actual.waves,'0:6'));assert(!Object.hasOwn(actual.partials,'0:12'));
 c.clearAppliedDraft(obsolete);assert.deepEqual(JSON.parse(c.draft_snapshot()).waves['0:0'].values,wave,'An old Apply marker must not clear recovered content');
 c.select_side(0);c.select_frame(0);c.select_partial(0);assert.deepEqual(plain(e.ui.mat_points),wave);assert.equal(e.ui.mat_ratio,2.25);
 assert.equal(c.snapshot(),applied);assert.deepEqual([c.assets.undo_count,c.assets.redo_count],history);
});
test('Invalid or busy workspace draft replacement leaves all current maps and displayed edits untouched',()=>{
 const e=ready(),c=e.context;draw(e,wave);c.draft_partial('pan',.4);const before=c.draft_snapshot(),serial=c.draftSerial;
 const invalids=[{}, {waves:[],partials:{}},{waves:{'2:0':{values:wave}},partials:{}},{waves:{'0:0':{values:wave}},partials:{'1:5':{values:[2,.3,.1,9]}}},{waves:{'0:0':{values:wave.map((v,i)=>i===12?'0.1':v)}},partials:{}}];
 for(const invalid of invalids){assert.throws(()=>c.replace_drafts(JSON.stringify(invalid)));assert.equal(c.draft_snapshot(),before);assert.equal(c.draftSerial,serial);assert.deepEqual(plain(e.ui.mat_points),wave);}
 c.assets.busy=1;assert.throws(()=>c.replace_drafts(JSON.stringify({waves:{},partials:{}})));c.assets.busy=0;assert.equal(c.draft_snapshot(),before);
 c.replace_drafts(JSON.stringify({waves:{},partials:{}}));assert.deepEqual(JSON.parse(c.draft_snapshot()),{waves:{},partials:{}});assert.equal(c.assets.wave_dirty,0);assert.equal(c.assets.partial_dirty,0);
});
test('Spectrum capture requires advancing audio, commits stored values, and supports Undo',()=>{
 const e=ready(),c=e.context,before=c.snapshot();
 c.edit('capture_spectrum','listen',0,2);assert.equal(tx(e).length,0);
 c.audio_clock(1,48000);c.edit('capture_spectrum','listen',0,2);e.advance(60);
 e.buffers['1234-spectralA'].channels[0][65]=.72;c.audio_clock(2,48000);e.flush();
 assert.equal(c.material.sides[0].spectra[65],.72);assert.equal(c.assets.undo_count,1);
 assert.deepEqual(tx(e).map(x=>x.values[0]),['material_begin','material_success']);
 c.undo();e.flush();assert.equal(c.snapshot(),before);
 e.events.length=0;c.audio_clock(3,48000);c.edit('capture_spectrum','listen',0,2);e.flush();
 assert.deepEqual(tx(e).map(x=>x.values[0]),['material_begin','material_failure']);
 assert.equal(c.snapshot(),before);assert.equal(c.captureCounters[0],1);
});
test('Thumbnail bank exposes starter waves, selected drafts and actual custom contents through Undo and side changes',()=>{
 const e=ready(),c=e.context,commands=[],original=c.patcher.getnamed;
 c.patcher.getnamed=function(name){return name==='wave_bank_thumbnails'?{message(...args){commands.push(plain(args));}}:original(name);};
 const capture=()=>{commands.length=0;c.refreshUI();return commands.slice();};
 let list=capture();assert.deepEqual(list[0],['begin_bank','Starter bank · 8 frames',8,0]);
 assert.equal(list.filter(x=>x[0]==='wave').length,8);assert.equal(list.at(-1)[0],'end_bank');
 for(let i=0;i<8;i++){
  const shown=list.find(x=>x[0]==='wave'&&x[1]===i);assert.equal(shown.length,67);assert.equal(shown[2],0);
  assert.deepEqual(shown.slice(3),plain(c.resampleCycle(c.material.sides[0].frames[i],64)));
 }
 draw(e,wave);list=capture();assert(list[0][1].includes('edits pending'));
 assert.equal(list.find(x=>x[0]==='wave'&&x[1]===0)[2],1);
 assert.deepEqual(list.find(x=>x[0]==='wave'&&x[1]===0).slice(3),plain(c.resampleCycle(e.into(wave),64)));
 const before=c.snapshot(),events=e.events.length;c.select_frame(3);c.select_frame(0);
 assert.equal(c.snapshot(),before);assert.deepEqual(plain(e.ui.mat_points),wave);
 assert(!e.events.slice(events).some(x=>x.type==='poke'||x.type==='send'));
 c.edit('apply_draw','keep');e.flush();list=capture();assert.equal(list[0][1],'Custom bank · 8 frames');
 assert.equal(list.find(x=>x[0]==='wave'&&x[1]===0)[2],0);
 c.undo();e.flush();assert.equal(capture()[0][1],'Starter bank · 8 frames');
 c.redo();e.flush();assert.equal(capture()[0][1],'Custom bank · 8 frames');
 c.select_side(1);assert.equal(capture()[0][1],'Starter bank · 8 frames');
 c.frame_count(32);e.flush();c.select_frame(31);list=capture();
 assert.deepEqual(list[0],['begin_bank','Custom bank · 32 frames',32,31]);
 assert.equal(list.filter(x=>x[0]==='wave').length,32);
 c.frame_count(1);e.flush();list=capture();assert.deepEqual(list[0],['begin_bank','Custom bank · 1 frame',1,0]);
});
console.log(JSON.stringify({status:'passed',groups:checks.length,checks,native_max_executed:false}));
