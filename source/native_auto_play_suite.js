/* Auto Play regression. Run only in native_auto_play_fixture's muted copy.
 * All audible cases record BEFORE selection. This suite never sends PLAY/HIT.
 */
autowatch=0;inlets=1;outlets=0;
var host=this,p=this.patcher,folder=String(jsarguments[2])+'/',tasks=[];
var controller,editor,manager,g,performance,performanceUI,capture,provenance;
var initialDSP=-1,currentDSP=-1,dspReplySerial=0,cleanupTask=null,sampleRate=0,finished=false,hitEvents=[],playEvents=[];
var preferenceWrites=0,mouseGate={active:false,completed:false,events:[],raw_events:[],selected_raw_indices:[]};
var representative=[],variants=[],engineCases=[],cancellations=[],programmatic=[],at=0;
var report={version:'0.9.1',native:true,status:'starting',checks:[],mouse_click_checks:[],cases:[],
 speaker_routes_muted:2,explicit_play_or_hit_calls:0,scripted_play_or_hit_calls:0,
 explicit_calls_scope:'Automated cases after the manual mouse gate. The gate permits human PLAY on/off and HOLD/release; no scripted PLAY/HIT is sent.',
 capture_buffer_ms:40000,capture_guard_ms:50,capture_strategy:'One continuous capture begins before selection and ends after native settlement plus the requested observation window; no capture restart. Only a fixed 50 ms end guard is excluded.',
 progress_write_policy:'Before and after each case, plus final completion',
 scope:'Native UI selection callbacks, accepted transport and controller HIT events, with actual pre-mute DSP capture. Deterministic fixture audio; no private audio, listening or hardware-input assessment.'};
