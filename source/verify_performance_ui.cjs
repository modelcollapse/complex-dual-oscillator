/* UI proxy routing and visible geometry; no native Max renderer or DSP. */
const fs=require('node:fs'),path=require('node:path'),vm=require('node:vm');
const assert=require('node:assert/strict'),crypto=require('node:crypto');
const root=path.resolve(__dirname,'..');
const patch=JSON.parse(fs.readFileSync(path.join(root,'Expanded_Performance.maxpat'),'utf8')).patcher;
const script=fs.readFileSync(path.join(root,'performance_ui.js'),'utf8');
const spec=JSON.parse(fs.readFileSync(path.join(root,'source/expanded_schema.json'),'utf8'));
const checks=[];
function check(name,body){body();checks.push({name,passed:true});}
function harness(initialize=true){
 const boxes=JSON.parse(JSON.stringify(patch.boxes.map(e=>e.box))),named={},calls=[];
 for(const b of boxes){
  b.messages=[];b.value=0;
  b.message=function(...args){
   this.messages.push(args);
   if(args[0]==='set')this.value=args[1];
   if(args[0]==='sendbox')this[args[1]]=args[2];
   if(args[0]==='active')this.active=args[1];
   if(args[0]==='text'||args[0]==='texton')this[args[0]]=args[1];
  };
  if(b.varname){assert(!named[b.varname],'Duplicate object name '+b.varname);named[b.varname]=b;}
 }
 const c={jsarguments:['performance_ui.js','panel-test'],Math,Number,String,Object,isFinite,
  patcher:{getnamed:name=>named[name]||null},messnamed:(...args)=>calls.push(args)};
 vm.createContext(c);vm.runInContext(script,c);
 if(initialize)c.init();
 return {c,boxes,named,calls};
}
const controlName=key=>'ui_'+key;
function visible(h){return h.boxes.filter(b=>b.presentation&&!b.hidden&&b.maxclass!=='panel'&&!/^mod_(range|badge)_/.test(b.varname||''));}
function overlap(a,b){const [x,y,w,h]=a.presentation_rect,[xx,yy,ww,hh]=b.presentation_rect;return x<xx+ww-1e-7&&xx<x+w-1e-7&&y<yy+hh-1e-7&&yy<y+h-1e-7;}

