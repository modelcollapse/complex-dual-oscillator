/* Accepted global modulation only. No parameter writes, timers or base animation. */
var host=this,parentId=String(jsarguments[1]),state={},contexts={engine:2},samples={},widgets={},last={};
function own(o,k){return Object.prototype.hasOwnProperty.call(o,k);}
function obj(name){try{return host.patcher.getnamed(name);}catch(ignored){return null;}}
function clamp(v,a,b){return Math.max(a,Math.min(b,v));}
function targetForKey(key){for(var i=1;i<motionSpec.targets.length;i++)if(motionSpec.targets[i].key===key)return motionSpec.targets[i];return null;}
function init(){for(var k in motionSpec.defaults)if(own(motionSpec.defaults,k)&&!own(state,k))state[k]=motionSpec.defaults[k];refresh();}
function register(key,target,lo,hi){key=String(key);target=String(target);if(!targetForKey(target))return;widgets[key]={target:target,low:Number(lo),high:Number(hi),baseKey:key};refreshOne(key);}
function focus_target(){} // The shared accepted-state bus also carries route-reveal requests.
function reflect(key,value){key=String(key);value=Number(value);if(!own(motionSpec.schema,key)||!isFinite(value))return;var b=motionSpec.schema[key];if(value<b[0]||value>b[1]||(b[2]&&value!==Math.round(value)))return;state[key]=value;refresh();}
function context(key,value){value=Number(value);if(!isFinite(value))return;contexts[String(key)]=value;refresh();}
function meter(index,value,phase){index=Number(index);value=Number(value);if(index!==Math.round(index)||index<1||index>4||!isFinite(value))return;samples[index]=clamp(value,index>=3?0:-1,1);refresh();}
function isActive(t){
 var k=t.key,s=t.side,p=s?'x_'+s+'_':'';
 if(t.engine>=0&&t.engine!==Math.round(contexts.engine||0))return false;
 if(t.models&&s&&own(contexts,p+'model')&&t.models.indexOf(Math.round(contexts[p+'model']))<0)return false;
 if(/^c_pw_[ab]$/.test(k)&&own(contexts,'c_wave_'+k.charAt(k.length-1))&&Math.round(contexts['c_wave_'+k.charAt(k.length-1)])!==3)return false;
 if(s&&k===p+'pw'&&own(contexts,p+'wave')&&Math.round(contexts[p+'wave'])!==3)return false;
 if(s&&k===p+'position'&&Math.round(contexts[p+'navigation']||0)!==0)return false;
 if(s&&(k===p+'row'||k===p+'column')&&Math.round(contexts[p+'navigation']||0)===0)return false;
 if(s&&k===p+'pd_resonance'&&Math.round(contexts[p+'pd_shape']||0)!==2)return false;
 if(s&&(k===p+'analysis_hz'||k===p+'spectral_time')&&Math.round(contexts[p+'spectral_mode']||0)!==0)return false;
 if(s&&k===p+'spectral_scan'&&Math.round(contexts[p+'spectral_mode']||0)!==2)return false;
 var ga=Math.round(contexts.x_a_model||0)===8,gb=Math.round(contexts.x_b_model||0)===8;
 if(k==='x_pm_ab'&&gb||k==='x_pm_ba'&&ga||k==='x_feedback'&&ga&&gb)return false;
 if(/^c_(attack|decay|sustain|release)$/.test(k)&&Math.round(contexts.mode||0)===0)return false;
 return true;
}
function normalized(t,value){if(t.scale==='log')return Math.log(clamp(value,t.low,t.high)/t.low)/Math.log(t.high/t.low);return (clamp(value,t.low,t.high)-t.low)/(t.high-t.low);}
function shifted(t,base,offset){return clamp(t.scale==='log'?base*Math.exp(Math.log(t.high/t.low)*offset):base+t.span*offset,t.low,t.high);}
function rangeFor(t,widget){
 var sums=[0,0,0,0],mask=0,assigned=0,active=Number(state.gm_bypass||0)===0&&isActive(t);
 for(var i=1;i<=motionSpec.route_count;i++){
  var p='gm_route'+i+'_';if(Math.round(state[p+'target']||0)!==t.id)continue;
  assigned++;var source=Math.round(state[p+'source']||1);mask|=1<<(source-1);
  if(active&&Number(state[p+'enabled'])!==0)sums[source-1]+=Number(state[p+'amount']||0);
 }
 var low=0,high=0,current=0,activeMask=0;
 for(var j=0;j<4;j++){
  if(sums[j])activeMask|=1<<j;
  if(j<2){low-=Math.abs(sums[j]);high+=Math.abs(sums[j]);}
  else{low+=Math.min(0,sums[j]);high+=Math.max(0,sums[j]);}
  current+=sums[j]*Number(samples[j+1]||0);
 }
 var base=Number(contexts[t.key]);if(!isFinite(base))base=t.low;
 if(t.key==='pitch'){
  if(widget&&isFinite(widget.low)&&isFinite(widget.high)&&widget.high>widget.low){
   var view={};for(var k in t)if(own(t,k))view[k]=t[k];view.low=widget.low;view.high=widget.high;t=view;
   base=Number(contexts[widget.baseKey]);if(!isFinite(base))base=t.low;
  }else base=0;
 }
 return {assigned:assigned,mask:mask,activeMask:activeMask,
  low:normalized(t,shifted(t,base,low)),high:normalized(t,shifted(t,base,high)),
  current:normalized(t,shifted(t,base,current)),base:normalized(t,base)};
}
function refreshOne(key){
 var widget=widgets[key],t=targetForKey(widget.target);if(!t)return;var r=rangeFor(t,widget),payload=[r.assigned,r.mask,r.activeMask,r.low,r.high,r.current,r.base];
 var cache=payload.join('|');if(last[key]===cache)return;last[key]=cache;
 var ring=obj('mod_range_'+key),badge=obj('mod_badge_'+key);
 if(ring)ring.message('range',r.assigned,r.mask,r.activeMask,r.low,r.high,r.current,r.base);
 if(badge){badge.message('assignment',r.assigned,r.mask,r.activeMask);badge.message('sendbox','ignoreclick',r.assigned?0:1);badge.message('sendbox','hint',t.label+': '+r.assigned+' assigned route'+(r.assigned===1?'':'s')+(r.activeMask?' · click to edit':' · no active range · click to edit'));}
}
function refresh(){for(var k in widgets)if(own(widgets,k))refreshOne(k);}