function own(o,k){return Object.prototype.hasOwnProperty.call(o,k);}
function clone(x){return JSON.parse(JSON.stringify(x));}
function now(){return new Date().getTime();}
function later(fn,ms){var task=new Task(function(){var i=tasks.indexOf(task);if(i>=0)tasks.splice(i,1);try{if(!finished)fn();}catch(e){fatal(e);}finally{if(task.valid!==false&&task.freepeer)task.freepeer();}},host);tasks.push(task);task.schedule(ms);}
function writeText(path,text){var f=new File(path,'write','TEXT');if(!f.isopen)throw Error('Cannot write fixture report');try{f.eof=0;for(var i=0;i<text.length;i+=8000){var chunk=text.substring(i,i+8000),before=f.position;f.writestring(chunk);if(f.position-before!==chunk.length)throw Error('Incomplete fixture report write');}}finally{f.close();}}
function readText(path){var f=new File(path,'read'),text='';if(!f.isopen)throw Error('Fixture metadata is unavailable');try{while(f.position<f.eof){var chunk=f.readstring(Math.min(8000,f.eof-f.position));if(!chunk)throw Error('Incomplete fixture metadata read');text+=chunk;}}finally{f.close();}return text;}
function write(){var text=JSON.stringify(report,null,2).replace(/[\u007f-\uffff]/g,function(c){return '\\u'+('0000'+c.charCodeAt(0).toString(16)).slice(-4);});writeText(folder+'native_auto_play_report.json',text);}
function check(name,ok,details){report.checks.push({name:name,passed:!!ok,details:details||null});}
function send(object){var a=arrayfromargs(arguments);a.shift();object.message.apply(object,a);}
function value(name){var x=p.getnamed(name).getvalueof();return Number(x instanceof Array?x[0]:x);}
function stop(){send(p.getnamed('controller'),'expanded_command','stop');}
function preference(on){if(!mouseGate.completed)throw Error('Synthetic preference writes are forbidden before the physical mouse gate');preferenceWrites++;send(p.getnamed('auto_play'),'int',on?1:0);}
function wait(test,fn,label,start){start=start||now();if(test()){fn();return;}if(now()-start>30000)throw Error(label+' timed out');later(function(){wait(test,fn,label,start);},15);}
function idle(fn){wait(function(){return !g.busy&&controller.transitionPhase==='idle';},fn,'Host/material idle');}
function status_dsp(v){v=Number(v);if(v!==0&&v!==1)return;currentDSP=v;dspReplySerial++;if(initialDSP<0)initialDSP=v;}
function status_sr(v){if(Number(v)>=8000)sampleRate=Number(v);}
function observe_hit(){hitEvents.push(now());}
function observe_play(){var a=arrayfromargs(arguments),v=Number(a[a.length-1]);if(v===0||v===1)playEvents.push({at:now(),value:v});}
function mouseLabel(object,key){try{var text=object.getattr(key);return text instanceof Array?text.join(' '):String(text);}catch(ignored){return '';}}
function mouseState(key){var o=p.getnamed(key),raw=o.getvalueof(),n=Number(raw instanceof Array?raw[0]:raw),off=mouseLabel(o,'text'),on=mouseLabel(o,'texton'),starts=0;for(var i=0;i<playEvents.length;i++)if(playEvents[i].value===1)starts++;
 return {at:now(),native_value:raw,native_scalar:n,text:off,texton:on,displayed_label:n>0?on:off,play:value('play'),auto_play:value('auto_play'),hold:value('gate'),transport_epoch:Number(controller.transportEpoch),auto_play_generation:Number(controller.autoPlayGeneration),auto_pending:!!controller.autoPlayPending,accepted_play_starts:starts,hit_outputs:hitEvents.length};
}
function observe_mouse_toggle(key,v){if(!mouseGate.active)return;key=String(key);var number=Number(v),event={control:key,value:isFinite(number)?number:null,at:now(),immediate:mouseState(key)};mouseGate.raw_events.push(event);write();later(function(){event.settled=mouseState(key);write();},60);}
function beginMouseGate(done){hitEvents=[];playEvents=[];var started=now();mouseGate={active:true,completed:false,status:'waiting',started_at:new Date().toISOString(),deadline_ms:600000,preference_writes_before_gate:preferenceWrites,required_sequence:[{control:'auto_play',value:0,label:'AUTO PLAY OFF'},{control:'auto_play',value:1,label:'AUTO PLAY ON'},{control:'play',value:1,label:'STOP'},{control:'play',value:0,label:'PLAY'},{control:'gate',value:1,label:'RELEASE'},{control:'gate',value:0,label:'HOLD'}],events:[],raw_events:[],selected_raw_indices:[],selection_policy:'Last completed AUTO OFF/ON pair before first PLAY; then PLAY off and HOLD on/off. All actual callbacks retained in raw_events.'};report.mouse_gate=mouseGate;report.mouse_toggle_proof=mouseGate;report.status='waiting_mouse_toggle';report.current_case='Physical mouse: AUTO OFF / ON, PLAY / STOP, HOLD / RELEASE';write();
 function poll(){if(now()-started>600000){mouseGate.status='timed_out';fatal(Error('Physical mouse gate timed out after 600 seconds'));return;}
  var raw=mouseGate.raw_events,indices=[],playOn=-1,playOff=-1,holdOn=-1,holdOff=-1,autoOn=-1,autoOff=-1,i;
  for(i=0;i<raw.length;i++)if(raw[i].control==='play'&&raw[i].value===1){playOn=i;break;}
  if(playOn>=0){
   for(i=playOn-1;i>=0;i--)if(raw[i].control==='auto_play'&&raw[i].value===1){autoOn=i;break;}
   for(i=autoOn-1;i>=0;i--)if(raw[i].control==='auto_play'&&raw[i].value===0){autoOff=i;break;}
   for(i=playOn+1;i<raw.length;i++)if(raw[i].control==='play'&&raw[i].value===0){playOff=i;break;}
   for(i=playOff+1;playOff>=0&&i<raw.length;i++)if(raw[i].control==='gate'&&raw[i].value===1){holdOn=i;break;}
   for(i=holdOn+1;holdOn>=0&&i<raw.length;i++)if(raw[i].control==='gate'&&raw[i].value===0){holdOff=i;break;}
  }
  if(autoOff>=0&&autoOn>autoOff&&playOff>playOn&&holdOn>playOff&&holdOff>holdOn){
   indices=[autoOff,autoOn,playOn,playOff,holdOn,holdOff];
   var complete=true;for(i=0;i<indices.length;i++)complete=complete&&!!raw[indices[i]].settled;
   if(!complete){later(poll,50);return;}
   mouseGate.selected_raw_indices=indices;mouseGate.events=[];for(i=0;i<indices.length;i++)mouseGate.events.push(raw[indices[i]]);mouseGate.raw_event_count=raw.length;
   var sequence=mouseGate.events.length===6,extraAuto=0;for(i=0;i<raw.length;i++)if(indices.indexOf(i)<0){if(i<playOn&&raw[i].control==='auto_play'&&(raw[i].value===0||raw[i].value===1))extraAuto++;else sequence=false;}mouseGate.extra_preplay_auto_events=extraAuto;var labels=sequence,states=sequence;
   for(var i=0;i<mouseGate.required_sequence.length;i++){var wanted=mouseGate.required_sequence[i],event=mouseGate.events[i];if(!event){sequence=false;labels=false;states=false;continue;}sequence=sequence&&event.control===wanted.control&&event.value===wanted.value;labels=labels&&event.settled.displayed_label===wanted.label;states=states&&event.settled.native_scalar===wanted.value;}
   var preferencePhase=mouseGate.events[1]&&mouseGate.events[1].settled,final=mouseState('auto_play');
   var safe=!!preferencePhase&&preferencePhase.play===0&&preferencePhase.accepted_play_starts===0&&preferencePhase.hit_outputs===0&&final.accepted_play_starts===1&&final.hit_outputs===1&&value('play')===0&&value('gate')===0&&value('auto_play')===1&&!controller.manualHeld&&!controller.hitHeld;
   mouseGate.final_state=final;mouseGate.preference_phase_stayed_stopped=!!preferencePhase&&preferencePhase.play===0&&preferencePhase.accepted_play_starts===0&&preferencePhase.hit_outputs===0;mouseGate.observed_manual_play_starts=final.accepted_play_starts;mouseGate.observed_manual_hold_hits=final.hit_outputs;mouseGate.preference_writes_before_gate=preferenceWrites;
   for(var click=0;click<mouseGate.required_sequence.length;click++){var target=mouseGate.required_sequence[click],observed=mouseGate.events[click],s=observed&&observed.settled;
    var correct=sequence&&mouseGate.events.length===6&&preferenceWrites===0&&!!observed&&observed.control===target.control&&observed.value===target.value&&s.native_scalar===target.value&&s.displayed_label===target.label;
    if(click<2)correct=correct&&s.play===0&&s.accepted_play_starts===0&&s.hit_outputs===0;
    if(click===2)correct=correct&&s.play===1&&s.accepted_play_starts===1&&s.hit_outputs===0;
    if(click===3)correct=correct&&s.play===0&&s.accepted_play_starts===1&&s.hit_outputs===0;
    if(click===4)correct=correct&&s.play===0&&s.hold===1&&s.hit_outputs===1;
    if(click===5)correct=correct&&safe;
    report.mouse_click_checks.push({name:'Physical mouse '+target.control+' '+target.value,passed:!!correct,details:{expected:target,observed:observed,synthetic_preference_writes:preferenceWrites}});
   }
   mouseGate.active=false;mouseGate.completed=sequence&&labels&&states&&safe&&preferenceWrites===0;mouseGate.status=mouseGate.completed?'passed':'failed';mouseGate.completed_at=new Date().toISOString();write();
   if(!mouseGate.completed){fatal(Error('Physical mouse controls failed their pre-run gate'));return;}
   hitEvents=[];playEvents=[];report.automated_counter_reset={at:now(),hit_outputs:0,accepted_play_events:0,after_mouse_gate:true};report.status='running';write();done();return;
  }
  later(poll,50);
 }
 later(poll,50);
}
function bang(){}
function fatal(error){if(finished)return;report.error=String(error&&error.message||error);finish();}
function finish(){if(finished)return;finished=true;for(var i=0;i<tasks.length;i++){try{tasks[i].cancel();if(tasks[i].freepeer)tasks[i].freepeer();}catch(ignored){}}tasks=[];try{stop();controller.manual_gate(0);send(p.getnamed('voicecheck_record'),0);}catch(ignored2){}
 var started=now(),replyBefore=dspReplySerial,finalized=false;
 function complete(){if(finalized)return;finalized=true;var fresh=dspReplySerial>replyBefore;report.dsp_restore={requested:initialDSP,observed:currentDSP,fresh_reply:fresh,reply_count:dspReplySerial-replyBefore,elapsed_ms:now()-started,timeout_ms:3000};
  report.checks.push({name:'Fixture restores original global DSP state',passed:initialDSP>=0&&fresh&&currentDSP===initialDSP,details:{initial:initialDSP,final:currentDSP,fresh_reply:fresh,elapsed_ms:now()-started}});
  report.automated_checks_passed=report.checks.filter(function(c){return c.passed;}).length;report.mouse_checks_passed=report.mouse_click_checks.filter(function(c){return c.passed;}).length;report.native_checks_total=report.checks.length+report.mouse_click_checks.length;
  report.cleanup_pending=false;report.status=report.error||report.checks.some(function(c){return !c.passed;})||report.mouse_click_checks.length!==6||report.mouse_click_checks.some(function(c){return !c.passed;})?'failed':'passed';report.finished_at=new Date().toISOString();report.native_sample_rate=sampleRate;report.recorded_cases=report.cases.length;write();
 }
 function schedulePoll(){var task=new Task(function(){cleanupTask=null;try{send(p.getnamed('voicecheck_dsp'),'bang');if(dspReplySerial>replyBefore&&currentDSP===initialDSP||now()-started>=3000)complete();else schedulePoll();}catch(error){report.error=String(error&&error.message||error);complete();}finally{if(task.valid!==false&&task.freepeer)task.freepeer();}},host);cleanupTask=task;task.schedule(25);}
 report.status='restoring_dsp';report.cleanup_pending=true;write();
 try{if(initialDSP>=0){send(p.getnamed('voicecheck_dsp'),initialDSP);schedulePoll();}else complete();}catch(error){report.error=String(error&&error.message||error);complete();}
}
function beginRecord(){capture.send('clear');send(p.getnamed('voicecheck_record'),1);}
function endRecord(ms){send(p.getnamed('voicecheck_record'),0);var measured=Math.max(0,ms-50),requested=Math.floor(sampleRate*measured/1000),count=Math.min(capture.framecount(),requested),peak=0,sum=0,n=0,finite=count>=512&&count===requested,first=-1;for(var ch=1;ch<=2;ch++)for(var offset=0;offset<count;offset+=4096){var length=Math.min(4096,count-offset),a=capture.peek(ch,offset,length);if(typeof a==='number')a=[a];finite=finite&&a.length===length;for(var i=0;i<a.length;i++){var index=offset+i;if(index<128)continue;var x=a[i];finite=finite&&isFinite(x)&&Math.abs(x)<=.9801;peak=Math.max(peak,Math.abs(x));sum+=x*x;n++;if(Math.abs(x)>1e-6&&(first<0||index<first))first=index;}}return {peak:peak,rms:Math.sqrt(sum/Math.max(1,n)),finite:finite&&n>0,frames:count,capture_guard_ms:50,capture_measured_ms:measured,capture_elapsed_ms:ms,first_signal_ms:first<0?null:1000*first/sampleRate};}
function sample(ms,fn){beginRecord();later(function(){fn(endRecord(ms));},ms);}
function endpoint(label){var status='';try{status=String(p.getnamed('status').getvalueof()).substring(0,500);}catch(ignored){}return {label:label,at:now(),engine:value('engine'),mode:value('mode'),play:value('play'),auto_play:value('auto_play'),pending:!!controller.autoPlayPending,auto_task:!!controller.autoPlayTask,delayed_hit_task:!!controller.autoPlayHitTask,generation:Number(controller.autoPlayGeneration),transport_epoch:Number(controller.transportEpoch),transition:String(controller.transitionPhase),material_busy:!!g.busy,status:status};}
function captureAction(ms,action,fn){var hits=hitEvents.length,plays=playEvents.length,started,selected=null,settledAt=null,snapshots=[endpoint('before-record')];beginRecord();started=now();
 function poll(){var time=now();if(time-started>30000){report.capture_timeout_state=endpoint('30s-timeout');throw Error('Native selection did not settle within 30 seconds');}
  var settled=controller.transitionPhase==='idle'&&!g.busy&&!controller.autoPlayPending&&!controller.autoPlayTask&&!controller.autoPlayHitTask;
  if(!settled)settledAt=null;else if(settledAt===null)settledAt=time;
  if(settledAt!==null&&time-settledAt>=ms){var elapsed=now()-started,stats=endRecord(elapsed),starts=0;for(var i=plays;i<playEvents.length;i++)if(playEvents[i].value===1)starts++;snapshots.push(endpoint('before-test-cleanup'));
   fn(stats,{automatic_hits:hitEvents.length-hits,accepted_play_starts:starts,record_started_at:started,selection_at:selected,selection_delay_ms:selected-started,window_ms:ms,capture_elapsed_ms:elapsed,settling_latency_ms:settledAt-selected,continuous_preselection_capture:true,diagnostics:snapshots});return;}
  later(poll,20);
 }
 later(function(){selected=now();snapshots.push(endpoint('before-selection'));action();snapshots.push(endpoint('after-selection-return'));later(function(){snapshots.push(endpoint('100ms-after-selection-return'));},100);later(function(){snapshots.push(endpoint('300ms-after-selection-return'));},300);later(poll,20);},35);
}
function audible(stats,quiet){return stats.finite&&stats.peak>1e-5&&stats.rms>Math.max(1e-7,(quiet?quiet.rms:0)*100);}
function silent(stats){return stats.finite&&stats.peak<1e-6;}
function baseline(c){var v=clone(controller.base),clean={engine:c.engine,mode:c.mode,note:57,pulse_rate:3.5,
 c_attack:2,c_decay:100,c_sustain:.75,c_release:100,c_mattack:2,c_mdecay:100,c_msustain:.5,c_mrelease:100,
 c_wave_a:0,c_wave_b:0,c_fm_ab:0,c_fm_ba:0,c_pm_ab:0,c_pm_ba:0,c_feedback:0,c_fold_a:0,c_fold_b:0,c_sub_a:0,c_sub_b:0,c_lfo1_depth:0,c_lfo2_depth:0,c_sync:0,c_level_a:0,c_level_b:0,
 a_model:0,b_model:0,a_depth:0,b_depth:0,a_aux:0,b_aux:0,a_harmonics:.5,b_harmonics:.5,a_timbre:.65,b_timbre:.65,a_morph:.5,b_morph:.5,wet:0,balance:c.side==='b'?1:0,width:.7,interval:0,detune:0,
 x_a_model:0,x_b_model:0,x_a_level:0,x_b_level:0,x_a_lfo_depth:0,x_b_lfo_depth:0,x_fm_ab:0,x_fm_ba:0,x_pm_ab:0,x_pm_ba:0,x_feedback:0,x_sync:0,x_ratio:1,gm_bypass:1};
 for(var k in clean)if(own(v,k))v[k]=clean[k];for(k in v)if(/^gm_route[1-8]_amount$/.test(k))v[k]=0;
 if(c.engine===0)v['c_level_'+c.side]=.6;if(c.engine===2)v['x_'+c.side+'_level']=.6;
 if(c.extra)for(k in c.extra)if(own(c.extra,k))v[k]=c.extra[k];return controller.validate(v);}
