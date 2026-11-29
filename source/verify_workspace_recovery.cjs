'use strict';
const fs=require('node:fs'),path=require('node:path'),vm=require('node:vm'),assert=require('node:assert/strict');
const root=path.resolve(__dirname,'..'),checks=[];
function harness(){
 let time=Date.parse('2026-11-27T12:00:00Z'),queue=[],named=[],saves=[],loads=[],files={},drafts={waves:{},partials:{}},objects={},failLoad=false;
 let params={engine:0,timbre:.5},material={sides:[{frames:[Array(2048).fill(.1)],source:{frames:0,path:''}},{frames:[Array(2048).fill(.2)],source:{frames:0,path:''}}]};
 const manager={initialized:true,selectedSide:0,selectedFrame:0,selectedPartial:0,assets:{busy:0,ux_serial:1,state:'initial',snapshot:()=>JSON.stringify(material)},draft_snapshot:()=>JSON.stringify(drafts),restore_drafts:t=>{const next=JSON.parse(t);Object.assign(drafts.waves,next.waves);Object.assign(drafts.partials,next.partials);},replace_drafts:t=>drafts=JSON.parse(t),select_side:n=>manager.selectedSide=n,select_frame:n=>manager.selectedFrame=n,select_partial:n=>manager.selectedPartial=n};
 function object(name){return objects[name]||(objects[name]={value:{master:-18,view:0,scene_morph:0}[name]||0,message(command,value){if(['set','int','float'].includes(command))this.value=value;},getvalueof(){return this.value;}});}
 const editorUI={currentPage:0,editorKind:'waves'},editor={getnamed:name=>name==='materials'?{js:manager}:name==='expanded_ui'?{js:editorUI,message(command,kind,side){if(command==='open_editor'){editorUI.editorKind=kind;manager.selectedSide=side;editorUI.currentPage=kind==='audio'?3:2;}if(command==='page')editorUI.currentPage=kind;}}:object(name)};
 const controller={schema:{engine:[0,2,1],timbre:[0,1,0],drive_a:[0,1,0],b_depth:[0,1,0],long_release:[1,30000,0]},transitionPhase:'idle',currentPage:0,sceneA:null,sceneB:null,capture:()=>({...params}),workspace_prepare(id,bus,override){controller.prepared=[id,bus,override];c.workspace_ready('/isolated/session-current','','');},workspace_save_to(file,extra,bus,token){const document={format:'dual-oscillator/5',parameters:{...params},materials:JSON.parse(JSON.stringify(material)),workspace:JSON.parse(extra)};saves.push({file,document,bus,token});return 'controller-'+token;},readPresetText:f=>f.text,decodePreset:(data,file)=>({values:data.parameters,materials:data.materials,scenes:data.scenes||null}),panic(){object('play').value=0;controller.panics=(controller.panics||0)+1;},load_from(file){loads.push(file);if(failLoad)return;const doc=JSON.parse(files[file]);params={...doc.parameters};material=doc.materials;manager.assets.state=JSON.stringify(material);manager.assets.ux_serial++;controller.sceneA=doc.scenes?doc.scenes.a:null;controller.sceneB=doc.scenes?doc.scenes.b:null;},updatePage:n=>controller.currentPage=n};
 function MockDate(){const d=arguments.length?new Date(...arguments):new Date(time);this.getTime=()=>d.getTime();this.toISOString=()=>d.toISOString();}MockDate.parse=Date.parse;
 const c={jsarguments:['workspace_recovery.js',123,'/private/tmp/isolated-test-workspace'],Math,Number,String,isFinite,Date:MockDate,arrayfromargs:a=>Array.from(a),messnamed(...a){named.push(a);},Task:function(fn){this.valid=true;this.cancelled=false;this.schedule=ms=>{this.at=time+ms;queue.push(this);};this.cancel=()=>this.cancelled=true;this.freepeer=()=>this.valid=false;this.run=fn;},File:function(file){this.isopen=Object.hasOwn(files,file);this.text=files[file];this.close=()=>{};}};
 c.patcher={getnamed:name=>name==='controller'?{js:controller}:name==='expanded_engine'?{subpatcher:()=>editor}:object(name)};vm.createContext(c);vm.runInContext(fs.readFileSync(path.join(root,'workspace_recovery.js'),'utf8'),c);
 function advance(ms){const until=time+ms;for(let guard=0;guard<1000;guard++){queue.sort((a,b)=>a.at-b.at);const task=queue[0];if(!task||task.at>until)break;queue.shift();time=task.at;if(task.valid&&!task.cancelled)task.run();}time=until;}
 function complete(index=saves.length-1){const save=saves[index];files[save.file]=JSON.stringify(save.document);c.saved(save.token);return save;}
 function prior(extra={}){const file='/isolated/session-previous/autosave-a.json',document={format:'dual-oscillator/5',parameters:{engine:2,timbre:.27},materials:JSON.parse(JSON.stringify(material)),workspace:{format:'dual-oscillator-workspace/1',savedAt:'2026-11-26T12:00:00Z',drafts:{waves:{'1:0':{values:Array(128).fill(.3),revision:2}},partials:{'0:5':{values:[2,.3,.1,-.1],revision:1}}},selection:{side:1,frame:0,partial:5,editorPage:2,editorKind:'waves',parentPage:3,master:-24,view:1,sceneMorph:.4}},...extra};files[file]=JSON.stringify(document);c.workspace_ready('/isolated/session-current',file,document.workspace.savedAt);return document;}
 c.loadbang();advance(400);
 return{c,manager,controller,saves,loads,files,named,objects,editorUI,advance,complete,prior,setParam:(k,v)=>params[k]=v,removeParam:k=>delete params[k],setDrafts:d=>drafts=d,getDrafts:()=>drafts,setFailLoad:v=>failLoad=v};
}
function check(name,fn){fn();checks.push({name,passed:true});}
check('Fresh startup and navigation never arm autosave or overwrite prior recovery',()=>{
 const h=harness();assert.equal(h.controller.prepared[2],'/private/tmp/isolated-test-workspace');h.prior();h.editorUI.currentPage=2;h.manager.selectedSide=1;h.advance(6000);assert.equal(h.saves.length,0);assert.equal(h.c.armed,false);assert(h.c.previousPath.includes('previous'));
});
check('Sound changes and all draft maps auto-save after debounce; completion alone marks durability',()=>{
 const h=harness();h.setParam('timbre',.6);h.setDrafts({waves:{'0:0':{values:Array(128).fill(.2),revision:7}},partials:{'1:3':{values:[3,.2,.1,.4],revision:2}}});h.advance(1000);assert.equal(h.saves.length,0);h.advance(2000);assert.equal(h.saves.length,1);assert(h.c.inFlight);assert.equal(h.c.draftCount,2);const save=h.complete();assert.equal(save.document.workspace.drafts.waves['0:0'].revision,7);assert.equal(save.document.workspace.drafts.partials['1:3'].values[0],3);assert.equal(h.c.inFlight,null);assert.equal(h.c.dirty,false);
 h.setParam('timbre',.7);h.advance(3000);assert(h.saves.at(-1).file.endsWith('autosave-b.json'));
});
check('Manual recovery preserves the current workspace first, restores applied sound/drafts/selection, and remains stopped',()=>{
 const h=harness(),prior=h.prior();h.setDrafts({waves:{'0:3':{values:Array(128).fill(-.2),revision:90}},partials:{'1:7':{values:[4,.2,.1,.3],revision:91}}});h.objects.play={value:1,getvalueof(){return this.value;}};h.c.recover();assert.equal(h.loads.length,0);assert.equal(h.saves.length,1);assert.equal(h.saves[0].document.parameters.timbre,.5);assert(h.saves[0].document.workspace.drafts.waves['0:3']);h.complete();assert.equal(h.loads.length,1);h.advance(60);assert.equal(h.c.recovering,null);assert.equal(h.controller.capture().timbre,.27);assert.deepEqual(h.getDrafts(),prior.workspace.drafts);assert.equal(h.manager.selectedSide,1);assert.equal(h.manager.selectedPartial,5);assert.equal(h.editorUI.currentPage,2);assert.equal(h.controller.currentPage,3);assert.equal(h.objects.master.value,-24);assert.equal(h.objects.play.value,0);assert(h.c.lastStatus.includes('playback stopped'));
});
check('Native continuous-widget rounding completes the full stopped recovery including drafts and selection',()=>{
 const h=harness(),prior=h.prior({parameters:{engine:2,timbre:.27,drive_a:.03307086614173224,b_depth:.4861417322834643}});
 const load=h.controller.load_from;h.controller.load_from=file=>{load(file);h.setParam('drive_a',.03307086614173227);h.setParam('b_depth',.48614173228346436);};
 h.c.recover();h.complete();h.advance(60);
 assert(h.c.lastStatus.startsWith('Workspace recovered'),h.c.lastStatus);assert.equal(h.c.recovering,null);
 assert.equal(h.controller.capture().drive_a,.03307086614173227);assert.equal(h.controller.capture().b_depth,.48614173228346436);
 assert.deepEqual(h.getDrafts(),prior.workspace.drafts);assert.equal(h.manager.selectedSide,1);assert.equal(h.manager.selectedPartial,5);
 assert.equal(h.editorUI.currentPage,2);assert.equal(h.controller.currentPage,3);assert.equal(h.objects.master.value,-24);
 assert.equal(h.objects.view.value,1);assert.equal(h.objects.scene_morph.value,.4);assert.equal(h.objects.play.value,0);
 assert.equal(h.saves.length,1,'Current workspace is preserved before recovery, without setter retries.');
});
check('Recovery rejects meaningful drift, integer drift, missing/nonfinite/nonnumeric and unknown values',()=>{
 const cases=[
  ['meaningful continuous change',{},h=>h.setParam('timbre',.27000001)],
  ['integer one-step drift',{},h=>h.setParam('engine',1)],
  ['integer tiny drift',{},h=>h.setParam('engine',1.9999999999999998)],
  ['missing current field',{},h=>h.removeParam('timbre')],
  ['NaN',{},h=>h.setParam('timbre',NaN)],['Infinity',{},h=>h.setParam('timbre',Infinity)],
  ['numeric string',{},h=>h.setParam('timbre','0.27')],
  ['both numeric strings',{parameters:{engine:2,timbre:'0.27'}},()=>{}],
  ['unknown exact key',{parameters:{engine:2,timbre:.27,unknown_control:.5}},()=>{}],
  ['below bound by the smallest double',{parameters:{engine:2,timbre:0}},h=>h.setParam('timbre',-Number.MIN_VALUE)],
  ['above bound by one double',{parameters:{engine:2,timbre:1}},h=>h.setParam('timbre',1.0000000000000002)],
 ];
 for(const [name,extra,change] of cases){
  const h=harness();h.prior(extra);const load=h.controller.load_from;h.controller.load_from=file=>{load(file);change(h);};
  h.c.recover();h.complete();h.advance(60);
  assert(h.c.lastStatus.startsWith('Workspace recovery incomplete'),name+': '+h.c.lastStatus);
  assert.equal(h.manager.selectedSide,0,name);assert.equal(h.manager.selectedPartial,0,name);assert.equal(h.objects.master.value,-18,name);
  assert.equal(h.objects.play.value,0,name);assert.equal(h.saves.length,1,name+' preserves pre-recovery state');
 }
});
check('Continuous comparison scales to large controls but keeps integer and schema contracts strict',()=>{
 const h=harness(),same=(key,a,b)=>h.c.parameterRestored(h.controller,key,a,b);
 assert(same('long_release',20000,20000.000000000004));assert(!same('long_release',20000,20000.00000001));
 assert(same('timbre',0,0));assert(same('timbre',1,1));assert(!same('timbre',0,NaN));assert(!same('timbre',Infinity,Infinity));
 assert(!same('engine',1.0000000000000002,1));assert(!same('engine',1.5,1.5));assert(!same('unknown_control',.5,.5));
 assert(!same('timbre',.5,undefined));assert(!same('timbre',null,null));assert(!same('timbre',new Number(.5),.5));
});
check('Tiny scene or material changes still fail exact integrity checks before restoring workspace extras',()=>{
 for(const kind of ['scene','material']){
  const h=harness(),prior=h.prior({scenes:{a:{engine:0,timbre:.5},b:{engine:2,timbre:.27}}});
  const load=h.controller.load_from;h.controller.load_from=file=>{
   load(file);
   if(kind==='scene')h.controller.sceneA.timbre=.5000000000000001;
   else h.manager.assets.snapshot=()=>{const changed=JSON.parse(JSON.stringify(prior.materials));changed.sides[0].frames[0][0]=.10000000000000002;return JSON.stringify(changed);};
  };
  h.c.recover();h.complete();h.advance(60);
  assert(h.c.lastStatus.includes(kind==='scene'?'saved scenes':'saved material'),kind+': '+h.c.lastStatus);
  assert(h.c.lastStatus.startsWith('Workspace recovery incomplete'));assert.equal(h.manager.selectedSide,0);assert.equal(h.objects.master.value,-18);assert.equal(h.objects.play.value,0);
 }
});
check('New edits or failed preservation cancel recovery before any saved sound is loaded',()=>{
 const h=harness();h.prior();h.c.recover();h.setParam('timbre',.9);h.complete();assert.equal(h.loads.length,0);assert(h.c.lastStatus.includes('newer edits'));
 const j=harness();j.prior();j.c.recover();j.c.failed(j.saves[0].token,'disk full');assert.equal(j.loads.length,0);assert(j.c.lastStatus.includes('could not be preserved'));
});
check('Malformed recovered drafts are rejected before the current workspace or playback is changed',()=>{
 const h=harness(),doc=h.prior();doc.workspace.drafts.waves['0:0']={values:Array(128).fill(NaN)};h.files[h.c.previousPath]=JSON.stringify(doc);h.c.recover();assert.equal(h.saves.length,0);assert.equal(h.loads.length,0);assert.equal(h.controller.panics||0,0);
});
check('Close stages the latest draft snapshot, including edits newer than an in-flight autosave, in a separate slot',()=>{
 const h=harness();h.c.save();h.setDrafts({waves:{'1:0':{values:Array(128).fill(.4),revision:8}},partials:{}});assert.equal(h.c.flush_on_close(),true);assert.equal(h.saves.length,2);assert.notEqual(h.saves[0].file,h.saves[1].file);assert.equal(h.saves[1].document.workspace.drafts.waves['1:0'].revision,8);
 const fresh=harness();assert.equal(fresh.c.flush_on_close(),false);assert.equal(fresh.saves.length,0);
});
check('Material completion that leaves applied state unchanged does not arm recovery',()=>{
 const h=harness();h.manager.assets.ux_serial++;h.advance(3000);assert.equal(h.c.armed,false);assert.equal(h.saves.length,0);h.manager.assets.state='changed applied state';h.manager.assets.ux_serial++;h.advance(3000);assert.equal(h.saves.length,1);
});
check('Master volume is a sound edit and arms recovery even before other edits',()=>{
 const h=harness();h.objects.master.value=-30;h.advance(3000);assert.equal(h.saves.length,1);assert.equal(h.saves[0].document.workspace.selection.master,-30);
});
check('Unfinished phrase text participates in autosave and complete workspace recovery',()=>{
 const h=harness();let phrase={version:1,text:'unfinished custom phrase',dirty:true};
 h.controller.speech_phrase_workspace_state=()=>({...phrase});h.controller.speech_phrase_restore_workspace=value=>{phrase=value?{...value}:{version:1,text:'Analog Filter',dirty:false};};
 h.advance(3000);assert.equal(h.saves.length,1);assert.equal(h.saves[0].document.workspace.speechPhrase.text,'unfinished custom phrase');assert.equal(h.c.draftCount,1);h.complete();
 const prior=h.prior();prior.workspace.speechPhrase={version:1,text:'Red unfinished',dirty:true};h.files['/isolated/session-previous/autosave-a.json']=JSON.stringify(prior);
 h.c.recover();h.complete();h.advance(60);assert.equal(phrase.text,'Red unfinished');assert.equal(phrase.dirty,true);assert.equal(h.c.draftCount,3);assert.equal(h.objects.play.value,0);
});
check('Malformed phrase drafts are rejected before preservation or sound loading',()=>{
 const h=harness(),prior=h.prior();prior.workspace.speechPhrase={version:1,text:'x'.repeat(513),dirty:true};h.files['/isolated/session-previous/autosave-a.json']=JSON.stringify(prior);
 h.c.recover();assert.equal(h.saves.length,0);assert.equal(h.loads.length,0);assert(h.c.lastStatus.includes('could not start'));
});
check('Panel/Perform navigation is independent of all six retained waveform views and restores without playback',()=>{
 for(const panelView of [undefined,0,1]){
  const h=harness(),prior=h.prior();prior.workspace.selection.view=5;
  if(panelView!==undefined)prior.workspace.selection.panelView=panelView;
  h.files['/isolated/session-previous/autosave-a.json']=JSON.stringify(prior);
  h.controller.panelView=1;h.controller.panel_view=n=>h.controller.panelView=n;
  h.c.recover();h.complete();h.advance(60);
  assert(h.c.lastStatus.startsWith('Workspace recovered'),h.c.lastStatus);
  assert.equal(h.objects.view.value,5);assert.equal(h.controller.panelView,panelView||0);assert.equal(h.objects.play.value,0);
 }
 const h=harness();h.controller.panelView=1;h.c.checkpoint(true,null);
 assert.equal(h.saves.at(-1).document.workspace.selection.panelView,1);
 assert.equal(h.saves.at(-1).document.workspace.selection.view,0);
});
check('Invalid optional panel navigation is rejected while old workspaces remain valid',()=>{
 for(const bad of [-1,2,.5,'1',NaN,null]){
  const h=harness(),prior=h.prior();prior.workspace.selection.panelView=bad;
  h.c.extrasJSON=JSON.stringify(prior.workspace);
  assert.throws(()=>vm.runInContext('validateExtras(JSON.parse(extrasJSON))',h.c),/panel view/);
 }
 const h=harness();h.prior();h.controller.panelView=1;h.advance(6000);
 assert.equal(h.saves.length,0,'Navigation alone must not arm autosave');
});
fs.writeFileSync(path.join(root,'verification_workspace_recovery.json'),JSON.stringify({status:'passed',scope:'Deterministic Max service callbacks, debounce, preservation and manual recovery; filesystem transaction and native integration verified separately.',checks,checks_passed:checks.length},null,2)+'\n');console.log(JSON.stringify({workspace_recovery_groups:checks.length,passed:true}));
