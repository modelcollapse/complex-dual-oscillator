/* Inlined into the isolated, speaker-muted native voice fixture. */
function nativeVocalChecks(done) {
 var queue=[],index=0,observations={},started=new Date().getTime();
 function attr(name,key){try{var x=p.getnamed(name).getattr(key);return Number(x instanceof Array?x[0]:x);}catch(e){return null;}}
 function ext(key){try{var x=p.getnamed('engine_a').getattr(key);return x instanceof Array?x[0]:x;}catch(e){return null;}}
 function waveform(n){try{return capture.peek(1,0,Math.min(n||8192,capture.framecount()));}catch(e){return [];}}
 function difference(a,b){var n=Math.min(a.length,b.length),sum=0;for(var i=0;i<n;i++)sum+=(a[i]-b[i])*(a[i]-b[i]);return n?Math.sqrt(sum/n):null;}
 function add(name,extra,inspect,options){queue.push({name:name,extra:extra||{},inspect:inspect,options:options||{}});}
 function setup(extra){var v=baseline({engine:1,model:7,side:'a',mode:1,extra:{a_model:7,b_model:13,a_harmonics:.8,a_timbre:.5,a_morph:.3,a_speech_words:1,a_speech_speed:0,a_speech_prosody:0,balance:0,wet:0,c_sustain:1,c_release:500,pulse_rate:3}});for(var k in extra)if(extra.hasOwnProperty(k))v[k]=extra[k];return v;}
 function next(){
  if(index>=queue.length){parent('stop');controller.manual_gate(0);check('Advanced vocals scheduler observations recorded',true,{elapsed_ms:new Date().getTime()-started,cases:queue.length,scope:'Observed elapsed time only; no arbitrary wall-clock pass/fail bound and not a CPU profiler.'});done();return;}
  var c=queue[index++],ended=false;
  function complete(){if(ended)return;ended=true;try{parent('stop');controller.manual_gate(0);}catch(e){}later(next,20);}
  function safely(fn){return function(){try{fn.apply(null,arguments);}catch(e){check(c.name,false,{error:String(e&&e.message||e)});complete();}};}
  try{
   parent('stop');controller.manual_gate(0);var wanted=setup(c.extra),reset=clone(wanted);reset.a_model=0;controller.writeValues(reset,false);
   later(safely(function(){controller.writeValues(wanted,false);idle(safely(function(){
    function play(){parent('play');controller.manual_gate(0);later(safely(function(){var t=new Date().getTime();sample(c.options.duration||500,safely(function(stats){var detail={audio:stats,callback_elapsed_ms:new Date().getTime()-t,capture_started_before_trigger:true,external_engine_attribute:ext('engine')};var ok=stats.finite&&(c.options.hardware||stats.peak>.00001);if(c.inspect)ok=c.inspect(stats,detail)!==false&&ok;check(c.name,ok,detail);complete();}));if(wanted.mode===1)controller.manual_gate(1);controller.hit();}),c.options.warm||100);}
    if(c.options.importSide!==undefined){manager.select_side(c.options.importSide);manager.source_file(folder+'excitation.wav');idle(safely(play));}else if(c.options.restore){var saved=manager.snapshot();manager.restore_state(saved);idle(safely(play));}else play();
   }));}),60);
  }catch(e){check(c.name,false,{error:String(e&&e.message||e)});complete();}
 }
 add('Speech vowel region keeps LPG in Pulse and suspends word-only controls',{mode:2,a_harmonics:.15},function(s,d){d.lpg_active=attr('decay','active');d.speed_ignoreclick=attr('a_speech_speed','ignoreclick');return d.lpg_active===1&&d.speed_ignoreclick===1;});
 add('Speech Keys vowel with Word controls uses the A LPG',{mode:1,a_harmonics:.15,a_speech_words:1},function(s,d){d.lpg_active=attr('decay','active');d.words=value('a_speech_words');d.harmonics=value('a_harmonics');return d.lpg_active===1&&d.words===1;});
 add('Speech word region bypasses LPG and exposes speed/prosody',{mode:2,a_harmonics:.8},function(s,d){d.lpg_active=attr('decay','active');d.speed_ignoreclick=attr('a_speech_speed','ignoreclick');return d.lpg_active===0&&d.speed_ignoreclick===0;});
 add('Speech Keys legacy segment route native baseline',{a_speech_words:0},function(s,d){observations.legacy=waveform();d.speed_ignoreclick=attr('a_speech_speed','ignoreclick');d.trigger_patch_attribute=ext('trigger_patched');return value('a_speech_words')===0&&d.speed_ignoreclick===1;});
 add('Speech Keys/HIT word articulation changes native output',{a_speech_words:1},function(s,d){d.wave_rms_difference=difference(observations.legacy,waveform());d.trigger_patch_attribute=ext('trigger_patched');d.patch_readback_note='Patch toggles are message APIs; absent getter is not treated as failure. Generated graph plus audible output are checked.';return value('a_speech_words')===1&&d.wave_rms_difference!==null&&d.wave_rms_difference>1e-7;});
 add('Speech word speed -0.6 native output',{a_speech_speed:-.6},function(s,d){observations.slow=waveform();d.speed=value('a_speech_speed');return d.speed===-.6;});
 add('Speech word speed +0.6 changes native output',{a_speech_speed:.6},function(s,d){d.speed=value('a_speech_speed');d.wave_rms_difference=difference(observations.slow,waveform());return d.speed===.6&&d.wave_rms_difference!==null&&d.wave_rms_difference>1e-7;});
 add('Speech prosody -0.6 native output',{a_speech_prosody:-.6},function(s,d){observations.prosody=waveform();d.prosody=value('a_speech_prosody');return d.prosody===-.6;});
 add('Speech prosody +0.6 changes native output',{a_speech_prosody:.6},function(s,d){d.prosody=value('a_speech_prosody');d.wave_rms_difference=difference(observations.prosody,waveform());return d.prosody===.6&&d.wave_rms_difference!==null&&d.wave_rms_difference>1e-7;});
 add('Speech word Morph local LFO at its 10 Hz maximum remains audible',{a_rate:10,a_depth:.3,a_target:2,a_morph:.5},function(s,d){d.local_rate_hz=value('a_rate');d.base_morph=value('a_morph');d.engine_morph_attribute=ext('morph');return d.local_rate_hz===10&&d.base_morph===.5;});
 var morphTarget=0;for(var ti=0;ti<controller.globalTargets.length;ti++)if(controller.globalTargets[ti].key==='a_morph')morphTarget=controller.globalTargets[ti].id;
 add('Speech word Morph global LFO at 40 Hz remains audible',{gm_bypass:0,gm_lfo1_rate:40,gm_route1_source:1,gm_route1_target:morphTarget,gm_route1_amount:.25,gm_route1_enabled:1,a_morph:.5},function(s,d){d.global_rate_hz=value('gm_lfo1_rate');d.route_target=value('gm_route1_target');d.engine_morph_attribute=ext('morph');d.bridge_note='Word mode uses a 2 ms sampled Macro-pot bridge; legacy/Drone retain direct signal CV. Pot smoothing and scheduling are not bit-identical to signal modulation.';return d.global_rate_hz===40&&d.route_target===morphTarget;},{duration:500});
 var dependencies=[{model:6,mode:0,h:0,m:1},{model:10,mode:0,h:0,m:0},{model:11,mode:0,h:0,m:0},{model:12,mode:0,h:0,m:0},{model:12,mode:1,h:0,m:1}];
 for(var di=0;di<dependencies.length;di++)(function(x){add('Plaits '+x.model+' AUX activity in '+(x.mode?'Keys':'Drone'),{a_model:x.model,a_aux:1,mode:x.mode},function(s,d){d.harmonics_active=attr('a_harmonics','active');d.morph_active=attr('a_morph','active');return d.harmonics_active===x.h&&d.morph_active===x.m;},{hardware:true});})(dependencies[di]);
 for(var ai=0;ai<2;ai++)for(var ci=1;ci<=3;ci++)(function(algorithm,carrier){add('Warps internal carrier '+carrier+' / Algorithm '+algorithm,{mode:0,a_model:0,b_model:9,b_timbre:.8,wet:1,algorithm:algorithm,warps_carrier:carrier,warps_carrier_hz:110,warps_mod_source:0,drive_a:.7,drive_b:.7},function(s,d){d.carrier=value('warps_carrier');d.carrier_hz=value('warps_carrier_hz');d.pitch_ignoreclick=attr('warps_carrier_hz','ignoreclick');return d.carrier===carrier&&d.pitch_ignoreclick===0;});})(ai?6:0,ci);
 for(var si=1;si<=2;si++)(function(source){add('Warps Audio source '+(source===1?'A':'B')+' after source import',{mode:0,a_model:0,b_model:9,wet:1,algorithm:6,warps_carrier:1,warps_mod_source:source,drive_a:.7,drive_b:.7},function(s,d){d.mod_source=value('warps_mod_source');return d.mod_source===source;},{importSide:source-1,duration:500});})(si);
 add('Warps Audio source A after material restore',{mode:0,wet:1,algorithm:6,warps_carrier:1,warps_mod_source:1,drive_a:.7,drive_b:.7},function(s,d){d.mod_source=value('warps_mod_source');return d.mod_source===1;},{restore:true,duration:500});
 for(var li=3;li<=4;li++)(function(source){add('Warps live input '+(source-2)+' selector and finite output',{mode:0,wet:1,algorithm:6,warps_carrier:1,warps_mod_source:source},function(s,d){d.mod_source=value('warps_mod_source');d.limit='Physical input signal/permissions not guaranteed in this fixture; no nonzero audio assertion.';return d.mod_source===source;},{hardware:true,duration:200});})(li);
 next();
}