function prepare(c,fn){stop();controller.manual_gate(0);preference(1);controller.writeValues(baseline(c),false);idle(function(){later(function(){sample(150,function(quiet){var ok=value('play')===0&&silent(quiet);check('Programmatic baseline stays stopped · '+c.name,ok,quiet);if(!ok){stop();controller.manual_gate(0);later(function(){fn(quiet);},180);}else fn(quiet);});},220);});}
function select(c){if(c.action==='page'){var tab=c.engine===0?'tab_core':c.engine===1?'tab_plaits':'tab_expanded';send(p.getnamed(tab),'int',1);}else if(c.engine===2)send(performance.getnamed('ui_'+c.key),'int',c.selected);else send(p.getnamed(c.key),'int',c.selected);}
function selectedReadback(c){var errors=[];if(value('engine')!==c.engine)errors.push('engine');if(value('mode')!==c.mode)errors.push('mode');if(c.key&&value(c.key)!==c.selected)errors.push('selected value');if(value('auto_play')!==1)errors.push('Auto Play preference');if(c.kind==='representative'||c.kind==='variant'){if(c.engine===0&&(Math.abs(value('c_level_'+c.side)-.6)>1e-6||value('c_level_'+(c.side==='a'?'b':'a'))!==0))errors.push('Core isolation');if(c.engine===1&&value('balance')!==(c.side==='a'?0:1))errors.push('Plaits isolation');if(c.engine===2&&(Math.abs(value('x_'+c.side+'_level')-.6)>1e-6||value('x_'+(c.side==='a'?'b':'a')+'_level')!==0))errors.push('Expanded isolation');}return errors;}
function addCases(){for(var e=0;e<3;e++)for(var s=0;s<2;s++)for(var m=0;m<3;m++){var side=s?'b':'a';representative.push({kind:'representative',engine:e,side:side,mode:m,name:['Coupled Pulse','Plaits Filtered noise','Expanded Wavetable'][e]+' '+side.toUpperCase()+' '+['Drone','Keys','Pulse'][m],key:e===0?'c_wave_'+side:e===1?side+'_model':'x_'+side+'_model',selected:e===0?3:e===1?9:1});}
 for(s=0;s<2;s++){side=s?'b':'a';for(var i=0;i<4;i++){var model=[0,3,4,5][i],tail=['wave','ensemble_wave','pd_shape','terrain_surface'][i],extra={};extra['x_'+side+'_model']=model;extra['x_'+side+'_pd_bend']=.5;extra['x_'+side+'_pd_resonance']=4;extra['x_'+side+'_terrain_x']=.25;variants.push({kind:'variant',engine:2,side:side,mode:0,name:'Expanded '+tail+' '+side.toUpperCase(),key:'x_'+side+'_'+tail,selected:i===0?3:i===1?2:i===2?2:1,extra:extra});}}
 for(e=0;e<3;e++){var extraEngine={c_level_a:.6,x_a_level:.6};engineCases.push({kind:'engine',action:'page',engine:e,fromEngine:(e+1)%3,side:'a',mode:0,name:'Engine page '+['Coupled','Plaits','Expanded'][e],extra:extraEngine});}
 report.planned_representative_cases=representative.length;report.planned_variant_cases=variants.length;report.planned_engine_cases=engineCases.length;report.planned_factory_cases=controller.factories.length;
}
function runSelections(list,index,done){if(index>=list.length){done();return;}var c=list[index],setup=clone(c);if(c.fromEngine!==undefined)setup.engine=c.fromEngine;report.current_case=c.name;write();prepare(setup,function(quiet){captureAction(c.mode===2?700:900,function(){select(c);},function(stats,events){var errors=selectedReadback(c),wantedHits=c.mode===1?1:0;
 check(c.name+' automatically accepts PLAY',value('play')===1&&events.accepted_play_starts>0&&errors.length===0,{errors:errors,events:events});
 check(c.name+' sounds without explicit PLAY/HIT',audible(stats,quiet)&&events.automatic_hits===wantedHits,{audio:stats,automatic_hits:events.automatic_hits,expected_hits:wantedHits});
 report.cases.push({kind:c.kind,name:c.name,engine:c.engine,side:c.side,mode:c.mode,audio:stats,quiet:quiet,events:events,control_errors:errors});write();stop();controller.manual_gate(0);later(function(){runSelections(list,index+1,done);},40);});});}
