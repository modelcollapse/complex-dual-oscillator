/* Session workspace recovery. Copyright 2026 Bryan Abdul Collins. MIT.
 * Sound presets remain applied snapshots; recovery additionally retains drafts.
 */
autowatch=1;inlets=1;outlets=0;
var host=this,parentId=String(jsarguments[1]),recoveryRoot=typeof jsarguments[2]==='string'?String(jsarguments[2]):'';
var replyBus=parentId+'-workspace-result',tasks=[],alive=true,initialized=false,ready=false,preparing=false;
var sessionId=new Date().getTime().toString(36)+'-'+Math.floor(Math.random()*16777216).toString(36),sessionPath='',previousPath='',previousSavedAt='';
var baseline='',lastSignature='',lastDataSignature='',durableSignature='',armed=false,dirty=false,dirtyAt=0,changedFlag=false;
var inFlight=null,sequence=0,nextSlot=0,lastSavedAt='',lastStatus='Preparing workspace recovery…',lastPrepare=0,recovering=null;
var draftCount=0,lastMaterialSerial=-1,lastMaterialText='',materialRevision=0;var MAX_EXTRAS_CHARS=8*1024*1024;
function own(o,k){return Object.prototype.hasOwnProperty.call(o,k);}
function clone(v){return JSON.parse(JSON.stringify(v));}
function obj(p,name){try{return p.getnamed(name);}catch(e){return null;}}
function controller(){var o=obj(host.patcher,'controller');return o&&o.js;}
function editor(){var o=obj(host.patcher,'expanded_engine');return o&&o.subpatcher();}
function manager(){var p=editor(),o=p&&obj(p,'materials');return o&&o.js;}
function scalar(o,fallback){if(!o)return fallback;var v=o.getvalueof();if(v instanceof Array)v=v[0];return isFinite(Number(v))?Number(v):fallback;}
function later(fn,ms){var t=new Task(function(){try{if(alive)fn();}catch(e){setStatus('Workspace recovery: '+String(e.message||e));}finally{var i=tasks.indexOf(t);if(i>=0)tasks.splice(i,1);if(t.valid!==false&&t.freepeer)t.freepeer();}},host);tasks.push(t);t.schedule(ms);return t;}
function setStatus(text){lastStatus=String(text);reflect();}
function reflect(){if(typeof messnamed==='function')messnamed(parentId+'-workspace-state','workspace_state',previousPath?1:0,inFlight||recovering?1:0,draftCount,lastStatus);}
function query(){reflect();}
function stamp(){var d=new Date();return d.toISOString?d.toISOString():d.getUTCFullYear()+'-'+('0'+(d.getUTCMonth()+1)).slice(-2)+'-'+('0'+d.getUTCDate()).slice(-2)+'T'+('0'+d.getUTCHours()).slice(-2)+':'+('0'+d.getUTCMinutes()).slice(-2)+':'+('0'+d.getUTCSeconds()).slice(-2)+'.000Z';}
function countDrafts(d,phrase){var n=0;for(var key in d.waves)if(own(d.waves,key))n++;for(var p in d.partials)if(own(d.partials,p))n++;if(phrase&&phrase.dirty)n++;return n;}
function current(){
 var c=controller(),m=manager(),e=editor();
 if(!c||!m||!m.initialized||m.assets.busy||c.transitionPhase!=='idle')return null;
 var parameters=c.capture(),drafts=JSON.parse(m.draft_snapshot());
 var selection={side:Number(m.selectedSide)||0,frame:Number(m.selectedFrame)||0,partial:Number(m.selectedPartial)||0,
  editorPage:e&&obj(e,'expanded_ui')?Number(obj(e,'expanded_ui').js.currentPage)||0:0,
  editorKind:e&&obj(e,'expanded_ui')?String(obj(e,'expanded_ui').js.editorKind||'waves'):'waves',
  parentPage:Number(c.currentPage)||0,master:scalar(obj(host.patcher,'master'),-18),view:scalar(obj(host.patcher,'view'),0),sceneMorph:scalar(obj(host.patcher,'scene_morph'),0),
  panelView:Number(c.panelView)>0?1:0};
 // Scene numeric states are small. Material revisions cover committed bank and
 // audio changes; explicit changed() also catches a new scene-material capture.
 var serial=Number(m.assets.ux_serial)||0;
 if(serial!==lastMaterialSerial){var materialText=String(m.assets.state||'');if(materialText!==lastMaterialText){materialRevision++;lastMaterialText=materialText;}lastMaterialSerial=serial;}
 var speechPhrase=typeof c.speech_phrase_workspace_state==='function'?c.speech_phrase_workspace_state():null;
 var data=JSON.stringify([parameters,drafts,materialRevision,c.sceneA||null,c.sceneB||null,selection.master,speechPhrase]);
 var signature=data+'|'+JSON.stringify(selection);
 return {signature:signature,dataSignature:data,drafts:drafts,selection:selection,speechPhrase:speechPhrase};
}
function prepare(){
 var c=controller();if(!c||typeof c.workspace_prepare!=='function')return;
 preparing=true;lastPrepare=new Date().getTime();
 try{c.workspace_prepare(sessionId,replyBus,recoveryRoot);}catch(e){preparing=false;setStatus('Workspace recovery unavailable: '+String(e.message||e));}
}
function workspace_ready(path,prior,savedAt){
 sessionPath=String(path||'');previousPath=String(prior||'');previousSavedAt=String(savedAt||'');ready=!!sessionPath;preparing=false;
 setStatus(previousPath?'Previous workspace available · Recover Workspace restores it with playback stopped.':'Workspace recovery ready · changes will be auto-saved.');
}
function workspace_failed(){preparing=false;ready=false;setStatus('Workspace recovery unavailable: '+arrayfromargs(arguments).join(' '));}
function changed(){changedFlag=true;armed=true;dirty=true;dirtyAt=new Date().getTime();}
function poll(){
 if(!alive)return;
 if(!ready&&!preparing&&new Date().getTime()-lastPrepare>10000)prepare();
 if(!recovering){
  var value=current();
  if(value){
   draftCount=countDrafts(value.drafts,value.speechPhrase);
   if(!initialized){initialized=true;baseline=value.signature;lastSignature=value.signature;lastDataSignature=value.dataSignature;durableSignature=value.signature;}
   else if(value.signature!==lastSignature||changedFlag){
    var dataChanged=value.dataSignature!==lastDataSignature;
    if(dataChanged||changedFlag)armed=true;
    if(armed){dirty=true;dirtyAt=new Date().getTime();setStatus('Workspace changes pending'+(draftCount?' · '+draftCount+' unfinished edit'+(draftCount===1?'':'s')+' kept for recovery':'')+'.');}
    lastSignature=value.signature;lastDataSignature=value.dataSignature;changedFlag=false;
   }
   if(ready&&armed&&dirty&&!inFlight&&new Date().getTime()-dirtyAt>=1200)checkpoint(false,null);
  }
 }
 later(poll,1000);
}
function loadbang(){later(function(){prepare();poll();},400);}
function checkpoint(manual,after){
 if(inFlight||recovering){if(manual)setStatus('Wait for the current workspace save or recovery.');return false;}
 var value=current();if(!value){if(manual)setStatus('Wait for the current sound or material update before saving a workspace.');return false;}
 if(!ready){if(!preparing)prepare();if(manual)setStatus('Preparing the recovery directory; press Save Workspace again when ready.');return false;}
 var request=++sequence;
 var extra={format:'dual-oscillator-workspace/1',version:'0.12.0',savedAt:stamp(),revision:request,drafts:value.drafts,selection:value.selection,speechPhrase:value.speechPhrase};
 var text=JSON.stringify(extra);if(text.length>MAX_EXTRAS_CHARS){setStatus('Workspace drafts exceed the recovery size limit. Current sound remains unchanged.');return false;}
 var c=controller(),path=sessionPath+'/autosave-'+(nextSlot?'b':'a')+'.json';
 inFlight={request:request,path:path,signature:value.signature,dataSignature:value.dataSignature,savedAt:extra.savedAt,after:after};armed=true;
 setStatus(manual?'Saving workspace and unfinished edits…':'Auto-saving workspace and unfinished edits…');
 try{inFlight.controllerToken=c.workspace_save_to(path,text,replyBus,request);return true;}
 catch(e){inFlight=null;dirty=true;setStatus('Workspace save failed: '+String(e.message||e));return false;}
}
function save(){checkpoint(true,null);}
function saved(request){
 if(!inFlight||Number(request)!==inFlight.request)return;
 var done=inFlight;inFlight=null;nextSlot=nextSlot?0:1;durableSignature=done.signature;lastSavedAt=done.savedAt;
 var now=current();dirty=!now||now.signature!==done.signature;lastSignature=now?now.signature:lastSignature;lastDataSignature=now?now.dataSignature:lastDataSignature;
 if(done.after){if(dirty){setStatus('Recovery canceled because newer edits arrived. Your current workspace remains active.');return;}beginRecovery(done.after);return;}
 setStatus((dirty?'Workspace saved; newer changes pending':'Workspace saved')+(draftCount?' · '+draftCount+' unfinished edit'+(draftCount===1?'':'s')+' kept for recovery':'')+'.');
}
function failed(request){
 if(!inFlight||Number(request)!==inFlight.request)return;var after=inFlight.after;inFlight=null;dirty=true;
 setStatus((after?'Recovery canceled because the current workspace could not be preserved: ':'Workspace save failed: ')+arrayfromargs(arguments).slice(1).join(' '));
}
function validateExtras(value){
 if(!value||value.format!=='dual-oscillator-workspace/1'||!value.drafts||!value.selection)throw new Error('This is not a complete workspace checkpoint.');
 var drafts=value.drafts,n=0;
 for(var kind=0;kind<2;kind++){
  var map=drafts[kind?'partials':'waves'];if(!map||typeof map!=='object'||map instanceof Array)throw new Error('Invalid workspace drafts.');
  for(var key in map)if(own(map,key)){
   if(!/^[01]:([0-9]|[12][0-9]|3[01])$/.test(key)||++n>128)throw new Error('Invalid workspace draft address.');
   var d=map[key],a=d&&d.values;if(!(a instanceof Array)||a.length!==(kind?4:128))throw new Error('Invalid workspace draft values.');
   for(var i=0;i<a.length;i++){var lo=kind?[.0625,0,0,-1][i]:-1,hi=kind?[64,1,1,1][i]:1;if(typeof a[i]!=='number'||!isFinite(a[i])||a[i]<lo||a[i]>hi)throw new Error('Invalid workspace draft value.');}
   if(d.revision!==undefined&&(!isFinite(Number(d.revision))||Number(d.revision)<0))throw new Error('Invalid workspace draft revision.');
  }
 }
 var s=value.selection;
 for(var name in {side:1,frame:31,partial:31,editorPage:3,parentPage:3})if(own({side:1,frame:31,partial:31,editorPage:3,parentPage:3},name)){
  var max={side:1,frame:31,partial:31,editorPage:3,parentPage:3}[name];if(typeof s[name]!=='number'||!isFinite(s[name])||s[name]!==Math.floor(s[name])||s[name]<0||s[name]>max)throw new Error('Invalid workspace selection.');
 }
 if(['waves','partials','audio'].indexOf(s.editorKind)<0)throw new Error('Invalid workspace editor.');
 for(var field in {master:0,view:5,sceneMorph:1}){
  var upper={master:0,view:5,sceneMorph:1}[field],lower=field==='master'?-60:0;
  if(typeof s[field]!=='number'||!isFinite(s[field])||s[field]<lower||s[field]>upper)throw new Error('Invalid workspace display state.');
 }
 if(s.view!==Math.floor(s.view))throw new Error('Invalid workspace view.');
 // Panel/Perform is new session navigation. The existing six-way waveform
 // view retains its own field, meaning and range for every old workspace.
 if(s.panelView!==undefined&&(typeof s.panelView!=='number'||!isFinite(s.panelView)||
    (s.panelView!==0&&s.panelView!==1)))throw new Error('Invalid workspace panel view.');
 if(value.speechPhrase!==undefined&&value.speechPhrase!==null){
  var phrase=value.speechPhrase;
  if(phrase.version!==1||typeof phrase.text!=='string'||phrase.text.length>512||typeof phrase.dirty!=='boolean')throw new Error('Invalid speech phrase draft.');
 }
 return clone(value);
}
function readCheckpoint(path){
 var c=controller(),f=new File(path,'read');if(!f.isopen)throw new Error('The previous workspace file is unavailable.');
 var text;try{text=c.readPresetText(f);}finally{f.close();}
 var data=JSON.parse(text),extra=validateExtras(data.workspace),decoded=c.decodePreset(data,path);
 if(decoded.materials&&extra.selection.frame>=decoded.materials.sides[extra.selection.side].frames.length)throw new Error('The saved editing frame is outside its bank.');
 var wantedPage=decoded.values.engine===2?3:decoded.values.engine===1?2:0;
 if(extra.selection.parentPage!==wantedPage&&!(decoded.values.engine===0&&extra.selection.parentPage===1))throw new Error('The saved instrument page does not match its engine.');
 return {path:path,extra:extra,expected:decoded};
}
function recover(){
 if(inFlight||recovering){setStatus('Wait for the current workspace save or recovery.');return;}
 if(!previousPath){setStatus('No previous completed workspace is available.');return;}
 try{var candidate=readCheckpoint(previousPath),c=controller();c.panic();checkpoint(true,candidate);}
 catch(e){setStatus('Workspace recovery could not start: '+String(e.message||e));}
}
function cleanMaterial(value){if(!value)return value;value=clone(value);for(var i=0;i<value.sides.length;i++)value.sides[i].source.path='';return value;}
function equal(a,b){return JSON.stringify(a)===JSON.stringify(b);}
function parameterRestored(c,key,actual,expected){
 var bounds=c.schema&&own(c.schema,key)?c.schema[key]:null;
 if(!bounds||typeof actual!=='number'||typeof expected!=='number'||!isFinite(actual)||!isFinite(expected))return false;
 if(actual<bounds[0]||actual>bounds[1]||expected<bounds[0]||expected>bounds[1])return false;
 if(bounds[2])return actual===expected&&actual===Math.round(actual)&&expected===Math.round(expected);
 // Native continuous widgets can round a restored binary64 value by a few
 // final bits. Only this UI readback comparison permits that round trip;
 // exact scene/material comparisons and draft/asset validation are unchanged.
 return actual===expected||Math.abs(actual-expected)<=8*2.220446049250313e-16*Math.max(1,Math.abs(actual),Math.abs(expected));
}
function beginRecovery(candidate){
 recovering={candidate:candidate,started:new Date().getTime()};setStatus('Restoring previous workspace · playback remains stopped…');
 var c=controller();c.panic();c.load_from(candidate.path);later(finishRecovery,60);
}
function finishRecovery(){
 if(!recovering)return;
 var work=recovering,c=controller(),m=manager();
 if(!c||!m||m.assets.busy||c.transitionPhase!=='idle'){
  if(new Date().getTime()-work.started>30000){recovering=null;setStatus('Workspace recovery timed out. The pre-recovery workspace was preserved.');return;}
  later(finishRecovery,60);return;
 }
 try{
  var expected=work.candidate.expected,actual=c.capture();
  for(var key in expected.values)if(own(expected.values,key)&&!parameterRestored(c,key,actual[key],expected.values[key]))throw new Error('The saved sound could not be restored completely.');
  if(expected.scenes&&(!equal(c.sceneA,expected.scenes.a)||!equal(c.sceneB,expected.scenes.b)))throw new Error('The saved scenes could not be restored completely.');
  if(expected.materials&&!equal(cleanMaterial(JSON.parse(m.assets.snapshot())),cleanMaterial(expected.materials)))throw new Error('The saved material could not be restored completely.');
  var extra=work.candidate.extra,s=extra.selection,e=editor(),ui=obj(e,'expanded_ui');
  if(typeof m.replace_drafts!=='function')throw new Error('Reload the updated material manager before recovering drafts.');
  m.replace_drafts(JSON.stringify(extra.drafts));m.select_side(s.side);m.select_frame(s.frame);m.select_partial(s.partial);
  if(ui){ui.message('open_editor',s.editorKind,s.side);ui.message('page',s.editorPage);}
  c.updatePage(s.parentPage);
  var master=obj(host.patcher,'master'),view=obj(host.patcher,'view'),morph=obj(host.patcher,'scene_morph');
  if(master)master.message('float',s.master);if(view)view.message('int',Math.round(s.view));if(morph)morph.message('set',s.sceneMorph);
  if(typeof c.panel_view==='function')c.panel_view(s.panelView===undefined?0:s.panelView);
  if(typeof c.speech_phrase_restore_workspace==='function')c.speech_phrase_restore_workspace(extra.speechPhrase||null);
  c.panic();recovering=null;var value=current();draftCount=countDrafts(extra.drafts,extra.speechPhrase);lastSignature=value.signature;lastDataSignature=value.dataSignature;dirty=true;armed=true;dirtyAt=new Date().getTime();
  setStatus('Workspace recovered · '+draftCount+' unfinished edit'+(draftCount===1?'':'s')+' restored · playback stopped.');
 }catch(error){recovering=null;try{c.panic();}catch(ignored){}setStatus('Workspace recovery incomplete: '+String(error.message||error)+' The pre-recovery workspace was preserved.');}
}
function flush_on_close(){
 if(!alive||!ready||recovering)return false;
 try{
  var value=current();if(!value)return false;
  var hasDrafts=countDrafts(value.drafts)>0;
  var changedData=initialized?value.dataSignature!==lastDataSignature:false;
  if(!armed&&!changedFlag&&!changedData&&!hasDrafts)return false;
  armed=true;
  if(inFlight&&value.signature===inFlight.signature)return true;
  if(!inFlight){dirty=true;return checkpoint(false,null);}
  // A final close snapshot must not race an earlier autosave at the same path.
  var other=inFlight.path.indexOf('/autosave-a.json')>=0?'b':'a',request=++sequence;
  var extra={format:'dual-oscillator-workspace/1',version:'0.12.0',savedAt:stamp(),revision:request,drafts:value.drafts,selection:value.selection,speechPhrase:value.speechPhrase};
  controller().workspace_save_to(sessionPath+'/autosave-'+other+'.json',JSON.stringify(extra),replyBus,request);
  return true;
 }catch(e){return false;}
}
function notifydeleted(){
 flush_on_close();alive=false;for(var i=0;i<tasks.length;i++){var t=tasks[i];if(t.valid!==false){t.cancel();if(t.freepeer)t.freepeer();}}tasks=[];
}
