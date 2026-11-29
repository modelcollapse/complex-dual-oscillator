/* Global Motion proxy behavior and presentation geometry. No native renderer/DSP. */
const fs=require('node:fs'),path=require('node:path'),vm=require('node:vm');
const assert=require('node:assert/strict'),crypto=require('node:crypto');
const root=path.resolve(__dirname,'..');
const patch=JSON.parse(fs.readFileSync(path.join(root,'Global_Motion.maxpat'),'utf8')).patcher;
const script=fs.readFileSync(path.join(root,'global_motion_ui.js'),'utf8');
const spec=JSON.parse(fs.readFileSync(path.join(root,'source/global_motion_spec.json'),'utf8'));
const checks=[];
function check(name,body){body();checks.push({name,passed:true});}
function harness(initialize=true){
 const boxes=JSON.parse(JSON.stringify(patch.boxes.map(e=>e.box))),named={},calls=[];
 for(const b of boxes){
  b.messages=[];b.value=0;
  b.message=function(...a){this.messages.push(a);if(a[0]==='set')this.value=a[1];if(a[0]==='clear')this.menuItems=[];if(a[0]==='append')(this.menuItems||(this.menuItems=[])).push(a[1]);if(a[0]==='sendbox')this[a[1]]=a[2];if(a[0]==='text'||a[0]==='texton')this[a[0]]=a[1];};
  if(b.varname){assert(!named[b.varname],b.varname);named[b.varname]=b;}
 }
 const c={arrayfromargs:a=>Array.from(a),jsarguments:['global_motion_ui.js','motion-test'],Math,Number,String,Object,isFinite,
  patcher:{getnamed:name=>named[name]||null},messnamed:(...a)=>calls.push(a)};
 vm.createContext(c);vm.runInContext(script,c);if(initialize)c.init();return {c,boxes,named,calls};
}
const idFor=key=>spec.targets.find(t=>t.key===key).id;
const overlap=(a,b)=>{const [x,y,w,h]=a.presentation_rect,[xx,yy,ww,hh]=b.presentation_rect;return x<xx+ww-1e-7&&xx<x+w-1e-7&&y<yy+hh-1e-7&&yy<y+h-1e-7;};

