/* A native performance view over the same canonical controls, not another voice. */
var host=this,parentId=String(jsarguments[1]),state={},maps={a:[],b:[],mix:[]},lastModels={},displayed={},sequenceRunning=false;
function own(o,k){return Object.prototype.hasOwnProperty.call(o,k);}
function obj(n){try{return host.patcher.getnamed(n);}catch(e){return null;}}
function set(n,v){if(own(displayed,n)&&displayed[n]===v)return;var o=obj(n);if(o){o.message('set',v);displayed[n]=v;}}
function clamp(v,l,h){return Math.max(l,Math.min(h,v));}
function pretty(k){return expandedSpec.labels[k]||k.replace(/^(c_|x_[ab]_|[ab]_)/,'').replace(/_/g,' ');}
function engine(){return Math.round(Number(state.engine)||0);}
function bounds(k){return panelSpec.schema[k];}
function norm(k,v){var b=bounds(k);return b[0]>0&&b[1]/b[0]>100?(Math.log(v)-Math.log(b[0]))/(Math.log(b[1])-Math.log(b[0])):(v-b[0])/(b[1]-b[0]);}
function raw(k,v){var b=bounds(k),n=b[0]>0&&b[1]/b[0]>100?Math.exp(Math.log(b[0])+v*(Math.log(b[1])-Math.log(b[0]))):b[0]+v*(b[1]-b[0]);return b[2]?Math.round(n):n;}
function sourceMap(side){
 var e=engine();if(e===0)return ['c_fold_'+side,'c_pw_'+side,'c_bias_'+side,'c_sub_'+side,'c_level_'+side,side==='a'?'c_stereo':'c_ratio'];
 if(e===1)return [side+'_harmonics',side+'_timbre',side+'_morph',side+'_aux',side+'_rate',side+'_depth'];
 var model=Math.round(state['x_'+side+'_model']||0),items=expandedSpec.groups[side+'_'+model]||[],selected=[];
 for(var i=0;i<items.length&&selected.length<3;i++)if(!expandedSpec.menus[items[i]])selected.push(items[i]);
 while(selected.length<3)selected.push(null);
 return selected.concat(['x_'+side+'_level','x_'+side+'_pan','x_'+side+'_fold']);
}
function modelKey(side){return engine()===0?'c_wave_'+side:engine()===1?side+'_model':'x_'+side+'_model';}
function materialSummary(side){if(engine()===2){var info=expandedVoiceContext(state,expandedRuntime,side);return info.short||'Source materials stay available in the editor';}return engine()===0?'Coupled core · audible wave and modulation wave are separate':Math.round(state[side+'_model']||0)===7?'Speech bank / words and phrases are on PANEL':'Model oscillator · main / AUX blend below';}
function targetDisplayGroup(target){if(target.side==='a'||target.side==='b')return target.side;var key=String(target.key||''),match=/^x_([ab])_/.exec(key)||/^([ab])_/.exec(key)||/^c_.*_([ab])$/.exec(key);if(match)return match[1];if(key==='interval'||key==='detune'||key==='c_ratio'||key==='c_detune')return 'b';return 'mix';}
function motionSummary(group){var assigned=0,active=0,lanes=0,e=engine();for(var route=1;route<=16;route++){var prefix='gm_route'+route+'_',t=panelMotionSpec.targets[Math.round(state[prefix+'target']||0)];if(!t||!t.id||t.engine>=0&&t.engine!==e||targetDisplayGroup(t)!==group)continue;assigned++;if(!Number(state.gm_bypass)&&Number(state[prefix+'enabled'])!==0&&Number(state[prefix+'amount'])!==0&&!performTargetState(t).inactive)active++;}for(var lane=1;lane<=2;lane++){var q='seq_lane'+lane+'_',target=panelMotionSpec.targets[Math.round(state[q+'target']||0)];if(target&&target.id&&!(target.engine>=0&&target.engine!==e)&&targetDisplayGroup(target)===group&&Number(state[q+'amount'])!==0)lanes++;}var local='';if(group!=='mix'){if(e===0){var localCount=0;for(var n=1;n<=2;n++)if(Number(state['c_lfo'+n+'_target']||0)!==0&&Number(state['c_lfo'+n+'_depth']||0)!==0)localCount++;local=' · '+localCount+' core LFOs';}else{var amount=e===1?Number(state[group+'_depth']||0):Number(state['x_'+group+'_lfo_depth']||0);local=' · local depth '+Math.round(Math.abs(amount)*100)+'%';}}return 'Motion · '+active+'/'+assigned+' global active'+local+(lanes?' · '+lanes+' seq '+(sequenceRunning?'running':'stopped'):'');}
function refresh(){
 maps.a=sourceMap('a');maps.b=sourceMap('b');
 maps.mix=engine()===0?['c_index','c_fm_ab','c_fm_ba','c_feedback']:engine()===1?['algorithm','shape_timbre','wet','balance']:['x_index','x_fm_ab','x_fm_ba','x_feedback'];
 for(var sideIndex=0;sideIndex<2;sideIndex++){
  var side=sideIndex?'b':'a',key=modelKey(side),menu=obj('perform_model_'+side),labels=engine()===0?['Sine','Triangle','Saw','Pulse']:engine()===1?panelModels.map(function(m){return m.name;}):expandedSpec.modes,cache=engine()+'|'+labels.join('|');
  if(menu&&lastModels[side]!==cache){menu.message('clear');for(var m=0;m<labels.length;m++)menu.message('append',labels[m]);lastModels[side]=cache;delete displayed['perform_model_'+side];}
  set('perform_model_'+side,state[key]||0);
  set('perform_material_'+side,materialSummary(side));set('perform_motion_'+side,motionSummary(side));
  var editor=obj('perform_editor_'+side),kind=engine()===2?{1:'EDIT WAVES',2:'EDIT PARTIALS',3:'EDIT VOICES',6:'EXCITATION AUDIO',7:'AUDIO / CAPTURE',8:'LOAD / RECORD'}[Math.round(state['x_'+side+'_model']||0)]:null;if(editor){editor.message('sendbox','ignoreclick',kind?0:1);editor.message('text',kind||'NO MATERIAL EDITOR');editor.message('texton',kind||'NO MATERIAL EDITOR');editor.message('activebgcolor',kind?.245:.10,kind?.265:.108,kind?.28:.116,1);}
 }
 for(var group in maps)if(own(maps,group))for(var i=0;i<maps[group].length;i++){
  var k=maps[group][i],name='perform_'+group+'_'+i,o=obj(name),n=obj(name+'_value'),label='';
  var active=!!k,target=null;for(var ti=0;k&&ti<panelMotionSpec.targets.length;ti++)if(panelMotionSpec.targets[ti].key===k)target=panelMotionSpec.targets[ti];if(target&&performTargetState(target).inactive)active=false;
  if(k){var b=bounds(k),v=own(state,k)?state[k]:panelSpec.defaults[k];label=pretty(k);if(engine()===1&&i<3&&group!=='mix'){var model=panelModels[Math.round(state[group+'_model']||0)];label=model.labels[['harmonics','timbre','morph'][i]];}
   set(name,clamp(norm(k,v),0,1));if(n){n.message('minimum',b[0]);n.message('maximum',b[1]);n.message('set',v);displayed[name+'_value']=v;n.message('sendbox','hint',(target?performTargetState(target).inactive:'')+' '+label+' · '+b[0]+' to '+b[1]+(b[2]?' · integer':''));}
  }else{label='Not used by this method';set(name,0);if(n){n.message('minimum',0);n.message('maximum',1);n.message('set',0);displayed[name+'_value']=0;}}
  set(name+'_label',label);
  if(o){o.message('active',active?1:0);o.message('sendbox','ignoreclick',active?0:1);o.message('dialcolor',.16,.17,.18,1);o.message('fgdialcolor',.35,.39,.41,1);o.message('needlecolor',.49,.53,.55,1);o.message('activedialcolor',.245,.265,.28,1);o.message('activefgdialcolor',1,.69,.30,1);o.message('activeneedlecolor',.95,.93,.875,1);}
  if(n){n.message('cantchange',active?0:1);n.message('sendbox','ignoreclick',active?0:1);n.message('textcolor',active?1:.45,active?.69:.48,active?.30:.5,1);n.message('tricolor',active?1:.35,active?.69:.39,active?.30:.41,1);n.message('bgcolor',active?.055:.085,active?.060:.09,active?.066:.095,1);}
  var title=obj(name+'_label');if(title)title.message('textcolor',active?.95:.45,active?.93:.48,active?.875:.5,1);
 }
 set('perform_pair_note',['Coupled pair · both cores interact in FM / PM','Plaits pair · A carrier + B modulator into Warps','Expanded pair · independent methods in this family'][engine()]);
 set('perform_motion_mix',motionSummary('mix'));
}
function init(){for(var k in panelSpec.defaults)if(own(panelSpec.defaults,k))state[k]=panelSpec.defaults[k];refresh();messnamed(parentId+'-panel-command','panel_query');messnamed(parentId+'-expanded-editor-command','context_query');}
function context_snapshot(text){try{var next=JSON.parse(String(text));if(!next||!next.frames||!next.sourceFrames||!next.spectra||!next.audioInput)return;expandedRuntime=next;if(engine()===2){set('perform_material_a',materialSummary('a'));set('perform_material_b',materialSummary('b'));}}catch(ignored){}}
function refreshSequenceContext(eligibilityChanged){if(engine()===1&&eligibilityChanged!==false){refresh();return;}set('perform_motion_a',motionSummary('a'));set('perform_motion_b',motionSummary('b'));set('perform_motion_mix',motionSummary('mix'));}
function sequence_state(text){try{var next=JSON.parse(String(text));if(!next||typeof next.running!=='boolean')return;var changed=sequenceRunning!==next.running,eligibilityChanged=false;sequenceRunning=next.running;var keys=['seq_enabled','seq_lane1_target','seq_lane1_amount','seq_lane2_target','seq_lane2_amount'];if(next.parameters)for(var i=0;i<keys.length;i++){var k=keys[i];if(own(next.parameters,k)&&state[k]!==next.parameters[k]){if(!/_amount$/.test(k)||!!Number(state[k])!==!!Number(next.parameters[k]))eligibilityChanged=true;state[k]=next.parameters[k];changed=true;}}if(changed)refreshSequenceContext(eligibilityChanged);}catch(ignored){}}
function context(k,v){k=String(k);v=Number(v);if((!own(panelSpec.schema,k)&&k!=='effective_mode')||!isFinite(v)||own(state,k)&&state[k]===v)return;var previous=state[k];state[k]=v;if(/^seq_enabled$|^seq_lane[12]_(target|amount)$/.test(k)){refreshSequenceContext(!/_amount$/.test(k)||!!Number(previous)!==!!v);return;}if(k==='engine'||k==='mode'||k==='effective_mode'||/^c_wave_[ab]$|_model$|_wave$|_navigation$|_pd_shape$|_spectral_mode$|_aux$|_target$|_depth$|^gm_/.test(k)){refresh();return;}for(var group in maps)if(own(maps,group)&&maps[group].indexOf(k)>=0){refresh();return;}}
function knob(group,index,v){var k=(maps[String(group)]||[])[Number(index)];v=Number(v);if(k&&isFinite(v))messnamed(parentId+'-panel-command','panel_edit',k,raw(k,clamp(v,0,1)));}
function value(group,index,v){var k=(maps[String(group)]||[])[Number(index)];v=Number(v);if(!k||!isFinite(v))return;var b=bounds(k);v=clamp(v,b[0],b[1]);if(b[2])v=Math.round(v);messnamed(parentId+'-panel-command','panel_edit',k,v);}
function model(side,index){var k=modelKey(String(side));index=Number(index);if(isFinite(index))messnamed(parentId+'-panel-command','panel_edit',k,Math.round(index));}
function edit(side){side=String(side);if(engine()!==2||(side!=='a'&&side!=='b'))return;var model=Math.round(state['x_'+side+'_model']||0),kind={1:'waves',2:'partials',3:'partials',6:'audio',7:'audio',8:'audio'}[model];if(kind)messnamed(parentId+'-expanded-editor',kind,side);}
function command(name){name=String(name);if(name==='panel')messnamed(parentId+'-panel-command','panel_view',0);if(name==='sequence')messnamed(parentId+'-sequencer-open','bang');if(name==='motion')messnamed(parentId+'-global-motion-open','bang');}
