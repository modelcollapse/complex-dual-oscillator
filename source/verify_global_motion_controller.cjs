/* Shared LFO intent, old sound migration and history under deterministic Max mocks. */
const fs=require('node:fs'),path=require('node:path'),assert=require('node:assert/strict'),crypto=require('node:crypto');
const root=path.resolve(__dirname,'..'),text=fs.readFileSync(path.join(__dirname,'validate_controller.cjs'),'utf8');
const headerEnd=text.indexOf('\ntest('),materialStart=text.indexOf('\nfunction attachMaterialManager('),materialEnd=text.indexOf('\ntest(',materialStart);
assert(headerEnd>0&&materialStart>headerEnd&&materialEnd>materialStart);
const {instrument,plain,attachMaterialManager}=new Function('require','process','__dirname',text.slice(0,headerEnd)+text.slice(materialStart,materialEnd)+'\nreturn {instrument,plain,attachMaterialManager};')(
 require,{argv:['node','verify_global_motion_controller.cjs',root]},__dirname);
const spec=JSON.parse(fs.readFileSync(path.join(root,'instrument_spec.json'),'utf8'));
const motion=JSON.parse(fs.readFileSync(path.join(root,'source/global_motion_spec.json'),'utf8'));
const checks=[];
function check(name,fn){fn();checks.push({name,passed:true});}
function setup(){const h=instrument().initialize(10);h.addObject('sound_undo');h.addObject('sound_redo');return h;}
function projection(values,keys){return Object.fromEntries(keys.map(k=>[k,values[k]]));}
function gm(values){return projection(values,spec.global_parameters);}
function vocal(values){return projection(values,spec.vocal_parameters);}
const idFor=key=>motion.targets.find(t=>t.key===key).id;
function routes(h){
 for(let i=1;i<=motion.route_count;i++){
  h.c.global_edit('gm_route'+i+'_source',i%2+1);
  h.c.global_edit('gm_route'+i+'_target',idFor(i%2?'pitch':'x_b_pan'));
  h.c.global_edit('gm_route'+i+'_amount',(i-4.5)/5);
 }
 h.c.global_edit('gm_tempo',96);h.c.global_edit('gm_lfo1_wave',5);h.c.global_edit('gm_lfo1_rate',.019);
 h.c.global_edit('gm_lfo2_sync',1);h.c.global_edit('gm_lfo2_division',7);h.c.global_edit('gm_lfo2_retrigger',1);h.flush();
}

