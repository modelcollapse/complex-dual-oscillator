/* Vocal integration regression: generated graph and controller behavior.
 * Generation is captured in memory, so this test never rebuilds the package. */
const fs=require('fs'),path=require('path'),vm=require('vm'),assert=require('assert'),cp=require('child_process');
const root=path.resolve(__dirname,'..'),checks=[];
const generated=JSON.parse(cp.execFileSync('python3',['-c',`
import contextlib,io,json,pathlib,runpy,sys
root=pathlib.Path(${JSON.stringify(root)})
sys.path.insert(0,str(root/'source'))
saved={}; original_read=pathlib.Path.read_text
def write(p,text,*args,**kwargs): saved[str(p)]=text; return len(text)
def read(p,*args,**kwargs): return saved[str(p)] if str(p) in saved else original_read(p,*args,**kwargs)
pathlib.Path.write_text=write;pathlib.Path.read_text=read
with contextlib.redirect_stdout(io.StringIO()):
 runpy.run_path(str(root/'source/build_controller.py'))
 runpy.run_path(str(root/'source/build_instrument.py'))
print(json.dumps({'spec':json.loads(saved[str(root/'instrument_spec.json')]),'controller':saved[str(root/'oscillator_presets.js')],'patch':json.loads(saved[str(root/'Complex_Dual_Oscillator.maxpat')])}))
`],{cwd:root,encoding:'utf8',maxBuffer:30e6}));
const spec=generated.spec,boxes=generated.patch.patcher.boxes.map(x=>x.box),lines=generated.patch.patcher.lines.map(x=>x.patchline);
function harness(){
 const objects={},events=[],named=[];let lookups=0;
 for(const [key,value] of Object.entries(spec.defaults))objects[key]={value,messages:[],getvalueof(){return this.value;},message(...args){this.messages.push(args);if(['int','float','set'].includes(args[0])&&typeof args[1]==='number')this.value=args[1];}};
 for(const name of ['engine_a','engine_b','a_speech_note','b_speech_note','a_aux_note','b_aux_note','decay','plaits_decay_note','warps_context_note','warps_algorithm_note','warps_freeze','shape_anchor','status','engine_context','tab_motion','sound_undo','sound_redo']) if(!objects[name])objects[name]={value:0,messages:[],getvalueof(){return this.value;},message(...args){this.messages.push(args);}};
 const c={console,JSON,Math,Number,String,Object,Array,isFinite,jsarguments:['oscillator_presets.js',321],arrayfromargs:a=>Array.from(a),outlet:(...a)=>events.push(a),messnamed:(...a)=>named.push(a),Task:function(fn){this.valid=true;this.schedule=()=>{};this.cancel=()=>{};this.freepeer=()=>{this.valid=false;};}};
 for(const key of Object.keys(objects)){objects[key].valid=true;objects[key].varname=key;}
 c.patcher={getnamed:key=>{lookups++;return objects[key]||null;}};vm.createContext(c);vm.runInContext(generated.controller,c);
 c.sound_edit=()=>{};
 return{c,objects,events,named,get lookups(){return lookups;},set(key,value){objects[key].value=value;},last(key,kind){const a=objects[key].messages.filter(x=>x[0]===kind);return a.length?a[a.length-1][1]:undefined;}};
}
function check(name,fn){fn();checks.push({name,passed:true});}
check('Current fields retain frozen 250/260/282/326 contracts and append silent sequencing settings',()=>{
 assert.equal(Object.keys(spec.schema).length,432);assert.equal(spec.v5_parameters.length,250);assert.equal(spec.v6_parameters.length,260);
 assert.equal(spec.v8_parameters.length,326);assert.equal(spec.sequencer_parameters.length,106);
 const frozen=JSON.parse(fs.readFileSync(path.join(root,'source/format8_contract.json'),'utf8'));
 for(const key of frozen.parameters){assert.deepEqual(spec.schema[key],frozen.schema[key]);assert.equal(spec.defaults[key],frozen.defaults[key]);}
 assert.equal(spec.defaults.seq_enabled,0);assert.equal(spec.defaults.seq_lane1_target,0);assert.equal(spec.defaults.seq_lane2_target,0);
 assert.equal(spec.format,'dual-oscillator/9');assert.equal(spec.speech_parameters.length,2);assert.equal(spec.phrase_parameters.length,20);
 assert.equal(spec.defaults.a_speech_words,1);assert.equal(spec.vocal_legacy_defaults.a_speech_words,0);
 assert.deepEqual(spec.schema.warps_pre_gain,[1,10,1]);assert.equal(spec.defaults.warps_pre_gain,4);
});
check('Valid Maxobj references are cached; invalid, missing and unknown-validity objects are not retained',()=>{
 const h=harness(),first=h.c.control('a_model'),count=h.lookups;
 for(let i=0;i<100;i++)assert.strictEqual(h.c.control('a_model'),first);
 assert.equal(h.lookups,count);
 first.valid=false;const replacement={...first,valid:true,value:7};h.objects.a_model=replacement;
 assert.strictEqual(h.c.control('a_model'),replacement);assert.equal(h.lookups,count+1);
 const n=h.lookups;assert.equal(h.c.control('new_dynamic',false),null);assert.equal(h.c.control('new_dynamic',false),null);assert.equal(h.lookups,n+2);
 h.objects.new_dynamic={valid:true,varname:'new_dynamic'};assert.strictEqual(h.c.control('new_dynamic'),h.objects.new_dynamic);
 h.objects.unknown={varname:'unknown'};const before=h.lookups;h.c.control('unknown');h.c.control('unknown');assert.equal(h.lookups,before+2);
});
check('Context refresh is read-only and unchanged metadata is idempotent',()=>{
 const h=harness(),before=JSON.stringify(h.c.capture());h.c.refreshControlContext();
 const count=Object.values(h.objects).reduce((n,o)=>n+o.messages.length,0);h.c.refreshControlContext();
 assert.equal(JSON.stringify(h.c.capture()),before);assert.equal(Object.values(h.objects).reduce((n,o)=>n+o.messages.length,0),count);
});
check('Format5 sounds/scenes migrate with original Speech routing; incomplete format6 is rejected',()=>{
 const h=harness(),old={};for(const key of spec.v5_parameters)old[key]=spec.defaults[key];old.a_model=7;old.mode=1;
 const data=JSON.parse(JSON.stringify({format:'dual-oscillator/5',parameters:old,scene_a:old,scene_b:old}));
 const value=h.c.decodePreset(data);assert.equal(value.values.a_speech_words,0);assert.equal(value.scenes.a.b_speech_words,0);assert.equal(value.values.warps_pre_gain,4);
 assert.throws(()=>h.c.decodePreset({format:'dual-oscillator/6',parameters:old}),/Missing version 6 parameter/);
 const current=JSON.parse(JSON.stringify(spec.defaults));current.a_speech_speed=.45;assert.equal(h.c.decodePreset({format:'dual-oscillator/6',parameters:current}).values.a_speech_speed,.45);
});
check('Speech words in Keys enable speed/prosody; vowels and Drone cannot accidentally gain internal pitch/Morph envelopes',()=>{
 const h=harness();h.set('engine',1);h.set('a_model',7);h.set('mode',1);h.set('a_speech_speed',.6);h.set('a_speech_prosody',-.4);h.c.plaits_harmonics('a',.8);h.c.refreshControlContext();
 assert.equal(h.last('engine_a','freq_mod'),-.4);assert.equal(h.last('engine_a','morph_mod'),.6);assert(h.objects.a_speech_speed.messages.some(x=>x[0]==='sendbox'&&x[1]==='ignoreclick'&&x[2]===0));
 h.c.plaits_morph('a',.73);assert.equal(h.last('engine_a','morph'),.73);
 h.c.plaits_harmonics('a',.1);assert.equal(h.last('engine_a','freq_mod'),0);assert.equal(h.last('engine_a','morph_mod'),0);
 h.set('mode',0);h.c.refreshControlContext();assert.equal(h.last('engine_a','morph_mod'),1);
 const before=h.objects.engine_a.messages.length;h.c.plaits_morph('a',.2);assert.equal(h.objects.engine_a.messages.length,before);
});
check('Legacy mode leaves native Morph CV semantics; word-bank LPG bypass applies per side',()=>{
 const h=harness();h.set('engine',1);h.set('mode',2);h.set('a_model',7);h.set('b_model',13);h.set('a_speech_words',0);h.c.plaits_harmonics('a',.8);h.c.refreshControlContext();
 assert.equal(h.last('engine_a','morph_mod'),1);assert.equal(h.last('decay','active'),0);
 h.c.plaits_harmonics('a',.15);h.c.refreshControlContext();assert.equal(h.last('decay','active'),1);
});
check('Speech Keys vowel LPG follows each side, Words selection and word-bank bypass',()=>{
 for(const side of ['a','b'])for(const words of [0,1])for(const harmonics of [.15,.8]){
  const h=harness(),other=side==='a'?'b':'a';h.set('engine',1);h.set('mode',1);h.set(side+'_model',7);h.set(other+'_model',13);h.set(side+'_speech_words',words);
  h.c.plaits_harmonics(side,harmonics);h.c.refreshControlContext();
  assert.equal(h.last('decay','active'),words===1&&harmonics===.15?1:0,JSON.stringify({side,words,harmonics}));
  if(words===1&&harmonics===.15)assert(h.last('plaits_decay_note','set').includes(side.toUpperCase()+' only'));
 }
 const h=harness();h.set('engine',1);h.set('mode',1);h.set('a_model',7);h.set('b_model',7);h.c.plaits_harmonics('a',.15);h.c.plaits_harmonics('b',.15);h.c.refreshControlContext();
 assert.equal(h.last('decay','active'),1);assert(h.last('plaits_decay_note','set').includes('Keys / words: A + B'));
});
check('AUX-only dependencies retain values and enabled AUX modulation restores the OUT controls',()=>{
 const h=harness();h.set('a_model',6);h.set('a_aux',1);h.c.refreshControlContext();assert.equal(h.last('a_harmonics','active'),0);
 const target= h.c.globalTargets.find(x=>x.key==='a_aux');assert(target);
 h.set('gm_route1_target',target.id);h.set('gm_route1_enabled',1);h.set('gm_route1_amount',-.2);h.c.refreshControlContext();assert.equal(h.last('a_harmonics','active'),1);
 h.set('gm_bypass',1);h.c.refreshControlContext();assert.equal(h.last('a_harmonics','active'),0);
 h.set('a_model',12);h.set('mode',1);h.c.refreshControlContext();assert.equal(h.last('a_morph','active'),1);
 h.set('mode',0);h.c.refreshControlContext();assert.equal(h.last('a_morph','active'),0);
});
check('Core Pulse Width LFO and Drone release states reflect actual consumers',()=>{
 const h=harness();h.set('engine',0);h.set('c_wave_a',0);h.set('c_wave_b',2);h.set('c_lfo1_target',3);h.set('mode',0);h.c.refreshControlContext();
 assert.equal(h.last('c_lfo1_depth','active'),0);assert.equal(h.last('c_mrelease','active'),0);assert.equal(h.last('c_release','active'),0);
 h.set('c_wave_b',3);h.set('mode',1);h.c.refreshControlContext();assert.equal(h.last('c_lfo1_depth','active'),1);assert.equal(h.last('c_mrelease','active'),1);
});
check('Freeze/Thaw restores a continuous algorithm value and contextual vocoder help',()=>{
 const h=harness();h.set('algorithm',6.75);h.c.warps_freeze();assert.equal(h.objects.algorithm.value,8);assert.equal(h.last('warps_freeze','text'),'THAW');
 h.c.warps_freeze();assert.equal(h.objects.algorithm.value,6.75);assert.equal(h.last('warps_freeze','text'),'FREEZE');
});
check('Editor activation changes only engine/page, retains drafts and does not start/stop transport',()=>{
 const h=harness();let selected=null;h.c.page=n=>{selected=n;};h.c.expanded_command('activate_expanded');assert.equal(selected,3);assert(!h.named.some(x=>/transport-output/.test(x[0])));
 h.set('warps_mod_source',2);h.c.warps_audio();assert.deepEqual(h.named.at(-1),['321-expanded-editor','audio','b']);
});
check('Generated graph initializes gain, patches Words in Keys and preserves Morph modulation through the opt-in bridge',()=>{
 const text=boxes.map(x=>x.text||'');assert(text.includes('loadmess pre_gain 4'));
 assert(text.includes('expr ($i1 == 2) || (($i1 == 1) && (($i2 >= 11) || (($i2 == 7) && $i3)))'));
 assert.equal(text.filter(x=>x==='snapshot~ 2').length,0);assert.equal(text.filter(x=>x==='qmetro 2').length,6);assert(text.includes('prepend plaits_morph a'));assert(text.includes('prepend plaits_harmonics b'));
 const named=Object.fromEntries(boxes.filter(x=>x.varname).map(x=>[x.varname,x]));
 assert.equal(named.warps_mod_selector.text,'selector~ 5 1');assert.equal(named.warps_audio_a.text,'groove~ #0-sourceA 1 @loop 1');
 assert.equal(named.warps_live_input.text,'adc~ 1 2');assert(lines.some(x=>x.source[0]===named.warps_mod_selector.id&&x.destination[0]===named.warps.id&&x.destination[1]===1));
 for(const side of ['a','b'])for(const kind of ['h','morph']){
  const clock=named['speech_'+kind+'_clock_'+side];assert(clock);assert(lines.some(x=>x.destination[0]===clock.id));
  assert(!lines.some(x=>x.destination[0]===clock.id&&boxes.find(b=>b.id===x.source[0]).text==='loadmess 1'));
 }
 for(const side of ['a','b']){
  const clock=named['speech_mod_clock_'+side];assert(clock);
  assert(!lines.some(x=>x.destination[0]===clock.id&&boxes.find(b=>b.id===x.source[0]).text==='loadmess 1'));
  for(const suffix of ['speech_speed','speech_prosody','lpg_colour'])assert(named['speech_mod_snapshot_'+side+'_'+suffix]);
 }
 for(const key of Object.keys(spec.schema))assert(named[key],key+' missing');
});
console.log(JSON.stringify({vocal_controls_groups:checks.length,passed:true,native_audio:'separate native harness required'}));
