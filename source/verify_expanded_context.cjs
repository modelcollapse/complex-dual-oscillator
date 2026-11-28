/* Source-level regressions: no generated files, audio or native UI required. */
const fs=require('node:fs'),path=require('node:path'),vm=require('node:vm'),assert=require('node:assert/strict');
const root=path.resolve(__dirname,'..'),source=f=>fs.readFileSync(path.join(__dirname,f),'utf8');
const spec=JSON.parse(source('expanded_schema.json'));
function harness(kind){
 const objects={},calls=[],outputs=[],globals={};let time=1000;
 const object=name=>objects[name]||(objects[name]={value:0,hidden:false,messages:[],message(...args){this.messages.push(args);if(args[0]==='set')this.value=args[1];if(args[0]==='sendbox')this[args[1]]=args[2];if(args[0]==='active')this.active=args[1];},getvalueof(){return this.value;}});
 const c={expandedSpec:JSON.parse(JSON.stringify(spec)),modelGroups:{},pageGroups:{},waveMotionTargets:{a:{position:1,row:2,column:3},b:{position:4,row:5,column:6}},
  jsarguments:['test','context-test'],Math,JSON,Number,String,Object,isFinite,
  Date:function(){this.getTime=()=>time;},Task:function(){this.schedule=()=>{};},Global:function(name){return globals[name]||(globals[name]={});},
  arrayfromargs:a=>Array.from(a),outlet:(...a)=>outputs.push(a),messnamed:(...a)=>calls.push(a),patcher:{getnamed:object}};
 vm.createContext(c);vm.runInContext(source('expanded_context_helpers.js')+'\n'+source(kind==='editor'?'expanded_ui_body.js':'performance_ui_body.js'),c);c.init();
 return {c,objects,object,calls,outputs,globals,advance:ms=>{time+=ms;}};
}
const checks=[];function check(name,body){body();checks.push(name);}
check('All81 method pairs keep reverse sync editable and preserve retained sync values',()=>{
 for(const kind of ['editor','performance']){
  const h=harness(kind),n=kind==='editor'?'x_sync':'ui_x_sync';
  for(let a=0;a<9;a++)for(let b=0;b<9;b++){
   h.c.reflect('x_a_model',a);h.c.reflect('x_b_model',b);h.c.reflect('x_sync',2);
   assert.equal(h.object(n).ignoreclick,0,kind+' '+a+'/'+b);
   assert.equal(h.c.state.x_sync,2);assert.equal(h.object(n).value,2);
   if(b===8)assert(h.object(n).hint.includes('reverses grain read speed'));
  }
  assert(!h.calls.some(a=>String(a[0]).endsWith('-expanded-edit')),'Context must not change sound values');
 }
});
check('Every editor page names the audible engine and activation is one explicit transport-preserving request',()=>{
 const h=harness('editor');h.c.reflect('x_a_level',.23);const state=JSON.stringify(h.c.state),before=h.outputs.length;
 for(let engine=0;engine<3;engine++)for(let page=0;page<4;page++){
  h.c.engine_context(engine);h.c.page(page);
  assert(h.object('editor_context').value.includes(['Coupled','Plaits / Warps','Expanded'][engine]));
  assert.equal(h.object('activate_expanded').hidden,engine===2);
  assert.equal(h.object('editor_context').value.includes('kept offline'),engine!==2);
 }
 assert.equal(JSON.stringify(h.c.state),state);assert.equal(h.outputs.length,before);
 h.c.engine_context(1);h.c.activate_expanded();assert.deepEqual(h.outputs.at(-1),[0,'activate_expanded']);
 assert.equal(JSON.stringify(h.c.state),state);assert.equal(h.c.transportPlaying,0);
 h.c.engine_context(2);const n=h.outputs.length;h.c.activate_expanded();assert.equal(h.outputs.length,n);
});
check('Both surfaces report actual base density and two-cycle response without changing requests',()=>{
 for(const kind of ['editor','performance'])for(const side of ['a','b']){
  const h=harness(kind),p='x_'+side+'_',prefix=kind==='editor'?'':'ui_';
  h.c.expandedRuntime.sourceFrames=[48000,48000];h.c.expandedRuntime.sampleRate=48000;
  h.c.reflect(p+'model',8);h.c.reflect(p+'grain_ms',1000);h.c.reflect(p+'grain_density',100);
  assert(h.object(prefix+p+'grain_density').hint.includes('15.5 grains/s'));
  assert.equal(h.c.state[p+'grain_density'],100);
  h.c.reflect(p+'model',7);h.c.reflect(p+'analysis_hz',20);h.c.reflect(p+'spectral_time',5);
  assert(h.object(prefix+p+'spectral_time').hint.includes('100.0 ms'));assert.equal(h.c.state[p+'spectral_time'],5);
 }
});
check('Resonance feedback uses observed rate/base pitch and clearly qualifies unknown or modulated values',()=>{
 for(const kind of ['editor','performance'])for(const side of ['a','b']){
  const h=harness(kind),p='x_'+side+'_',prefix=kind==='editor'?'':'ui_';
  h.c.reflect('x_a_cents',0);h.c.reflect('x_b_cents',0);h.c.reflect(p+'model',4);h.c.reflect(p+'pd_shape',2);h.c.reflect(p+'pd_resonance',16);
  assert(h.object(prefix+p+'pd_resonance').hint.includes('sample rate unknown'));
  h.c.expandedRuntime.sampleRate=48000;h.c.expandedRuntime.baseHz=4000;h.c.refresh_context();
  const hint=h.object(prefix+p+'pd_resonance').hint;
  assert(hint.includes('4.80'));assert(hint.includes('48000 Hz'));assert(hint.includes('base pitch'));assert(hint.includes('FM'));
  assert.equal(h.c.state[p+'pd_resonance'],16);
 }
});
check('Method context distinguishes short grids, custom bank parity, one voice and empty spectral slots on A/B',()=>{
 const h=harness('editor');
 for(const side of ['a','b']){
  const p='x_'+side+'_',i=side==='a'?0:1;h.c.expandedRuntime.frames[i]=8;
  h.c.reflect(p+'model',1);h.c.reflect(p+'navigation',1);assert(h.object('method_note_'+side).value.includes('8/32'));
  h.c.reflect(p+'model',2);assert(h.object(p+'odd_even').hint.includes('bank-row numbers'));
  h.c.reflect(p+'model',3);h.c.reflect(p+'voices',1);assert(h.object('method_note_'+side).value.includes('need more voices'));
  h.c.reflect(p+'model',7);h.c.reflect(p+'spectral_mode',2);h.c.expandedRuntime.spectra[i]=Array(16).fill(false);h.c.reflect(p+'spectral_scan',2.5);
  assert(h.object('method_note_'+side).value.includes('empty / silent'));
  h.c.expandedRuntime.spectra[i][3]=true;h.c.refresh_context();assert(h.object('method_note_'+side).value.includes('ready'));
  assert(h.object(p+'spectral_store').hint.includes('last Live/Held analysis'));
 }
});
check('Excitation and granular source readiness distinguish loaded buffers from live analysis inputs',()=>{
 const h=harness('editor');for(const side of ['a','b']){
  h.c.expandedRuntime.audioRunning=false;
  const p='x_'+side+'_';h.c.reflect(p+'model',6);h.c.reflect(p+'scan_excite',0);h.c.reflect(p+'scan_input',0);
  assert(h.object('method_note_'+side).value.includes('No excitation'));
  h.c.reflect(p+'scan_input',1);assert(h.object('method_note_'+side).value.includes('No excitation audio loaded'));
  assert(!h.object('method_note_'+side).value.includes('use HIT'),'A zero-energy HIT cannot excite this source');
  h.c.audio_input(side,1);assert(h.object('method_note_'+side).value.includes('Live input 1'));
  h.c.reflect(p+'model',8);assert(h.object('method_note_'+side).value.includes('No grain source loaded'));assert.equal(h.object('audio_input_'+side).ignoreclick,1);
  assert.equal(h.object('action_capture_spectrum_'+side).ignoreclick,1);
  h.c.reflect(p+'model',7);assert.equal(h.object('audio_input_'+side).ignoreclick,0);assert.equal(h.object('action_capture_spectrum_'+side).ignoreclick,1);
  h.c.sample_rate(48000,10);assert.equal(h.object('action_capture_spectrum_'+side).ignoreclick,0);
 }
});
check('Local pitch destinations describe pair scope on A and B-only scope on B',()=>{
 for(const kind of ['editor','performance']){
  const h=harness(kind);for(const side of ['a','b']){
   h.c.reflect('x_'+side+'_lfo_target',6);h.c.reflect('x_'+side+'_lfo_depth',-.3);
   const text=kind==='editor'?h.object('method_note_'+side).value:h.object('label_x_'+side+'_lfo_target').value;
   assert(text.includes(side==='a'?'Pair pitch':'B pitch'));assert.equal(h.c.state['x_'+side+'_lfo_depth'],-.3);
  }
 }
});
check('Material snapshots update both sides and publish context without edits or transport commands',()=>{
 const h=harness('editor'),state=JSON.stringify(h.c.state),before=h.outputs.length;
 h.globals['dualosc_assets_context-test']={state:JSON.stringify({sides:[0,1].map(i=>({frames:Array(i+2).fill([]),source:{frames:48000,sample_rate:48000},spectra:Array.from({length:512},(_,j)=>j===i*32?1:0)}))})};
 h.c.updateSourceInfo();assert.equal(h.c.expandedRuntime.frames[0],2);assert.equal(h.c.expandedRuntime.frames[1],3);
 assert.equal(h.c.expandedRuntime.spectra[0][0],true);assert.equal(h.c.expandedRuntime.spectra[1][1],true);
 const message=h.calls.findLast(a=>a[1]==='context_snapshot');assert(message);
 const panel=harness('performance'),panelState=JSON.stringify(panel.c.state);panel.c.context_snapshot(message[2]);
 assert.equal(panel.c.expandedRuntime.frames[1],3);assert.equal(JSON.stringify(panel.c.state),panelState);
 panel.c.context_snapshot('bad JSON');panel.c.context_snapshot('{}');assert.equal(panel.c.expandedRuntime.frames[1],3);
 assert.equal(JSON.stringify(h.c.state),state);assert.equal(h.outputs.length,before);
});
check('Unchanged context polling does not flood UI messages or emit parameter feedback',()=>{
 const h=harness('editor');h.c.sample_rate(48000,10);h.c.base_frequency(440);
 const messages=()=>Object.values(h.objects).reduce((sum,o)=>sum+o.messages.length,0),before=messages(),calls=h.calls.length;
 for(let i=0;i<20;i++){h.c.sample_rate(48000,10+i);h.c.base_frequency(440);}
 // audio_clock messages go only to the existing material service.
 assert.equal(messages()-before,20);assert.equal(h.calls.length,calls);
 assert(!h.calls.some(a=>String(a[0]).endsWith('-expanded-edit')));
});
check('Centered radial orbit offers one explicit offset edit while refresh and unrelated settings stay unchanged',()=>{
 for(const kind of ['editor','performance'])for(const side of ['a','b']){
  const h=harness(kind),p='x_'+side+'_',button=kind==='editor'?'hear_orbit_'+side:'editor_'+side;
  for(const [key,value] of Object.entries({model:5,terrain_surface:1,terrain_x:0,terrain_y:0,terrain_ratio:1,level:.37,semitones:7}))h.c.reflect(p+key,value);
  assert(h.c.expandedCenteredRadial(h.c.state,side));assert.equal(h.object(button).hidden,false);
  if(kind==='performance')assert(h.object(button).messages.some(a=>a[0]==='text'&&a[1]==='OFFSET ORBIT'));
  assert(h.object(button).hint.includes('keeps playback state'));
  const before=JSON.stringify(h.c.state),calls=h.calls.length,outputs=h.outputs.length;h.c.refresh();h.c.refresh_context();
  assert.equal(h.calls.length,calls);assert.equal(h.outputs.length,outputs);assert.equal(JSON.stringify(h.c.state),before);
  if(kind==='performance')h.c.edit(side);else h.c.hear_orbit(side);
  assert.deepEqual(h.calls.at(-1),['context-test-expanded-edit',p+'terrain_x',.25]);
  assert.equal(h.calls.length,calls+1);assert.equal(JSON.stringify(h.c.state),before,'Wait for authoritative reflection');assert.equal(h.outputs.length,outputs);
  for(const [key,value] of [['terrain_x',.25],['terrain_y',.1],['terrain_ratio',1.1],['terrain_surface',0]]){
   h.c.reflect(p+'terrain_x',0);h.c.reflect(p+'terrain_y',0);h.c.reflect(p+'terrain_ratio',1);h.c.reflect(p+'terrain_surface',1);h.c.reflect(p+key,value);
   assert(!h.c.expandedCenteredRadial(h.c.state,side));assert.equal(h.object(button).hidden,true);
   const n=h.calls.length;h.c.hear_orbit(side);assert.equal(h.calls.length,n,'Nonstatic settings need no correction');
  }
 }
});
console.log(JSON.stringify({expanded_context_groups:checks.length,method_pairs:81,passed:true,checks}));
