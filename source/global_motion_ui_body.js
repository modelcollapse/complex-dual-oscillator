/* UI-only proxies. The parent owns saved values, transport and DSP. */
var host=this,parentId=String(jsarguments[1]),state={},contexts={engine:2},meters={};
var engines=['Coupled','Plaits / Warps','Expanded'];
function own(o,k){return Object.prototype.hasOwnProperty.call(o,k);}
function obj(name){try{return host.patcher.getnamed(name);}catch(ignored){return null;}}
function set(name,value){var o=obj(name);if(o)o.message('set',value);}
function hint(name,text){var o=obj(name);if(o)o.message('sendbox','hint',String(text));}
function clamp(n,a,b){return Math.max(a,Math.min(b,n));}
function active(name,on){
 var o=obj(name);if(!o)return;
 o.message('sendbox','ignoreclick',on?0:1);
 o.message('textcolor',on?0.93:0.45,on?0.95:0.50,on?0.95:0.53,1);
}
function displayValue(key,value){
 if(/_source$/.test(key))return value-1;
 return /_amount$/.test(key)?value*100:value;
}
function init(){
 for(var key in motionSpec.defaults)if(own(motionSpec.defaults,key)){
  if(!own(state,key))state[key]=motionSpec.defaults[key];
  set('ui_'+key,displayValue(key,state[key]));
 }
 refresh();
 messnamed(parentId+'-global-motion-edit','query');
}
function param(key,value){
 key=String(key);value=Number(value);
 if(!own(motionSpec.schema,key)||!isFinite(value))return;
 if(/_source$/.test(key))value+=1;
 if(/_amount$/.test(key))value/=100;
 var bounds=motionSpec.schema[key];
 value=clamp(value,bounds[0],bounds[1]);if(bounds[2])value=Math.round(value);
 // Accepted-state reflection is the only writer of visible/saved state.
 messnamed(parentId+'-global-motion-edit',key,value);
}
function reflect(key,value){
 key=String(key);value=Number(value);
 if(!own(motionSpec.schema,key)||!isFinite(value))return;
 var b=motionSpec.schema[key];if(value<b[0]||value>b[1]||(b[2]&&value!==Math.round(value)))return;
 state[key]=value;set('ui_'+key,displayValue(key,value));refresh();
}
function context(key,value){
 key=String(key);value=Number(value);if(!isFinite(value))return;
 contexts[key]=value;refreshRoutes();
 if(key==='engine')set('motion_engine_status','Current engine: '+(engines[Math.round(value)]||'Unknown'));
}
function engine_context(value){context('engine',value);}
function inactiveTarget(target){
 var key=target.key,side=target.side,prefix=side?'x_'+side+'_':'';
 var engine=Math.round(contexts.engine||0);
 if(target.engine>=0&&target.engine!==engine)return 'Inactive · choose '+engines[target.engine];
 if(target.models&&side&&own(contexts,prefix+'model')&&target.models.indexOf(Math.round(contexts[prefix+'model']))<0)
  return 'Inactive · choose '+(['Classic','Wavetable','Additive','Ensemble','Phase distortion','Wave terrain','Scanned','Spectral','Granular'][target.models[0]])+' '+side.toUpperCase();
 if(/^c_pw_[ab]$/.test(key)){
  var wave='c_wave_'+key.charAt(key.length-1);
  if(own(contexts,wave)&&Math.round(contexts[wave])!==3)return 'Inactive · pulse waveform only';
 }
 if(/_pw$/.test(key)&&side&&own(contexts,prefix+'wave')&&Math.round(contexts[prefix+'wave'])!==3)return 'Inactive · pulse waveform only';
 if(side&&/_position$/.test(key)&&key===prefix+'position'&&Math.round(contexts[prefix+'navigation']||0)!==0)return 'Inactive · use Linear navigation';
 if(side&&(key===prefix+'row'||key===prefix+'column')&&Math.round(contexts[prefix+'navigation']||0)===0)return 'Inactive · use Grid navigation';
 if(side&&key===prefix+'pd_resonance'&&Math.round(contexts[prefix+'pd_shape']||0)!==2)return 'Inactive · choose Resonant window';
 if(side&&(key===prefix+'analysis_hz'||key===prefix+'spectral_time')&&Math.round(contexts[prefix+'spectral_mode']||0)!==0)return 'Inactive · use Live analysis';
 if(side&&key===prefix+'spectral_scan'&&Math.round(contexts[prefix+'spectral_mode']||0)!==2)return 'Inactive · use Stored spectra';
 var granularA=Math.round(contexts.x_a_model||0)===8,granularB=Math.round(contexts.x_b_model||0)===8;
 if(key==='x_pm_ab'&&granularB||key==='x_pm_ba'&&granularA)return 'Inactive · granular source has no phase';
 if(key==='x_feedback'&&granularA&&granularB)return 'Inactive · both sources are Granular';
 if(/^c_(attack|decay|sustain|release)$/.test(key)&&own(contexts,'mode')&&Math.round(contexts.mode)===0)return 'Inactive · amp envelope needs Keys / Pulse';
 return '';
}
function routeContext(index){
 var prefix='gm_route'+index+'_',target=motionSpec.targets[Math.round(state[prefix+'target']||0)]||motionSpec.targets[0];
 var amount=Number(state[prefix+'amount']||0),source=Math.round(state[prefix+'source']||1);
 if(!target.id)return {active:false,text:'Off',target:target,amount:amount,source:source};
 var inactive=inactiveTarget(target);
 if(inactive)return {active:false,text:inactive,target:target,amount:amount,source:source};
 if(!amount)return {active:false,text:'Amount 0% · no modulation',target:target,amount:amount,source:source};
 return {active:true,text:'Active · LFO '+source+' · '+(amount>0?'+':'')+(amount*100).toFixed(1)+'%',target:target,amount:amount,source:source};
}
function refreshRoutes(){
 for(var i=1;i<=motionSpec.route_count;i++){
  var route=routeContext(i),name='route_status_'+i,o=obj(name);
  set(name,route.text);
  if(o)o.message('textcolor',route.active?0.73:0.61,route.active?0.90:0.67,route.active?0.43:0.70,1);
  var explanation=route.target.id?(route.target.scale==='log'?'Logarithmic range; modulation scales the base value.':'Linear range; modulation offsets the base value.'):'Choose a destination to enable this route.';
  if(route.target.key==='pitch')explanation='Shared played pitch. 100% amount moves 12 semitones in either direction.';
  hint('ui_gm_route'+i+'_target',route.text+'. '+explanation);
 }
}
function refresh(){
 for(var i=1;i<=2;i++){
  var p='gm_lfo'+i+'_',synced=Math.round(state[p+'sync']||0)===1;
  active('ui_'+p+'rate',!synced);active('ui_'+p+'division',synced);
  hint('ui_'+p+'rate',synced?'Inactive during Tempo sync; the saved free rate is retained.':'Free-running frequency in cycles per second.');
  hint('ui_'+p+'division',synced?'One LFO cycle at this musical division, using Tempo BPM.':'Inactive in Free Hz; the saved division is retained.');
  var hz=synced?Number(state.gm_tempo||120)/(60*motionSpec.divisions[Math.round(state[p+'division']||0)].beats):Number(state[p+'rate']||0);
  set('lfo_status_'+i,(synced?'Tempo sync':'Free Hz')+' · '+hz.toFixed(3)+' Hz · '+(Math.round(state[p+'retrigger']||0)?'restarts on note / HIT / Pulse':'free-running phase'));
 }
 active('ui_gm_tempo',Math.round(state.gm_lfo1_sync||0)===1||Math.round(state.gm_lfo2_sync||0)===1);
 refreshRoutes();
}
function meter(index,value,phase){
 index=Number(index);value=Number(value);phase=Number(phase);
 if((index!==1&&index!==2)||!isFinite(value)||!isFinite(phase))return;
 value=clamp(value,-1,1);phase=clamp(phase,0,1);
 meters[index]={value:value,phase:phase};
 var o=obj('motion_meter_'+index);if(o)o.message('meter',value,phase);
}
function command(action){
 action=String(action);
 if(action==='toggle_play'||action==='play'||action==='stop'||action==='hit'||action==='panic'||action==='transport_query')
  messnamed(parentId+'-expanded-host-command',action);
}
function transport_state(playing,updating,canResume){
 playing=Number(playing)>0;updating=Number(updating)>0;canResume=Number(canResume)>0;
 var play=obj('motion_play');
 if(play){play.message('text',updating||playing?'STOP':'PLAY');play.message('texton',updating||playing?'STOP':'PLAY');}
 set('motion_transport_status',updating?(canResume?'Updating · playback resumes when ready':'Updating · playback stays stopped'):playing?'Playing':'Stopped');
 hint('motion_play',updating?'Stop cancels pending playback after this material update.':playing?'Stop playback.':'Start playback.');
}
