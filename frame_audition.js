/* Temporary waveform audition. Copyright 2026 Bryan Abdul Collins. MIT. */
autowatch=1;inlets=1;outlets=0;
var host=this,parentId=String(jsarguments[1]),tasks=[],active=false,preparing=false,generation=0,token=0;
var previewSide=0,previewFrame=0,previewDraft=false;
var mipLimits=[1024,512,256,128,64,32,16,8,4,2,1];
function own(o,k){return Object.prototype.hasOwnProperty.call(o,k);}
function controller(){return host.patcher.getnamed('controller').js;}
function editor(){return host.patcher.getnamed('expanded_engine').subpatcher();}
function manager(){return editor().getnamed('materials').js;}
function later(fn,ms){var t=new Task(function(){try{fn();}catch(e){failure(e);}finally{var i=tasks.indexOf(t);if(i>=0)tasks.splice(i,1);if(t.valid!==false&&t.freepeer)t.freepeer();}},host);tasks.push(t);t.schedule(ms);return t;}
function releaseTasks(){for(var i=0;i<tasks.length;i++){var t=tasks[i];if(t.valid!==false){t.cancel();if(t.freepeer)t.freepeer();}}tasks=[];}
function reflect(text){if(typeof messnamed==='function')messnamed(parentId+'-frame-audition-state','audition_state',active||preparing?1:0,previewSide,previewFrame,previewDraft?1:0,String(text));}
function failure(error){var was=active||preparing;generation++;releaseTasks();active=false;preparing=false;if(was){try{controller().audition_cancel();}catch(ignored){}}reflect('Frame audition unavailable: '+String(error&&error.message||error));}
function query(){reflect(active?'Previewing '+(previewSide?'B':'A')+' frame '+previewFrame+(previewDraft?' draft':' applied wave')+' · stops after 3 seconds':preparing?'Preparing selected frame…':'Audition hears the selected draft or applied frame without applying it.');}
function preview(side,frame){
 side=Number(side);frame=Number(frame);
 if((side!==0&&side!==1)||!isFinite(frame)||frame!==Math.floor(frame)||frame<0||frame>31)return;
 if(active||preparing){stop();return;}
 try{
  var m=manager(),c=controller();
  if(!m.initialized||m.assets.busy||c.transitionPhase!=='idle')throw new Error('Wait for the current sound or material update.');
  var bank=m.material.sides[side];if(!bank||!bank.frames[frame])throw new Error('That frame is not in this bank.');
  var drafts=JSON.parse(m.draft_snapshot()),key=side+':'+frame,draft=own(drafts.waves,key)?drafts.waves[key].values:null;
  var samples=draft?m.normalizeWave(m.resampleCycle(draft,2048)):bank.frames[frame].slice();
  if(samples.length!==2048)throw new Error('A waveform must contain 2048 samples.');
  for(var i=0;i<samples.length;i++)if(typeof samples[i]!=='number'||!isFinite(samples[i])||Math.abs(samples[i])>2)throw new Error('The selected waveform contains invalid samples.');
  token=++generation;previewSide=side;previewFrame=frame;previewDraft=!!draft;
  if(c.audition_prepare(token)===false){reflect('Preview is unavailable during this operation.');return;}
  preparing=true;active=false;reflect('Preparing '+(side?'B':'A')+' frame '+frame+(draft?' draft':' applied wave')+'…');
  var spectrum=m.spectrumOf(samples),buffer=new Buffer(parentId+'-auditionWT'),level=0,current=token;
  buffer.send('sizeinsamps',2048*11,1);buffer.send('clear');
  function fill(){
   if(current!==generation||!preparing)return;
   var values=m.mipFromSpectrum(spectrum,mipLimits[level]);
   if(Object.prototype.toString.call(values)!=='[object Array]'||values.length!==2048)throw new Error('Could not prepare the preview mip levels.');
   buffer.poke(1,level*2048,values);level++;
   if(level<11){later(fill,1);return;}
   if(current!==generation)return;
   if(c.audition_start(current,side)===false){preparing=false;reflect('Frame preview canceled.');return;}
   preparing=false;active=true;reflect('Previewing '+(side?'B':'A')+' frame '+frame+(draft?' draft':' applied wave')+' · stops after 3 seconds');
   later(function(){if(current!==generation||!active)return;active=false;preparing=false;c.audition_finish(current);reflect('Frame preview ended. Your sound controls and drafts are unchanged.');},3000);
  }
  later(fill,1);
 }catch(e){failure(e);}
}
function stop(){generation++;releaseTasks();active=false;preparing=false;try{controller().audition_cancel();}catch(ignored){}reflect('Frame preview stopped. Your sound controls and drafts are unchanged.');}
function cancelled(which,reason){if(Number(which)!==token)return;generation++;releaseTasks();active=false;preparing=false;reflect('Frame preview canceled'+(reason?' · '+String(reason):'.'));}
function notifydeleted(){generation++;releaseTasks();active=false;preparing=false;try{controller().audition_cancel();}catch(ignored){}}
