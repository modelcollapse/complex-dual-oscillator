/* Shared read-only audibility rules for route status and native-dial overlays. */
function motionMayModulate(key){
 if(Number(contexts.seq_enabled||0)!==0)for(var lane=1;lane<=2;lane++){
  var prefix='seq_lane'+lane+'_',destination=motionSpec.targets[Math.round(Number(contexts[prefix+'target'])||0)];
  if(destination&&destination.key===key&&Number(contexts[prefix+'amount']||0)!==0)return true;
 }
 if(Number(state.gm_bypass||0)!==0)return false;
 for(var i=1;i<=motionSpec.route_count;i++){
  var p='gm_route'+i+'_',t=motionSpec.targets[Math.round(Number(state[p+'target'])||0)];
  if(t&&t.key===key&&Number(state[p+'enabled'])!==0&&Number(state[p+'amount']||0)!==0)return true;
 }
 return false;
}
function motionTargetState(t){
 var k=t.key,s=t.side,p=s?'x_'+s+'_':'',engine=Math.round(contexts.engine||0),mode=Math.round(own(contexts,'effective_mode')?contexts.effective_mode:contexts.mode||0);
 function inactive(text){return {inactive:'Inactive · '+text,note:''};}
 function note(text){return {inactive:'',note:text};}
 if(t.engine>=0&&t.engine!==engine)return inactive('choose '+['Coupled','Plaits / Warps','Expanded'][t.engine]);
 if(t.speech_words_only){
  if(Math.round(contexts[s+'_model']||0)!==7)return inactive('choose Speech '+s.toUpperCase());
  if(mode===0)return inactive('word speed / prosody needs Keys or Pulse');
  if(Number(contexts[s+'_speech_words']||0)===0)return inactive('choose Word controls');
  if(own(contexts,s+'_speech_word_bank')){
   if(Number(contexts[s+'_speech_word_bank'])<0)return inactive('choose an LPC word bank');
  }else if(Number(contexts[s+'_harmonics']||0)<=1/3)return note('Needs an LPC word bank · Voice modulation can select it');
 }
 if(t.lpg_only){
  if(own(contexts,s+'_lpg_active')){
   if(!Number(contexts[s+'_lpg_active']))return inactive('this voice / articulation bypasses its LPG');
  }else{
   var lpgModel=Math.round(contexts[s+'_model']||0),wordBank=Number(contexts[s+'_harmonics']||0)>.4445;
   if(lpgModel>=11||lpgModel===7&&wordBank||!(mode===2||mode===1&&lpgModel===7&&Number(contexts[s+'_speech_words']||0)!==0))return inactive('this voice / articulation bypasses its LPG');
  }
 }
 if(t.models&&s&&own(contexts,p+'model')&&t.models.indexOf(Math.round(contexts[p+'model']))<0)
  return inactive('choose '+['Classic','Wavetable','Additive','Ensemble','Phase distortion','Wave terrain','Scanned','Spectral','Granular'][t.models[0]]+' '+s.toUpperCase());
 if(/^c_pw_[ab]$/.test(k)&&own(contexts,'c_wave_'+k.charAt(k.length-1))&&Math.round(contexts['c_wave_'+k.charAt(k.length-1)])!==3)return inactive('pulse waveform only');
 if(s&&k===p+'pw'&&own(contexts,p+'wave')&&Math.round(contexts[p+'wave'])!==3)return inactive('pulse waveform only');
 if(s&&k===p+'position'&&Math.round(contexts[p+'navigation']||0)!==0)return inactive('use Linear navigation');
 if(s&&(k===p+'row'||k===p+'column')&&Math.round(contexts[p+'navigation']||0)===0)return inactive('use Grid navigation');
 if(s&&k===p+'pd_resonance'&&Math.round(contexts[p+'pd_shape']||0)!==2)return inactive('choose Resonant window');
 if(s&&(k===p+'analysis_hz'||k===p+'spectral_time')&&Math.round(contexts[p+'spectral_mode']||0)!==0)return inactive('use Live analysis');
 if(s&&k===p+'spectral_scan'&&Math.round(contexts[p+'spectral_mode']||0)!==2)return inactive('use Stored spectra');
 var ga=Math.round(contexts.x_a_model||0)===8,gb=Math.round(contexts.x_b_model||0)===8;
 if(k==='x_pm_ab'&&gb||k==='x_pm_ba'&&ga)return inactive('granular source has no phase');
 if(k==='x_feedback'&&ga&&gb)return inactive('both sources are Granular');
 if(mode===0){
  if(k==='c_release'||k==='c_mrelease')return inactive('release needs Keys / Pulse');
  if(k==='c_attack'||k==='c_decay')return note('Shapes Drone onset');
  if(k==='c_sustain')return note('Controls Drone level');
 }
 if(/^c_(fm_ab|fm_ba|pm_ab|pm_ba|feedback)$/.test(k)&&own(contexts,'c_index')&&Number(contexts.c_index)===0)
  return note('Needs FM/PM index · modulation can supply it');
 if(/^x_(fm_ab|fm_ba|pm_ab|pm_ba|feedback)$/.test(k)&&own(contexts,'x_index')&&Number(contexts.x_index)===0)
  return note('Needs FM/PM index · modulation can supply it');
 var macro=/^([ab])_(harmonics|timbre|morph)$/.exec(k);
 if(macro){
  var side=macro[1],role=macro[2],model=Math.round(contexts[side+'_model']||0);
  var auxOnly=own(contexts,side+'_aux')&&Number(contexts[side+'_aux'])>=1;
  var movingAux=motionMayModulate(side+'_aux');
  var naiveAux=model===7&&!Number(contexts.external_input||0)&&Number(contexts[side+'_harmonics']||0)===0&&!motionMayModulate(side+'_harmonics')&&
   !(Number(contexts[side+'_depth']||0)!==0&&Math.round(contexts[side+'_target']||0)===0);
  var outOnly=(model===6&&role==='harmonics')||
   (naiveAux&&(role==='timbre'||role==='morph'))||
   ((model===10||model===11)&&(role==='harmonics'||role==='morph'))||
   (model===12&&(role==='harmonics'||role==='morph'&&mode===0));
  if(auxOnly&&outOnly){
   if(!movingAux)return inactive('OUT only · blend OUT back in');
   return note('OUT only · OUT/AUX is modulated');
  }
  // Local LFOs and hardware gestures can raise Timbre from its base value.
  // Keep these controls available; explain the dependency without assuming silence.
  if(own(contexts,side+'_timbre')&&Number(contexts[side+'_timbre'])===0&&role!=='timbre'){
   if(model===2)return note('Needs FM depth · modulation can supply it');
   if(model===1&&auxOnly)return note('AUX needs Fold amount · modulation can supply it');
  }
 }
 return note('');
}