check('All 54 saved controls proxy to parent without optimistic writes and reflect silently',()=>{
 const h=harness();h.c.filter_engine(0);assert.equal(Object.keys(spec.schema).length,54);
 assert.deepEqual(h.calls[0],['motion-test-global-motion-edit','query']);
 for(const [key,[lo,hi,integer]] of Object.entries(spec.schema)){
  const before=h.c.state[key],value=integer?Math.round((lo+hi)/2):(lo+hi)/2;
  const shown=/_source$/.test(key)?value-1:/_amount$/.test(key)?value*100:value;
  h.c.param(key,shown);assert.equal(h.c.state[key],before,key+' wrote optimistic state');
  assert.deepEqual(h.calls.at(-1),['motion-test-global-motion-edit',key,value]);
  const n=h.calls.length;h.c.reflect(key,value);assert.equal(h.c.state[key],value);assert.equal(h.named['ui_'+key].value,shown);assert.equal(h.calls.length,n);
 }
 const n=h.calls.length;h.c.param('missing',1);h.c.param('gm_tempo',NaN);h.c.param('gm_tempo',Infinity);h.c.reflect('gm_tempo',Infinity);h.c.reflect('gm_route1_source',1.5);h.c.reflect('gm_tempo',400);
 assert.equal(h.calls.length,n);assert.equal(h.c.state.gm_tempo,160);
});
check('Percent amounts and source menu indices roundtrip independently on all eight routes',()=>{
 const h=harness();
 for(let i=1;i<=8;i++){
  const prefix='gm_route'+i+'_';const normalized=(i-4.5)/4;
  h.c.param(prefix+'amount',normalized*100);assert.deepEqual(h.calls.at(-1),['motion-test-global-motion-edit',prefix+'amount',normalized]);
  h.c.reflect(prefix+'amount',normalized);assert.equal(h.named['ui_'+prefix+'amount'].value,normalized*100);
  h.c.param(prefix+'source',i%4);assert.deepEqual(h.calls.at(-1),['motion-test-global-motion-edit',prefix+'source',i%4+1]);
  h.c.reflect(prefix+'source',i%4+1);assert.equal(h.named['ui_'+prefix+'source'].value,i%4);
 }
 for(let i=1;i<=8;i++)assert.equal(h.c.state['gm_route'+i+'_amount'],(i-4.5)/4);
});
check('Already accepted values survive delayed initialization and trigger an authoritative query',()=>{
 const h=harness(false);h.c.reflect('gm_lfo1_sync',1);h.c.reflect('gm_tempo',88);h.c.reflect('gm_route8_source',1);h.c.reflect('gm_route8_amount',-.65);h.c.init();
 assert.equal(h.c.state.gm_tempo,88);assert.equal(h.named.ui_gm_route8_amount.value,-65);assert.equal(h.named.ui_gm_route8_source.value,0);
 assert.deepEqual(h.calls.at(-1),['motion-test-global-motion-edit','query']);
});
check('Free rate and tempo division availability follows each LFO independently',()=>{
 const h=harness(),disabled=k=>h.named['ui_'+k].ignoreclick===1;
 assert(!disabled('gm_lfo1_rate'));assert(disabled('gm_lfo1_division'));assert(disabled('gm_tempo'));
 h.c.reflect('gm_lfo2_sync',1);assert(!disabled('gm_lfo1_rate'));assert(disabled('gm_lfo2_rate'));assert(!disabled('gm_lfo2_division'));assert(!disabled('gm_tempo'));
 h.c.reflect('gm_tempo',90);h.c.reflect('gm_lfo2_division',5);assert(h.named.lfo_status_2.value.includes('3.000 Hz'));
 h.c.reflect('gm_lfo1_rate',.031);assert(h.named.lfo_status_1.value.includes('0.031 Hz'));
 h.c.reflect('gm_lfo2_sync',0);assert(disabled('gm_tempo'));assert.equal(h.c.state.gm_lfo2_division,5);
});
check('Global envelope Release follows Drone gate policy without losing its saved times',()=>{
 const h=harness(),c=h.c;c.reflect('gm_env1_release',1700);c.reflect('gm_env2_release',4200);
 const before=JSON.stringify(c.state),calls=h.calls.length;c.context('mode',0);
 for(const i of [1,2]){assert.equal(h.named['ui_gm_env'+i+'_release'].ignoreclick,1);assert(h.named['ui_gm_env'+i+'_release'].hint.includes('holds the envelope gate open'));}
 c.context('mode',1);for(const i of [1,2])assert.equal(h.named['ui_gm_env'+i+'_release'].ignoreclick,0);
 c.context('mode',2);for(const i of [1,2])assert.equal(h.named['ui_gm_env'+i+'_release'].ignoreclick,0);
 assert.equal(JSON.stringify(c.state),before);assert.equal(h.calls.length,calls);
});
check('Multiple destinations share a source while keeping separate amounts and inactive settings',()=>{
 const h=harness(),c=h.c;
 c.reflect('gm_route1_target',idFor('x_a_position'));c.reflect('gm_route1_amount',.5);
 c.reflect('gm_route2_target',idFor('x_b_pan'));c.reflect('gm_route2_amount',-.15);
 c.context('engine',2);c.context('x_a_model',1);c.context('x_a_navigation',0);
 assert(c.routeContext(1).active);assert(c.routeContext(2).active);
 assert(h.named.route_status_1.value.includes('+50.0%'));assert(h.named.route_status_2.value.includes('-15.0%'));
 const saved=JSON.stringify(c.state);c.context('engine',0);
 assert(!c.routeContext(1).active);assert(c.routeContext(1).text.includes('Expanded'));
 assert.equal(JSON.stringify(c.state),saved);c.context('engine',2);assert(c.routeContext(1).active);
 c.reflect('gm_route3_target',idFor('pitch'));c.reflect('gm_route3_amount',.1);c.context('engine',1);assert(c.routeContext(3).active);
});
check('Route notes precisely identify method, waveform and navigation requirements',()=>{
 const h=harness(),c=h.c;
 function status(key,updates){for(const [k,v] of Object.entries(updates))c.context(k,v);c.reflect('gm_route1_target',idFor(key));c.reflect('gm_route1_amount',.25);return c.routeContext(1);}
 assert(!status('x_a_position',{engine:2,x_a_model:8}).active);
 assert(!status('x_a_position',{x_a_model:1,x_a_navigation:1}).active);
 assert(status('x_a_position',{x_a_navigation:0}).active);
 assert(!status('x_a_column',{x_a_navigation:0}).active);assert(status('x_a_column',{x_a_navigation:1}).active);
 assert(!status('x_a_pw',{x_a_model:0,x_a_wave:0}).active);assert(status('x_a_pw',{x_a_wave:3}).active);
 assert(!status('c_pw_a',{engine:0,c_wave_a:0}).active);assert(status('c_pw_a',{c_wave_a:3}).active);
 assert(!status('x_a_pd_resonance',{engine:2,x_a_model:4,x_a_pd_shape:0}).active);assert(status('x_a_pd_resonance',{x_a_pd_shape:2}).active);
 assert(!status('x_a_spectral_scan',{x_a_model:7,x_a_spectral_mode:0}).active);assert(status('x_a_spectral_scan',{x_a_spectral_mode:2}).active);
 assert(!status('x_a_analysis_hz',{x_a_spectral_mode:2}).active);assert(status('x_a_analysis_hz',{x_a_spectral_mode:0}).active);
 assert(!status('x_pm_ab',{x_b_model:8}).active);assert(status('x_pm_ab',{x_b_model:0}).active);
 assert(!status('x_feedback',{x_a_model:8,x_b_model:8}).active);
 assert(status('c_attack',{engine:1,mode:0}).active);assert(status('c_attack',{}).text.includes('Drone onset'));
 assert(status('c_decay',{}).active);assert(status('c_sustain',{}).text.includes('Drone level'));
 assert(!status('c_release',{}).active);assert(status('c_release',{mode:2}).active);
 assert(!status('c_mrelease',{engine:0,mode:0}).active);assert(status('c_mrelease',{mode:1}).active);
 c.reflect('gm_route1_amount',0);assert(c.routeContext(1).text.includes('Amount 0%'));
 c.reflect('gm_route1_target',0);assert.equal(c.routeContext(1).text,'Off');
});
check('OUT-only routes explain full AUX without becoming falsely inactive when AUX is modulated',()=>{
 const h=harness(),c=h.c;c.context('engine',1);c.context('mode',0);
 const cases=[[6,'harmonics'],[10,'harmonics'],[10,'morph'],[11,'harmonics'],[11,'morph'],[12,'harmonics'],[12,'morph']];
 for(const side of ['a','b'])for(const [model,role] of cases){
  const key=side+'_'+role;c.context(side+'_model',model);c.context(side+'_aux',1);
  c.reflect('gm_route1_target',idFor(key));c.reflect('gm_route1_amount',.25);
  c.reflect('gm_route2_target',0);assert(!c.routeContext(1).active,key+' AUX-only');assert(c.routeContext(1).text.includes('OUT only'));
  const saved=JSON.stringify(c.state);c.context(side+'_aux',.5);assert(c.routeContext(1).active);assert.equal(JSON.stringify(c.state),saved);
  c.context(side+'_aux',1);c.reflect('gm_route2_target',idFor(side+'_aux'));c.reflect('gm_route2_amount',-.2);c.reflect('gm_route2_enabled',1);
  assert(c.routeContext(1).active,key+' AUX can move');assert(c.routeContext(1).text.includes('OUT/AUX is modulated'));
  c.reflect('gm_route2_enabled',0);assert(!c.routeContext(1).active);
  c.reflect('gm_route2_enabled',1);c.reflect('gm_route2_amount',0);assert(!c.routeContext(1).active);
 }
 c.reflect('gm_route2_target',0);c.context('a_model',12);c.context('a_aux',1);c.context('mode',1);
 c.reflect('gm_route1_target',idFor('a_morph'));assert(c.routeContext(1).active,'Modal struck exciter still changes with damping');
 c.context('a_model',2);c.context('a_timbre',0);c.reflect('gm_route1_target',idFor('a_harmonics'));
 assert(c.routeContext(1).active);assert(c.routeContext(1).text.includes('Needs FM depth'));
 c.context('a_model',1);assert(c.routeContext(1).active);assert(c.routeContext(1).text.includes('AUX needs Fold'));
 c.context('a_timbre',.3);assert(!c.routeContext(1).text.includes('needs Fold'));
 for(const [engine,indexKey,target] of [[0,'c_index','c_feedback'],[2,'x_index','x_fm_ab']]){
  c.context('engine',engine);c.context(indexKey,0);c.reflect('gm_route1_target',idFor(target));
  assert(c.routeContext(1).active);assert(c.routeContext(1).text.includes('Needs FM/PM index'));
  c.context(indexKey,.5);assert(!c.routeContext(1).text.includes('Needs FM/PM index'));
 }
});
check('Six appended Speech and LPG destinations retain stable IDs, ranges and independent route amounts',()=>{
 const expected=[['a_speech_speed',133,-1,1,'speech_words_only'],['a_speech_prosody',134,-1,1,'speech_words_only'],['b_speech_speed',135,-1,1,'speech_words_only'],['b_speech_prosody',136,-1,1,'speech_words_only'],['a_lpg_colour',137,0,1,'lpg_only'],['b_lpg_colour',138,0,1,'lpg_only']];
 const h=harness(),c=h.c;c.filter_engine(0);assert.equal(spec.targets.length-1,138);
 for(const [i,[key,id,lo,hi,flag]] of expected.entries()){
  const target=spec.targets[id];assert.equal(target.key,key);assert.equal(target.engine,1);assert.equal(target.side,key[0]);assert.equal(target.low,lo);assert.equal(target.high,hi);assert.equal(target[flag],true);
  const row=i+1,p='gm_route'+row+'_',amount=(i+1)/10;c.reflect(p+'target',id);c.reflect(p+'amount',amount);
  assert.equal(c.visibleTargets[row][h.named['ui_'+p+'target'].value],id);assert.equal(c.state[p+'amount'],amount);
 }
 const before=JSON.stringify(c.state),calls=h.calls.length;c.context('engine',0);c.context('engine',1);c.search('speech');c.clear_search();
 assert.equal(JSON.stringify(c.state),before);assert.equal(h.calls.length,calls);
});
check('Speech Speed and Prosody follow each side effective word bank, articulation and trigger mode',()=>{
 const h=harness(),c=h.c;c.context('engine',1);c.reflect('gm_route1_amount',.4);
 for(const side of ['a','b'])for(const role of ['speech_speed','speech_prosody']){
  c.reflect('gm_route1_target',idFor(side+'_'+role));c.context(side+'_model',7);c.context(side+'_speech_words',1);c.context(side+'_harmonics',0);
  for(const mode of [1,2])for(let bank=0;bank<5;bank++){
   c.context('mode',mode);c.context(side+'_speech_word_bank',bank);assert(c.routeContext(1).active,side+' '+role+' bank '+bank+' mode '+mode);
  }
  const saved=JSON.stringify(c.state),calls=h.calls.length;
  c.context(side+'_speech_word_bank',-1);c.context(side+'_harmonics',1);assert(!c.routeContext(1).active);assert(c.routeContext(1).text.includes('LPC word bank'));
  c.context(side+'_speech_word_bank',0);c.context(side+'_harmonics',0);assert(c.routeContext(1).active,'effective bank overrides base Voice');
  c.context(side+'_speech_words',0);assert(!c.routeContext(1).active);assert(c.routeContext(1).text.includes('Word controls'));
  c.context(side+'_speech_words',1);c.context('mode',0);assert(!c.routeContext(1).active);assert(c.routeContext(1).text.includes('Keys or Pulse'));
  c.context('mode',1);c.context(side+'_model',6);assert(!c.routeContext(1).active);assert(c.routeContext(1).text.includes('Speech '+side.toUpperCase()));
  c.context(side+'_model',7);c.context('engine',2);assert(!c.routeContext(1).active);c.context('engine',1);assert(c.routeContext(1).active);
  const other=side==='a'?'b':'a';c.context(other+'_speech_word_bank',-1);assert(c.routeContext(1).active,'other side bank does not disable this route');
  assert.equal(JSON.stringify(c.state),saved);assert.equal(h.calls.length,calls);
 }
});
check('Speech routes keep conservative base-value feedback until effective bank context arrives',()=>{
 for(const side of ['a','b'])for(const role of ['speech_speed','speech_prosody']){
  const h=harness(),c=h.c;c.context('engine',1);c.context('mode',1);c.context(side+'_model',7);c.context(side+'_speech_words',1);c.reflect('gm_route1_target',idFor(side+'_'+role));c.reflect('gm_route1_amount',.3);
  for(const harmonics of [0,1/3]){c.context(side+'_harmonics',harmonics);assert(c.routeContext(1).active);assert(c.routeContext(1).text.includes('Needs an LPC word bank'));}
  c.context(side+'_harmonics',.6);assert(c.routeContext(1).active);assert(!c.routeContext(1).text.includes('Needs an LPC word bank'));
  c.context(side+'_speech_word_bank',-1);assert(!c.routeContext(1).active,'effective no-bank state replaces permissive legacy fallback');
  c.context(side+'_speech_word_bank',4);assert(c.routeContext(1).active);
 }
});
check('LPG Colour uses independent authoritative voice feedback with a conservative legacy fallback',()=>{
 for(const side of ['a','b']){
  const h=harness(),c=h.c;c.context('engine',1);c.reflect('gm_route1_target',idFor(side+'_lpg_colour'));c.reflect('gm_route1_amount',-.4);
  const scenarios=[
   [0,0,1,0,false],[0,1,1,0,false],[0,2,1,0,true],
   [7,1,1,0,true],[7,1,0,0,false],[7,1,1,1,false],
   [7,2,0,0,true],[7,2,1,1,false],[11,2,1,0,false],[15,2,1,0,false]
  ];
  for(const [model,mode,words,harmonics,active] of scenarios){
   c.context(side+'_model',model);c.context('mode',mode);c.context(side+'_speech_words',words);c.context(side+'_harmonics',harmonics);
   assert.equal(c.routeContext(1).active,active,side+' LPG fallback '+[model,mode,words,harmonics]);
  }
  c.context(side+'_model',0);c.context('mode',2);c.context(side+'_lpg_active',0);assert(!c.routeContext(1).active);assert(c.routeContext(1).text.includes('bypasses its LPG'));
  c.context(side+'_lpg_active',1);assert(c.routeContext(1).active);
  const other=side==='a'?'b':'a';c.context(other+'_lpg_active',0);assert(c.routeContext(1).active,'other side LPG feedback is independent');
  const saved=JSON.stringify(c.state),calls=h.calls.length;c.context('engine',0);assert(!c.routeContext(1).active);c.context('engine',1);assert(c.routeContext(1).active);
  c.context(side+'_lpg_active',0);c.context(side+'_lpg_active',1);assert.equal(JSON.stringify(c.state),saved);assert.equal(h.calls.length,calls);
 }
});
check('Naive Speech full AUX dims OUT-only macros unless Voice or OUT/AUX can move',()=>{
 for(const side of ['a','b'])for(const role of ['timbre','morph']){
  const h=harness(),c=h.c,other=side==='a'?'b':'a';c.context('engine',1);c.context('mode',1);c.context('external_input',0);
  c.context(side+'_model',7);c.context(side+'_harmonics',0);c.context(side+'_aux',1);c.context(side+'_depth',0);c.context(side+'_target',0);
  c.reflect('gm_route1_target',idFor(side+'_'+role));c.reflect('gm_route1_amount',.25);
  assert(!c.routeContext(1).active);assert(c.routeContext(1).text.includes('OUT only'));
  c.reflect('gm_route2_target',idFor(other+'_harmonics'));c.reflect('gm_route2_amount',.2);assert(!c.routeContext(1).active,'other side Voice cannot move this side');
  c.reflect('gm_route2_target',idFor(side+'_harmonics'));assert(c.routeContext(1).active,'Voice route can leave Naive Speech');
  c.reflect('gm_route2_enabled',0);assert(!c.routeContext(1).active);c.reflect('gm_route2_enabled',1);c.reflect('gm_route2_amount',0);assert(!c.routeContext(1).active);
  c.reflect('gm_route2_target',idFor(side+'_aux'));c.reflect('gm_route2_amount',-.2);assert(c.routeContext(1).active);assert(c.routeContext(1).text.includes('OUT/AUX is modulated'));
  c.reflect('gm_route2_amount',0);const saved=JSON.stringify(c.state),calls=h.calls.length;
  c.context(side+'_depth',.2);assert(c.routeContext(1).active,'local Voice modulation can leave Naive Speech');
  c.context(side+'_target',1);assert(!c.routeContext(1).active,'local Timbre motion cannot change Voice');
  c.context(side+'_depth',0);c.context(side+'_harmonics',.2);assert(c.routeContext(1).active);c.context(side+'_harmonics',0);
  c.context('external_input',1);assert(c.routeContext(1).active,'external excitation uses a different Speech path');c.context('external_input',0);
  c.context(side+'_aux',.5);assert(c.routeContext(1).active);c.context(side+'_aux',1);assert(!c.routeContext(1).active);
  assert.equal(JSON.stringify(c.state),saved);assert.equal(h.calls.length,calls);
 }
});
check('Search and engine filters map visible choices back to stable IDs and preserve saved targets',()=>{
 const h=harness(),c=h.c;assert.equal(spec.targets.length,Number(spec.schema.gm_route1_target[1])+1);
 const saved=idFor('x_a_position');c.reflect('gm_route1_target',saved);c.reflect('gm_route1_amount',.37);
 const before=JSON.stringify(c.state),calls=h.calls.length;
 c.context('engine',0);c.search('pulse width');
 assert.equal(JSON.stringify(c.state),before);assert.equal(h.calls.length,calls);
 assert(c.visibleTargets[1].includes(saved));assert(h.named.ui_gm_route1_target.menuItems.at(-1).includes('saved selection'));
 const target=idFor('c_pw_a'),index=c.visibleTargets[1].indexOf(target);assert(index>0);assert.notEqual(index,target);
 c.param('gm_route1_target',index);assert.deepEqual(h.calls.at(-1),['motion-test-global-motion-edit','gm_route1_target',target]);
 assert.equal(c.state.gm_route1_target,saved); // Parent acceptance is still required.
 const n=h.calls.length;c.param('gm_route1_target',999);c.param('gm_route1_target',.5);assert.equal(h.calls.length,n);
 c.clear_search();c.filter_engine(0);
 for(const engine of [0,1,2])for(let row=1;row<=8;row++)for(const target of spec.targets){
  c.context('engine',engine);c.reflect('gm_route'+row+'_target',target.id);
  assert.equal(c.visibleTargets[row][h.named['ui_gm_route'+row+'_target'].value],target.id);
 }
 c.search('no possible destination');assert.deepEqual(Array.from(c.visibleTargets[1]),[0,c.state.gm_route1_target]);
 const n2=h.calls.length;c.focus_target('x_a_position');assert.equal(c.filterMode,0);assert(c.visibleTargets[1].includes(saved));assert.equal(h.calls.length,n2);
});
check('Global and row bypass retain settings while accepted envelope routes expose their source',()=>{
 const h=harness(),c=h.c;c.context('engine',2);c.context('x_a_model',1);
 c.reflect('gm_route1_target',idFor('x_a_position'));c.reflect('gm_route1_amount',.42);c.reflect('gm_route1_source',3);
 assert(c.routeContext(1).text.includes('Envelope 1'));
 c.reflect('gm_route1_enabled',0);assert(c.routeContext(1).text.includes('Bypassed'));assert.equal(c.state.gm_route1_amount,.42);
 c.reflect('gm_route1_enabled',1);assert(c.routeContext(1).active);
 c.reflect('gm_bypass',1);assert(c.routeContext(1).text.includes('all motion'));assert.equal(c.state.gm_route1_target,idFor('x_a_position'));
 c.reflect('gm_bypass',0);assert(c.routeContext(1).active);
});
check('Actual meter reflection clamps malformed ranges without editing saved state or feedback',()=>{
 const h=harness(),before=JSON.stringify(h.c.state),n=h.calls.length;
 h.c.meter(1,.37,.62);assert.equal(h.c.meters[1].value,.37);assert.deepEqual(h.named.motion_meter_1.messages.at(-1),['meter',.37,.62,0]);
 h.c.meter(2,-5,2);assert.deepEqual(h.named.motion_meter_2.messages.at(-1),['meter',-1,1,0]);
 const count=h.named.motion_meter_1.messages.length;h.c.meter(1,NaN,0);h.c.meter(1,0,Infinity);h.c.meter(5,0,0);assert.equal(h.named.motion_meter_1.messages.length,count);
 h.c.meter(3,.8,.8);assert.deepEqual(h.named.motion_meter_3.messages.at(-1),['meter',.8,.8,1]);h.c.meter(4,-.4,2);assert.deepEqual(h.named.motion_meter_4.messages.at(-1),['meter',0,1,1]);assert.equal(JSON.stringify(h.c.state),before);assert.equal(h.calls.length,n);
});
check('Local transport uses parent requests and accurately reflects update cancellation',()=>{
 const h=harness(),c=h.c;
 for(const action of ['toggle_play','play','stop','hit','panic','transport_query']){c.command(action);assert.deepEqual(h.calls.at(-1),['motion-test-expanded-host-command',action]);}
 const n=h.calls.length;c.command('delete_sound');assert.equal(h.calls.length,n);
 c.transport_state(1,0,0);assert.equal(h.named.motion_play.text,'STOP');assert.equal(h.named.motion_transport_status.value,'Playing');
 c.transport_state(0,1,1);assert.equal(h.named.motion_play.text,'STOP');assert(h.named.motion_transport_status.value.includes('resumes'));
 c.transport_state(0,1,0);assert(h.named.motion_transport_status.value.includes('stays stopped'));
 c.transport_state(0,0,0);assert.equal(h.named.motion_play.text,'PLAY');assert.equal(h.named.motion_transport_status.value,'Stopped');assert.equal(h.calls.length,n);
});
check('Shared Source Editor navigation and context queries leave sound, routing, transport and view state unchanged',()=>{
 const h=harness(),c=h.c;c.reflect('gm_route1_target',idFor('x_a_position'));c.reflect('gm_route1_amount',.37);c.search('position');c.meter(3,.42,.42);
 const before=JSON.stringify({state:c.state,contexts:c.contexts,meters:c.meters,targets:c.visibleTargets,query:c.searchQuery,filter:c.filterMode,focus:c.focusedTarget});
 const sends=h.calls.length,messages=h.boxes.reduce((n,b)=>n+b.messages.length,0);
 c.context_query();
 for(const [kind,side] of [['waves','a'],['partials','b'],['audio',1]]){c.open_editor(kind,side);c.context_query();}
 assert.equal(JSON.stringify({state:c.state,contexts:c.contexts,meters:c.meters,targets:c.visibleTargets,query:c.searchQuery,filter:c.filterMode,focus:c.focusedTarget}),before);
 assert.equal(h.calls.length,sends);assert.equal(h.boxes.reduce((n,b)=>n+b.messages.length,0),messages);
});
check('The complete workspace has no foreground overlaps and stays within its window',()=>{
 const h=harness(),shown=h.boxes.filter(b=>b.presentation&&!b.hidden&&b.maxclass!=='panel');
 assert.deepEqual(patch.rect,[0,0,1120,900]);assert.equal(patch.enablehscroll,0);assert.equal(patch.enablevscroll,0);
 for(const b of shown){const [x,y,w,hh]=b.presentation_rect;assert(x>=0&&y>=0&&x+w<=1120&&y+hh<=900,b.varname||b.id);}
 for(let i=0;i<shown.length;i++)for(let j=i+1;j<shown.length;j++)assert(!overlap(shown[i],shown[j]),(shown[i].varname||shown[i].id)+' overlaps '+(shown[j].varname||shown[j].id));
});
check('Every proxy and accepted-state bus is connected with one host inlet and no synthesis objects',()=>{
 const boxes=patch.boxes.map(e=>e.box),lines=patch.lines.map(e=>e.patchline),named=n=>boxes.find(b=>b.varname===n);
 const connected=(a,b)=>lines.some(l=>l.source[0]===a.id&&l.destination[0]===b.id),ui=named('global_motion_ui');
 assert.equal(ui.text,'js global_motion_ui.js #1');assert.equal(ui.numoutlets,0);
 assert.equal(boxes.filter(b=>b.maxclass==='inlet').length,1);assert(!boxes.some(b=>b.maxclass==='outlet'));
 assert(connected(named('host_commands'),ui));
 for(const key of Object.keys(spec.schema)){
  const proxy=named('ui_'+key),pre=boxes.find(b=>b.text==='prepend param '+key);assert(proxy&&pre,key);assert(connected(proxy,pre)&&connected(pre,ui),key);
 }
 for(const [name,bus] of [['accepted_motion_state','r #1-global-motion-state'],['accepted_transport_state','r #1-expanded-editor-command']]){assert.equal(named(name).text,bus);assert(connected(named(name),ui));}
 assert(!boxes.some(b=>b.maxclass==='newobj'&&/(?:^|\s)(?:gen~|poly~|buffer~|record~|adc~|dac~|cycle~|groove~)(?:\s|$)/.test(b.text)));
 assert(!/new Task|setTimeout|setInterval/.test(script));
});
check('Read-only graphics draw only actual snapshots and have no timer or outgoing messages',()=>{
 const meter=fs.readFileSync(path.join(root,'global_motion_meter.js'),'utf8'),calls=[];
 const g={init(){},redraw(){calls.push('redraw');},set_source_rgba(){},rectangle(){},fill(){},set_line_width(){},move_to(){},line_to(){},stroke(){}};
 const c={mgraphics:g,box:{rect:[0,0,260,26]},Number,Math,isFinite};vm.createContext(c);vm.runInContext(meter,c);c.paint();assert.equal(c.hasSample,false);
 c.meter(-.2,.75);assert.equal(c.output,-.2);assert.equal(c.cycle,.75);assert.equal(c.hasSample,true);c.paint();
 c.meter(.7,.7,1);assert.equal(c.unipolar,true);c.paint();const n=calls.length;c.meter(NaN,0);assert.equal(calls.length,n);assert(!/new Task|setTimeout|setInterval|outlet\(/.test(meter));
});

const files=['Global_Motion.maxpat','global_motion_ui.js','global_motion_meter.js','source/global_motion_spec.json'];
const report={status:'passed',scope:'Global Motion proxy routing, independent percent amounts, authoritative reflection, contextual availability, transport, actual-snapshot-only meters and serialized geometry; native Max rendering/DSP not executed.',parameters:Object.keys(spec.schema).length,routes:spec.route_count,destinations:spec.targets.length-1,presentation_size:[1120,900],checks,source_sha256:Object.fromEntries(files.map(f=>[f,crypto.createHash('sha256').update(fs.readFileSync(path.join(root,f))).digest('hex')]))};
fs.writeFileSync(path.join(root,'verification_global_motion_ui.json'),JSON.stringify(report,null,2)+'\n');
console.log(JSON.stringify({global_motion_ui_groups:checks.length,routes:spec.route_count,destinations:spec.targets.length-1,passed:true}));