function runFactories(index){if(index>=controller.factories.length){runBehavior();return;}var expected=controller.factoryValues(index),window=expected.mode===2?Math.max(1000,Math.ceil(2000/expected.pulse_rate+300)):1000,c={engine:0,side:'a',mode:0,name:'Factory '+(index+1)+' baseline'};report.current_case='Factory '+(index+1);write();prepare(c,function(quiet){captureAction(window,function(){send(p.getnamed('factory'),'int',index);},function(stats,events){var errors=[];for(var k in expected)if(own(expected,k)&&Math.abs(value(k)-expected[k])>1e-6)errors.push(k);
 check('Factory '+(index+1)+' GUI selection automatically plays',value('play')===1&&value('factory')===index&&events.accepted_play_starts>0&&errors.length===0,{errors:errors,mode:value('mode'),events:events});
 check('Factory '+(index+1)+' sound without explicit PLAY/HIT',audible(stats,quiet)&&events.automatic_hits===(expected.mode===1?1:0),{audio:stats,automatic_hits:events.automatic_hits});
 report.cases.push({kind:'factory',index:index,name:controller.factories[index].name,mode:value('mode'),audio:stats,quiet:quiet,events:events,control_errors:errors});write();stop();controller.manual_gate(0);later(function(){runFactories(index+1);},40);});});}
