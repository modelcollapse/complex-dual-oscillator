/* UI-only proxies. Parent-owned base values and DSP remain authoritative. */
var host=this,parentId=String(jsarguments[1]),state={},contexts={engine:2},meters={};
var engines=['Coupled','Plaits / Warps','Expanded'];
var sourceMenu=motionSpec.sources.slice().sort(function(a,b){return (a.kind!=='lfo')-(b.kind!=='lfo')||a.index-b.index;});
var sourceMenuIds=sourceMenu.map(function(s){return s.id;});
var lfoBank=0,routePage=0;
var filterMode=1,searchQuery='',visibleTargets={},menuKeys={},focusedTarget='';
function own(o,k){return Object.prototype.hasOwnProperty.call(o,k);}
function obj(name){try{return host.patcher.getnamed(name);}catch(ignored){return null;}}
function set(name,value){var o=obj(name);if(o)o.message('set',value);}
function hint(name,text){var o=obj(name);if(o)o.message('sendbox','hint',String(text));}
function clamp(n,a,b){return Math.max(a,Math.min(b,n));}
function sourceForId(id){for(var i=0;i<motionSpec.sources.length;i++)if(motionSpec.sources[i].id===id)return motionSpec.sources[i];return null;}
function showPageGroups(kind,page){
 var groups=motionPageGroups[kind];
 for(var i=0;i<groups.length;i++)for(var j=0;j<groups[i].length;j++){var o=obj(groups[i][j]);if(o)o.hidden=i!==page;}
}
function pageButton(name,selected){
 var o=obj(name);if(!o)return;
 o.message('activebgcolor',selected ? 1 : .245,selected ? .69 : .265,selected ? .30 : .28,1);
 o.message('activetextcolor',selected ? .055 : .95,selected ? .060 : .93,selected ? .066 : .875,1);
}
function refreshPages(){
 showPageGroups('lfos',lfoBank);showPageGroups('routes',routePage);
 for(var i=0;i<motionPageGroups.lfos.length;i++)pageButton('motion_lfo_bank_'+i,i===lfoBank);
 for(var j=0;j<motionPageGroups.routes.length;j++)pageButton('motion_route_page_'+j,j===routePage);
}
function lfo_bank(page){page=Number(page);if(!isFinite(page)||page!==Math.round(page)||page<0||page>=motionPageGroups.lfos.length)return;lfoBank=page;refreshPages();}
function lfo_page(page){lfo_bank(page);}
function route_page(page){page=Number(page);if(!isFinite(page)||page!==Math.round(page)||page<0||page>=motionPageGroups.routes.length)return;routePage=page;refreshPages();}
function active(name,on){
 var o=obj(name);if(!o)return;
 o.message('sendbox','ignoreclick',on?0:1);
 o.message('textcolor',on?0.93:0.45,on?0.95:0.50,on?0.95:0.53,1);
}
function displayValue(key,value){
 if(/_source$/.test(key))return sourceMenuIds.indexOf(value);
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
 var found=0;
 for(var i=1;i<=motionSpec.route_count;i++)if(Math.round(Number(state['gm_route'+i+'_target'])||0)===t.id){if(!found)found=i;if(routeContext(i).active){found=i;break;}}
 if(found){route_page(Math.floor((found-1)/8));var source=sourceForId(Math.round(state['gm_route'+found+'_source']||1));if(source&&source.kind==='lfo')lfo_bank(Math.floor((source.index-1)/2));}
 set('motion_filter',0);set('motion_search',searchQuery);rebuildMenus(true);refreshRoutes();
}
function init(){
 for(var key in motionSpec.defaults)if(own(motionSpec.defaults,key)){
  if(!own(state,key))state[key]=motionSpec.defaults[key];
  if(!/_target$/.test(key))set('ui_'+key,displayValue(key,state[key]));
 }
 set('motion_filter',filterMode);rebuildMenus(true);refreshPages();refresh();
 messnamed(parentId+'-global-motion-edit','query');
}
function param(key,value){
 key=String(key);value=Number(value);
 if(!own(motionSpec.schema,key)||!isFinite(value))return;
 if(/_source$/.test(key)){if(value!==Math.round(value)||value<0||value>=sourceMenuIds.length)return;value=sourceMenuIds[value];}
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
 var previous=contexts[key];contexts[key]=value;
 if(/^seq_lane[12]_amount$/.test(key)&&!!Number(previous)===!!value)return;
 if(key==='engine'){set('motion_engine_status','Current engine: '+(engines[Math.round(value)]||'Unknown'));rebuildMenus(false);}
 if(key==='mode')refreshEnvelopeContext();
 refreshRoutes();
}
function engine_context(value){context('engine',value);}
function inactiveTarget(target){
 return motionTargetState(target).inactive;
}
function routeContext(index){
 var prefix='gm_route'+index+'_',target=targetForId(state[prefix+'target']);
 var amount=Number(state[prefix+'amount']||0),source=Math.round(state[prefix+'source']||1);
 var route={active:false,target:target,amount:amount,source:source,text:'Off'};
 if(!target.id)return route;
 if(Number(state.gm_bypass)>0){route.text='Bypassed · all motion';return route;}
 if(own(state,prefix+'enabled')&&Number(state[prefix+'enabled'])===0){route.text='Bypassed · settings retained';return route;}
 var contextState=motionTargetState(target);if(contextState.inactive){route.text=contextState.inactive;return route;}
 if(!amount){route.text='Amount 0% · no modulation';return route;}
 var metadata=sourceForId(source);
 route.active=true;route.text='Active · '+(metadata?metadata.label:'Source '+source)+' · '+(amount>0?'+':'')+(amount*100).toFixed(1)+'%';
 if(contextState.note)route.text+=' · '+contextState.note;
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
 refreshSummary();
}
function refreshSummary(){
 var banks=[],pages=[],i,j;
 for(i=0;i<motionPageGroups.lfos.length;i++)banks.push(0);
 for(i=0;i<motionPageGroups.routes.length;i++)pages.push({active:0,assigned:0});
 for(i=1;i<=motionSpec.route_count;i++){
  var route=routeContext(i),page=Math.floor((i-1)/8),source=sourceForId(route.source);
  if(route.target.id)pages[page].assigned++;
  if(route.active){pages[page].active++;if(source&&source.kind==='lfo')banks[Math.floor((source.index-1)/2)]++;}
 }
 var bankText=[],pageText=[];
 for(j=0;j<banks.length;j++)bankText.push('LFO '+(j*2+1)+'–'+Math.min(j*2+2,motionSpec.lfo_count)+': '+banks[j]+' active');
 for(j=0;j<pages.length;j++)pageText.push((j*8+1)+'–'+Math.min(j*8+8,motionSpec.route_count)+': '+pages[j].active+' active / '+pages[j].assigned+' assigned');
 set('motion_lfo_bank_status',bankText.join(' · ')+' · hidden pages keep their routing');
 set('motion_route_page_status',pageText.join(' · '));
}
function refreshEnvelopeContext(){
 var drone=own(contexts,'mode')&&Math.round(contexts.mode)===0;
 for(var i=1;i<=2;i++){
  var key='ui_gm_env'+i+'_release';active(key,!drone);
  hint(key,drone?'Inactive in Drone, which holds the envelope gate open. Keys / Pulse uses this saved release.':'Release time after the Keys / Pulse gate closes, in milliseconds.');
 }
}
function refreshCurves(){
 for(var i=1;i<=motionSpec.lfo_count;i++){var prefix='gm_lfo'+i+'_',source=null;for(var j=0;j<motionSpec.sources.length;j++)if(motionSpec.sources[j].kind==='lfo'&&motionSpec.sources[j].index===i)source=motionSpec.sources[j];var meter=source?meters[source.id]:null,q=obj('lfo_curve_'+i);if(q)q.message('lfo',state[prefix+'wave']||0,meter?meter.phase:0,state[prefix+'rate']||0);}
 for(i=1;i<=2;i++){prefix='gm_env'+i+'_';q=obj('env_curve_'+i);if(q)q.message('envelope',state[prefix+'attack']||0,state[prefix+'decay']||0,state[prefix+'sustain']||0,state[prefix+'release']||0,contexts.mode||0);}
}
function refresh(){
 var tempoActive=false;
 for(var i=1;i<=motionSpec.lfo_count;i++){
  var p='gm_lfo'+i+'_',synced=Math.round(state[p+'sync']||0)===1;
  if(synced)tempoActive=true;
  active('ui_'+p+'rate',!synced);active('ui_'+p+'division',synced);
  hint('ui_'+p+'rate',synced?'Inactive during Tempo sync; the saved free rate is retained.':'Free-running frequency in cycles per second.');
  hint('ui_'+p+'division',synced?'One LFO cycle at this musical division, using Tempo BPM.':'Inactive in Free Hz; the saved division is retained.');
  var hz=synced?Number(state.gm_tempo||120)/(60*motionSpec.divisions[Math.round(state[p+'division']||0)].beats):Number(state[p+'rate']||0);
  set('lfo_status_'+i,(synced?'Tempo sync':'Free Hz')+' · '+hz.toFixed(3)+' Hz\n'+(Math.round(state[p+'retrigger']||0)?'restarts on note / HIT / Pulse':'free-running phase'));
 }
 active('ui_gm_tempo',tempoActive);
 refreshEnvelopeContext();
 refreshCurves();
 refreshRoutes();
}
function meter(index,value,phase){
 index=Number(index);value=Number(value);phase=Number(phase);
 var source=sourceForId(index);
 if(index!==Math.round(index)||!source||!isFinite(value)||!isFinite(phase))return;
 var envelope=source.kind==='envelope';
 value=clamp(value,envelope?0:-1,1);phase=clamp(phase,0,1);
 meters[index]={value:value,phase:phase};
 var o=obj('motion_meter_'+index);if(o)o.message('meter',value,phase,envelope?1:0);
 if(!envelope){o=obj('lfo_curve_'+source.index);if(o)o.message('lfo',state['gm_lfo'+source.index+'_wave']||0,phase,state['gm_lfo'+source.index+'_rate']||0);}
}
function command(action){
 action=String(action);
 if(action==='toggle_play'||action==='play'||action==='stop'||action==='hit'||action==='panic'||action==='transport_query')
  messnamed(parentId+'-expanded-host-command',action);
}
// The shared editor-command bus also carries Source Editor navigation and
// context requests. This panel accepts them without changing motion state.
function open_editor(){}
function context_query(){}
function transport_state(playing,updating,canResume){
 playing=Number(playing)>0;updating=Number(updating)>0;canResume=Number(canResume)>0;
 var play=obj('motion_play');
 if(play){play.message('text',updating||playing?'STOP':'PLAY');play.message('texton',updating||playing?'STOP':'PLAY');}
 set('motion_transport_status',updating?(canResume?'Updating · playback resumes when ready':'Updating · playback stays stopped'):playing?'Playing':'Stopped');
 hint('motion_play',updating?'Stop cancels pending playback after this material update.':playing?'Stop playback.':'Start playback.');
}
