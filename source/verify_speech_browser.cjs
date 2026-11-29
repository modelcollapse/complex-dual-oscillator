/* Speech browser intent, migration, Undo and native-message routing. No audio. */
const fs=require('node:fs'),path=require('node:path'),assert=require('node:assert/strict'),crypto=require('node:crypto'),cp=require('node:child_process');
const root=path.resolve(__dirname,'..'),source=fs.readFileSync(path.join(__dirname,'validate_controller.cjs'),'utf8');
const boundary=source.indexOf('\ntest(');assert(boundary>0);
const {instrument,plain}=new Function('require','process','__dirname',source.slice(0,boundary)+'\nreturn {instrument,plain};')(require,{argv:['node','speech-browser',root]},__dirname);
const spec=JSON.parse(fs.readFileSync(path.join(root,'instrument_spec.json'),'utf8'));
const frozen=JSON.parse(fs.readFileSync(path.join(__dirname,'format6_contract.json'),'utf8'));
const motion=JSON.parse(fs.readFileSync(path.join(__dirname,'global_motion_spec.json'),'utf8'));
const checks=[];function check(name,body){body();checks.push({name,passed:true});}
const project=(value,keys)=>Object.fromEntries(keys.map(key=>[key,value[key]]));
function raw(){
 const h=instrument(),bus=[];h.c.jsarguments=['oscillator_presets.js','speech-browser'];h.c.messnamed=(...args)=>bus.push(args);h.bus=bus;
 h.addObject('auto_play',0);const pref=h.named.auto_play,send=pref.message;
 pref.message=function(type,value,...rest){send.call(this,type,value,...rest);if(type==='int'||type==='float')h.c.auto_play_changed(value);};
 for(const side of ['a','b']){
  for(const suffix of ['speech_bank','speech_word']){
   const key=side+'_'+suffix;h.addObject(key,-1);const object=h.named[key],original=object.message;object.items=[];
   object.message=function(type,value,...rest){if(type==='clear'){this.items=[];return;}if(type==='append'){this.items.push(value);return;}original.call(this,type,value,...rest);if(type==='int')h.c[suffix==='speech_bank'?'speech_bank_select':'speech_word_select'](side,value);};
  }
  for(const suffix of ['speech_browser_note','speech_live_note','speech_word_label','lpg_colour_label'])h.addObject(side+'_'+suffix,'');
  for(const suffix of ['speech_prev','speech_next','speech_hit','speech_play'])h.addObject(side+'_'+suffix,0);
 }
 return h;
}
function setup(side='a',mode=1,extra={}){
 const h=raw();h.initialize(10);const state=h.state();Object.assign(state,{engine:1,mode,[side+'_model']:7,[side+'_harmonics']:.8,[side+'_morph']:.3,c_sustain:1},extra);
 h.c.writeValues(h.c.validate(state));h.flush();h.c.transport_stop();h.clear();h.bus.length=0;return h;
}
const starts=h=>h.bus.filter(args=>args[0]==='speech-browser-transport-output'&&args[1]==='int'&&args[2]===1);
function quiet(h){assert.equal(h.values.play,0);assert.equal(starts(h).length,0);assert.deepEqual(h.outputs(3),[]);}