check('All existing factories preserve their sound values and add disabled shared routes',()=>{
 assert.equal(spec.format,'dual-oscillator/9');assert.equal(spec.version,'0.12.0');assert.equal(spec.v3_parameters.length,196);assert.equal(spec.v4_parameters.length,231);assert.equal(spec.global_parameters.length,98);
 assert.equal(spec.v5_parameters.length,250);assert.equal(spec.vocal_parameters.length,10);
 assert.equal(Object.keys(spec.schema).length,432);assert.equal(spec.v6_parameters.length,260);assert.equal(spec.v7_parameters.length,282);assert.equal(spec.v8_parameters.length,326);assert.equal(new Set([...spec.v3_parameters,...spec.global_parameters]).size,294);
 assert.deepEqual(spec.v5_parameters,[...new Set([...spec.v3_parameters,...spec.global_parameters.filter(k=>spec.v7_parameters.includes(k))])]);
 assert.equal(new Set([...spec.v5_parameters,...spec.vocal_parameters]).size,260);
 const h=setup();routes(h);
 for(let i=0;i<18;i++){
  h.c.factory(i);h.flush();assert.deepEqual(gm(h.state()),motion.defaults,'Factory '+(i+1)+' accidentally enables global motion');
  assert.deepEqual(projection(h.state(),spec.sequencer_parameters),spec.sequencer_defaults,'Factory '+(i+1)+' accidentally enables sequencing');
 }
});
check('Sixteen routes, independent amounts and LFO configurations roundtrip through saved sounds and scenes',()=>{
 const h=setup();routes(h);h.c.setControl('a_speech_speed',-.62);h.c.setControl('warps_pre_gain',8);h.c.capture_scene(0);const a=h.state();
 h.c.global_edit('gm_route1_amount',-.91);h.c.global_edit('gm_route2_amount',.86);h.c.global_edit('gm_route8_target',idFor('c_fold_a'));
 h.c.global_edit('gm_lfo2_rate',.024);h.c.setControl('a_speech_words',0);h.c.setControl('warps_mod_source',4);h.flush();h.c.capture_scene(1);const b=h.state();
 h.c.global_edit('gm_route1_amount',.03);h.flush();const current=h.state();
 h.c.save_to('global sound.json');const saved=JSON.parse(h.files['global sound.json']);
 assert.equal(saved.format,'dual-oscillator/9');assert.equal(saved.version,'0.12.0');assert.deepEqual(saved.parameters,current);assert.deepEqual(saved.scene_a,a);assert.deepEqual(saved.scene_b,b);
 h.c.factory(0);h.flush();h.c.load_from('global sound.json');h.flush();
 assert.deepEqual(h.state(),current);assert.deepEqual(h.scenes(),{a,b});
 for(let i=1;i<=motion.route_count;i++)assert.equal(h.values['gm_route'+i+'_amount'],current['gm_route'+i+'_amount']);
});
check('Version 1 legacy import preserves old controls and supplies disabled global defaults',()=>{
 const h=setup();routes(h);
 const old=projection(spec.defaults,spec.legacy_parameters);old.note=73;old.mode=1;
 old.gm_route1_target=idFor('pitch');old.gm_route1_amount=1;
 h.loadDocument({format:'dual-oscillator/1',engine_models:16,parameters:old});h.flush();
 assert.equal(h.values.note,73);assert.equal(h.values.mode,1);assert.equal(h.values.engine,1);
 assert.deepEqual(gm(h.state()),motion.defaults);assert.deepEqual(h.scenes(),{a:null,b:null});
 assert.deepEqual(vocal(h.state()),spec.vocal_legacy_defaults);
 for(const key of spec.legacy_parameters)assert.equal(h.values[key],old[key],key);
});
check('Version 2 and 3 imports preserve each scene and never inherit enabled global routes',()=>{
 for(const version of [2,3]){
  const h=setup();routes(h);const keys=version===2?spec.v2_parameters:spec.v3_parameters;
  const a=projection(spec.defaults,keys),b=projection(spec.defaults,keys),current=projection(spec.defaults,keys);
  a.note=55;a.mode=1;b.note=81;b.mode=2;current.note=67;current.mode=1;current.engine=version===2?1:2;
  // Unknown future properties in old-format files cannot inject new modulation.
  for(const value of [a,b,current]){value.gm_route1_target=idFor('pitch');value.gm_route1_amount=.8;}
  h.loadDocument({format:'dual-oscillator/'+version,parameters:current,scene_a:a,scene_b:b});h.flush();
  assert.equal(h.values.note,67);assert.equal(h.values.mode,1);assert.equal(h.values.engine,current.engine);
  assert.deepEqual(gm(h.state()),motion.defaults);const scenes=h.scenes();
  assert.deepEqual(vocal(h.state()),spec.vocal_legacy_defaults);
  assert.equal(scenes.a.note,55);assert.equal(scenes.a.mode,1);assert.equal(scenes.b.note,81);assert.equal(scenes.b.mode,2);
  assert.deepEqual(gm(scenes.a),motion.defaults);assert.deepEqual(gm(scenes.b),motion.defaults);
  assert.deepEqual(vocal(scenes.a),spec.vocal_legacy_defaults);assert.deepEqual(vocal(scenes.b),spec.vocal_legacy_defaults);
  h.c.morph(0);h.flush();assert.equal(h.values.note,55);assert.deepEqual(gm(h.state()),motion.defaults);
  h.c.morph(1);h.flush();assert.equal(h.values.note,81);assert.deepEqual(gm(h.state()),motion.defaults);
 }
});
check('Version 3 imports retain current and scene materials while acquiring only disabled globals',()=>{
 const h=setup(),m=attachMaterialManager(h),values=projection(h.state(),spec.v3_parameters);
 values.note=78;
 h.loadDocument({format:'dual-oscillator/3',parameters:values,scene_a:values,scene_b:values,
  materials:{tag:'old edited wavetable'},scene_materials_a:{tag:'old scene A'},scene_materials_b:{tag:'old scene B'}});h.flush();
 assert.equal(h.values.note,78);assert.equal(m.current.tag,'old edited wavetable');assert.equal(h.c.sceneMaterialsA.tag,'old scene A');assert.equal(h.c.sceneMaterialsB.tag,'old scene B');
 assert.deepEqual(gm(h.state()),motion.defaults);assert.deepEqual(gm(h.scenes().a),motion.defaults);assert.equal(h.values.play,0);
});
check('Version 3 missing original current or scene parameters rejects atomically before material restoration',()=>{
 const h=setup(),m=attachMaterialManager(h);routes(h);h.c.capture_scene(0);h.c.capture_scene(1);
 const before=h.state(),scenes=h.scenes(),known=projection(before,spec.v3_parameters);
 for(const field of ['parameters','scene_a','scene_b'])for(const missing of ['mode','c_attack','x_a_position']){
  const d={format:'dual-oscillator/3',parameters:plain(known),scene_a:plain(known),scene_b:plain(known),materials:{tag:'should not restore'}};
  delete d[field][missing];d.parameters.note=90;m.calls.length=0;h.clear();h.loadDocument(d);h.flush();
  assert.deepEqual(h.state(),before);assert.deepEqual(h.scenes(),scenes);assert.equal(m.calls.filter(c=>c[0]==='restore').length,0);
  assert.match(h.last(1),/Missing version 3 parameter/);assert.equal(h.c.transitionPhase,'idle');
 }
});
check('Version 4 keeps original motion routes and scenes while supplying enabled switches and silent envelopes',()=>{
 const h=setup();routes(h);const current=projection(h.state(),spec.v4_parameters),scene=plain(current);scene.note=77;
 h.loadDocument({format:'dual-oscillator/4',parameters:current,scene_a:scene,scene_b:current});h.flush();
 for(const key of spec.v4_parameters)assert.equal(h.state()[key],current[key],key);
 for(const key of spec.global_parameters.filter(k=>!spec.v4_parameters.includes(k)))assert.equal(h.state()[key],motion.defaults[key],key);
 assert.equal(h.scenes().a.note,77);assert.equal(h.values.play,0);
 assert.deepEqual(vocal(h.state()),spec.vocal_legacy_defaults);assert.deepEqual(vocal(h.scenes().a),spec.vocal_legacy_defaults);
 for(const field of ['parameters','scene_a','scene_b']){
  const document={format:'dual-oscillator/4',parameters:plain(current),scene_a:plain(scene),scene_b:plain(current)};
  delete document[field].gm_route8_amount;const before=h.state();h.loadDocument(document);h.flush();assert.deepEqual(h.state(),before);assert.match(h.last(1),/Missing version 4 parameter/);
 }
});
check('Version 5 preserves all frozen motion fields, scenes and materials while adding legacy vocal routing',()=>{
 const h=setup(),m=attachMaterialManager(h);routes(h);const current=projection(h.state(),spec.v5_parameters),a=plain(current),b=plain(current);
 current.note=69;a.note=53;b.note=80;a.gm_route1_amount=-.63;b.gm_route8_amount=.77;
 // Unknown future fields must not opt old files or scenes into changed vocal routing.
 for(const values of [current,a,b])for(const key of spec.vocal_parameters)values[key]='future-field';
 h.loadDocument({format:'dual-oscillator/5',parameters:current,scene_a:a,scene_b:b,materials:{tag:'v5 material'},scene_materials_a:{tag:'v5 scene A'},scene_materials_b:{tag:'v5 scene B'}});h.flush();
 assert.deepEqual(projection(h.state(),spec.v5_parameters),projection(current,spec.v5_parameters));
 assert.deepEqual(projection(h.scenes().a,spec.v5_parameters),projection(a,spec.v5_parameters));
 assert.deepEqual(projection(h.scenes().b,spec.v5_parameters),projection(b,spec.v5_parameters));
 for(const values of [h.state(),h.scenes().a,h.scenes().b])assert.deepEqual(vocal(values),spec.vocal_legacy_defaults);
 assert.equal(m.current.tag,'v5 material');assert.equal(h.c.sceneMaterialsA.tag,'v5 scene A');assert.equal(h.c.sceneMaterialsB.tag,'v5 scene B');assert.equal(h.values.play,0);
 h.c.morph(0);h.flush();assert.equal(h.values.note,53);assert.equal(h.values.gm_route1_amount,-.63);assert.deepEqual(vocal(h.state()),spec.vocal_legacy_defaults);
 h.c.morph(1);h.flush();assert.equal(h.values.note,80);assert.equal(h.values.gm_route8_amount,.77);assert.deepEqual(vocal(h.state()),spec.vocal_legacy_defaults);
});
check('Version 5 rejects missing or nonnumeric old fields in every scene before restoring materials',()=>{
 const h=setup(),m=attachMaterialManager(h);routes(h);h.c.capture_scene(0);h.c.capture_scene(1);
 const before=h.state(),scenes=h.scenes(),old=projection(before,spec.v5_parameters);
 for(const field of ['parameters','scene_a','scene_b'])for(const bad of ['note','gm_route8_amount','gm_env2_release']){
  const d={format:'dual-oscillator/5',parameters:plain(old),scene_a:plain(old),scene_b:plain(old),materials:{tag:'must not restore'}};
  delete d[field][bad];m.calls.length=0;h.loadDocument(d);h.flush();assert.deepEqual(h.state(),before);assert.deepEqual(h.scenes(),scenes);
  assert.match(h.last(1),new RegExp('Missing version 5 parameter: '+bad));assert.equal(m.calls.filter(c=>c[0]==='restore').length,0);
 }
 for(const field of ['parameters','scene_a','scene_b']){
  const d={format:'dual-oscillator/5',parameters:plain(old),scene_a:plain(old),scene_b:plain(old),materials:{tag:'must not restore'}};
  d[field].gm_lfo1_rate='0.25';m.calls.length=0;h.loadDocument(d);h.flush();assert.deepEqual(h.state(),before);assert.deepEqual(h.scenes(),scenes);assert.match(h.last(1),/Invalid numeric/);assert.equal(m.calls.filter(c=>c[0]==='restore').length,0);
 }
});
check('New factory examples declare suitable Drone or Pulse and route original material to usable destinations',()=>{
 const h=setup(),examples=spec.factories.slice(18);assert.equal(examples.length,12);
 assert.equal(examples.filter(f=>f.values.mode===0).length,7);assert.equal(examples.filter(f=>f.values.mode===2).length,5);
 for(let i=18;i<30;i++){
  h.c.factory(i);h.flush();assert.equal(h.values.play,0);const values=h.state();
  assert.equal(values.mode,examples[i-18].values.mode);assert.equal(values.gm_bypass,0);
  assert(Array.from({length:8},(_,n)=>n+1).some(n=>values['gm_route'+n+'_target']>0&&values['gm_route'+n+'_amount']!==0));
 }
});
check('Current format 9 rejects incomplete or nonnumeric global fields and scenes without partial mutation',()=>{
 const h=setup();routes(h);const before=h.state(),scenes=h.scenes();
 for(const field of ['parameters','scene_a','scene_b']){
  const missing=h.document();delete missing[field].gm_route8_amount;missing.parameters.note=90;
  h.loadDocument(missing);h.flush();assert.deepEqual(h.state(),before);assert.deepEqual(h.scenes(),scenes);assert.match(h.last(1),/Missing parameter: gm_route8_amount/);
  const invalid=h.document();invalid[field].gm_lfo1_rate='0.25';h.loadDocument(invalid);h.flush();assert.deepEqual(h.state(),before);assert.deepEqual(h.scenes(),scenes);assert.match(h.last(1),/Invalid numeric/);
 }
});
check('Current format 9 strictly requires all vocal controls in current values and both scenes',()=>{
 const h=setup();routes(h);h.c.capture_scene(0);h.c.capture_scene(1);const before=h.state(),scenes=h.scenes();
 for(const field of ['parameters','scene_a','scene_b'])for(const key of spec.vocal_parameters){
  const missing=h.document();delete missing[field][key];h.loadDocument(missing);h.flush();assert.deepEqual(h.state(),before);assert.deepEqual(h.scenes(),scenes);assert.match(h.last(1),new RegExp('Missing parameter: '+key));
  const invalid=h.document();invalid[field][key]='0';h.loadDocument(invalid);h.flush();assert.deepEqual(h.state(),before);assert.deepEqual(h.scenes(),scenes);assert.match(h.last(1),/Invalid numeric/);
 }
});
check('Amount edits create separate Undo entries and do not overwrite another route or restart playback',()=>{
 const h=setup();h.c.global_edit('gm_route1_amount',.32);h.flush();h.c.global_edit('gm_route2_amount',-.27);h.flush();
 assert.equal(h.c.soundUndoStack.length,2);h.c.undo_sound();h.flush();assert.equal(h.values.gm_route1_amount,.32);assert.equal(h.values.gm_route2_amount,0);
 assert.equal(h.values.play,0);h.c.redo_sound();h.flush();assert.equal(h.values.gm_route1_amount,.32);assert.equal(h.values.gm_route2_amount,-.27);
 h.c.global_edit('gm_route1_target',idFor('pitch'));h.flush();assert.equal(h.c.soundUndoStack.length,3);
 h.c.undo_sound();h.flush();assert.equal(h.values.gm_route1_target,0);assert.equal(h.values.gm_route1_amount,.32);assert.equal(h.values.gm_route2_amount,-.27);
});
check('Rapid same-route drags coalesce while different routes remain independently reversible',()=>{
 const h=setup();for(const v of [.1,.2,.4,.6]){h.c.global_edit('gm_route1_amount',v);h.advance(40);}
 assert.equal(h.c.soundUndoStack.length,0);h.advance(250);assert.equal(h.c.soundUndoStack.length,1);
 h.c.global_edit('gm_route2_amount',-.3);h.advance(250);assert.equal(h.c.soundUndoStack.length,2);
 h.c.undo_sound();h.flush();assert.equal(h.values.gm_route1_amount,.6);assert.equal(h.values.gm_route2_amount,0);
 h.c.undo_sound();h.flush();assert.equal(h.values.gm_route1_amount,0);
});
check('Scene morphing interpolates route amounts and changes selected destinations at midpoint',()=>{
 const h=setup();h.c.global_edit('gm_route1_target',idFor('pitch'));h.c.global_edit('gm_route1_amount',.4);h.c.global_edit('gm_lfo1_rate',.1);h.flush();h.c.capture_scene(0);
 h.c.global_edit('gm_route1_target',idFor('x_a_fold'));h.c.global_edit('gm_route1_source',2);h.c.global_edit('gm_route1_amount',-.2);h.c.global_edit('gm_lfo1_rate',10);h.flush();h.c.capture_scene(1);
 h.c.morph(.49);h.flush();assert.equal(h.values.gm_route1_target,idFor('pitch'));assert.equal(h.values.gm_route1_source,1);assert(Math.abs(h.values.gm_route1_amount-.106)<1e-10);
 h.c.morph(.5);h.flush();assert.equal(h.values.gm_route1_target,idFor('x_a_fold'));assert.equal(h.values.gm_route1_source,2);assert(Math.abs(h.values.gm_route1_amount-.1)<1e-10);assert(Math.abs(h.values.gm_lfo1_rate-1)<1e-10);
});
check('Latest panel edits merge into a pending sound load without resetting its deadline',()=>{
 const h=setup(),d=h.document();d.parameters.note=84;d.parameters.gm_route1_amount=-.8;d.parameters.gm_route1_target=idFor('pitch');
 h.loadDocument(d);const task=h.c.applyTask;assert.equal(h.c.transitionPhase,'waiting');
 h.c.global_edit('gm_route1_amount',.55);h.c.global_edit('gm_route1_target',idFor('x_b_pan'));h.c.global_edit('gm_route2_source',2);
 h.c.global_edit('gm_route2_amount',-.12);h.c.global_edit('gm_route1_target',idFor('x_a_fold'));
 assert.equal(h.c.applyTask,task);assert.equal(h.values.gm_route1_target,0);assert.equal(h.values.gm_route1_amount,.55);
 const pending=plain(h.c.pendingValues);h.c.global_edit('gm_route1_amount',NaN);h.c.global_edit('gm_route1_target',Infinity);assert.deepEqual(plain(h.c.pendingValues),pending);
 h.flush();assert.equal(h.values.note,84);assert.equal(h.values.gm_route1_amount,.55);assert.equal(h.values.gm_route1_target,idFor('x_a_fold'));
 assert.equal(h.values.gm_route2_amount,-.12);assert.equal(h.values.gm_route2_source,2);assert.equal(h.c.transitionPhase,'idle');
});
check('Latest panel edits also survive asynchronous material loading and never authorize autoplay',()=>{
 const h=setup(),m=attachMaterialManager(h),d=h.document();d.parameters.note=76;d.materials={tag:'new material'};h.values.play=1;
 h.loadDocument(d);h.advance(25);assert.equal(h.c.transitionPhase,'materials');const task=h.c.applyTask;
 h.c.global_edit('gm_route7_target',idFor('pitch'));h.c.global_edit('gm_route7_amount',-.44);h.c.global_edit('gm_lfo1_wave',4);h.c.global_edit('gm_lfo2_rate',.028);
 assert.equal(h.c.applyTask,task);h.flush();assert.equal(h.values.note,76);assert.equal(h.values.gm_route7_target,idFor('pitch'));assert.equal(h.values.gm_route7_amount,-.44);
 assert.equal(h.values.gm_lfo1_wave,4);assert.equal(h.values.gm_lfo2_rate,.028);assert.equal(m.current.tag,'new material');assert.equal(h.values.play,0);
});
check('Panel queries reflect saved intent and full context silently while preserving transport and pending edits',()=>{
 const h=setup();routes(h);h.c.capture_scene(0);h.c.capture_scene(1);h.c.expanded_command('play');
 h.c.jsarguments=['oscillator_presets.js','global-test'];const messages=[];h.c.messnamed=(...a)=>messages.push(a);
 const before=h.state(),scenes=h.scenes(),history=h.c.soundUndoStack.length;h.clear();h.c.global_edit('query');
 const reflected=messages.filter(a=>a[0]==='global-test-global-motion-state'&&a[1]==='reflect'),context=messages.filter(a=>a[0]==='global-test-global-motion-state'&&a[1]==='context');
 const liveKeys=['a_speech_word_bank','a_lpg_active','b_speech_word_bank','b_lpg_active','external_input','effective_mode'];
 assert.equal(reflected.length,spec.global_parameters.length);
 assert.equal(context.length,Object.keys(spec.schema).length-spec.global_parameters.length+liveKeys.length);
 for(const key of liveKeys)assert.equal(context.filter(a=>a[2]===key).length,1,'Missing or duplicate read-only context '+key);
 for(const side of ['a','b']){
  assert.deepEqual(context.find(a=>a[2]===side+'_speech_word_bank'),['global-test-global-motion-state','context',side+'_speech_word_bank',h.c.speechBank(side)]);
  assert.deepEqual(context.find(a=>a[2]===side+'_lpg_active'),['global-test-global-motion-state','context',side+'_lpg_active',h.c.plaitsLpgEligible(side)?1:0]);
 }
 for(const key of spec.global_parameters)assert.deepEqual(reflected.find(a=>a[2]===key),['global-test-global-motion-state','reflect',key,before[key]]);
 assert(messages.some(a=>a[0]==='global-test-expanded-editor-command'&&a[1]==='transport_state'&&a[2]===1));
 assert.deepEqual(h.state(),before);assert.deepEqual(h.scenes(),scenes);assert.equal(h.c.soundUndoStack.length,history);assert.equal(h.values.play,1);
 assert.equal(h.events.filter(e=>e.kind==='control').length,0);assert.equal(h.events.filter(e=>e.kind==='outlet').length,0);
 const d=h.document();d.parameters.gm_route1_target=idFor('x_a_pan');h.loadDocument(d);h.c.global_edit('gm_route1_target',idFor('x_b_pan'));
 const task=h.c.applyTask,pending=plain(h.c.pendingValues);h.c.global_edit('query');assert.equal(h.c.applyTask,task);assert.deepEqual(plain(h.c.pendingValues),pending);h.flush();assert.equal(h.values.gm_route1_target,idFor('x_b_pan'));
});
check('Panel edits cannot mutate non-global fields or accept non-finite saved values',()=>{
 const h=setup(),before=h.state();h.c.global_edit('note',90);h.c.global_edit('gm_missing',1);h.c.global_edit('gm_tempo',NaN);h.c.global_edit('gm_lfo1_rate',Infinity);h.flush();assert.deepEqual(h.state(),before);
 h.c.global_edit('gm_route1_amount',7);h.flush();assert.equal(h.values.gm_route1_amount,1);
 h.c.global_edit('gm_route1_source',0);h.flush();assert.equal(h.values.gm_route1_source,1);
});

