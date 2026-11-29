/* Contract tests for native UI proxies; these do not replace Max acceptance. */
'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm'),assert=require('assert/strict');
const root=path.resolve(__dirname,'..'),spec=JSON.parse(fs.readFileSync(path.join(root,'instrument_spec.json'))),motion=JSON.parse(fs.readFileSync(path.join(root,'source/global_motion_spec.json')));
let groups=0;
function test(name,fn){fn();groups++;console.log('PASS '+name);}
function harness(patch,script,args=['test']){
 const doc=JSON.parse(fs.readFileSync(path.join(root,patch))).patcher,named={},events=[],nativeMessages=[];
 for(const entry of doc.boxes){const b=entry.box;if(!b.varname)continue;assert(!named[b.varname],'duplicate UI name '+b.varname);named[b.varname]={definition:b,value:b.maxclass==='multislider'?Array(b.size).fill(0):0,hidden:!!b.hidden,messages:[],message(...a){this.messages.push(a);nativeMessages.push({name:b.varname,args:a});if(b.maxclass==='multislider'){if(a[0]==='setlist')this.value=a.slice(1);if(a[0]==='set'){const index=Math.round(a[1])-1;if(index>=0&&index<this.value.length)this.value[index]=a[2];}return;}if(a[0]==='set')this.value=a.length===2?a[1]:a.slice(1);}};}
 const c={console,jsarguments:[script,...args],arrayfromargs:a=>Array.from(a),messnamed:(...a)=>events.push(a),patcher:{getnamed(n){assert(named[n],'Missing native UI object '+n);return named[n];}}};vm.createContext(c);vm.runInContext(fs.readFileSync(path.join(root,script),'utf8'),c,{filename:script});return {c,named,events,doc,nativeMessages};
}
test('432 canonical keys, preserved326 names, separate session views and connected companion',()=>{
 const d=JSON.parse(fs.readFileSync(path.join(root,'Complex_Dual_Oscillator.maxpat'))).patcher,boxes=d.boxes.map(e=>e.box),byName=new Map(boxes.filter(b=>b.varname).map(b=>[b.varname,b]));
 for(const k of Object.keys(spec.schema))assert.equal(boxes.filter(b=>b.varname===k).length,1,k+' canonical count');
 assert.equal(Object.keys(spec.schema).length,432);assert.equal(spec.sequencer_parameters.length,106);
 assert.equal(byName.get('view').maxclass,'umenu');assert.equal(byName.get('view').items.filter(x=>x!==',').length,6);
 assert(byName.get('panel_view_button'));assert(byName.get('perform_view_button'));assert.equal(byName.get('sequencer_window').text,'Sequence_Editor #0');
 const pc=byName.get('sequencer_pcontrol').id,win=byName.get('sequencer_window').id;assert(d.lines.some(l=>l.patchline.source[0]===pc&&l.patchline.destination[0]===win));
 assert.equal(d.rect[2],1280);assert.equal(d.rect[3],900,'Compact surface keeps the original900px budget');
 for(const b of boxes.filter(b=>b.presentation)){const [x,y,w,h]=b.presentation_rect;assert(x>=0&&y>=0&&x+w<=1280&&y+h<=900,b.varname||b.id);}
});
test('native Perform accepts all29 source types and only uses real bounded schema controls',()=>{
 const h=harness('Synth_Perform.maxpat','synth_perform_ui.js'),c=h.c;c.init();
 for(const [engine,count] of [[0,4],[1,16],[2,9]])for(let model=0;model<count;model++){
  c.context('engine',engine);for(const side of ['a','b'])c.context(engine===0?'c_wave_'+side:engine===1?side+'_model':'x_'+side+'_model',model);
  for(const group of ['a','b','mix'])for(const key of c.maps[group])if(key){assert(spec.schema[key],key);const [lo,hi]=spec.schema[key];for(const n of [0,.043,.5,1]){const value=c.raw(key,n);assert(Number.isFinite(value)&&value>=lo-1e-9&&value<=hi+1e-9,key);assert(Math.abs(c.norm(key,value)-n)<.06||spec.schema[key][2],key);}}
 }
 assert.equal(h.named.perform_a_0.definition.maxclass,'live.dial');assert.equal(h.named.perform_a_0_value.definition.maxclass,'flonum');
});
test('new native Perform and Sequence foreground rectangles do not overlap or clip',()=>{
 for(const file of ['Synth_Perform.maxpat','Sequence_Editor.maxpat']){
  const d=JSON.parse(fs.readFileSync(path.join(root,file))).patcher,interactive=d.boxes.map(e=>e.box).filter(b=>b.presentation&&b.maxclass!=='panel'&&!b.hidden);
  for(const b of interactive){const [x,y,w,h]=b.presentation_rect;assert(x>=0&&y>=0&&x+w<=d.rect[2]&&y+h<=d.rect[3],file+' '+b.varname);}
  for(let i=0;i<interactive.length;i++)for(let j=i+1;j<interactive.length;j++){const a=interactive[i].presentation_rect,b=interactive[j].presentation_rect;assert(!(a[0]<b[0]+b[2]&&a[0]+a[2]>b[0]&&a[1]<b[1]+b[3]&&a[1]+a[3]>b[1]),file+' overlap '+interactive[i].varname+' / '+interactive[j].varname);}
 }
});
test('Perform direct values preserve precision, wait for acceptance, and open existing material owner',()=>{
 const h=harness('Synth_Perform.maxpat','synth_perform_ui.js'),c=h.c;c.init();c.context('engine',1);c.context('a_model',7);const key=c.maps.a[4],before=c.state[key];
 c.value('a',4,.043);assert.equal(h.events.at(-1)[2],key);assert.equal(h.events.at(-1)[3],.043);assert.equal(c.state[key],before);
 c.context(key,.043);assert.equal(h.named.perform_a_4_value.value,.043);
 c.context('engine',2);c.context('x_a_model',1);c.edit('a');assert.deepEqual(h.events.at(-1),['test-expanded-editor','waves','a']);
 c.context('x_a_model',0);const n=h.events.length;c.edit('a');assert.equal(h.events.length,n);
});
test('Perform waveform dependencies and model-specific inactive controls are visible but inactive',()=>{
 const h=harness('Synth_Perform.maxpat','synth_perform_ui.js'),c=h.c;c.init();c.context('engine',0);c.context('c_wave_a',0);assert(h.named.perform_a_1.messages.some(m=>m[0]==='sendbox'&&m[1]==='ignoreclick'&&m[2]===1));
 const retained=c.state.c_pw_a;assert.deepEqual(h.named.perform_a_1.messages.filter(m=>m[0]==='active').at(-1),['active',0]);assert.deepEqual(h.named.perform_a_1_value.messages.filter(m=>m[0]==='textcolor').at(-1),['textcolor',.45,.48,.5,1]);assert.equal(c.state.c_pw_a,retained);
 c.context('c_wave_a',3);assert.deepEqual(h.named.perform_a_1.messages.filter(m=>m[0]==='sendbox'&&m[1]==='ignoreclick').at(-1),['sendbox','ignoreclick',0]);
 assert.deepEqual(h.named.perform_a_1.messages.filter(m=>m[0]==='active').at(-1),['active',1]);assert.deepEqual(h.named.perform_a_1_value.messages.filter(m=>m[0]==='textcolor').at(-1),['textcolor',1,.69,.30,1]);assert.equal(c.state.c_pw_a,retained);
 c.context('engine',2);c.context('x_a_model',1);c.context('x_a_row',.375);c.context('x_a_navigation',0);const slot=c.maps.a.indexOf('x_a_row');assert(slot>=0);assert.equal(h.named['perform_a_'+slot+'_value'].value,.375);assert.deepEqual(h.named['perform_a_'+slot].messages.filter(m=>m[0]==='active').at(-1),['active',0]);assert.deepEqual(h.named['perform_a_'+slot+'_value'].messages.filter(m=>m[0]==='sendbox'&&m[1]==='ignoreclick').at(-1),['sendbox','ignoreclick',1]);c.context('x_a_navigation',1);assert.deepEqual(h.named['perform_a_'+slot].messages.filter(m=>m[0]==='active').at(-1),['active',1]);assert.equal(h.named['perform_a_'+slot+'_value'].value,.375);
});
test('Perform material and motion summaries use accepted context and retain bypassed assignments',()=>{
 const h=harness('Synth_Perform.maxpat','synth_perform_ui.js'),c=h.c;c.init();c.context('engine',2);c.context('x_a_model',1);
 c.context_snapshot(JSON.stringify({sampleRate:48000,baseHz:130.8128,frames:[8,4],sourceFrames:[0,0],spectra:[[],[]],audioInput:[0,0],audioRunning:false}));assert(h.named.perform_material_a.value.includes('8 frames'));
 const id=motion.targets.find(t=>t.key==='x_a_position').id;c.context('gm_route1_target',id);c.context('gm_route1_amount',.25);c.context('gm_route1_enabled',1);assert(h.named.perform_motion_a.value.includes('1/1 global active'));
 c.context('gm_route1_enabled',0);assert(h.named.perform_motion_a.value.includes('0/1 global active'));
 c.sequence_state(JSON.stringify({running:false,parameters:{seq_lane1_target:id,seq_lane1_amount:.25}}));assert(h.named.perform_motion_a.value.includes('1 seq stopped'));
 c.sequence_state(JSON.stringify({running:true,parameters:{seq_lane1_target:id,seq_lane1_amount:.25}}));assert(h.named.perform_motion_a.value.includes('1 seq running'));
});
test('Source summaries group untagged per-source targets by stable keys while preserving real mix destinations',()=>{
 const h=harness('Synth_Perform.maxpat','synth_perform_ui.js'),c=h.c;c.init();const original=JSON.stringify(c.panelMotionSpec.targets),id=k=>motion.targets.find(t=>t.key===k).id;
 for(const [key,group]of[['x_a_position','a'],['x_a_level','a'],['x_b_pan','b'],['a_harmonics','a'],['b_morph','b'],['c_fold_a','a'],['c_fold_b','b'],['interval','b'],['detune','b'],['c_ratio','b'],['c_detune','b'],['pitch','mix'],['x_fm_ab','mix'],['c_fm_ab','mix'],['c_pm_ba','mix'],['algorithm','mix'],['width','mix']])assert.equal(c.targetDisplayGroup(motion.targets[id(key)]),group,key);
 c.context('engine',2);c.context('x_a_model',1);c.context('x_b_model',1);c.context('gm_route1_target',id('x_a_level'));c.context('gm_route1_amount',.25);c.context('gm_route2_target',id('x_b_pan'));c.context('gm_route2_amount',-.25);c.context('gm_route2_enabled',1);c.sequence_state(JSON.stringify({running:false,parameters:{seq_lane1_target:id('x_a_position'),seq_lane1_amount:.3,seq_lane2_target:id('x_b_pan'),seq_lane2_amount:-.2}}));assert(c.motionSummary('a').includes('1/1 global active'));assert(c.motionSummary('a').includes('1 seq stopped'));assert(c.motionSummary('b').includes('1/1 global active'));assert(c.motionSummary('b').includes('1 seq stopped'));assert(c.motionSummary('mix').includes('0/0 global active'));assert(!c.motionSummary('mix').includes('seq stopped'));
 c.context('gm_route2_enabled',0);assert(c.motionSummary('b').includes('0/1 global active'),'Bypassing preserves the source-group assignment');c.sequence_state(JSON.stringify({running:false,parameters:{seq_lane2_target:id('x_b_pan'),seq_lane2_amount:0}}));assert(!c.motionSummary('b').includes('seq stopped'),'Zero amount does not count as an enabled lane');c.sequence_state(JSON.stringify({running:false,parameters:{seq_lane2_target:id('pitch'),seq_lane2_amount:-.2}}));assert(c.motionSummary('mix').includes('1 seq stopped'));assert(!c.motionSummary('b').includes('seq stopped'));assert.equal(JSON.stringify(c.panelMotionSpec.targets),original,'Frozen target metadata/IDs are unchanged');
});
test('Accepted lane contexts refresh only summaries in either order before an identical full reflection',()=>{
 for(const order of ['target-first','amount-first']){
  const h=harness('Synth_Perform.maxpat','synth_perform_ui.js'),c=h.c;c.init();c.context('engine',2);c.context('x_a_model',1);c.context('x_b_model',1);
  const parameters={seq_lane1_target:motion.targets.find(t=>t.key==='x_a_position').id,seq_lane1_amount:.3,seq_lane2_target:motion.targets.find(t=>t.key==='x_b_pan').id,seq_lane2_amount:-.2},keys=Object.keys(parameters);
  if(order==='amount-first')keys.sort((a,b)=>Number(a.endsWith('_target'))-Number(b.endsWith('_target')));
  h.nativeMessages.length=0;const edits=h.events.length;
  for(const key of keys)c.context(key,parameters[key]);
  for(const side of ['a','b'])assert(h.named['perform_motion_'+side].value.includes('1 seq stopped'),order+' '+side);
  assert(h.nativeMessages.length<=6,'Only cached summaries change as two lanes are accepted');assert(h.nativeMessages.every(m=>m.name.startsWith('perform_motion_')&&m.args[0]==='set'),'Lane context must not repaint native rotary controls');assert.equal(h.events.length,edits,'Accepted context emits no sound edit');
  h.nativeMessages.length=0;c.sequence_state(JSON.stringify({running:false,parameters}));assert.equal(h.nativeMessages.length,0,'An identical full reflection is silent after accepted contexts');
  c.context('seq_lane2_amount',0);assert(!h.named.perform_motion_b.value.includes('seq stopped'),'Zero amount updates immediately');c.context('seq_lane2_amount',-.2);assert(h.named.perform_motion_b.value.includes('1 seq stopped'),'Negative amount updates immediately');c.context('seq_lane2_target',0);assert(!h.named.perform_motion_b.value.includes('seq stopped'),'Off target updates immediately');c.context('seq_lane2_target',parameters.seq_lane2_target);assert(h.named.perform_motion_b.value.includes('1 seq stopped'));
  h.nativeMessages.length=0;for(const key of keys)c.context(key,parameters[key]);c.sequence_state(JSON.stringify({running:false,parameters}));assert.equal(h.nativeMessages.length,0,'Unchanged accepted state does not repaint');
 }
});
test('Perform refreshes native Plaits eligibility for armed lane contexts and full states without progress redraw',()=>{
 const h=harness('Synth_Perform.maxpat','synth_perform_ui.js'),c=h.c;c.init();c.context('engine',1);c.context('a_model',6);c.context('a_aux',1);c.context('gm_bypass',1);const id=k=>motion.targets.find(t=>t.key===k).id;
 const active=()=>h.named.perform_a_0.messages.filter(m=>m[0]==='active').at(-1)[1],locked=()=>h.named.perform_a_0_value.messages.filter(m=>m[0]==='cantchange').at(-1)[1];assert.equal(active(),0);assert.equal(locked(),1);
 c.context('seq_enabled',1);c.context('seq_lane1_target',id('a_aux'));c.context('seq_lane1_amount',-.2);assert.equal(active(),1);assert.equal(locked(),0);
 h.nativeMessages.length=0;c.context('seq_lane1_amount',-.3);c.context('seq_lane1_amount',.4);c.sequence_state(JSON.stringify({running:false,parameters:{seq_enabled:1,seq_lane1_target:id('a_aux'),seq_lane1_amount:.5}}));assert(h.nativeMessages.every(m=>m.name.startsWith('perform_motion_')),'Nonzero amount drags never repaint native knob eligibility');assert.equal(c.state.seq_lane1_amount,.5);
 for(const [key,value]of[['seq_enabled',0],['seq_lane1_amount',0],['seq_lane1_target',0]]){const before=c.state[key];c.context(key,value);assert.equal(active(),0,key);assert.equal(locked(),1,key);c.context(key,before);assert.equal(active(),1,key);}
 c.context('a_model',7);c.context('a_harmonics',0);c.context('a_depth',0);c.sequence_state(JSON.stringify({running:false,parameters:{seq_enabled:1,seq_lane1_target:id('a_harmonics'),seq_lane1_amount:.2}}));for(const slot of [1,2]){assert.deepEqual(h.named['perform_a_'+slot].messages.filter(m=>m[0]==='active').at(-1),['active',1]);assert.deepEqual(h.named['perform_a_'+slot+'_value'].messages.filter(m=>m[0]==='cantchange').at(-1),['cantchange',0]);}
 const parameters={seq_enabled:0,seq_lane1_target:id('a_harmonics'),seq_lane1_amount:.2};c.sequence_state(JSON.stringify({running:false,parameters}));for(const slot of [1,2])assert.deepEqual(h.named['perform_a_'+slot].messages.filter(m=>m[0]==='active').at(-1),['active',0]);h.nativeMessages.length=0;c.sequence_state(JSON.stringify({running:false,parameters,step:3,tick:8,note:65,gate:1}));assert.equal(h.nativeMessages.length,0,'Unchanged eligibility does not redraw on runtime telemetry');
});
test('Sequence destination status follows lane dependencies, bypass and effective articulation contexts',()=>{
 const h=harness('Sequence_Editor.maxpat','sequence_ui.js'),c=h.c;c.init();const id=k=>motion.targets.find(t=>t.key===k).id;c.context('engine',1);c.context('a_model',6);c.context('a_aux',1);c.context('gm_bypass',1);
 const parameters={...c.sequenceSpec.defaults,seq_enabled:1,seq_lane1_target:id('a_harmonics'),seq_lane1_amount:.2,seq_lane2_target:id('a_aux'),seq_lane2_amount:-.2};c.state(JSON.stringify({parameters,running:false,step:0,status:'Stopped'}));assert(h.named.sequence_lane_status_1.value.includes('Assigned'),'The full accepted state supplies both lane contexts');
 c.context('seq_lane2_amount',0);assert(h.named.sequence_lane_status_1.value.includes('OUT only'));c.context('seq_lane2_amount',-.2);assert(h.named.sequence_lane_status_1.value.includes('Assigned'));c.context('seq_enabled',0);assert(h.named.sequence_lane_status_1.value.includes('OUT only'));c.context('seq_enabled',1);assert(h.named.sequence_lane_status_1.value.includes('Assigned'));
 c.context('a_model',7);c.context('a_harmonics',0);c.context('a_depth',0);c.context('seq_lane2_target',id('a_harmonics'));parameters.seq_lane1_target=id('a_timbre');parameters.seq_lane2_target=id('a_harmonics');c.state(JSON.stringify({parameters,running:false,step:0,status:'Stopped'}));assert(h.named.sequence_lane_status_1.value.includes('Assigned'));c.context('seq_lane2_amount',0);assert(h.named.sequence_lane_status_1.value.includes('OUT only'));
 c.context('a_aux',.5);assert(h.named.sequence_lane_status_1.value.includes('Assigned'),'AUX context immediately restores OUT eligibility');
 parameters.seq_lane1_target=id('c_release');c.state(JSON.stringify({parameters,running:false,step:0,status:'Stopped'}));c.context('mode',0);c.context('effective_mode',0);assert(h.named.sequence_lane_status_1.value.includes('release needs'));c.context('effective_mode',1);assert(h.named.sequence_lane_status_1.value.includes('Assigned'));
});
test('Perform reapplies accepted numeric readouts after native range clamps and resets unused ranges',()=>{
 const h=harness('Synth_Perform.maxpat','synth_perform_ui.js'),c=h.c;c.init();c.context('engine',2);c.context('x_b_model',1);c.context('x_b_row',0);const slot=c.maps.b.indexOf('x_b_row'),field=h.named['perform_b_'+slot+'_value'];assert.equal(field.value,0);
 const original=field.message;field.message=function(...a){original.apply(this,a);if(a[0]==='minimum'){this.minimum=a[1];this.value=Math.max(this.value,a[1]);}if(a[0]==='maximum'){this.maximum=a[1];this.value=Math.min(this.value,a[1]);}if(a[0]==='set')this.value=Math.max(this.minimum===undefined?-Infinity:this.minimum,Math.min(this.maximum===undefined?Infinity:this.maximum,a[1]));};
 field.message('minimum',.05);assert.equal(field.value,.05);assert.equal(c.displayed['perform_b_'+slot+'_value'],0);c.refresh();assert.equal(field.value,0,'Reapply0 after lowering a prior native bound, even when cached base remains0');
 c.context('x_b_model',7);assert(field.value>=5);c.context('x_b_model',0);assert.equal(field.minimum,0);assert.equal(field.maximum,1);assert.equal(field.value,0,'Unused fields reset inherited min/max before showing neutral placeholder');c.context('x_b_model',1);assert.equal(field.value,0);
});
test('Panel and Perform selection styles follow actual controller view state explicitly',()=>{
 const source=fs.readFileSync(path.join(root,'source/controller_body.js'),'utf8'),actual=source.slice(source.indexOf('function updatePage('),source.indexOf('function register_page(')),objects={};
 const object=name=>objects[name]||(objects[name]={messages:[],message(...a){this.messages.push(a);}}),values={engine:2,view:5,note:57},c={currentPage:3,panelView:0,pageGroups:[[],[],[],['expanded_performance'],['synth_perform']],control:object,uiValue:k=>values[k],optionalSet(){}};vm.createContext(c);vm.runInContext(actual,c);c.panel_view(1);assert.deepEqual(objects.perform_view_button.messages.filter(m=>m[0]==='activebgcolor').at(-1),['activebgcolor',1,.69,.30,1]);assert.deepEqual(objects.panel_view_button.messages.filter(m=>m[0]==='activebgcolor').at(-1),['activebgcolor',.245,.265,.28,1]);c.panel_view(0);assert.deepEqual(objects.panel_view_button.messages.filter(m=>m[0]==='activebgcolor').at(-1),['activebgcolor',1,.69,.30,1]);assert.equal(values.view,5);assert.equal(values.note,57);assert.equal(values.engine,2);
});
test('Sequence has16 real pitch/state/velocity/gate widgets and32 native lane values',()=>{
 const h=harness('Sequence_Editor.maxpat','sequence_ui.js'),c=h.c;c.init();
 for(let i=1;i<=16;i++)for(const suffix of ['pitch','velocity','gate','state'])assert(h.named['ui_seq_step'+i+'_'+suffix]);
 for(const lane of [1,2]){const b=h.named['sequence_lane_values_'+lane].definition;assert.equal(b.maxclass,'multislider');assert.equal(b.size,16);assert.equal(b.settype,1,'Native modulation values require floating point mode');assert.equal(b.signed,1,'Bipolar bars draw from zero');}
 const previous=c.parameters.seq_step16_pitch;c.param('seq_step16_pitch',65);assert.deepEqual(h.events.at(-1),['test-sequencer-command','sequencer_edit','seq_step16_pitch',65]);assert.equal(c.parameters.seq_step16_pitch,previous);
 c.lane(2,...Array.from({length:16},(_,i)=>i/15*2-1));assert.equal(h.events.at(-1)[2],'seq_lane2_step16');assert.equal(h.events.at(-1)[3],1);
 c.command('sequencer_start');assert.deepEqual(h.events.at(-1),['test-sequencer-command','sequencer_start']);
});
test('All new floating-point widgets use documented Decimal Float format6 and Gates retain fractional display',()=>{
 for(const file of ['Sequence_Editor.maxpat','Synth_Perform.maxpat']){const d=JSON.parse(fs.readFileSync(path.join(root,file))).patcher;for(const e of d.boxes){const b=e.box;if(b.maxclass==='flonum')assert.equal(b.format,6,file+' '+b.varname+' must preserve decimal floats, not Binary Integer format3');if(/^ui_seq_step\d+_gate$/.test(b.varname||'')){assert.equal(b.format,6);assert.equal(b.numdecimalplaces,3);}}}
});
test('Velocity slider offset is zero and all sixteen controls preserve1,111,127 with clipped-zero readback',()=>{
 const h=harness('Sequence_Editor.maxpat','sequence_ui.js'),c=h.c;c.init();const parameters={...c.sequenceSpec.defaults};
 for(let step=1;step<=16;step++){const key='seq_step'+step+'_velocity',widget=h.named['ui_'+key],definition=widget.definition;assert.equal(definition.min,0,'Native min is an output offset, not a lower-bound constraint');assert.equal(definition.size,128);for(const input of [1,111,127]){const nativeOutput=input+definition.min;assert.equal(nativeOutput,input);widget.value=input;c.param(key,nativeOutput);assert.deepEqual(h.events.at(-1),['test-sequencer-command','sequencer_edit',key,input]);parameters[key]=input;c.state(JSON.stringify({parameters,step:0,running:false,status:'Stopped'}));assert.equal(widget.value,input);}
  parameters[key]=1;c.state(JSON.stringify({parameters,step:0,running:false,status:'Stopped'}));assert.equal(c.displayed['ui_'+key],1);widget.value=0;c.param(key,0);assert.equal(widget.value,1,'Force the accepted1 back even if its display cache was already1');assert.equal(c.parameters[key],1);assert.deepEqual(h.events.at(-1),['test-sequencer-command','sequencer_edit',key,1]);}
});
test('Canonical lane reflection uses native setlist, while set changes only one indexed slider',()=>{
 const h=harness('Sequence_Editor.maxpat','sequence_ui.js'),c=h.c;c.init();const parameters={...c.sequenceSpec.defaults},first=Array.from({length:16},(_,i)=>(i-8)/16),second=Array.from({length:16},(_,i)=>(8-i)/16);
 for(let i=1;i<=16;i++){parameters['seq_lane1_step'+i]=first[i-1];parameters['seq_lane2_step'+i]=second[i-1];}const events=h.events.length;c.state(JSON.stringify({parameters,step:0,running:false,status:'Stopped'}));assert.equal(h.events.length,events,'Reflection emits no parameter edits');
 for(const [lane,expected]of[[1,first],[2,second]]){const widget=h.named['sequence_lane_values_'+lane];assert.deepEqual(widget.value,expected);assert.deepEqual(widget.messages.at(-1),['setlist',...expected]);}
 const widget=h.named.sequence_lane_values_1;widget.value=Array(16).fill(0);widget.message('set',1,.25,.5,.75,1);assert.deepEqual(widget.value,[.25,...Array(15).fill(0)],'The native set API is slider-index,value; extra arguments do not populate a list');c.refresh();assert.deepEqual(widget.value,first);
});
test('Sequence accepts native progress without writing sound values and reports inactive method targets',()=>{
 const h=harness('Sequence_Editor.maxpat','sequence_ui.js'),c=h.c;c.init();const params={...c.sequenceSpec.defaults,seq_length:4,seq_lane1_target:motion.targets.find(t=>t.key==='x_a_position').id,seq_lane1_amount:.3};
 const count=h.events.length;c.state(JSON.stringify({parameters:params,step:3,running:true,note:60,status:'Drone sustains'}));assert.equal(h.events.length,count);assert.equal(c.lastStep,3);assert(h.named.sequence_status.value.includes('step3')||h.named.sequence_status.value.includes('step 3'));
 c.context('engine',2);c.context('x_a_model',0);assert(h.named.sequence_lane_status_1.value.includes('Inactive'));assert.equal(c.parameters.seq_lane1_target,params.seq_lane1_target);
 c.context('x_a_model',1);c.context('x_a_navigation',0);assert(h.named.sequence_lane_status_1.value.includes('Assigned'));
 c.context('x_a_navigation',1);assert(h.named.sequence_lane_status_1.value.includes('Inactive'));
});
test('Rest and full-step Tie retain but disable unused note fields; state and prepared Note steps stay editable',()=>{
 const h=harness('Sequence_Editor.maxpat','sequence_ui.js'),c=h.c;c.init();const parameters={...c.sequenceSpec.defaults,seq_length:4,seq_step3_state:2,seq_step3_pitch:64,seq_step3_velocity:111,seq_step3_gate:.25};c.state(JSON.stringify({parameters,step:0,running:false,status:'Stopped'}));
 const before=JSON.stringify(c.parameters),count=h.events.length;for(const [suffix,value]of[['pitch',72],['velocity',100],['gate',1]]){const key='seq_step3_'+suffix,widget=h.named['ui_'+key];assert.deepEqual(widget.messages.filter(m=>m[0]==='sendbox'&&m[1]==='ignoreclick').at(-1),['sendbox','ignoreclick',1]);if(suffix!=='velocity')assert.deepEqual(widget.messages.filter(m=>m[0]==='cantchange').at(-1),['cantchange',1]);widget.value=value;c.param(key,value);assert.equal(widget.value,parameters[key],'Rejected input must force accepted readback even when its cache was unchanged');}assert.equal(h.events.length,count);assert.equal(JSON.stringify(c.parameters),before);assert.deepEqual(h.named.ui_seq_step3_state.messages.filter(m=>m[0]==='sendbox'&&m[1]==='ignoreclick').at(-1),['sendbox','ignoreclick',0]);
 c.param('seq_step3_state',0);assert.deepEqual(h.events.at(-1),['test-sequencer-command','sequencer_edit','seq_step3_state',0]);parameters.seq_step3_state=0;c.state(JSON.stringify({parameters,step:0,running:false,status:'Stopped'}));assert.equal(h.named.ui_seq_step3_gate.value,.25);assert.deepEqual(h.named.ui_seq_step3_gate.messages.filter(m=>m[0]==='cantchange').at(-1),['cantchange',1]);
 parameters.seq_step3_state=1;c.state(JSON.stringify({parameters,step:0,running:false,status:'Stopped'}));assert.equal(h.named.ui_seq_step3_gate.value,.25);assert.deepEqual(h.named.ui_seq_step3_gate.messages.filter(m=>m[0]==='cantchange').at(-1),['cantchange',0]);c.param('seq_step16_pitch',65);assert.deepEqual(h.events.at(-1),['test-sequencer-command','sequencer_edit','seq_step16_pitch',65]);
});
test('Steady state and lightweight progress avoid full-widget redraws while all controls remain loaded',()=>{
 const h=harness('Sequence_Editor.maxpat','sequence_ui.js'),c=h.c;c.init();const parameters={...c.sequenceSpec.defaults},full={parameters,running:true,step:1,note:48,gate:1,status:'Running'};c.state(JSON.stringify(full));h.nativeMessages.length=0;c.state(JSON.stringify(full));assert.equal(h.nativeMessages.length,0,'Identical full reflection must not repaint any widget');c.state(JSON.stringify({...full,gate:0}));assert.equal(h.nativeMessages.length,0,'Gate-only reflection does not change the visible sequencer');
 c.progress(JSON.stringify({running:true,step:2,note:55,gate:1,status:'Running'}));assert.equal(h.nativeMessages.length,5,'Only old/new column highlight and status change');assert.deepEqual(new Set(h.nativeMessages.map(m=>m.name)),new Set(['sequence_step_label_1','sequence_step_panel_1','sequence_step_label_2','sequence_step_panel_2','sequence_status']));assert(!h.nativeMessages.some(m=>m.args[0]==='setlist'||m.name.startsWith('ui_seq_')));h.nativeMessages.length=0;c.progress(JSON.stringify({running:true,step:2,note:55,gate:0,status:'Running'}));assert.equal(h.nativeMessages.length,0);
 parameters.seq_lane1_step1=.25;c.state(JSON.stringify({...full,parameters,step:2,note:55}));assert.deepEqual(h.nativeMessages.map(m=>[m.name,m.args[0]]),[['sequence_lane_values_1','setlist']]);h.nativeMessages.length=0;c.state(JSON.stringify({...full,parameters,step:2,note:55}));assert.equal(h.nativeMessages.length,0);
 const p=harness('Synth_Perform.maxpat','synth_perform_ui.js');p.c.init();p.c.sequence_state(JSON.stringify(full));p.nativeMessages.length=0;p.c.sequence_state(JSON.stringify(full));p.c.sequence_state(JSON.stringify({...full,step:2,note:55,gate:0}));assert.equal(p.nativeMessages.length,0,'Perform does not redraw sixteen knobs for sequencer progress');const target=motion.targets.find(t=>t.key==='x_a_position').id;p.c.sequence_state(JSON.stringify({...full,parameters:{seq_lane1_target:target,seq_lane1_amount:.25}}));assert(p.nativeMessages.length<=3);assert(p.nativeMessages.every(m=>m.name.startsWith('perform_motion_')&&m.args[0]==='set'),'Only changed motion summaries may repaint');
 p.nativeMessages.length=0;const runtime={sampleRate:48000,baseHz:220,frames:[8,4],sourceFrames:[0,0],spectra:[[],[]],audioInput:[0,0],audioRunning:true};p.c.context_snapshot(JSON.stringify(runtime));assert(p.nativeMessages.every(m=>m.name.startsWith('perform_material_')&&m.args[0]==='set'),'40ms material/pitch context may update only its captions');p.nativeMessages.length=0;p.c.context_snapshot(JSON.stringify({...runtime,baseHz:330}));assert.equal(p.nativeMessages.length,0,'A base-frequency change must not redraw Wavetable/Classic knobs');
});
test('Native ADSR handle edits are bounded; Drone release remains inactive',()=>{
 const emitted=[],noop=()=>{},g=new Proxy({},{get:()=>noop});const c={jsarguments:['synth_visual.js','envelope','c_'],mgraphics:g,box:{rect:[0,0,372,96]},outlet:(...a)=>emitted.push(a)};vm.createContext(c);vm.runInContext(fs.readFileSync(path.join(root,'synth_visual.js'),'utf8'),c);c.envelope(10,200,.75,300,1);c.paint();
 for(const [stage,key]of [[1,'c_attack'],[2,'c_decay'],[3,'c_sustain'],[4,'c_release']]){const p=c.points()[stage];c.onclick(...p);c.ondrag(10000,-10000,1);assert.equal(emitted.at(-1)[1],key);const value=emitted.at(-1)[2],[lo,hi]=spec.schema[key];assert(value>=lo&&value<=hi);}
 c.envelope(10,200,.75,300,0);const p=c.points()[4],before=emitted.length;c.onclick(...p);c.ondrag(360,60,1);assert.equal(emitted.length,before);
});
test('overview LFO phase comes from actual meter IDs and four persistent native graphs',()=>{
 const h=harness('Complex_Dual_Oscillator.maxpat','synth_panel_ui.js'),c=h.c;c.context('gm_lfo3_rate',.043);c.context('gm_lfo3_wave',2);c.meter(5,.3,.72);assert.deepEqual(h.named.panel_lfo_curve_3.messages.at(-1),['lfo',2,.72,.043]);assert(h.named.panel_lfo_label_3.value.includes('0.043'));
 c.context('c_sustain',0);assert.equal(h.named.amplitude_curve.messages.at(-1)[3],0);
});
fs.writeFileSync(path.join(root,'verification_synth_ui.json'),JSON.stringify({status:'PASSED',groups,scope:'Offline native UI graph/proxy contracts; no mouse/audio claim'},null,2)+'\n');console.log(groups+' native UI contract groups passed.');