/* Fast focused retest: unlike a late sustained-tone capture, the recorder is
 * already running when Keys emits the utterance/strike. No application change. */
function nativeSpeechKeysProbe(done) {
 var entries=[{side:'a',words:0},{side:'a',words:1},{side:'b',words:0},{side:'b',words:1}],index=0;
 function next(){
  if(index>=entries.length){parent('stop');controller.manual_gate(0);done();return;}
  var c=entries[index++],extra={wet:0,a_speech_words:c.words,b_speech_words:c.words,c_attack:2,c_decay:100,c_sustain:1,c_release:500},wanted=baseline({engine:1,model:7,side:c.side,mode:1,extra:extra});
  parent('stop');controller.manual_gate(0);var reset=clone(wanted);reset[c.side+'_model']=0;controller.writeValues(reset,false);
  later(function(){controller.writeValues(wanted,false);idle(function(){parent('play');later(function(){var started=new Date().getTime();sample(500,function(stats){check('Speech '+c.side.toUpperCase()+' Keys '+(c.words?'Words':'Legacy')+' captured before trigger',stats.finite&&stats.peak>.00001,{audio:stats,capture_started_before_trigger:true,elapsed_ms:new Date().getTime()-started,words:value(c.side+'_speech_words'),harmonics:value(c.side+'_harmonics'),morph:value(c.side+'_morph')});parent('stop');controller.manual_gate(0);later(next,40);});controller.manual_gate(1);controller.hit();},100);});},100);
 }
 next();
}