check('Format 7 preserves every frozen current and scene field, all 138 targets and legacy source IDs',()=>{
 const frozen=JSON.parse(fs.readFileSync(path.join(root,'source/format7_contract.json'),'utf8'));
 assert.deepEqual(spec.v7_parameters,frozen.parameters);assert.equal(frozen.parameters.length,282);
 assert.deepEqual(motion.sources.map(s=>[s.id,s.kind,s.index]),[[1,'lfo',1],[2,'lfo',2],[3,'envelope',1],[4,'envelope',2],[5,'lfo',3],[6,'lfo',4]]);
 for(const id of [1,2,3,4]){
  const h=setup(),old=projection(frozen.defaults,frozen.parameters),a=plain(old),b=plain(old);
  old.gm_route8_source=id;old.gm_route8_target=138;old.gm_route8_amount=-.37;
  a.gm_route1_source=id;a.gm_route1_target=133;a.note=41;b.note=83;b.sp_phrase_word1=91;
  // Old documents cannot inject active future sources or routes.
  for(const section of [old,a,b])for(const key of spec.lfo_expansion_parameters)section[key]=999;
  h.loadDocument({format:'dual-oscillator/7',parameters:old,scene_a:a,scene_b:b});h.flush();
  for(const [actual,expected] of [[h.state(),old],[h.scenes().a,a],[h.scenes().b,b]]){
   assert.deepEqual(projection(actual,frozen.parameters),projection(expected,frozen.parameters));
   for(const key of spec.lfo_expansion_parameters)assert.equal(actual[key],spec.defaults[key],key);
  }
  assert.equal(h.values.play,0);
 }
});
check('Frozen format 7 is strict in every section and clamps corrupt sources to its own historical range',()=>{
 const h=setup(),m=attachMaterialManager(h),before=h.state(),scenes=h.scenes(),old=projection(before,spec.v7_parameters);
 for(const section of ['parameters','scene_a','scene_b'])for(const key of ['gm_route8_source','a_lpg_colour','sp_phrase_word16']){
  for(const invalid of [false,true]){
   const d={format:'dual-oscillator/7',parameters:plain(old),scene_a:plain(old),scene_b:plain(old),materials:{tag:'must not restore'}};
   if(invalid)d[section][key]='1';else delete d[section][key];m.calls.length=0;
   h.loadDocument(d);h.flush();assert.deepEqual(h.state(),before);assert.deepEqual(h.scenes(),scenes);
   assert.equal(m.calls.filter(call=>call[0]==='restore').length,0);assert.match(h.last(1),invalid?/Invalid numeric/:/Missing version 7 parameter/);
  }
 }
 const d={format:'dual-oscillator/7',parameters:plain(old)};d.parameters.gm_route1_source=6;d.parameters.gm_route1_target=138;
 h.loadDocument(d);h.flush();assert.equal(h.values.gm_route1_source,4);assert.equal(h.values.gm_route1_target,138);
});
check('New LFO settings and sixteen routes save, scene morph, and validate as current format 9',()=>{
 const h=setup();routes(h);h.c.global_edit('gm_lfo3_rate',.04);h.c.global_edit('gm_lfo4_rate',.09);
 h.c.global_edit('gm_lfo3_wave',6);h.c.global_edit('gm_lfo4_slew',1700);h.c.global_edit('gm_route9_source',5);h.c.global_edit('gm_route16_source',6);h.flush();
 h.c.capture_scene(0);const a=h.state();h.c.global_edit('gm_lfo3_rate',4);h.c.global_edit('gm_lfo4_rate',9);h.flush();h.c.capture_scene(1);const b=h.state();
 h.c.morph(.5);h.flush();assert(Math.abs(h.values.gm_lfo3_rate-.4)<1e-10);assert(Math.abs(h.values.gm_lfo4_rate-.9)<1e-10);
 h.c.save_to('expanded-motion.json');const d=JSON.parse(h.files['expanded-motion.json']);assert.equal(d.format,'dual-oscillator/9');assert.equal(Object.keys(d.parameters).length,432);
 assert.deepEqual(d.scene_a,a);assert.deepEqual(d.scene_b,b);h.c.factory(0);h.flush();h.c.load_from('expanded-motion.json');h.flush();assert.deepEqual(h.state(),d.parameters);
 for(const section of ['parameters','scene_a','scene_b']){
  const bad=plain(d);delete bad[section].gm_route16_enabled;const before=h.state();h.loadDocument(bad);h.flush();assert.deepEqual(h.state(),before);assert.match(h.last(1),/Missing parameter: gm_route16_enabled/);
 }
});
check('Speech identity protection and Prepare cover routes nine through sixteen',()=>{
 const h=setup();h.c.setControl('a_model',7);h.c.global_edit('gm_route16_target',idFor('a_morph'));h.c.global_edit('gm_route16_source',6);h.c.global_edit('gm_route16_amount',.3);h.flush();
 assert.equal(h.c.motionMayMove('a_morph'),true);h.c.speech_phrase_prepare();h.flush();assert.equal(h.values.gm_route16_enabled,0);assert.equal(h.c.motionMayMove('a_morph'),false);
 assert.equal(h.values.gm_route16_target,idFor('a_morph'));assert.equal(h.values.gm_route16_amount,.3);assert.equal(h.values.gm_route16_source,6);
});

const files=['oscillator_presets.js','instrument_spec.json','source/global_motion_spec.json','source/format7_contract.json','source/format8_contract.json','source/sequencer_spec.json','source/sequencer_body.js','source/controller_body.js','source/validate_controller.cjs','source/verify_global_motion_controller.cjs'];
const report={status:'passed',scope:'Deterministic Max API mocks for global modulation intent, independent route amounts, /1–/7 migration, frozen /5 and /7 contracts, current /9 validation, vocal compatibility, neutral sequencer additions, scene morphing, Undo/Redo, pending edits and silent authoritative queries; native Max and DSP not executed.',parameters:Object.keys(spec.schema).length,global_parameters:spec.global_parameters.length,legacy_v3_parameters:196,formats_tested:[1,2,3,4,5,7,9],checks,
 source_sha256:Object.fromEntries(files.map(f=>[f,crypto.createHash('sha256').update(fs.readFileSync(path.join(root,f))).digest('hex')]))};
fs.writeFileSync(path.join(root,'verification_global_motion_controller.json'),JSON.stringify(report,null,2)+'\n');
console.log(JSON.stringify({global_motion_controller_groups:checks.length,parameters:Object.keys(spec.schema).length,formats_tested:report.formats_tested,passed:true}));
