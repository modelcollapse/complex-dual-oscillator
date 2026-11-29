/* Accepted global modulation only. No parameter writes, timers or base animation. */
var host=this,parentId=String(jsarguments[1]),state={},contexts={engine:2},samples={},widgets={},last={};
function own(o,k){return Object.prototype.hasOwnProperty.call(o,k);}
function obj(name){try{return host.patcher.getnamed(name);}catch(ignored){return null;}}
function clamp(v,a,b){return Math.max(a,Math.min(b,v));}
function sourceForId(id){for(var i=0;i<motionSpec.sources.length;i++)if(motionSpec.sources[i].id===id)return motionSpec.sources[i];return null;}
function targetForKey(key){for(var i=1;i<motionSpec.targets.length;i++)if(motionSpec.targets[i].key===key)return motionSpec.targets[i];return null;}
function init(){for(var k in motionSpec.defaults)if(own(motionSpec.defaults,k)&&!own(state,k))state[k]=motionSpec.defaults[k];refresh();}
function register(key,target,lo,hi,exponent){key=String(key);target=String(target);if(!targetForKey(target))return;exponent=Number(exponent);widgets[key]={target:target,low:Number(lo),high:Number(hi),exponent:isFinite(exponent)&&exponent>0?exponent:1,baseKey:key};refreshOne(key);}
function focus_target(){} // The shared accepted-state bus also carries route-reveal requests.
function reflect(key,value){key=String(key);value=Number(value);if(!own(motionSpec.schema,key)||!isFinite(value))return;var b=motionSpec.schema[key];if(value<b[0]||value>b[1]||(b[2]&&value!==Math.round(value)))return;state[key]=value;refresh();}
function context(key,value){key=String(key);value=Number(value);if(!isFinite(value))return;var previous=contexts[key];contexts[key]=value;if(/^seq_lane[12]_amount$/.test(key)&&!!Number(previous)===!!value)return;refresh();}
function meter(index,value,phase){index=Number(index);value=Number(value);var source=sourceForId(index);if(index!==Math.round(index)||!source||!isFinite(value))return;samples[index]=clamp(value,source.kind==='envelope'?0:-1,1);refresh();}
function isActive(t){
 return !motionTargetState(t).inactive;
}
// Modulation may be logarithmic while the native dial still has a linear taper.
// Convert resulting values into the native parameter's coordinates, not the route law.
function normalized(t,value,widget){
 var lo=t.low,hi=t.high,exponent=1;
 if(widget&&isFinite(widget.low)&&isFinite(widget.high)&&widget.high>widget.low){lo=widget.low;hi=widget.high;exponent=widget.exponent||1;}
 return Math.pow((clamp(value,lo,hi)-lo)/(hi-lo),1/exponent);
}
function shifted(t,base,offset){return clamp(t.scale==='log'?base*Math.exp(Math.log(t.high/t.low)*offset):base+t.span*offset,t.low,t.high);}
function rangeFor(t,widget){
 var sums={},mask=0,assigned=0,active=Number(state.gm_bypass||0)===0&&isActive(t);
 for(var s=0;s<motionSpec.sources.length;s++)sums[motionSpec.sources[s].id]=0;
 for(var i=1;i<=motionSpec.route_count;i++){
  var p='gm_route'+i+'_';if(Math.round(state[p+'target']||0)!==t.id)continue;
  assigned++;var source=Math.round(state[p+'source']||1);mask|=1<<(source-1);
  if(active&&Number(state[p+'enabled'])!==0)sums[source]+=Number(state[p+'amount']||0);
 }
 var low=0,high=0,current=0,activeMask=0;
 for(var j=0;j<motionSpec.sources.length;j++){
  var metadata=motionSpec.sources[j],sum=sums[metadata.id];
  if(sum)activeMask|=1<<(metadata.id-1);
  if(metadata.kind==='lfo'){low-=Math.abs(sum);high+=Math.abs(sum);}
  else{low+=Math.min(0,sum);high+=Math.max(0,sum);}
  current+=sum*Number(samples[metadata.id]||0);
 }
 var base=Number(contexts[t.key]);if(!isFinite(base))base=t.low;
 if(t.key==='pitch'){
  if(widget&&isFinite(widget.low)&&isFinite(widget.high)&&widget.high>widget.low){
   var view={};for(var k in t)if(own(t,k))view[k]=t[k];view.low=widget.low;view.high=widget.high;t=view;
   base=Number(contexts[widget.baseKey]);if(!isFinite(base))base=t.low;
  }else base=0;
 }
 return {assigned:assigned,mask:mask,activeMask:activeMask,
  low:normalized(t,shifted(t,base,low),widget),high:normalized(t,shifted(t,base,high),widget),
  current:normalized(t,shifted(t,base,current),widget),base:normalized(t,base,widget)};
}
function refreshOne(key){
 var widget=widgets[key],t=targetForKey(widget.target);if(!t)return;var r=rangeFor(t,widget),payload=[r.assigned,r.mask,r.activeMask,r.low,r.high,r.current,r.base];
 var contextState=motionTargetState(t),note=contextState.inactive||contextState.note;
 var cache=payload.join('|')+'|'+note;if(last[key]===cache)return;last[key]=cache;
 var ring=obj('mod_range_'+key),badge=obj('mod_badge_'+key);
 if(ring)ring.message('range',r.assigned,r.mask,r.activeMask,r.low,r.high,r.current,r.base);
 if(badge){badge.message('assignment',r.assigned,r.mask,r.activeMask);badge.message('sendbox','ignoreclick',r.assigned?0:1);badge.message('sendbox','hint',t.label+': '+r.assigned+' assigned route'+(r.assigned===1?'':'s')+(note?' · '+note:'')+(r.activeMask?' · click to edit':' · no active range · click to edit'));}
}
function refresh(){for(var k in widgets)if(own(widgets,k))refreshOne(k);}
