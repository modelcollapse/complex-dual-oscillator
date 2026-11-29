'use strict';
/* State/transport tests; native word identity is verified separately in Max. */
const fs=require('fs'),path=require('path'),assert=require('assert/strict'),vm=require('vm');
const root=path.resolve(__dirname,'..'),source=fs.readFileSync(path.join(__dirname,'validate_controller.cjs'),'utf8');
const boundary=source.indexOf('\ntest(');
const {instrument,plain}=new Function('require','process','__dirname',source.slice(0,boundary)+'\nreturn {instrument,plain};')(require,{argv:['node','verify_speech_phrases.cjs',root]},__dirname);
const checks=[];
function check(name,fn){fn();checks.push({name,passed:true});}
function setup(){
 const h=instrument().initialize(10),values=h.state();
 Object.assign(values,{engine:1,mode:1,a_model:7,a_speech_words:1,a_depth:0,a_timbre:.5,a_speech_speed:0,b_model:0,gm_bypass:0,c_sustain:1});
 h.c.writeValues(h.c.validate(values));h.flush();h.c.transport_stop();h.clear();return h;
}
function words(h){return plain(h.c.speechPhraseEvents).filter(e=>e.event==='word');}
check('Phrase window has one real host inlet and a valid parent pcontrol opening route',()=>{
 const companion=JSON.parse(fs.readFileSync(path.join(root,'Speech_Phrases.maxpat'),'utf8')).patcher;
 const main=JSON.parse(fs.readFileSync(path.join(root,'Complex_Dual_Oscillator.maxpat'),'utf8')).patcher;
 const boxes=companion.boxes.map(e=>e.box),lines=companion.lines.map(e=>e.patchline);
 const inlets=boxes.filter(b=>b.maxclass==='inlet'),ui=boxes.find(b=>b.varname==='speech_phrase_ui');
 assert.equal(inlets.length,1,'pcontrol requires a real inlet on the companion object');
 assert.equal(inlets[0].varname,'host_commands');assert.equal(inlets[0].numinlets,0);assert.equal(inlets[0].numoutlets,1);
 assert.equal(boxes.filter(b=>b.maxclass==='outlet').length,0);assert.equal(ui.text,'js speech_phrase_ui.js #1');
 assert(lines.some(l=>l.source[0]===inlets[0].id&&l.source[1]===0&&l.destination[0]===ui.id&&l.destination[1]===0));
 const parentBoxes=main.boxes.map(e=>e.box),parentLines=main.lines.map(e=>e.patchline),named=n=>parentBoxes.find(b=>b.varname===n);
 const window=named('speech_phrases'),control=named('speech_phrase_pcontrol'),receive=named('speech_phrase_open_receive');
 assert.equal(window.text,'Speech_Phrases #0');assert.equal(window.numinlets,inlets.length);assert.equal(window.numoutlets,0);
 assert.equal(control.text,'pcontrol');assert.equal(receive.text,'r #0-speech-phrase-open');
 assert(parentLines.some(l=>l.source[0]===control.id&&l.source[1]===0&&l.destination[0]===window.id&&l.destination[1]===0));
 const open=parentBoxes.filter(b=>b.maxclass==='message'&&b.text==='open').find(b=>parentLines.some(l=>l.source[0]===b.id&&l.destination[0]===control.id&&l.destination[1]===0));
 assert(open,'Existing native open message must reach pcontrol');
 assert(parentLines.some(l=>l.source[0]===receive.id&&l.source[1]===0&&l.destination[0]===open.id&&l.destination[1]===0));
});
check('All92 words have unique addressable IDs and parser aliases are explicit',()=>{
 const h=setup();for(let id=0;id<92;id++){const w=h.c.speechPhraseFlatWord(id);assert(w);assert.equal(w.id,id);assert.deepEqual(plain(h.c.speechPhraseParse(w.word.name)),[id]);}
 assert.deepEqual(plain(h.c.speechPhraseParse('Analog, Filter! X-ray 0 JULIETT -')),[70,76,67,7,53,-1]);
 assert.throws(()=>h.c.speechPhraseParse('the new word'),/Outside the built-in/);
 assert.throws(()=>h.c.speechPhraseParse(Array(17).fill('red').join(' ')),/1–16/);
 assert.throws(()=>h.c.speechPhraseParse('- -'),/at least one/);
});
check('Unsupported text and excess-length drafts preserve every saved sound parameter',()=>{
 const h=setup(),before=h.state();h.c.speech_phrase_draft('an arbitrary sentence');assert.equal(h.c.speech_phrase_apply(),false);assert.deepEqual(h.state(),before);assert(h.c.speechPhraseDraftDirty);
 const prior=h.c.speechPhraseDraft;assert.equal(h.c.speech_phrase_draft('x'.repeat(513)),false);assert.equal(h.c.speechPhraseDraft,prior);assert.deepEqual(h.state(),before);
 assert.equal(h.c.speech_phrase_play(),false);assert.equal(h.values.play,0);
});
check('Applying a phrase is one Undo edit and its parameters survive sound serialization',()=>{
 const h=setup(),before=h.state();h.c.speech_phrase_draft('red - blue');assert.equal(h.c.speech_phrase_apply(),true);h.flush();
 assert.equal(h.values.sp_phrase_length,3);assert.equal(h.values.sp_phrase_word1,0);assert.equal(h.values.sp_phrase_word2,-1);assert.equal(h.values.sp_phrase_word3,4);assert.equal(h.values.sp_phrase_word4,-1);
 assert.equal(h.values.play,0);const doc=h.document();assert.equal(doc.format,'dual-oscillator/7');assert.equal(doc.parameters.sp_phrase_word3,4);
 h.c.undo_sound();h.flush();assert.deepEqual(h.state(),before);h.c.redo_sound();h.flush();assert.equal(h.values.sp_phrase_word3,4);
});
check('A pending phrase apply rejects newer numeric edits and preserves its Undo boundary',()=>{
 const h=setup(),before=h.state();h.c.speech_phrase_draft('red blue');h.c.speech_phrase_apply();
 const pending=plain(h.c.pendingValues),draft=h.c.speechPhraseDraft,dirty=h.c.speechPhraseDraftDirty;
 assert.equal(h.c.speech_phrase_param('sp_phrase_loop',1),false);
 assert.deepEqual(plain(h.c.pendingValues),pending);assert.equal(h.c.speechPhraseDraft,draft);assert.equal(h.c.speechPhraseDraftDirty,dirty);
 h.flush();assert.equal(h.values.sp_phrase_word1,0);assert.equal(h.values.sp_phrase_word2,4);assert.equal(h.values.sp_phrase_loop,0);assert.equal(h.c.speechPhraseDraft,'Red Blue');
 h.c.undo_sound();h.flush();assert.deepEqual(h.state(),before);
});
check('Factory and load transitions reject phrase edits without throwing or discarding drafts',()=>{
 for(const transition of ['factory','load','settling'])for(const dirty of [false,true]){
  const h=setup();h.named.a_timbre.message('float',.6);h.c.sound_edit('a_timbre');h.c.soundHistoryFlush();
  if(dirty)h.c.speech_phrase_draft('unfinished custom phrase');
  let expected;
  if(transition==='factory'){expected=plain(h.c.factoryValues(0));h.c.factory(0);}
  else{expected={...h.state(),sp_phrase_word1:0,sp_phrase_word2:4};h.loadDocument(h.document(expected));}
  if(transition==='settling')h.advance(25);
  assert.notEqual(h.c.transitionPhase,'idle');
  const before={values:plain(h.values),pending:plain(h.c.pendingValues),history:plain(h.c.pendingSoundHistory),
   undo:plain(h.c.soundUndoStack),redo:plain(h.c.soundRedoStack),draft:h.c.speechPhraseDraft,dirty:h.c.speechPhraseDraftDirty};
  const actions=[()=>h.c.speech_phrase_apply(),()=>h.c.speech_phrase_prepare(),()=>h.c.speech_phrase_open('b'),
   ()=>h.c.speech_phrase_param('sp_phrase_gap',900),()=>h.c.speech_phrase_param('sp_phrase_loop',1)];
  for(const action of actions){
   let result;assert.doesNotThrow(()=>{result=action();});assert.equal(result,false);
   assert.deepEqual({values:plain(h.values),pending:plain(h.c.pendingValues),history:plain(h.c.pendingSoundHistory),
    undo:plain(h.c.soundUndoStack),redo:plain(h.c.soundRedoStack),draft:h.c.speechPhraseDraft,dirty:h.c.speechPhraseDraftDirty},before);
   assert.match(h.c.speechPhraseStatus,/Wait for the current sound update/);
  }
  h.flush();assert.deepEqual(h.state(),expected);
  if(dirty){assert.equal(h.c.speechPhraseDraft,before.draft);assert.equal(h.c.speechPhraseDraftDirty,true);}
 }
});
check('Explicit prepare sets a sustaining word mode and clears only target word-choice motion',()=>{
 const h=setup(),v=h.state();Object.assign(v,{mode:0,a_speech_words:0,a_depth:.3,a_target:2,b_depth:.2,b_target:0,c_sustain:0});
 const target=h.c.globalTargets.find(x=>x.key==='a_morph').id,other=h.c.globalTargets.find(x=>x.key==='b_morph').id;
 Object.assign(v,{gm_route1_target:target,gm_route1_source:1,gm_route1_amount:.2,gm_route1_enabled:1,gm_route2_target:other,gm_route2_source:1,gm_route2_amount:.2,gm_route2_enabled:1});
 h.c.writeValues(h.c.validate(v));h.flush();h.c.transport_stop();h.c.speech_phrase_prepare();h.flush();
 assert.equal(h.values.mode,1);assert.equal(h.values.a_speech_words,1);assert.equal(h.values.a_depth,0);assert.equal(h.values.gm_route1_enabled,0);assert.equal(h.values.gm_route1_amount,.2);
 assert.equal(h.values.b_depth,.2);assert.equal(h.values.gm_route2_enabled,1);assert.equal(h.values.c_sustain,1);assert.equal(h.values.play,0);
 h.c.undo_sound();h.flush();assert.equal(h.values.mode,0);assert.equal(h.values.gm_route1_enabled,1);assert.equal(h.values.c_sustain,0);
});
check('Phrase playback rejects wrong mode, offline engine, FLUX and word-changing modulation',()=>{
 for(const change of [{mode:0},{engine:2},{a_model:0},{a_speech_words:0},{a_depth:.2,a_target:2}]){
  const h=setup();h.c.writeValues(h.c.validate({...h.state(),...change}));h.flush();h.c.transport_stop();assert.equal(h.c.speech_phrase_play(),false);assert.equal(h.values.play,0);
 }
 const h=setup();h.c.external_input(1);assert.equal(h.c.speech_phrase_play(),false);assert.equal(h.values.play,0);
});
check('A two-bank phrase actually triggers both ordered words then finishes',()=>{
 const h=setup();h.c.speech_phrase_draft('red oscillator');h.c.speech_phrase_apply();h.flush();assert.equal(h.c.speech_phrase_play(),true);h.advance(10000);
 assert.deepEqual(words(h).map(w=>w.id),[0,85]);assert.equal(h.c.speechPhraseRunning,false);assert.equal(h.c.speechPhraseStatus,'Phrase finished.');assert.equal(h.outputs(3).filter(v=>v==='bang').length,2);
 assert(words(h).every(w=>w.duration_ms>=120));assert.equal(h.c.hitHeld,false);
});
check('Performed phrase words preserve the phrase-edit Undo entry and previous sound edits',()=>{
 const h=setup();h.named.a_timbre.message('float',.6);h.c.sound_edit('a_timbre');h.c.soundHistoryFlush();
 h.c.speech_phrase_draft('red oscillator');h.c.speech_phrase_apply();h.flush();h.c.speech_phrase_play();h.advance(10000);
 assert.deepEqual(words(h).map(w=>w.id),[0,85]);h.c.undo_sound();h.flush();assert.equal(h.values.sp_phrase_word1,70);assert.equal(h.values.a_timbre,.6);
 h.c.undo_sound();h.flush();assert.equal(h.values.a_timbre,.5);
});
check('Stop before settling and after first word prevents every future word',()=>{
 for(const after of [0,500]){
  const h=setup();h.c.speech_phrase_draft('red blue green');h.c.speech_phrase_apply();h.flush();h.c.speech_phrase_play();h.advance(after);h.c.speech_phrase_stop();const count=words(h).length;h.advance(20000);
  assert.equal(words(h).length,count);assert.equal(h.values.play,0);assert.equal(h.c.speechPhraseRunning,false);assert.equal(h.c.hitHeld,false);
 }
});
check('Stopping the phrase releases only its own gate and preserves held MIDI and HOLD',()=>{
 const h=setup();h.c.midi(60,100,1);h.c.manual_gate(1);h.c.speech_phrase_play();h.advance(600);h.c.speech_phrase_stop();h.advance(10000);
 assert.equal(h.c.currentNote().pitch,60);assert.equal(h.c.manualHeld,true);assert.equal(h.values.gate,1);assert.equal(h.values.play,0);assert.equal(h.last(2),1);
});
check('Loop history is bounded and cancellation frees every phrase Task',()=>{
 const h=setup();h.c.speech_phrase_draft('a');h.c.speech_phrase_apply();h.flush();h.c.speech_phrase_param('sp_phrase_loop',1);h.flush();h.c.speech_phrase_play();
 for(let i=0;i<20;i++)h.advance(10000);
 assert.equal(h.c.speechPhraseRunning,true);assert(h.c.speechPhraseEvents.length<=64);h.c.speech_phrase_stop();h.advance(10000);
 assert.equal(h.c.speechPhraseRunning,false);assert.equal(h.c.speechPhraseTask,null);assert(h.tasks.filter(t=>!t.cancelled&&!t.freed&&!t.fired).length===0);
});
check('Helper failure cancels the reader instead of leaving a stuck running status',()=>{
 const h=setup();h.c.speech_phrase_step_audition=()=>{throw Error('test voice failure');};h.c.speech_phrase_play();h.advance(200);assert.equal(h.c.speechPhraseRunning,false);assert(h.c.speechPhraseStatus.includes('test voice failure'));
});
check('Unfinished text has a bounded workspace roundtrip without starting playback',()=>{
 const h=setup();h.c.speech_phrase_draft('unfinished custom word');const state=plain(h.c.speech_phrase_workspace_state());h.c.speech_phrase_draft('red');h.c.speech_phrase_restore_workspace(state);
 assert.equal(h.c.speechPhraseDraft,'unfinished custom word');assert.equal(h.c.speechPhraseDraftDirty,true);assert.equal(h.values.play,0);
 assert.throws(()=>h.c.speech_phrase_restore_workspace({version:1,text:'x'.repeat(513),dirty:true}),/Invalid/);
 h.c.speech_phrase_restore_workspace(null);assert.equal(h.c.speechPhraseDraftDirty,false);assert.equal(h.c.speechPhraseDraft,'Analog Filter');
});
check('Phrase-editor text echo keeps cursor state and its deferred key Task is bounded',()=>{
 let calls=[],messages=[],tasks=[],frees=0;const objects={};
 const c={jsarguments:['speech_phrase_ui.js','test'],arrayfromargs:a=>Array.from(a),messnamed:(...a)=>calls.push(a),Task:function(fn){this.fn=fn;this.cancel=()=>{};this.freepeer=()=>frees++;this.schedule=()=>tasks.push(this);},patcher:{getnamed:name=>objects[name]||(objects[name]={message:(...a)=>messages.push([name,...a])})}};
 vm.createContext(c);vm.runInContext(fs.readFileSync(path.join(root,'speech_phrase_ui.js'),'utf8'),c);
 const state={side:'a',gap:150,loop:0,draft:'Red Blue',applied:'Red',ready:true,dirty:true,status:'Draft',running:false};
 c.phrase_state(JSON.stringify(state));messages=[];c.phrase_state(JSON.stringify(state));assert(!messages.some(a=>a[0]==='phrase_text'));
 c.draft_key();c.draft_key();assert.equal(frees,1);tasks.at(-1).fn();assert.equal(frees,2);assert.equal(c.keyTask,null);assert(messages.some(a=>a[0]==='phrase_text'&&a[1]==='bang'));
});
fs.writeFileSync(path.join(root,'verification_speech_phrases.json'),JSON.stringify({version:'0.10.0',status:'passed',native:false,scope:'Deterministic phrase parsing, history, transport lifecycle, bounded state, UI tasks and host-window inlet/pcontrol graph; no audio or native window execution.',checks,checks_passed:checks.length},null,2)+'\n');
console.log(JSON.stringify({speech_phrase_groups:checks.length,passed:true}));
