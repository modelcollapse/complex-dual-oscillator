/* UI-only proxies. Parent-owned base values and DSP remain authoritative. */
var host=this,parentId=String(jsarguments[1]),state={},contexts={engine:2},meters={};
var engines=['Coupled','Plaits / Warps','Expanded'];
var sourceLabels=['LFO 1','LFO 2','Envelope 1','Envelope 2'];
var filterMode=1,searchQuery='',visibleTargets={},menuKeys={},focusedTarget='';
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
function targetForId(id){return motionSpec.targets[Math.round(Number(id)||0)]||motionSpec.targets[0];}
function targetForKey(key){for(var i=0;i<motionSpec.targets.length;i++)if(motionSpec.targets[i].key===key)return motionSpec.targets[i];return null;}
function words(value){return String(value||'').toLowerCase().replace(/[^a-z0-9]+/g,' ').replace(/^\s+|\s+$/g,'').split(/\s+/);}
function matchesSearch(target){
 if(!searchQuery)return true;
 var hay=words(target.label+' '+target.key).join(' '),wanted=words(searchQuery);
 for(var i=0;i<wanted.length;i++)if(wanted[i]&&hay.indexOf(wanted[i])<0)return false;
 return true;
}
function targetAllowed(target){
 return !target.id||((filterMode===0||target.engine<0||target.engine===Math.round(contexts.engine||0))&&matchesSearch(target));
}
function rebuildMenus(force){
 var count=0;
 for(var index=1;index<=motionSpec.route_count;index++){
  var selected=Math.round(Number(state['gm_route'+index+'_target'])||0);
  var cache=filterMode+'|'+Math.round(contexts.engine||0)+'|'+searchQuery+'|'+selected;
  if(!force&&menuKeys[index]===cache)continue;
  var ids=[],labels=[];
  for(var i=0;i<motionSpec.targets.length;i++)if(targetAllowed(motionSpec.targets[i])){ids.push(motionSpec.targets[i].id);labels.push(motionSpec.targets[i].label);}
  var selectedIndex=ids.indexOf(selected);
  if(selectedIndex<0){selectedIndex=ids.length;ids.push(selected);labels.push(targetForId(selected).label+' (saved selection)');}
  visibleTargets[index]=ids;menuKeys[index]=cache;
  var menu=obj('ui_gm_route'+index+'_target');
  if(menu){menu.message('clear');for(i=0;i<labels.length;i++)menu.message('append',labels[i]);menu.message('set',selectedIndex);}
  count=Math.max(count,ids.length-1);
 }
 var available=0;for(var n=1;n<motionSpec.targets.length;n++)if(targetAllowed(motionSpec.targets[n]))available++;
 set('motion_filter_status',available+' matching destinations · saved selections stay visible');
}
function search(){
 var a=arrayfromargs(arguments);if(a[0]==='text')a.shift();
 var next=a.join(' ').replace(/^\s+|\s+$/g,'');if(next.length>160)next=next.substring(0,160);
 if(searchQuery===next)return;searchQuery=next;focusedTarget='';rebuildMenus(true);refreshRoutes();
}
function filter_engine(mode){var n=Number(mode);if(!isFinite(n))return;filterMode=Math.round(clamp(n,0,1));set('motion_filter',filterMode);rebuildMenus(true);}
function clear_search(){searchQuery='';focusedTarget='';set('motion_search','');rebuildMenus(true);refreshRoutes();}
function focus_target(key){
 var t=targetForKey(String(key));if(!t||!t.id)return;
 focusedTarget=t.key;filterMode=0;searchQuery=t.label;
 set('motion_filter',0);set('motion_search',searchQuery);rebuildMenus(true);refreshRoutes();
}
function init(){
 for(var key in motionSpec.defaults)if(own(motionSpec.defaults,key)){
  if(!own(state,key))state[key]=motionSpec.defaults[key];
  if(!/_target$/.test(key))set('ui_'+key,displayValue(key,state[key]));
 }
 set('motion_filter',filterMode);rebuildMenus(true);refresh();
 messnamed(parentId+'-global-motion-edit','query');
}
function param(key,value){
 key=String(key);value=Number(value);
 if(!own(motionSpec.schema,key)||!isFinite(value))return;
 if(/_source$/.test(key))value+=1;
 if(/_amount$/.test(key))value/=100;
 var match=/^gm_route(\d+)_target$/.exec(key);
 if(match){
  var row=Number(match[1]),ids=visibleTargets[row]||[];
  if(value!==Math.round(value)||value<0||value>=ids.length)return;
  value=ids[value];
 }
 var bounds=motionSpec.schema[key];
 value=clamp(value,bounds[0],bounds[1]);if(bounds[2])value=Math.round(value);
 // Filtering and visible menu indices never rewrite stable saved target IDs.
 messnamed(parentId+'-global-motion-edit',key,value);
}
function reflect(key,value){
 key=String(key);value=Number(value);
 if(!own(motionSpec.schema,key)||!isFinite(value))return;
 var b=motionSpec.schema[key];if(value<b[0]||value>b[1]||(b[2]&&value!==Math.round(value)))return;
 state[key]=value;
 if(/_target$/.test(key))rebuildMenus(false);else set('ui_'+key,displayValue(key,value));
 refresh();
}
function context(key,value){
 key=String(key);value=Number(value);if(!isFinite(value))return;
 contexts[key]=value;
 if(key==='engine'){set('motion_engine_status','Current engine: '+(engines[Math.round(value)]||'Unknown'));rebuildMenus(false);}
 refreshRoutes();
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
 if(side&&key===prefix+'position'&&Math.round(contexts[prefix+'navigation']||0)!==0)return 'Inactive · use Linear navigation';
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
 var prefix='gm_route'+index+'_',target=targetForId(state[prefix+'target']);
 var amount=Number(state[prefix+'amount']||0),source=Math.round(state[prefix+'source']||1);
 var route={active:false,target:target,amount:amount,source:source,text:'Off'};
 if(!target.id)return route;
 if(Number(state.gm_bypass)>0){route.text='Bypassed · all motion';return route;}
 if(own(state,prefix+'enabled')&&Number(state[prefix+'enabled'])===0){route.text='Bypassed · settings retained';return route;}
 var inactive=inactiveTarget(target);if(inactive){route.text=inactive;return route;}
 if(!amount){route.text='Amount 0% · no modulation';return route;}
 route.active=true;route.text='Active · '+(sourceLabels[source-1]||'Source '+source)+' · '+(amount>0?'+':'')+(amount*100).toFixed(1)+'%';
 return route;
}
function refreshRoutes(){
 for(var i=1;i<=motionSpec.route_count;i++){
  var route=routeContext(i),name='route_status_'+i,o=obj(name),focused=route.target.key===focusedTarget;
  set(name,route.text+(focused?' · selected':''));
  if(o)o.message('textcolor',route.active?0.73:0.61,route.active?0.90:0.67,route.active?0.43:0.70,1);
  var explanation=route.target.id?(route.target.scale==='log'?'Logarithmic range; modulation scales the base value.':'Linear range; modulation offsets the base value.'):'Choose a destination to enable this route.';
  if(route.target.key==='pitch')explanation='Shared played pitch. 100% amount moves 12 semitones in either direction.';
  hint('ui_gm_route'+i+'_target',route.text+'. '+explanation);
  hint('ui_gm_route'+i+'_enabled','Temporarily bypass this route without changing its destination or amount.');
 }
}
function refresh(){
 for(var i=1;i<=2;i++){
  var p='gm_lfo'+i+'_',synced=Math.round(state[p+'sync']||0)===1;
  active('ui_'+p+'rate',!synced);active('ui_'+p+'division',synced);
  hint('ui_'+p+'rate',synced?'Inactive during Tempo sync; the saved free rate is retained.':'Free-running frequency in cycles per second.');
  hint('ui_'+p+'division',synced?'One LFO cycle at this musical division, using Tempo BPM.':'Inactive in Free Hz; the saved division is retained.');
  var hz=synced?Number(state.gm_tempo||120)/(60*motionSpec.divisions[Math.round(state[p+'division']||0)].beats):Number(state[p+'rate']||0);
  set('lfo_status_'+i,(synced?'Tempo sync':'Free Hz')+' · '+hz.toFixed(3)+' Hz\n'+(Math.round(state[p+'retrigger']||0)?'restarts on note / HIT / Pulse':'free-running phase'));
 }
 active('ui_gm_tempo',Math.round(state.gm_lfo1_sync||0)===1||Math.round(state.gm_lfo2_sync||0)===1);
 refreshRoutes();
}
function meter(index,value,phase){
 index=Number(index);value=Number(value);phase=Number(phase);
 if(index!==Math.round(index)||index<1||index>4||!isFinite(value)||!isFinite(phase))return;
 value=clamp(value,index>=3?0:-1,1);phase=clamp(phase,0,1);
 meters[index]={value:value,phase:phase};
 var o=obj('motion_meter_'+index);if(o)o.message('meter',value,phase,index>=3?1:0);
}
function command(action){
 action=String(action);
 if(action==='toggle_play'||action==='play'||action==='stop'||action==='hit'||action==='panic'||action==='transport_query')
  messnamed(parentId+'-expanded-host-command',action);
}
// The shared editor-command bus also carries companion navigation. This panel
// has no waveform editor; accept that notification without changing motion.
function open_editor(){}
function transport_state(playing,updating,canResume){
 playing=Number(playing)>0;updating=Number(updating)>0;canResume=Number(canResume)>0;
 var play=obj('motion_play');
 if(play){play.message('text',updating||playing?'STOP':'PLAY');play.message('texton',updating||playing?'STOP':'PLAY');}
 set('motion_transport_status',updating?(canResume?'Updating · playback resumes when ready':'Updating · playback stays stopped'):playing?'Playing':'Stopped');
 hint('motion_play',updating?'Stop cancels pending playback after this material update.':playing?'Stop playback.':'Start playback.');
}