check('All 125 proxy parameters route to the parent and accepted values reflect silently',()=>{
 const h=harness();assert.equal(Object.keys(spec.schema).length,125);
 for(const [key,bounds] of Object.entries(spec.schema)){
  const before=h.c.state[key],value=bounds[2]?Math.round((bounds[0]+bounds[1])/2):(bounds[0]+bounds[1])/2;
  h.c.param(key,value);assert.equal(h.c.state[key],before,key+' wrote optimistic state');
  assert.deepEqual(h.calls.at(-1),['panel-test-expanded-edit',key,value]);
  const n=h.calls.length;h.c.reflect(key,value);
  assert.equal(h.c.state[key],value);assert.equal(h.named[controlName(key)].value,value);
  assert.equal(h.calls.length,n,'Accepted reflection fed back to the parent');
 }
 const n=h.calls.length;h.c.param('missing',1);h.c.param('x_a_level',NaN);h.c.param('x_a_level',Infinity);
 h.c.reflect('missing',2);h.c.reflect('x_a_level',NaN);assert.equal(h.calls.length,n);
});
check('Initialization preserves values already accepted before the panel initialized',()=>{
 const h=harness(false);h.c.reflect('x_a_model',8);h.c.reflect('x_a_level',.23);h.c.init();
 assert.equal(h.c.state.x_a_model,8);assert.equal(h.named.ui_x_a_level.value,.23);
 assert.deepEqual(h.calls,[['panel-test-expanded-editor-command','context_query']]);
});
check('All 81 source pairs expose only their method controls with no foreground overlaps beyond separately verified dial overlays',()=>{
 const h=harness();
 for(let a=0;a<9;a++)for(let b=0;b<9;b++){
  h.c.reflect('x_a_model',a);h.c.reflect('x_b_model',b);
  for(const side of ['a','b'])for(let mode=0;mode<9;mode++){
   for(const key of spec.groups[side+'_'+mode])assert.equal(!h.named[controlName(key)].hidden,mode===(side==='a'?a:b),key);
  }
  for(const key of [...spec.groups.a_common,...spec.groups.b_common,...spec.groups.a_motion,...spec.groups.b_motion,...spec.groups.interaction,...spec.groups.gestures])assert(!h.named[controlName(key)].hidden,key);
  const shown=visible(h);
  for(const o of shown){const [x,y,w,hh]=o.presentation_rect;assert(x>=0&&y>=0&&x+w<=1240&&y+hh<=440,`${a}/${b}: out of bounds ${o.varname||o.id}`);}
  for(let i=0;i<shown.length;i++)for(let j=i+1;j<shown.length;j++)assert(!overlap(shown[i],shown[j]),`${a}/${b}: ${shown[i].varname||shown[i].id} overlaps ${shown[j].varname||shown[j].id}`);
 }
});
check('Discrete model selection changes visibility only after authoritative reflection',()=>{
 const h=harness();h.c.param('x_a_model',8);
 assert.equal(h.c.state.x_a_model,1);assert.equal(h.named.ui_x_a_grain_position.hidden,true);
 assert.equal(h.named.ui_x_a_position.hidden,false);h.c.reflect('x_a_model',8);
 assert.equal(h.named.ui_x_a_grain_position.hidden,false);assert.equal(h.named.ui_x_a_position.hidden,true);
});
check('Contextual editor actions choose exact source side without changing sound state',()=>{
 const h=harness(),mapping={1:'waves',2:'partials',3:'partials',6:'audio',7:'audio',8:'audio'};
 for(const side of ['a','b'])for(let mode=0;mode<9;mode++){
  h.c.reflect('x_'+side+'_model',mode);const before=JSON.stringify(h.c.state),n=h.calls.length;
  h.c.edit(side);
  assert.equal(JSON.stringify(h.c.state),before);
  if(mapping[mode]){assert.equal(h.named['editor_'+side].hidden,false);assert.deepEqual(h.calls.at(-1),['panel-test-expanded-editor',mapping[mode],side]);assert.equal(h.calls.length,n+1);}
  else{assert.equal(h.named['editor_'+side].hidden,true);assert.equal(h.calls.length,n);}
 }
 const n=h.calls.length;h.c.edit('invalid');assert.equal(h.calls.length,n);
});
check('Inactive pulse, wavetable, phase-distortion, spectral and granular controls are accurate',()=>{
 const h=harness(),c=h.c,disabled=k=>h.named[controlName(k)].ignoreclick===1;
 c.reflect('x_a_model',0);c.reflect('x_a_wave',0);assert(disabled('x_a_pw'));c.reflect('x_a_wave',3);assert(!disabled('x_a_pw'));
 c.reflect('x_a_model',1);c.reflect('x_a_navigation',0);assert(!disabled('x_a_position'));assert(disabled('x_a_row'));assert(disabled('x_a_column'));
 c.reflect('x_a_navigation',1);assert(disabled('x_a_position'));assert(!disabled('x_a_row'));assert(!disabled('x_a_column'));
 c.reflect('x_a_model',4);c.reflect('x_a_pd_shape',0);assert(disabled('x_a_pd_resonance'));c.reflect('x_a_pd_shape',2);assert(!disabled('x_a_pd_resonance'));
 c.reflect('x_a_model',7);c.reflect('x_a_spectral_mode',0);assert(disabled('x_a_spectral_scan'));assert(!disabled('x_a_analysis_hz'));assert(!disabled('x_a_spectral_time'));
 c.reflect('x_a_spectral_mode',2);assert(!disabled('x_a_spectral_scan'));assert(disabled('x_a_analysis_hz'));assert(disabled('x_a_spectral_time'));
 c.reflect('x_a_model',8);c.reflect('x_b_model',0);assert(disabled('x_pm_ba'));assert(!disabled('x_pm_ab'));assert(!disabled('x_sync'));
 c.reflect('x_b_model',8);assert(disabled('x_pm_ab'));assert(!disabled('x_sync'));assert(disabled('x_feedback'));assert(disabled('x_reset'));
 c.reflect('x_a_model',0);assert(!disabled('x_pm_ba'));assert(!disabled('x_feedback'));assert(!disabled('x_reset'));
});
check('LFO targets 4 through 7 correctly mean Fold, Pan, Pitch and Level on both sources',()=>{
 const h=harness();
 for(const side of ['a','b'])for(let mode=0;mode<9;mode++)for(let target=4;target<=7;target++){
  h.c.reflect('x_'+side+'_model',mode);h.c.reflect('x_'+side+'_lfo_target',target);
  const expected=['Fold','Pan',side==='a'?'Pair pitch':'B pitch','Level'][target-4],context=h.c.motionContext(side);
  assert.equal(context.destination,expected);assert.equal(context.unused,false);
  assert.equal(h.named['label_x_'+side+'_lfo_target'].value,'LFO → '+expected);
  assert.equal(h.named['ui_x_'+side+'_lfo_depth'].ignoreclick,0);
 }
});
check('Method-specific LFO destinations become inactive only when the route is unavailable',()=>{
 const h=harness(),c=h.c;
 c.reflect('x_a_model',0);c.reflect('x_a_lfo_target',1);assert(c.motionContext('a').unused);
 c.reflect('x_a_lfo_target',3);c.reflect('x_a_wave',0);assert(c.motionContext('a').unused);c.reflect('x_a_wave',3);assert(!c.motionContext('a').unused);
 c.reflect('x_a_model',1);c.reflect('x_a_lfo_target',2);c.reflect('x_a_navigation',0);assert(c.motionContext('a').unused);c.reflect('x_a_navigation',1);assert(!c.motionContext('a').unused);
 c.reflect('x_a_lfo_target',1);assert.equal(c.motionContext('a').destination,'Grid row');
 c.reflect('x_a_model',7);c.reflect('x_a_spectral_mode',0);assert(c.motionContext('a').unused);c.reflect('x_a_spectral_mode',2);assert(!c.motionContext('a').unused);
 c.reflect('x_a_lfo_target',0);assert(c.motionContext('a').unused);
});
check('Serialized patch has no DSP, buffers or inlet/outlet boundary and connects every proxy',()=>{
 const boxes=patch.boxes.map(e=>e.box),lines=patch.lines.map(e=>e.patchline),named=n=>boxes.find(b=>b.varname===n);
 const connected=(a,b)=>lines.some(l=>l.source[0]===a.id&&l.destination[0]===b.id);
 assert.deepEqual(patch.rect,[0,0,1240,440]);assert.equal(patch.enablehscroll,0);assert.equal(patch.enablevscroll,0);
 assert(!boxes.some(b=>b.maxclass==='inlet'||b.maxclass==='outlet'));
 assert(!boxes.some(b=>b.maxclass==='newobj'&&/(?:^|\s)(?:gen~|poly~|buffer~|record~|adc~|dac~|cycle~|groove~)(?:\s|$)/.test(b.text)));
 const ui=named('performance_ui');assert.equal(ui.text,'js performance_ui.js #1');assert.equal(ui.numoutlets,0);
 for(const key of Object.keys(spec.schema)){
  const proxy=named(controlName(key)),pre=boxes.find(b=>b.text==='prepend param '+key);
  assert(proxy&&pre,key);assert(connected(proxy,pre)&&connected(pre,ui),key);
 }
 const receiver=named('accepted_parameters'),reflect=boxes.find(b=>b.text==='prepend reflect');
 assert.equal(receiver.text,'r #1-expanded-params');assert(connected(receiver,reflect)&&connected(reflect,ui));
 for(const side of ['a','b']){
  const message=boxes.find(b=>b.maxclass==='message'&&b.text==='edit '+side);
  assert(connected(named('editor_'+side),message)&&connected(message,ui));
 }
});

const sha=f=>crypto.createHash('sha256').update(fs.readFileSync(path.join(root,f))).digest('hex');
const report={status:'passed',scope:'UI-only proxy behavior, exact parent bus messages, and serialized geometry for all 81 source pairs; native Max rendering not executed.',parameters:125,model_pairs:81,presentation_size:[1240,440],no_additional_dsp:true,checks,source_sha256:Object.fromEntries(['Expanded_Performance.maxpat','performance_ui.js','source/expanded_schema.json'].map(f=>[f,sha(f)]))};
fs.writeFileSync(path.join(root,'verification_performance_ui.json'),JSON.stringify(report,null,2)+'\n');
console.log(JSON.stringify({performance_ui_groups:checks.length,model_pairs:81,passed:true}));
