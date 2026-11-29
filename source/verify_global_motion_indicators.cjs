/* Independent range math + read-only overlay contracts; no native Max renderer. */
const fs=require('node:fs'),path=require('node:path'),vm=require('node:vm'),assert=require('node:assert/strict');
const root=path.resolve(__dirname,'..'),checks=[];
const spec=JSON.parse(fs.readFileSync(path.join(root,'source/global_motion_spec.json'),'utf8'));
const script=fs.readFileSync(path.join(root,'global_motion_indicators.js'),'utf8');
function check(name,fn){fn();checks.push({name,passed:true});}
function harness(){const boxes={},calls=[];const c={Math,Number,String,Object,isFinite,jsarguments:['global_motion_indicators.js','indicator-test'],patcher:{getnamed(n){return boxes[n]||(boxes[n]={messages:[],message(...a){this.messages.push(a);}});}},messnamed(...a){calls.push(a);}};vm.createContext(c);vm.runInContext(script,c);c.init();return {c,boxes,calls};}
function route(c,i,key,source,amount,enabled=1){const t=spec.targets.find(t=>t.key===key);for(const [suffix,value] of Object.entries({target:t.id,source,amount,enabled}))c.reflect('gm_route'+i+'_'+suffix,value);return t;}
function near(a,b){assert(Math.abs(a-b)<1e-10,`${a} != ${b}`);}
check('Signed amounts aggregate per source so equal opposite assignments cancel rather than exaggerate ranges',()=>{
 const {c}=harness();c.context('engine',2);c.context('x_a_model',1);c.context('x_a_position',.4);
 const t=route(c,1,'x_a_position',1,.25);route(c,2,t.key,1,-.25);let r=c.rangeFor(t);assert.equal(r.assigned,2);assert.equal(r.mask,1);assert.equal(r.activeMask,0);near(r.low,.4);near(r.high,.4);
 route(c,2,t.key,2,-.1);r=c.rangeFor(t);near(r.low,.05);near(r.high,.75);assert.equal(r.activeMask,3);
});
check('Envelope range is unipolar, actual source snapshots move only the read-only current indicator',()=>{
 const {c,boxes,calls}=harness();c.context('x_a_model',1);c.context('x_a_position',.4);const t=route(c,1,'x_a_position',3,.3);route(c,2,t.key,4,-.2);c.register(t.key,t.key,0,1);
 const before=JSON.stringify(c.state);let r=c.rangeFor(t);near(r.low,.2);near(r.high,.7);
 c.meter(3,.5,.5);c.meter(4,.25,.25);r=c.rangeFor(t);near(r.current,.5);assert.equal(JSON.stringify(c.state),before);assert.equal(calls.length,0);
 assert(boxes.mod_range_x_a_position.messages.at(-1)[0]==='range');
 assert(boxes.mod_badge_x_a_position.messages.some(a=>a[0]==='sendbox'&&a[1]==='ignoreclick'&&a[2]===0));
 c.register('x_b_position','x_b_position',0,1);assert(boxes.mod_badge_x_b_position.messages.some(a=>a[0]==='sendbox'&&a[1]==='ignoreclick'&&a[2]===1));
 c.meter(3,-4,0);near(c.samples[3],0);c.meter(4,8,1);near(c.samples[4],1);
});
check('All six stable source IDs contribute with correct polarity across sixteen routes',()=>{
 const {c,calls}=harness();c.context('engine',2);c.context('x_a_model',1);c.context('x_a_position',.4);
 const rows=[1,2,9,10,15,16],amounts=[.02,-.03,.04,-.05,.06,-.07],samples=[.5,-.4,.25,.75,-.5,.8];let t;
 for(let n=0;n<6;n++){t=route(c,rows[n],'x_a_position',n+1,amounts[n]);c.meter(n+1,samples[n],.5);}
 const before=JSON.stringify(c.state),r=c.rangeFor(t);assert.equal(r.assigned,6);assert.equal(r.mask,63);assert.equal(r.activeMask,63);
 near(r.low,.17);near(r.high,.62);near(r.current,.3085);
 for(const id of [5,6]){c.meter(id,-8,0);near(c.samples[id],-1);c.meter(id,8,0);near(c.samples[id],1);}
 for(const id of [3,4]){c.meter(id,-8,0);near(c.samples[id],0);}
 c.meter(7,.4,0);assert.equal(c.samples[7],undefined);assert.equal(JSON.stringify(c.state),before);assert.equal(calls.length,0);
 route(c,14,t.key,6,.07);const cancelled=c.rangeFor(t);assert.equal(cancelled.mask,63);assert.equal(cancelled.activeMask,31);near(cancelled.low,.24);near(cancelled.high,.55);
});
check('Logarithmic modulation retains its law while ranges align to the native dial coordinates',()=>{
 const {c}=harness();c.context('mode',1);
 for(const t of spec.targets.filter(t=>t.scale==='log')){
  c.context('engine',t.engine<0?0:t.engine);if(t.models&&t.side)c.context('x_'+t.side+'_model',t.models[0]);
  const base=Math.sqrt(t.low*t.high),span=t.high-t.low,factor=Math.pow(t.high/t.low,.2);
  c.context(t.key,base);route(c,1,t.key,1,.2);c.register(t.key,t.key,t.low,t.high,1);
  const r=c.rangeFor(t,c.widgets[t.key]);near(r.base,(base-t.low)/span);
  near(r.low,(Math.max(t.low,base/factor)-t.low)/span);near(r.high,(Math.min(t.high,base*factor)-t.low)/span);
  c.meter(1,.5,0);near(c.rangeFor(t,c.widgets[t.key]).current,(Math.min(t.high,base*Math.sqrt(factor))-t.low)/span);
  route(c,1,t.key,1,1);const clipped=c.rangeFor(t,c.widgets[t.key]);near(clipped.low,0);near(clipped.high,1);
 }
 c.context('engine',0);c.context('c_ratio',2);const ratio=route(c,1,'c_ratio',1,.1);c.register('c_ratio',ratio.key,.125,8);
 near(c.rangeFor(ratio,c.widgets.c_ratio).base,(2-.125)/(8-.125));
 c.context('c_attack',10);const attack=route(c,1,'c_attack',1,.1);c.register('c_attack',attack.key,1,2000);
 near(c.rangeFor(attack,c.widgets.c_attack).base,9/1999);
 // A future nondefault native exponent changes display geometry, never modulation.
 c.register('c_attack',attack.key,1,2000,2);near(c.rangeFor(attack,c.widgets.c_attack).base,Math.sqrt(9/1999));
});
check('Drone stage and AUX dependency activity matches route feedback without mutating saved settings',()=>{
 const {c,boxes}=harness();c.context('mode',0);c.context('engine',0);
 for(const [key,active] of [['c_attack',true],['c_decay',true],['c_sustain',true],['c_release',false],['c_mrelease',false]]){
  const t=route(c,1,key,1,.2);assert.equal(c.rangeFor(t).activeMask!==0,active,key);
 }
 c.context('mode',1);route(c,1,'c_attack',1,.2);c.context('c_attack',10);c.register('c_attack','c_attack',1,2000);
 c.context('mode',0);assert(boxes.mod_badge_c_attack.messages.some(a=>a[0]==='sendbox'&&a[1]==='hint'&&a[2].includes('Drone onset')),'Context-only changes refresh badge explanation');
 c.context('engine',1);c.context('a_model',10);c.context('a_aux',1);const t=route(c,1,'a_morph',1,.2);
 assert.equal(c.rangeFor(t).activeMask,0);route(c,2,'a_aux',2,-.1);assert.equal(c.rangeFor(t).activeMask,1);
 c.reflect('gm_route2_enabled',0);assert.equal(c.rangeFor(t).activeMask,0);c.context('a_aux',.7);assert.equal(c.rangeFor(t).activeMask,1);
 c.context('a_model',2);c.context('a_timbre',0);const fm=route(c,1,'a_harmonics',1,.2);
 assert.equal(c.rangeFor(fm).activeMask,1,'Hardware/local modulation can supply FM depth');
 const before=JSON.stringify(c.state);c.context('mode',1);c.context('a_aux',1);assert.equal(JSON.stringify(c.state),before);
});
check('Sequencer-dependent availability never adds sequencer assignments to global range arithmetic',()=>{
 const {c,boxes}=harness(),id=k=>spec.targets.find(t=>t.key===k).id;c.context('engine',1);c.context('a_model',6);c.context('a_aux',1);const t=route(c,1,'a_harmonics',1,.2);c.register(t.key,t.key,0,1);assert.equal(c.rangeFor(t).activeMask,0);
 c.context('seq_enabled',1);c.context('seq_lane1_target',id('a_aux'));c.context('seq_lane1_amount',-.2);assert.equal(c.rangeFor(t).activeMask,1);assert.equal(c.rangeFor(t).assigned,1,'Only the actual global route is counted');const writes=boxes.mod_range_a_harmonics.messages.length;c.context('seq_lane1_amount',-.3);c.context('seq_lane1_amount',.4);assert.equal(boxes.mod_range_a_harmonics.messages.length,writes,'Nonzero amount changes do not redraw eligibility');
 c.reflect('gm_bypass',1);assert.equal(c.motionTargetState(t).inactive,'','Lane eligibility is independent of global bypass');assert.equal(c.rangeFor(t).activeMask,0,'Global bypass still suppresses the global range');c.context('seq_enabled',0);assert(c.motionTargetState(t).inactive.includes('OUT only'));c.context('seq_enabled',1);c.context('seq_lane1_amount',0);assert(c.motionTargetState(t).inactive.includes('OUT only'));c.context('seq_lane1_amount',-.2);c.context('seq_lane1_target',0);assert(c.motionTargetState(t).inactive.includes('OUT only'));
});
check('Bypass and model changes retain the assignment shortcut but suppress inactive ranges',()=>{
 const {c}=harness();c.context('x_a_model',1);c.context('x_a_position',.4);const t=route(c,1,'x_a_position',1,.2);
 c.reflect('gm_route1_enabled',0);let r=c.rangeFor(t);assert.equal(r.assigned,1);assert.equal(r.mask,1);assert.equal(r.activeMask,0);near(r.low,.4);
 c.reflect('gm_route1_enabled',1);c.reflect('gm_bypass',1);assert.equal(c.rangeFor(t).activeMask,0);assert.equal(c.state.gm_route1_amount,.2);
 c.reflect('gm_bypass',0);c.context('x_a_model',8);assert.equal(c.rangeFor(t).activeMask,0);c.context('x_a_model',1);assert.equal(c.rangeFor(t).activeMask,1);
});
check('Played pitch ranges align with the real note control range and accepted note baseline',()=>{
 const {c}=harness();c.context('note',72);const t=route(c,1,'pitch',1,1);c.register('note','pitch',0,127);const r=c.rangeFor(t,c.widgets.note);near(r.base,72/127);near(r.low,60/127);near(r.high,84/127);
});
check('Graphics clear to transparent, have no timers, and badges only reveal assigned routes',()=>{
 const calls=[],g={init(){},redraw(){},clear_surface(){calls.push('transparent');},set_source_rgba(){},rectangle(){},fill(){},set_line_width(){},move_to(){},line_to(){},stroke(){},arc(){}};
 for(const name of ['global_motion_range.js','global_motion_badge.js']){
  const s=fs.readFileSync(path.join(root,name),'utf8'),c={mgraphics:g,box:{rect:[0,0,69,54]},jsarguments:[name,'indicator-test','x_a_position'],Number,String,Math,isFinite,messnamed:(...a)=>calls.push(a)};vm.createContext(c);vm.runInContext(s,c);c.paint();assert(calls.includes('transparent'));assert(!/new Task|setTimeout|setInterval|outlet\(/.test(s));
  if(c.assignment){c.onclick();assert(!calls.some(Array.isArray));c.assignment(1,1,1);c.paint();c.onclick();assert.deepEqual(calls.at(-1),['indicator-test-global-motion-open','x_a_position']);}
  else{c.range(1,3,3,.2,.7,.4,.5);c.paint();assert(!s.includes('messnamed'));}
 }
 assert(!/messnamed|outlet\(|new Task|setTimeout|setInterval/.test(script));
});
check('All six source colors draw within the existing ring and tiny assignment badge',()=>{
 for(const [name,size] of [['global_motion_range.js',[69,54]],['global_motion_badge.js',[9,9]]]){
  const arcs=[],rects=[],g={init(){},redraw(){},clear_surface(){},set_source_rgba(){},rectangle(...a){rects.push(a);},fill(){},set_line_width(){},move_to(){},line_to(){},stroke(){},arc(...a){arcs.push(a);}};
  const c={mgraphics:g,box:{rect:[0,0,...size]},jsarguments:[name,'test','pitch'],Number,String,Math,isFinite,messnamed(){}};vm.createContext(c);vm.runInContext(fs.readFileSync(path.join(root,name),'utf8'),c);
  assert.equal(c.colors.length,6);
  if(c.assignment){c.assignment(6,63,63);c.paint();assert.equal(rects.length,6);for(const [x,y,w,h] of rects)assert(x>=0&&y>=0&&x+w<=9&&y+h<=9);}
  else{c.range(6,63,63,.2,.8,.5,.5);c.paint();assert.equal(arcs.length,6);for(const [x,y,r] of arcs)assert(x-r>=0&&y-r>=0&&x+r<=69&&y+r<=54);}
 }
});
check('Every performance overlay is contained in its native dial and method visibility follows that dial',()=>{
 const patch=JSON.parse(fs.readFileSync(path.join(root,'Expanded_Performance.maxpat'),'utf8')).patcher,boxes=patch.boxes.map(e=>e.box),named=Object.fromEntries(boxes.filter(b=>b.varname).map(b=>[b.varname,b]));
 const perf=fs.readFileSync(path.join(root,'performance_ui.js'),'utf8'),groups=JSON.parse(/var modelGroups=(\{.*\});\n/.exec(perf)[1]);
 let rings=0;for(const b of boxes.filter(b=>/^mod_range_/.test(b.varname||''))){rings++;const key=b.varname.slice(10),dial=named['ui_'+key],badge=named['mod_badge_'+key];assert(dial&&badge);assert.equal(dial.maxclass,'live.dial');assert.equal(b.ignoreclick,1);assert.deepEqual(b.presentation_rect,dial.presentation_rect);const [x,y,w,h]=dial.presentation_rect,[xx,yy,ww,hh]=badge.presentation_rect;assert(xx>=x&&yy>=y&&xx+ww<=x+w&&yy+hh<=y+h);for(const names of Object.values(groups))if(names.includes(dial.varname)){assert(names.includes(b.varname));assert(names.includes(badge.varname));}}
 assert(rings>50);assert.equal(boxes.filter(b=>b.varname==='motion_indicators').length,1);
});
const report={status:'passed',scope:'Read-only global modulation ranges, source aggregation, unipolar envelope math, accepted snapshots, bypass retention, native-dial overlay containment and assignment shortcuts; native Max rendering not executed.',checks};fs.writeFileSync(path.join(root,'verification_global_motion_indicators.json'),JSON.stringify(report,null,2)+'\n');console.log(JSON.stringify({global_motion_indicator_groups:checks.length,passed:true}));
