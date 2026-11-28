/* Native Max acceptance checks. Only run in the generated speaker-muted fixture. */
autowatch=0;inlets=1;outlets=0;
var host=this,p=this.patcher,folder=String(jsarguments[2])+'/',tasks=[],controller,editor,manager,g,performance,performanceUI,capture;
var initialDSP=-1,sampleRate=0,finished=false,at=0,cases=[];
var report={version:'0.9.0',native:true,status:'starting',checks:[],voices:[],speaker_routes_muted:2,
 scope:'Actual delivered Max DSP/external output captured before two fixture-only zero multipliers; deterministic excitation; not a perceptual or hardware-input review.'};
function later(fn,ms){var task=new Task(function(){try{fn();}catch(e){fatal(e);}finally{var i=tasks.indexOf(task);if(i>=0)tasks.splice(i,1);if(task.valid!==false&&task.freepeer)task.freepeer();}},host);tasks.push(task);task.schedule(ms);}
function write(){var f=new File(folder+'native_voice_report.json','write','TEXT');if(!f.isopen)throw Error('Cannot write native report');f.eof=0;var text=JSON.stringify(report,null,2);for(var i=0;i<text.length;i+=8000)f.writestring(text.substring(i,i+8000));f.close();}
function check(name,ok,details){report.checks.push({name:name,passed:!!ok,details:details||null});write();}
function send(object){var a=arrayfromargs(arguments);a.shift();object.message.apply(object,a);}
function value(name){var v=p.getnamed(name).getvalueof();return Number(v instanceof Array?v[0]:v);}
function set(values){for(var k in values)if(values.hasOwnProperty(k)&&controller.schema[k])send(p.getnamed(k),controller.schema[k][2]?'int':'float',values[k]);}
function parent(action){send(p.getnamed('controller'),'expanded_command',action);}
function wait(test,fn,label,start){start=start||new Date().getTime();if(test()){later(fn,60);return;}if(new Date().getTime()-start>30000)throw Error(label+' timed out');later(function(){wait(test,fn,label,start);},40);}
function idle(fn){wait(function(){return !g.busy&&controller.transitionPhase==='idle';},fn,'Host/material idle');}
function status_dsp(v){if(initialDSP<0&&(Number(v)===0||Number(v)===1))initialDSP=Number(v);}
function status_sr(v){if(Number(v)>=8000)sampleRate=Number(v);}
function bang(){}
function fatal(e){if(finished)return;report.error=String(e&&e.message||e);report.status='failed';finish();}
function finish(){if(finished)return;finished=true;try{parent('stop');controller.manual_gate(0);}catch(e){}try{send(p.getnamed('voicecheck_record'),0);if(initialDSP===0)send(p.getnamed('voicecheck_dsp'),0);}catch(e2){}report.status=report.error||report.checks.some(function(c){return !c.passed;})?'failed':'passed';report.finished_at=new Date().toISOString();report.native_sample_rate=sampleRate;write();}
function sample(ms,fn){capture.send('clear');send(p.getnamed('voicecheck_record'),1);later(function(){send(p.getnamed('voicecheck_record'),0);var count=Math.min(capture.framecount(),Math.floor(sampleRate*ms/1000*.9)),peak=0,sum=0,lateSum=0,n=0,lateN=0,finite=count>=512;for(var ch=1;ch<=2;ch++){var a=capture.peek(ch,0,count);finite=finite&&a.length===count;for(var i=128;i<a.length;i++){var x=a[i];finite=finite&&isFinite(x)&&Math.abs(x)<=.9801;peak=Math.max(peak,Math.abs(x));sum+=x*x;n++;if(i>=count/2){lateSum+=x*x;lateN++;}}}fn({peak:peak,rms:Math.sqrt(sum/Math.max(1,n)),late_rms:Math.sqrt(lateSum/Math.max(1,lateN)),finite:finite&&n>0,frames:count});},ms);}
function clone(x){return JSON.parse(JSON.stringify(x));}
function baseline(c){var v=clone(controller.base);for(var k in v)if(k.indexOf('gm_route')===0&&/_amount$/.test(k))v[k]=0;
 var clean={mode:c.mode,engine:c.engine,note:57,pulse_rate:3.5,c_attack:2,c_decay:100,c_sustain:.75,c_release:100,c_mattack:2,c_mdecay:100,c_msustain:.5,c_mrelease:100,
 c_fm_ab:0,c_fm_ba:0,c_pm_ab:0,c_pm_ba:0,c_feedback:0,c_fold_a:0,c_fold_b:0,c_sub_a:0,c_sub_b:0,c_lfo1_depth:0,c_lfo2_depth:0,c_sync:0,c_level_a:0,c_level_b:0,
 a_rate:1,b_rate:1,a_depth:0,b_depth:0,a_aux:0,b_aux:0,a_harmonics:.5,b_harmonics:.5,a_timbre:.5,b_timbre:.5,a_morph:.5,b_morph:.5,wet:0,balance:c.side==='a'?0:1,width:.7,
 x_a_level:0,x_b_level:0,x_a_lfo_depth:0,x_b_lfo_depth:0,x_fm_ab:0,x_fm_ba:0,x_pm_ab:0,x_pm_ba:0,x_feedback:0,x_sync:0,gm_bypass:1,interval:0,detune:0,x_ratio:1};
 for(k in clean)if(v.hasOwnProperty(k))v[k]=clean[k];
 if(c.engine===0){v['c_wave_'+c.side]=c.model;v['c_level_'+c.side]=.6;}
 if(c.engine===1){v[c.side+'_model']=c.model;if(c.model===7){v[c.side+'_harmonics']=.8;v[c.side+'_morph']=.3;}}
 if(c.engine===2){v['x_'+c.side+'_model']=c.model;v['x_'+c.side+'_level']=.6;v['x_'+c.side+'_scan_excite']=.8;v['x_'+c.side+'_scan_input']=.3;v['x_'+c.side+'_spectral_time']=30;v['x_'+c.side+'_grain_density']=30;v['x_'+c.side+'_grain_ms']=80;v['x_'+c.side+'_grain_root']=57;}
 for(k in c.extra)if(c.extra.hasOwnProperty(k))v[k]=c.extra[k];
 return controller.validate(v);
}
function addCases(){var plaits=controller.plaitsModels,core=['Sine','Triangle','Saw','Pulse'];
 function add(engine,model,name,extra){for(var si=0;si<2;si++)for(var mode=0;mode<3;mode++){var side=si?'b':'a',x={};for(var k in extra)if(extra.hasOwnProperty(k))x[k.replace('{s}',side)]=extra[k];cases.push({engine:engine,model:model,name:name,side:side,mode:mode,extra:x});}}
 for(var i=0;i<4;i++)add(0,i,'Coupled '+core[i],{});
 for(i=0;i<16;i++)add(1,i,'Plaits '+plaits[i].name,{});
 for(i=0;i<4;i++)add(2,0,'Expanded Classic '+core[i],{'x_{s}_wave':i,'x_{s}_pw':.35});
 add(2,1,'Expanded Wavetable Linear',{'x_{s}_navigation':0});add(2,1,'Expanded Wavetable Grid',{'x_{s}_navigation':1,'x_{s}_row':.5,'x_{s}_column':.5});
 add(2,2,'Expanded Additive',{});
 for(i=0;i<3;i++)add(2,3,'Expanded Ensemble '+core[i],{'x_{s}_ensemble_wave':i,'x_{s}_voices':5});
 for(i=0;i<3;i++)add(2,4,'Expanded Phase distortion '+i,{'x_{s}_pd_shape':i,'x_{s}_pd_bend':.5,'x_{s}_pd_resonance':4});
 for(i=0;i<4;i++)add(2,5,'Expanded Wave terrain '+i,{'x_{s}_terrain_surface':i});
 add(2,6,'Expanded Scanned',{});
 for(i=0;i<3;i++)add(2,7,'Expanded Spectral '+['Live','Hold','Stored'][i],{'x_{s}_spectral_mode':i,'x_{s}_spectral_scan':0});
 for(i=0;i<2;i++)add(2,8,'Expanded Granular '+(i?'Reverse':'Forward'),{'x_{s}_grain_reverse':i});
 report.planned_voice_cases=cases.length;
}
function inspectControls(c){var errors=[];
 function attr(obj,name){try{var x=obj.getattr(name);return Number(x instanceof Array?x[0]:x);}catch(e){return null;}}
 if(value('engine')!==c.engine||value('mode')!==c.mode)errors.push('Engine/mode readback differs');
 var modelKey=c.engine===0?'c_wave_'+c.side:c.engine===1?c.side+'_model':'x_'+c.side+'_model';if(value(modelKey)!==c.model)errors.push('Model readback differs: '+modelKey);
 if(c.engine===0){if(Math.abs(value('c_level_'+c.side)-.6)>.000001||value('c_level_'+(c.side==='a'?'b':'a'))!==0)errors.push('Core isolation readback');for(var si=0;si<2;si++){var side=si?'b':'a',expected=value('c_wave_'+side)===3,active=attr(p.getnamed('c_pw_'+side),'active');if(active===null||active!==(expected?1:0))errors.push('Core '+side+' PW active='+active);}}
 if(c.engine===1&&value('balance')!==(c.side==='a'?0:1))errors.push('Plaits dry isolation readback');
 if(c.engine===2&&(Math.abs(value('x_'+c.side+'_level')-.6)>.000001||value('x_'+(c.side==='a'?'b':'a')+'_level')!==0))errors.push('Expanded isolation readback');
 if(c.engine===1){for(var s=0;s<2;s++)for(var m=0;m<3;m++){var key=(s?'b':'a')+'_'+['harmonics','timbre','morph'][m];if(p.getnamed(key).hidden)errors.push(key+' hidden');}}
 if(c.engine===2){performanceUI.refresh();for(var group in performanceUI.modelGroups)if(performanceUI.modelGroups.hasOwnProperty(group)){var parts=group.split('_'),shown=Number(parts[1])===value('x_'+parts[0]+'_model'),names=performanceUI.modelGroups[group];for(var j=0;j<names.length;j++){var o=performance.getnamed(names[j]);if(!!o.hidden===shown)errors.push(names[j]+' visibility');}}
 var sideKey=c.side,mode=value('x_'+sideKey+'_model');
 if(mode===0){var pw=attr(performance.getnamed('ui_x_'+sideKey+'_pw'),'ignoreclick'),want=value('x_'+sideKey+'_wave')===3?0:1;if(pw===null||pw!==want)errors.push('Classic PW ignoreclick='+pw);}
 if(mode===4){var r=attr(performance.getnamed('ui_x_'+sideKey+'_pd_resonance'),'ignoreclick'),w=value('x_'+sideKey+'_pd_shape')===2?0:1;if(r===null||r!==w)errors.push('PD resonance ignoreclick='+r);}
 }
 return errors;
}
function runVoice(){if(at>=cases.length){nativeVocalChecks(function(){warps(0);});return;}var c=cases[at++];report.current_case={index:at,name:c.name,side:c.side,mode:c.mode};write();parent('stop');controller.manual_gate(0);later(function(){sample(100,function(quiet){check(c.name+' '+c.side+' stopped silence',quiet.finite&&quiet.peak<.000001,quiet);configureVoice(c,quiet);});},160);}
function configureVoice(c,quiet){var wanted=baseline(c);if(c.engine===1){var reset=clone(wanted);reset[c.side+'_model']=c.model===0?1:0;controller.writeValues(reset,false);later(function(){controller.writeValues(wanted,false);configuredVoice(c,quiet);},80);}else{controller.writeValues(wanted,false);configuredVoice(c,quiet);}}
function configuredVoice(c,quiet){
 idle(function(){
 if(c.engine===2&&c.model===5&&c.extra['x_'+c.side+'_terrain_surface']===1){
  performanceUI.refresh();var before={},key='x_'+c.side+'_terrain_x',playBefore=value('play');
  for(var k in controller.schema)if(controller.schema.hasOwnProperty(k))before[k]=value(k);
  performanceUI.edit(c.side);
  idle(function(){var differences=[];for(var name in before)if(before.hasOwnProperty(name)&&Math.abs(value(name)-before[name])>.000001)differences.push(name);
   check('Radial '+c.side.toUpperCase()+' '+['Drone','Keys','Pulse'][c.mode]+' OFFSET ORBIT changes only selected X',differences.length===1&&differences[0]===key&&Math.abs(value(key)-.25)<.000001&&value('play')===playBefore,{changed: differences,offset:value(key),playback_preserved:value('play')===playBefore});
   c.excitation='Visible OFFSET ORBIT action sets selected X to 0.25 before audition; centered radial orbit is constant.';auditionVoice(c,quiet);
  });
 }else auditionVoice(c,quiet);
 });}
