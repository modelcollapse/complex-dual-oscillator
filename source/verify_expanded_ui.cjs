/* Behavioral UI tests with deterministic Max mocks. Native UI/DSP not executed. */
const fs=require('fs'),path=require('path'),vm=require('vm'),assert=require('assert'),crypto=require('crypto');
const root=path.resolve(__dirname,'..'),script=fs.readFileSync(path.join(root,'expanded_ui.js'),'utf8');
const checks=[];
function harness(){
 let time=1000,objects={},queue=[],matCalls=[],named=[],outputs=[],globals={},materialRecordingSide=-1;
 const c={jsarguments:['expanded_ui.js',123],Math,JSON,Number,String,isFinite,post(){},outlet(...a){outputs.push(a);},messnamed(...a){named.push(a);},arrayfromargs:a=>Array.prototype.slice.call(a)};
 function object(name){if(!objects[name])objects[name]={name,messages:[],value:0,hidden:false,message(...a){this.messages.push(a);if(a[0]==='set')this.value=a[1];if(a[0]==='sendbox')this[a[1]]=a[2];if(a[0]==='active')this.active=a[1];if(this.onMessage)this.onMessage(a);},getvalueof(){return this.value;}};return objects[name];}
 function DateMock(){this.getTime=()=>time;}
 function Task(fn,scope){this.fn=fn;this.scope=scope;this.valid=true;this.cancelled=false;this.schedule=ms=>{this.at=time+ms;queue.push(this);};this.cancel=()=>{this.cancelled=true;};this.freepeer=()=>{this.valid=false;};}
 function Global(name){return globals[name]||(globals[name]={});}
 c.Date=DateMock;c.Task=Task;c.Global=Global;c.patcher={getnamed:object};
 vm.createContext(c);vm.runInContext(script,c);
 object('materials').onMessage=a=>{matCalls.push(a);if(a[0]==='begin_recording'){materialRecordingSide=a[1];c.material_event('record_begin',a[1]);}if(a[0]==='recording_done')materialRecordingSide=-1;if(a[0]==='cancel_recording'&&materialRecordingSide>=0){const side=materialRecordingSide;materialRecordingSide=-1;c.material_event('record_cancel',side);}};
 c.init();
 function advance(ms){const end=time+ms;while(true){queue.sort((a,b)=>a.at-b.at);const next=queue.find(t=>t.at<=end&&!t.cancelled&&t.valid);if(!next)break;queue.splice(queue.indexOf(next),1);time=next.at;next.fn.call(next.scope);}time=end;}
 function begin(side='a'){c.sample_rate(48000,100);c.record_request(side);c.sample_rate(48000,110);advance(60);assert.strictEqual(c.recordSide,side==='a'?0:1);}
 return {c,object,advance,begin,matCalls,named,outputs,globals,now:()=>time};
}
function check(name,fn){fn(harness());checks.push({name,passed:true});}
check('record start requires advancing DSP and rejects a queued previous count',h=>{
 const {c,advance,object,matCalls}=h;c.sample_rate(48000,100);c.record_count('a',480000,3);c.record_request('a');advance(60);
 assert.strictEqual(matCalls.filter(a=>a[0]==='begin_recording').length,0);
 c.sample_rate(48000,200);advance(100);assert.strictEqual(c.recordSide,0);
 c.record_count('a',480000,3);assert.strictEqual(c.recordCounts[0],0);assert.strictEqual(c.stopping,false);
 c.record_count('a',1920,4);assert.strictEqual(c.recordCounts[0],1920);assert.strictEqual(c.recordingsStarted[0],true);
 object('record_snapshot_a').onMessage=a=>{if(a[0]==='bang')c.record_count('a',2400,4);};
 c.record_stop('a');advance(65);const done=matCalls.find(a=>a[0]==='recording_done');assert.deepStrictEqual(done,['recording_done',0,2400,48000]);
});
check('constant sample-rate snapshots do not prove live DSP or allow spectral capture',h=>{
 const{c,advance,matCalls,object}=h;c.sample_rate(48000,10);advance(1000);c.sample_rate(48000,10);
 c.reflect('x_a_model',7);c.capture_spectrum('a');assert.strictEqual(matCalls.filter(a=>a[0]==='capture_spectrum').length,0);assert.ok(object('mat_status').value.includes('Start audio'));
 c.record_request('a');advance(700);assert.strictEqual(matCalls.filter(a=>a[0]==='begin_recording').length,0);assert.ok(object('mat_status').value.includes('not running'));
});
check('STOP cancels a pending recording start without a later restart',h=>{
 const{c,advance,matCalls}=h;c.sample_rate(48000,10);c.record_request('b');c.record_stop('b');c.sample_rate(48000,20);advance(1000);
 assert.strictEqual(c.recordSide,-1);assert.strictEqual(c.pendingRecord,null);assert.strictEqual(matCalls.filter(a=>a[0]==='begin_recording').length,0);
});
check('sample-rate changes cancel recording and invalidate a pending stop commit',h=>{
 h.begin();const{c,advance,matCalls}=h;c.record_count('a',4000,1);c.record_stop('a');c.sample_rate(44100,120);advance(100);
 assert.strictEqual(c.recordSide,-1);assert(matCalls.some(a=>a[0]==='cancel_recording'));assert(!matCalls.some(a=>a[0]==='recording_done'));
});
check('short recording gets its true final counter even before the first UI tick',h=>{
 h.begin();const{c,advance,object,matCalls}=h;object('record_snapshot_a').onMessage=a=>{if(a[0]==='bang')c.record_count('a',200,1);};
 c.record_stop('a');advance(65);assert.deepStrictEqual(matCalls.find(a=>a[0]==='recording_done'),['recording_done',0,200,48000]);
});
check('full buffers stop automatically and PANIC prevents later material commit',h=>{
 h.begin('b');const{c,advance,matCalls,outputs}=h;c.record_count('b',480000,1);assert.strictEqual(c.stopping,true);c.panic();advance(100);
 assert(!matCalls.some(a=>a[0]==='recording_done'));assert(outputs.some(a=>a[1]==='panic'));assert.strictEqual(c.recordSide,-1);
});
check('parent cancel notification stops a pending start without a PANIC return loop',h=>{
 const{c,advance,matCalls,outputs}=h;c.sample_rate(48000,10);c.record_request('b');
 c.cancel_recording();c.sample_rate(48000,20);advance(1000);
 assert.strictEqual(c.pendingRecord,null);assert.strictEqual(c.recordSide,-1);
 assert(!matCalls.some(a=>a[0]==='begin_recording'));assert(!outputs.some(a=>a[1]==='panic'));
});
check('parent cancel stops active recorder and invalidates a pending stop commit idempotently',h=>{
 h.begin('a');const{c,advance,matCalls,outputs,object}=h;c.record_count('a',2400,1);c.record_stop('a');
 c.cancel_recording();c.cancel_recording();advance(100);
 assert.strictEqual(c.recordSide,-1);assert.strictEqual(c.stopping,false);
 assert.strictEqual(matCalls.filter(a=>a[0]==='cancel_recording').length,1);
 assert(!matCalls.some(a=>a[0]==='recording_done'));assert(!outputs.some(a=>a[1]==='panic'));
 assert(object('mat_recorder_a').messages.some(a=>a[0]==='int'&&a[1]===0));
 assert(object('mat_recorder_b').messages.some(a=>a[0]==='int'&&a[1]===0));
});
check('spectral capture requires the selected method and moving audio clock',h=>{
 const{c,matCalls}=h;c.sample_rate(48000,10);c.capture_spectrum('a');assert(!matCalls.some(a=>a[0]==='capture_spectrum'));
 c.reflect('x_a_model',7);c.reflect('x_a_spectral_store',5);c.capture_spectrum('a');assert.deepStrictEqual(matCalls.find(a=>a[0]==='capture_spectrum'),['capture_spectrum',0,5]);
});
check('method controls accurately disable unsupported or inactive operations',h=>{
 const{c,object}=h;c.reflect('x_a_model',8);c.reflect('x_b_model',0);assert.strictEqual(object('x_pm_ba').ignoreclick,1);assert.strictEqual(object('x_pm_ab').ignoreclick,0);
 c.reflect('x_b_model',8);assert.strictEqual(object('x_sync').ignoreclick,1);assert.strictEqual(object('x_reset').ignoreclick,1);
 c.reflect('x_a_model',4);c.reflect('x_a_pd_shape',0);assert.strictEqual(object('x_a_pd_resonance').ignoreclick,1);c.reflect('x_a_pd_shape',2);assert.strictEqual(object('x_a_pd_resonance').ignoreclick,0);
 c.reflect('x_a_model',7);c.reflect('x_a_spectral_mode',0);assert.strictEqual(object('x_a_spectral_scan').ignoreclick,1);assert.strictEqual(object('x_a_analysis_hz').ignoreclick,0);
 c.reflect('x_a_spectral_mode',2);assert.strictEqual(object('x_a_spectral_scan').ignoreclick,0);assert.strictEqual(object('x_a_analysis_hz').ignoreclick,1);
 c.reflect('x_a_model',1);c.reflect('x_a_navigation',0);c.reflect('x_a_lfo_target',2);assert.strictEqual(object('x_a_lfo_depth').ignoreclick,1);c.reflect('x_a_navigation',1);assert.strictEqual(object('x_a_lfo_depth').ignoreclick,0);
});
check('source/file dialogs preserve their side and ignore canceled stale results',h=>{
 const{c,matCalls}=h;c.open_source('b');c.source_selected('Disk:/My Samples/Tone.wav');assert.deepStrictEqual(matCalls.slice(-2),[['select_side',1],['edit','source_file','keep','Disk:/My Samples/Tone.wav']]);
 const n=matCalls.length;c.open_table();c.dialog_cancel();c.table_selected('stale.wav');assert.strictEqual(matCalls.length,n);
 c.open_table();c.table_selected('Disk:/My Tables/Table.wav');assert.deepStrictEqual(matCalls[matCalls.length-1],['edit','import_table','keep','Disk:/My Tables/Table.wav']);
});
check('UI edits are forwarded to authoritative host and page groups stay independent',h=>{
 const{c,named,outputs,object}=h;const before=c.state.x_a_level;c.param('x_a_level',.23);assert.strictEqual(c.state.x_a_level,before);assert.deepStrictEqual(named[named.length-1],["123-expanded-edit","x_a_level",.23]);
 c.reflect('x_a_level',.23);assert.strictEqual(object('x_a_level').value,.23);
 const n=named.length;c.param('unknown',1);c.param('x_a_level',NaN);assert.strictEqual(named.length,n);
 c.reflect('x_a_model',8);c.page(0);for(const name of c.pageGroups.model_a_8)assert.strictEqual(object(name).hidden,false);
 c.page(3);for(const name of c.pageGroups.model_a_8)assert.strictEqual(object(name).hidden,true);for(const name of c.pageGroups.page3)assert.strictEqual(object(name).hidden,false);
 c.toggle_play();c.hit();assert(outputs.some(a=>a[1]==='play'));assert(outputs.some(a=>a[1]==='hit'));
});
check('direct editor navigation selects the material side before showing its page without changing sound or recording',h=>{
 const{c,object,matCalls,named,outputs}=h;
 c.reflect('x_a_model',8);c.reflect('x_b_model',7);h.begin('a');c.record_count('a',2400,1);
 const sound=JSON.stringify(c.state),generation=c.recordGeneration,counts=JSON.stringify(c.recordCounts),beforeNamed=named.length,beforeOutputs=outputs.length;
 const original=object('materials').onMessage;let selectedAtPage=-1;
 object('materials').onMessage=a=>{if(a[0]==='select_side')selectedAtPage=c.currentPage;original(a);};
 const start=matCalls.length;
 for(const kind of ['waves','partials','audio'])for(const side of ['a','b']){
  const oldPage=c.currentPage;c.open_editor(kind,side);const index=side==='a'?0:1;
  assert.strictEqual(selectedAtPage,oldPage,'Material side must be selected before editor page changes');
  assert.strictEqual(c.currentPage,kind==='audio'?3:2);assert.strictEqual(c.editorSide,index);assert.strictEqual(c.editorKind,kind);
  assert.strictEqual(object('mat_side').value,index);assert.deepStrictEqual(matCalls[matCalls.length-1],['select_side',index]);
  assert.strictEqual(object('editor_title').value,'SOURCE EDITOR '+side.toUpperCase());
  assert(object('editor_context').value.startsWith('EDITOR '+side.toUpperCase()+' · '));
  if(kind==='audio')assert.strictEqual(object('audio_heading_'+side).value,'AUDIO '+side.toUpperCase()+' · SELECTED');
 }
 assert.strictEqual(matCalls.length-start,6);assert.strictEqual(JSON.stringify(c.state),sound);
 assert.strictEqual(c.recordSide,0);assert.strictEqual(c.recordGeneration,generation);assert.strictEqual(JSON.stringify(c.recordCounts),counts);
 assert.strictEqual(named.length,beforeNamed);assert.strictEqual(outputs.length,beforeOutputs);
 c.editor_side(0);assert.strictEqual(object('editor_title').value,'SOURCE EDITOR A');
 const beforeCalls=matCalls.length,beforePage=c.currentPage;c.open_editor('missing','a');c.open_editor('waves','missing');
 assert.strictEqual(matCalls.length,beforeCalls);assert.strictEqual(c.currentPage,beforePage);assert.strictEqual(JSON.stringify(c.state),sound);
});
check('a table dialog retains its original target after another editor is selected',h=>{
 const{c,object,matCalls}=h;c.open_editor('waves','a');c.open_table();c.open_editor('waves','b');
 c.table_selected('Disk:/My Tables/Original A.wav');
 assert.deepStrictEqual(matCalls.slice(-2),[['select_side',0],['edit','import_table','keep','Disk:/My Tables/Original A.wav']]);
 assert.strictEqual(object('mat_side').value,0);assert.strictEqual(c.editorSide,0);
});
check('all four shared LFO destinations match their actual menu indices',h=>{
 const{c,object}=h;
 for(const side of ['a','b'])for(const [index,label] of [[4,'Fold'],[5,'Pan'],[6,'Pitch'],[7,'Level']]){
  c.reflect('x_'+side+'_lfo_target',index);
  assert(object('method_note_'+side).value.endsWith('Motion: '+label));
  assert.strictEqual(object('x_'+side+'_lfo_depth').ignoreclick,0);
 }
});
check('Apply variants carry distinct explicit policies and local transport reflects without feedback',h=>{
 const {c,object,matCalls,outputs}=h;
 object('mat_points').value=vm.runInContext('Array.from({length:128},function(_,i){return .5*Math.sin(i/128*2*Math.PI);})',c);
 c.apply_draw();assert.deepStrictEqual(matCalls.at(-1),['edit','apply_draw','keep']);assert.equal(matCalls.at(-2)[0],'draft_points');assert.equal(matCalls.at(-2).length,129);
 c.apply_draw_listen();assert.equal(matCalls.at(-1)[2],'listen');
 c.apply_partial();assert.deepStrictEqual(matCalls.at(-1),['edit','apply_partial','keep']);
 c.apply_partial_listen();assert.deepStrictEqual(matCalls.at(-1),['edit','apply_partial','listen']);
 const n=outputs.length;c.transport_state(1,0,0);assert.equal(outputs.length,n,'Reflection must not emit parent commands');
 assert(object('wave_play').messages.some(a=>a[0]==='text'&&a[1]==='STOP'));
 c.play_stop();assert.deepStrictEqual(outputs.at(-1),[0,'stop']);
 c.transport_state(0,1,1);c.play_stop();assert.deepStrictEqual(outputs.at(-1),[0,'stop'],'Stop updating even though internal play is off');
 c.transport_state(0,0,0);c.play_stop();assert.deepStrictEqual(outputs.at(-1),[0,'play']);
 c.material_event('draft',1,0);assert.equal(object('wave_apply').ignoreclick,0);assert.equal(object('partial_apply').ignoreclick,1);
 c.transport_state(0,1,1);assert.equal(object('wave_apply').ignoreclick,1);
 c.material_event('history',2,1);c.transport_state(0,0,0);assert.equal(object('wave_undo').ignoreclick,0);assert.equal(object('wave_redo').ignoreclick,0);
 c.material_event('draft',0,0);assert.equal(object('wave_apply').ignoreclick,1);
});
check('Listen file dialog policy stays attached to its original side and ignores a canceled callback',h=>{
 const {c,matCalls}=h;c.open_source_listen('b');c.editor_side('a');c.source_selected('Disk:/New Source.wav');
 assert.deepStrictEqual(matCalls.slice(-2),[['select_side',1],['edit','source_file','listen','Disk:/New Source.wav']]);
 const n=matCalls.length;c.open_source_listen('a');c.dialog_cancel();c.source_selected('stale.wav');assert.equal(matCalls.length,n);
});
check('Editor context distinguishes editing and audible scan without changing sound controls',h=>{
 const {c,object,named}=h;c.open_editor('waves','a');object('mat_count').value=8;object('mat_frame').value=5;
 c.reflect('x_a_model',1);c.reflect('x_a_position',.25);c.engine_context(2);
 assert(object('wave_scan_context').value.includes('Editing frame 5'));assert(object('wave_scan_context').value.includes('scan 1.8'));
 const n=named.length;c.engine_context(1);assert(object('wave_scan_context').value.includes('inactive'));assert.equal(named.length,n);
});
check('Editor actions, transport and material history stay together and every draft input reaches its owner',()=>{
 const p=JSON.parse(fs.readFileSync(path.join(root,'Expanded_Oscillators_v061.maxpat'),'utf8')).patcher;
 const boxes=p.boxes.map(e=>e.box),lines=p.lines.map(e=>e.patchline),obj=n=>boxes.find(b=>b.varname===n);
 const wire=(a,b)=>lines.some(l=>l.source[0]===a.id&&l.destination[0]===b.id);
 for(const prefix of ['wave','partial']){
  const apply=obj(prefix+'_apply'),listen=obj(prefix+'_apply_listen'),play=obj(prefix+'_play');
  assert(apply&&listen&&play);
  assert.equal(apply.presentation_rect[1],listen.presentation_rect[1]);assert.equal(listen.presentation_rect[1],play.presentation_rect[1]);
  const gap=play.presentation_rect[0]-(listen.presentation_rect[0]+listen.presentation_rect[2]);assert(gap>=0&&gap<=16,'Play must sit beside Apply and Listen');
  assert(obj(prefix+'_undo')&&obj(prefix+'_redo')&&obj(prefix+'_revert'));
 }
 for(const [name,prefix] of [['mat_points','draft_points'],['mat_ratio','draft_partial ratio'],['mat_amplitude','draft_partial amplitude'],['mat_phase','draft_partial phase'],['mat_pan','draft_partial pan']]){
  const prepend=boxes.find(b=>b.text==='prepend '+prefix);assert(prepend&&wire(obj(name),prepend)&&wire(prepend,obj('materials')));
 }
 for(const side of ['a','b'])assert(obj('audio_play_'+side)&&obj('audio_undo_'+side)&&obj('audio_redo_'+side));
 assert(obj('transport_status')&&obj('operation_status')&&obj('history_status'));
});
check('record sync, clock/epoch snapshot ordering, staging callbacks and sample metadata are wired',()=>{
 const p=JSON.parse(fs.readFileSync(path.join(root,'Expanded_Oscillators_v061.maxpat'),'utf8')).patcher,boxes=p.boxes.map(e=>e.box),lines=p.lines.map(e=>e.patchline),named=n=>boxes.find(b=>b.varname===n);
 const conn=(a,b,so=0,di=0)=>lines.some(l=>l.source[0]===a.id&&l.source[1]===so&&l.destination[0]===b.id&&l.destination[1]===di);
 assert.strictEqual(named('recording_counter').numoutlets,8);assert(conn(named('mat_recorder_a'),named('recording_counter'),0,0));assert(conn(named('mat_recorder_b'),named('recording_counter'),0,1));
 assert.strictEqual(named('mat_import_size').minimum,16);assert.strictEqual(named('mat_import_size').maximum,16384);
 const ready=boxes.find(b=>b.text==='source_import_ready');assert(conn(named('buffer_sourceImport'),ready,1,0));
 const table=boxes.find(b=>b.text==='import_ready');assert(conn(named('buffer_tableImport'),table,1,0));
 const cancel=boxes.find(b=>b.maxclass==='message'&&b.text==='cancel_recording');
 assert.strictEqual(named('parent_record_cancel').text,'r #1-expanded-cancel-recording');
 assert(conn(named('parent_record_cancel'),cancel));assert(conn(cancel,named('expanded_ui')));
 assert.strictEqual(named('editor_command_receive').text,'r #1-expanded-editor-command');
 assert(conn(named('editor_command_receive'),named('expanded_ui')));
 for(const side of ['a','b'])assert(conn(named('analysis_selector_'+side),named('expanded_gen'),0,side==='a'?4:5));
});
const sha=f=>crypto.createHash('sha256').update(fs.readFileSync(path.join(root,f))).digest('hex');
fs.writeFileSync(path.join(root,'verification_expanded_ui.json'),JSON.stringify({scope:'Deterministic mocked Max UI/material callbacks and serialized graph; native record~ and Max UI not executed',checks,source_sha256:{'expanded_ui.js':sha('expanded_ui.js'),'Expanded_Oscillators_v061.maxpat':sha('Expanded_Oscillators_v061.maxpat'),'recording_counter.genexpr':sha('recording_counter.genexpr')}},null,2)+'\n');
console.log(JSON.stringify({expanded_ui_groups:checks.length,passed:true}));