function recordBehavior(name,c,action,assertion,ms,done){report.current_case=name;write();prepare(c,function(){captureAction(ms||700,action,function(stats,events){var result=assertion(stats,events);check(name,result,{audio:stats,events:events,play:value('play'),auto_play:value('auto_play')});report.cases.push({kind:'behavior',name:name,audio:stats,events:events});write();stop();controller.manual_gate(0);later(done,40);});});}
function runBehavior(){var c={engine:0,side:'a',mode:0,name:'Off disables future selections'};recordBehavior(c.name,c,function(){preference(0);send(p.getnamed('c_wave_a'),'int',3);},function(stats,events){return value('play')===0&&value('c_wave_a')===3&&events.automatic_hits===0&&events.accepted_play_starts===0&&silent(stats);},700,function(){
 captureAction(300,function(){preference(1);},function(stats,events){check('Turning Auto Play on alone stays stopped',value('play')===0&&silent(stats)&&events.automatic_hits===0&&events.accepted_play_starts===0,{audio:stats,events:events});rapidSelection();});});}
function rapidSelection(){var c={engine:2,side:'a',mode:1,name:'Rapid changes audition only the latest selection'};recordBehavior(c.name,c,function(){send(performance.getnamed('ui_x_a_model'),'int',1);later(function(){send(performance.getnamed('ui_x_a_model'),'int',2);},12);later(function(){send(performance.getnamed('ui_x_a_model'),'int',3);},24);},function(stats,events){return value('play')===1&&value('x_a_model')===3&&events.automatic_hits===1&&audible(stats);},1000,function(){for(var phase=0;phase<2;phase++)for(var action=0;action<3;action++)cancellations.push({phase:phase?'delayed Keys HIT':'queued selection',action:['STOP','PANIC','Off'][action]});runCancellation(0);});}
function cancelSelection(action){if(action==='STOP')stop();else if(action==='PANIC')controller.panic();else preference(0);}
function runCancellation(index){if(index>=cancellations.length){runProgrammatic(0);return;}var test=cancellations[index],c={engine:0,side:'a',mode:1,name:test.action+' cancels '+test.phase};recordBehavior(c.name,c,function(){send(p.getnamed('c_wave_a'),'int',3);if(test.phase==='queued selection')later(function(){cancelSelection(test.action);},10);else wait(function(){return value('play')===1;},function(){cancelSelection(test.action);},'Accepted playback before cancelling delayed HIT');},function(stats,events){var playWanted=test.phase==='delayed Keys HIT'&&test.action==='Off'?1:0;return value('play')===playWanted&&events.automatic_hits===0&&silent(stats)&&(test.phase!=='queued selection'||events.accepted_play_starts===0);},750,function(){runCancellation(index+1);});}
function soundDocument(values){return {format:'dual-oscillator/6',version:'0.9.1',engine_models:16,parameters:values,scene_a:null,scene_b:null,materials:null,scene_materials_a:null,scene_materials_b:null};}
function runProgrammatic(index){if(index>=4){offlineEditing();return;}var names=['Programmatic factory stays stopped','Programmatic sound load stays stopped','Programmatic value write stays stopped','Scene capture/morph stays stopped'],c={engine:0,side:'a',mode:0,name:names[index]};recordBehavior(c.name,c,function(){var changed=baseline({engine:1,side:'a',mode:0});if(index===0)controller.factory(3);else if(index===1){writeText(folder+'auto-play-load.json',JSON.stringify(soundDocument(changed)));controller.load_from(folder+'auto-play-load.json');}else if(index===2)controller.writeValues(changed,false);else{controller.capture_scene(0);controller.writeValues(changed,false);controller.capture_scene(1);controller.morph(0);}},function(stats,events){return value('play')===0&&events.automatic_hits===0&&events.accepted_play_starts===0&&silent(stats)&&controller.transitionPhase==='idle';},800,function(){runProgrammatic(index+1);});}
function offlineEditing(){var c={engine:1,side:'a',mode:0,name:'Offline Expanded model edit does not start Plaits'};recordBehavior(c.name,c,function(){send(editor.getnamed('x_a_model'),'int',2);},function(stats,events){return value('engine')===1&&value('x_a_model')===2&&value('play')===0&&events.automatic_hits===0&&events.accepted_play_starts===0&&silent(stats);},700,function(){var same={engine:0,side:'a',mode:0,name:'Same-engine page selection stays stopped'};recordBehavior(same.name,same,function(){send(p.getnamed('tab_core'),'int',1);},function(stats,events){return value('engine')===0&&value('play')===0&&events.automatic_hits===0&&events.accepted_play_starts===0&&silent(stats);},650,finish);});}
function start(){wait(function(){try{controller=p.getnamed('controller').js;editor=p.getnamed('expanded_engine').subpatcher();manager=editor.getnamed('materials').js;g=new Global('dualosc_assets_'+jsarguments[1]);performance=p.getnamed('expanded_performance').subpatcher();performanceUI=performance.getnamed('performance_ui').js;return manager.initialized&&g.state&&!g.busy&&controller.transitionPhase==='idle'&&controller.autoPlayReady;}catch(ignored){return false;}},function(){
 capture=new Buffer(String(jsarguments[1])+'-voicecheck');capture.send('sizeinsamps',Math.ceil(sampleRate*40),2);provenance=JSON.parse(readText(folder+'provenance.json'));report.provenance={runtime_source_sha256:provenance.source_sha256,runtime_files_hashed:provenance.runtime_files_hashed,suite_sha256:provenance.suite_sha256,fixture_sha256:provenance.fixture_sha256,read_only_event_observers:provenance.read_only_event_observers};report.started_at=new Date().toISOString();report.initial_dsp=initialDSP;report.status='running';
 check('Auto Play defaults on and startup remains stopped',value('auto_play')===1&&value('play')===0,{auto_play:value('auto_play'),play:value('play')});
 check('Auto Play remains session state outside saved sound parameters',!own(controller.schema,'auto_play')&&!own(controller.capture(),'auto_play'));
 sample(300,function(stats){check('Startup is silent with Auto Play on',silent(stats),stats);beginMouseGate(function(){stop();controller.manual_gate(0);send(p.getnamed('master'),'float',-18);
 manager.select_side(0);manager.source_file(folder+'excitation.wav');idle(function(){manager.select_side(1);manager.source_file(folder+'excitation.wav');idle(function(){addCases();write();runSelections(representative,0,function(){runSelections(variants,0,function(){runSelections(engineCases,0,function(){runFactories(0);});});});});});});});
 },'Auto Play fixture initialization');}
function loadbang(){later(function(){send(p.getnamed('voicecheck_dsp'),'bang');send(p.getnamed('voicecheck_sr'),'bang');wait(function(){return initialDSP>=0&&sampleRate>=8000;},function(){send(p.getnamed('voicecheck_dsp'),1);start();},'Actual Max audio status');},700);}