function auditionVoice(c,quiet){parent('play');
 function captureVoice(){later(function(){sample(c.mode===2?650:430,function(stats){var errors=inspectControls(c),ok=stats.finite&&stats.peak>.00001&&stats.rms>Math.max(1e-7,quiet.rms*100);report.voices.push({name:c.name,engine:c.engine,model:c.model,side:c.side,mode:c.mode,excitation:c.excitation||null,audio:stats,stopped_audio:quiet,control_errors:errors});check(c.name+' '+c.side.toUpperCase()+' '+['Drone','Keys','Pulse'][c.mode]+' sound',ok,stats);check(c.name+' '+c.side.toUpperCase()+' '+['Drone','Keys','Pulse'][c.mode]+' controls',errors.length===0,errors);parent('stop');controller.manual_gate(0);later(runVoice,30);});if(c.mode===1)controller.manual_gate(1);else controller.hit();},100);}
 if(c.engine===2&&c.model===7&&c.extra['x_'+c.side+'_spectral_mode']!==0){var intended=c.extra['x_'+c.side+'_spectral_mode'],key='x_'+c.side+'_spectral_mode';var s={};s[key]=0;set(s);later(function(){manager.capture_spectrum(c.side==='a'?0:1,0);idle(function(){s[key]=intended;set(s);captureVoice();});},700);}else captureVoice();
 }