check('Format 7 appends 22 settings and preserves the complete frozen 260-field and target-ID contracts',()=>{
 assert.equal(spec.format,'dual-oscillator/9');assert.equal(spec.version,'0.12.0');assert.equal(Object.keys(spec.schema).length,432);
 assert.equal(spec.v8_parameters.length,326);assert.equal(spec.sequencer_parameters.length,106);
 assert.equal(spec.defaults.seq_enabled,0);assert.equal(spec.defaults.seq_lane1_target,0);assert.equal(spec.defaults.seq_lane2_target,0);
 assert.deepEqual(spec.v6_parameters,frozen.parameters);assert.deepEqual(motion.targets.slice(0,133),frozen.global_targets);
 assert.deepEqual(motion.targets.slice(133).map(t=>t.key),['a_speech_speed','a_speech_prosody','b_speech_speed','b_speech_prosody','a_lpg_colour','b_lpg_colour']);
 for(const side of ['a','b']){assert.deepEqual(spec.schema[side+'_lpg_colour'],[0,1,0]);assert.equal(spec.defaults[side+'_lpg_colour'],.5);}
 assert.equal(spec.phrase_parameters.length,20);assert.deepEqual(spec.phrase_parameters.map(k=>spec.defaults[k]),[0,2,150,0,70,76,...Array(14).fill(-1)]);
 for(const side of ['a','b'])for(const key of [side+'_speech_bank',side+'_speech_word'])assert(spec.excluded_from_presets.includes(key)&&!Object.hasOwn(spec.schema,key));
});
check('Formats 1–6 restore old values/scenes and acquire silent colour and phrase defaults',()=>{
 const keys={1:spec.legacy_parameters,2:spec.v2_parameters,3:spec.v3_parameters,4:spec.v4_parameters,5:spec.v5_parameters,6:spec.v6_parameters};
 for(const version of [1,2,3,4,5,6]){
  const h=setup(),old=project(frozen.defaults,keys[version]);old.note=64;old.mode=1;old.a_model=7;
  if(version===6){old.a_speech_words=1;old.a_speech_speed=-.4;old.a_speech_prosody=.8;}
  old.a_lpg_colour=0;old.sp_phrase_word1=0;
  const d={format:'dual-oscillator/'+version,parameters:old,scene_a:old,scene_b:old};h.loadDocument(d);h.flush();quiet(h);
  for(const value of [h.state(),...(version===1?[]:[h.scenes().a,h.scenes().b])]){
   assert.equal(value.a_lpg_colour,.5);assert.equal(value.b_lpg_colour,.5);
   for(const key of spec.phrase_parameters)assert.equal(value[key],spec.defaults[key]);
   assert.equal(value.a_speech_words,version===6?1:0);assert.equal(value.note,64);
  }
  if(version===6){assert.equal(h.values.a_speech_speed,-.4);assert.equal(h.values.a_speech_prosody,.8);}
 }
});
check('Old-format invalid route values retain their old ceiling and cannot activate new destinations',()=>{
 for(const version of [4,5,6]){
  const h=setup(),keys=spec['v'+version+'_parameters'],old=project(frozen.defaults,keys);old.gm_route1_target=138;
  const result=h.c.decodePreset({format:'dual-oscillator/'+version,parameters:old,scene_a:old,scene_b:old});
  for(const value of [result.values,result.scenes.a,result.scenes.b])assert.equal(value.gm_route1_target,132);
 }
});
check('Format 6/7 omissions reject every scene atomically; format 7 saves new values and complete phrase slots',()=>{
 const h=setup(),before=h.state();h.c.capture_scene(0);h.c.capture_scene(1);
 for(const field of ['parameters','scene_a','scene_b']){
  const old=project(before,spec.v6_parameters),bad6={format:'dual-oscillator/6',parameters:{...old},scene_a:{...old},scene_b:{...old}};delete bad6[field].a_speech_words;
  h.loadDocument(bad6);h.flush();assert.deepEqual(h.state(),before);assert.match(h.last(1),/Missing version 6 parameter/);
  for(const key of [...spec.speech_parameters,...spec.phrase_parameters]){const bad=h.document();delete bad[field][key];h.loadDocument(bad);h.flush();assert.deepEqual(h.state(),before);assert.match(h.last(1),/Missing parameter/);}
 }
 h.c.setControl('a_lpg_colour',.12);h.c.setControl('sp_phrase_word1',91);h.flush();h.c.save_to('speech.json');const saved=JSON.parse(h.files['speech.json']);
 assert.equal(saved.format,'dual-oscillator/9');assert.equal(saved.parameters.a_lpg_colour,.12);assert.equal(saved.parameters.sp_phrase_word1,91);
});
check('Startup reflects derived bank/word menus silently and never captures them in sound state',()=>{
 const h=raw();h.initialize(10);quiet(h);assert.equal(h.values.auto_play,1);assert.equal(h.named.a_speech_bank.items.length,5);
 for(const side of ['a','b']){assert(!Object.hasOwn(h.state(),side+'_speech_bank'));assert(!Object.hasOwn(h.state(),side+'_speech_word'));}
});
check('Every named word maps correctly on A/B in triggered words, Legacy Pulse and frame-scan articulations',()=>{
 for(const side of ['a','b'])for(const [mode,words,triggered] of [[1,1,true],[2,0,true],[0,1,false],[1,0,false]]){
  const h=setup(side,mode,{[side+'_speech_words']:words});h.named.auto_play.message('int',0);
  for(const bank of h.c.speechCatalog.banks){h.named[side+'_speech_bank'].message('int',bank.index);
   for(const word of bank.words){h.named[side+'_speech_word'].message('int',word.index);
    assert.equal(h.values[side+'_harmonics'],bank.harmonics);assert.equal(h.values[side+'_morph'],triggered?word.trigger_morph:word.scan_morph);
    assert.equal(h.named[side+'_speech_word'].items[word.index],word.label);assert.equal(h.values[side+'_speech_word'],word.index);
   }
  }
  h.flush();quiet(h);
 }
});
check('Bank+word changes create atomic Undo entries and Prev/Next wrap within the selected bank',()=>{
 const h=setup();h.named.auto_play.message('int',0);const before=h.state();h.c.speech_bank_select('a',0);assert.equal(h.c.soundUndoStack.length,1);
 const selected=h.state();h.c.undo_sound();h.flush();assert.deepEqual(h.state(),before);h.c.redo_sound();h.flush();assert.deepEqual(h.state(),selected);
 h.c.speech_word_step('a',-1);assert.equal(h.values.a_speech_word,6);h.c.speech_word_step('a',1);assert.equal(h.values.a_speech_word,0);
 assert.equal(h.c.soundUndoStack.length,3);h.c.undo_sound();h.flush();assert.equal(h.values.a_speech_word,6);
});
check('Browser edits preserve unrelated settings, routing, pitch, manual HOLD and an offline engine',()=>{
 const h=setup('b',1,{note:67,a_model:9,wet:.44,b_depth:.2,b_target:2,gm_route1_target:motion.targets.find(t=>t.key==='b_morph').id,gm_route1_amount:.1});
 h.c.manual_gate(1);h.c.midi(72,71,1);const before=h.state();h.named.auto_play.message('int',0);h.c.speech_bank_select('b',2);
 const after=h.state();for(const key of Object.keys(before))if(!['b_harmonics','b_morph'].includes(key))assert.equal(after[key],before[key],key);
 assert.equal(h.c.manualHeld,true);assert.equal(h.c.heldNotes[0].pitch,72);
 const offline=setup('a',1,{engine:2});offline.c.speech_bank_select('a',0);offline.flush();quiet(offline);assert.equal(offline.values.engine,2);
});
check('Leaving the sampled Word-controls bridge never presents its cached Morph word as a current live CV target',()=>{
 for(const [mode,words,label] of [[0,1,/Live frame CV scan/],[1,0,/Live frame CV scan/],[2,0,/Direct word CV/]]){
  const h=setup();h.named.auto_play.message('int',0);h.c.speech_bank_select('a',0);h.c.plaits_harmonics('a',h.c.speechCatalogHarmonics(0));h.c.plaits_morph('a',.95);h.flush();
  assert.match(h.values.a_speech_live_note,/Live target: Violet/);
  h.named.mode.message('int',mode);h.named.a_speech_words.message('int',words);h.named.a_morph.message('float',.1);h.flush();
  assert.match(h.values.a_speech_live_note,label);assert.match(h.values.a_speech_live_note,/named menu is the base target/);assert(!h.values.a_speech_live_note.includes('Violet'));
 }
});
check('Rapid selections coalesce and a selected word waits for accepted playback and native pot settling',()=>{
 const h=setup();h.c.speech_bank_select('a',0);h.advance(10);h.c.speech_word_select('a',6);h.advance(10);h.c.speech_bank_select('a',2);h.c.speech_word_select('a',25);
 h.advance(24);quiet(h);h.advance(1);assert.equal(h.values.play,1);assert.deepEqual(h.outputs(3),[]);h.advance(299);assert.deepEqual(h.outputs(3),[]);
 h.advance(1);assert.deepEqual(h.outputs(3),['bang']);assert.equal(starts(h).length,1);assert.equal(h.values.a_speech_word,25);
 assert.equal(h.values.a_speech_bank,2);assert.equal(h.c.hitHeld,true);h.flush();assert.equal(h.c.hitHeld,false);
});
check('Main and nearby Stop, Panic, Auto off, load and editing cancel queued Speech auditions',()=>{
 for(const action of [h=>h.c.transport_stop(),h=>h.named.play.message('int',1),h=>h.c.expanded_command('toggle_play'),h=>h.c.panic(),h=>h.named.auto_play.message('int',0),h=>h.loadDocument(h.document()),h=>h.named.a_timbre.message('float',.2)]){
  const h=setup();h.c.speech_bank_select('a',0);h.advance(10);action(h);h.flush();quiet(h);assert.equal(h.c.speechAuditionTask,null);
 }
});
check('Explicit word HIT works with Auto Play off and holds the amplitude gate for the full estimated utterance',()=>{
 const h=setup();h.named.auto_play.message('int',0);h.c.speech_bank_select('a',4);h.c.speech_word_select('a',5);const expected=h.c.speechDuration('a',4,5);
 h.c.speech_audition('a');h.advance(325);assert.equal(h.values.play,1);assert.equal(h.c.hitHeld,true);assert(expected>120);
 h.advance(expected-1);assert.equal(h.c.hitHeld,true);h.advance(1);assert.equal(h.c.hitHeld,false);assert.deepEqual(h.outputs(3),['bang']);
 const global=setup();global.named.auto_play.message('int',0);const duration=global.c.hit();assert.equal(duration,global.c.hitGeneration);global.advance(121);assert.equal(global.c.hitHeld,true);global.flush();assert.equal(global.c.hitHeld,false);
});
check('MIDI and HOLD retain ownership after a Speech HIT and cancellation removes only the owned synthetic gate',()=>{
 const h=setup();h.named.auto_play.message('int',0);h.c.manual_gate(1);h.c.midi(65,72,1);h.c.speech_audition('a');h.advance(325);
 assert.equal(h.c.lastVelocity,72/127);assert.equal(h.c.manualHeld,true);h.c.transport_stop();h.flush();assert.equal(h.c.hitHeld,false);assert.equal(h.c.manualHeld,true);assert.equal(h.last(2),1);assert.equal(h.values.note,65);
 h.c.midi(67,84,1);h.advance(4000);assert.equal(h.values.note,67);assert.equal(h.c.lastVelocity,84/127);
});
check('Phrase word steps report actual trigger identity without per-word Undo or losing prior user history',()=>{
 const h=setup(),originalTimbre=h.values.a_timbre;h.named.auto_play.message('int',0);h.named.a_timbre.message('float',.7);h.flush();const stack=plain(h.c.soundUndoStack);h.c.expanded_command('play');let info;
 h.c.speechPhraseInternal++;try{assert.equal(h.c.speech_phrase_step_audition('a',70,value=>{info=value;}),true);}finally{h.c.speechPhraseInternal--;}
 h.advance(324);assert.equal(info,undefined);h.advance(1);assert.equal(info.globalWordId,70);assert.equal(info.bank,4);assert.equal(info.word,0);assert.equal(info.hit_generation,h.c.hitGeneration);
 assert.deepEqual(plain(h.c.soundUndoStack),stack);h.flush();h.c.undo_sound();h.flush();assert.equal(h.values.a_timbre,originalTimbre);assert.equal(h.values.a_harmonics,h.c.speechCatalogHarmonics(4));
});
check('Per-side LPG colour availability follows actual native envelope ownership and new effective values never overwrite bases',()=>{
 const h=setup('a',1);assert.equal(h.named.a_lpg_colour.hidden,true);h.c.plaits_harmonics('a',.15);h.c.refreshControlContext();assert.equal(h.named.a_lpg_colour.hidden,false);
 h.named.a_model.message('int',0);h.named.mode.message('int',2);assert.equal(h.named.a_lpg_colour.hidden,false);
 const before=h.state();h.c.plaits_speech_mod('a',.4,-.3,.12);assert.equal(h.c.speechEffective.a.colour,.12);assert.deepEqual(h.state(),before);
 h.c.plaits_speech_mod_active('a',0);assert.equal(h.c.speechEffective.a,undefined);h.named.mode.message('int',0);assert.equal(h.named.a_lpg_colour.hidden,true);
});
check('Deletion and expired material waits free Speech tasks without reviving future audio',()=>{
 const h=setup();h.c.speech_bank_select('a',0);h.c.notifydeleted();const count=h.events.length;h.flush();assert.equal(h.events.length,count);assert.deepEqual(h.outputs(3),[]);
 const busy=setup(),manager={busy:1,snapshot:()=>'{"tag":"current"}',validate_state:()=>''};busy.c.Global=function(){return manager;};busy.c.Date=class{getTime(){return busy.now;}};busy.c.speech_audition('a');
 for(let i=0;i<31;i++)busy.advance(1000);assert.equal(busy.c.speechAuditionTask,null);quiet(busy);manager.busy=0;busy.c.materials_changed(1);busy.flush();quiet(busy);
});
check('Generated graph wires real menus/buttons and conditionally samples all six new modulation destinations',()=>{
 const output=cp.execFileSync('python3',['-c',`import contextlib,io,json,pathlib,runpy,sys
root=pathlib.Path(${JSON.stringify(root)});sys.path.insert(0,str(root/'source'));saved={}
def write(p,text,*a,**k):saved[str(p)]=text;return len(text)
pathlib.Path.write_text=write
with contextlib.redirect_stdout(io.StringIO()):runpy.run_path(str(root/'source/build_instrument.py'))
print(saved[str(root/'Complex_Dual_Oscillator.maxpat')])`],{cwd:root,encoding:'utf8',maxBuffer:30e6});
 const patch=JSON.parse(output).patcher,boxes=patch.boxes.map(e=>e.box),lines=patch.lines.map(e=>e.patchline),named=key=>boxes.find(b=>b.varname===key);
 const byId=new Map(boxes.map(box=>[box.id,box]));assert.equal(byId.size,boxes.length);
 for(const line of lines)for(const [end,count] of [['source','numoutlets'],['destination','numinlets']]){
  const [id,port]=line[end],box=byId.get(id);assert(box,'Dangling '+end+' patch cord: '+id);
  assert(Number.isInteger(port)&&port>=0&&port<box[count],id+' invalid '+end+' port '+port);
 }
 for(const side of ['a','b']){
  for(const [key,command] of [['speech_bank','speech_bank_select'],['speech_word','speech_word_select']]){
   const menu=named(side+'_'+key),route=boxes.find(b=>b.text==='prepend '+command+' '+side);assert(menu&&route);assert(lines.some(l=>l.source[0]===menu.id&&l.destination[0]===route.id));
  }
  const clock=named('speech_mod_clock_'+side);assert(clock);assert(!lines.some(l=>l.destination[0]===clock.id&&boxes.find(b=>b.id===l.source[0]).text==='loadmess 1'));
  for(const suffix of ['speech_speed','speech_prosody','lpg_colour'])assert(named('speech_mod_snapshot_'+side+'_'+suffix));
  assert(boxes.some(b=>b.text==='prepend plaits_speech_mod '+side));assert(boxes.some(b=>b.text==='prepend plaits_speech_mod_active '+side));
 }
});

const files=['source/controller_body.js','source/build_controller.py','source/build_instrument.py','source/format6_contract.json','source/global_motion_spec.json','speech_catalog.js','oscillator_presets.js'];
const report={status:'passed',version:spec.version,scope:'Deterministic Max API mocks, exact migration/Undo/cancellation checks, and an in-memory generated Max graph; native audio is verified separately.',checks,groups:checks.length,source_sha256:Object.fromEntries(files.map(file=>[file,crypto.createHash('sha256').update(fs.readFileSync(path.join(root,file))).digest('hex')]))};
fs.writeFileSync(path.join(root,'verification_speech_browser.json'),JSON.stringify(report,null,2)+'\n');console.log(JSON.stringify({speech_browser_groups:checks.length,passed:true}));