function warps(index){if(index>8){factories(0);return;}var c={engine:1,model:0,side:'a',mode:0,extra:{a_model:0,b_model:9,a_harmonics:.5,a_timbre:.6,a_morph:.5,b_harmonics:.5,b_timbre:.8,b_morph:.6,balance:.5,wet:1,drive_a:.6,drive_b:.6,algorithm:index,shape_timbre:.5}};
 parent('stop');controller.writeValues(baseline(c),false);idle(function(){parent('play');controller.hit();later(function(){sample(500,function(stats){check('Warps Algorithm '+index+' wet-only native sound',stats.finite&&stats.peak>.00001&&stats.rms>1e-7,stats);parent('stop');warps(index+1);});},index===8?600:150);});}
function factories(index){if(index>=controller.factories.length){finish();return;}parent('stop');controller.factory(index);idle(function(){parent('play');if(value('mode')===1)controller.manual_gate(1);else controller.hit();later(function(){sample(1000,function(stats){check('Factory '+(index+1)+' sound',stats.finite&&stats.peak>.00001, {name:controller.factories[index].name,mode:value('mode'),audio:stats});parent('stop');controller.manual_gate(0);factories(index+1);});},100);});}
function start(){wait(function(){try{controller=p.getnamed('controller').js;editor=p.getnamed('expanded_engine').subpatcher();manager=editor.getnamed('materials').js;g=new Global('dualosc_assets_'+jsarguments[1]);performance=p.getnamed('expanded_performance').subpatcher();performanceUI=performance.getnamed('performance_ui').js;return manager.initialized&&g.state&&!g.busy;}catch(e){return false;}},function(){
 capture=new Buffer(String(jsarguments[1])+'-voicecheck');report.started_at=new Date().toISOString();report.status='running';report.isolated_namespace=String(jsarguments[1]);send(p.getnamed('master'),'float',-18);parent('stop');
 manager.select_side(0);manager.source_file(folder+'excitation.wav');idle(function(){manager.select_side(1);manager.source_file(folder+'excitation.wav');idle(function(){addCases();report.fixture_mode=String(jsarguments[3]||'full');if(report.fixture_mode==='keys'){cases=cases.filter(function(c){return c.engine===1&&c.mode===1&&(c.model===7||c.model>=11);});report.planned_voice_cases=cases.length;write();nativeSpeechKeysProbe(runVoice);}else{write();runVoice();}});});
 },'Native fixture initialization');}
function loadbang(){later(function(){send(p.getnamed('voicecheck_dsp'),'bang');send(p.getnamed('voicecheck_sr'),'bang');wait(function(){return initialDSP>=0&&sampleRate>=8000;},function(){report.initial_dsp=initialDSP;send(p.getnamed('voicecheck_dsp'),1);start();},'Actual Max audio status');},700);}
