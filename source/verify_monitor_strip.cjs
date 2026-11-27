/* Two UI views share one mocked native measurement owner; no Max execution. */
const fs=require('node:fs'),path=require('node:path'),vm=require('node:vm'),assert=require('node:assert/strict'),crypto=require('node:crypto');
const root=path.resolve(__dirname,'..'),checks=[];
const check=(name,fn)=>{fn();checks.push({name,passed:true});};
const listeners={},events=[];let clock=1000;
function bus(name,...args){events.push([name,...args]);for(const fn of listeners[name]||[])fn(...args);assert(events.length<10000,'Feedback loop');}
function listen(name,fn){(listeners[name]||(listeners[name]=[])).push(fn);}
function mock(file,id){
 const objects={},tasks=[];let c;
 function obj(name){return objects[name]||(objects[name]={messages:[],callback:null,message(...args){this.messages.push(args);this[args[0]]=args.length===2?args[1]:args.slice(1);if(args[0]!=='set'&&(args[0]==='int'||args[0]==='float')&&this.callback)this.callback(args[1]);}});}
 function Task(fn,scope){this.fn=fn;this.scope=scope;this.valid=true;this.running=false;this.repeat=()=>{this.running=true;};this.schedule=n=>{this.running=true;this.delay=n;};this.cancel=()=>{this.running=false;};this.freepeer=()=>{this.valid=false;};tasks.push(this);}
 function Date(){this.getTime=()=>clock;}
 c={patcher:{getnamed:obj},jsarguments:[file,id],messnamed:bus,Task,Date,Math,JSON,Number,String,isFinite,arrayfromargs:a=>Array.prototype.slice.call(a),post(){},outlet(){}};
 vm.createContext(c);vm.runInContext(fs.readFileSync(path.join(root,file),'utf8'),c);
 return {c,obj,tasks,objects};
}
function pair(id){
 const owner=mock('monitor.js',id),strip=mock('monitor_strip.js',id);let resets=0,opens=0;
 owner.obj('tuner_source').callback=v=>owner.c.source(v);
 strip.obj('tuner_source').callback=v=>strip.c.source(v);
 listen(id+'-monitor-display',(selector,...args)=>strip.c[selector](...args));
 listen(id+'-monitor-command',(command,value)=>{
  if(command==='source')owner.obj('tuner_source').message('int',value);
  if(command==='reset'){resets++;owner.c.reset();}
  if(command==='snapshot')owner.c.snapshot();
 });
 listen(id+'-monitor-open',()=>opens++);
 return {owner,strip,get resets(){return resets;},get opens(){return opens;}};
}
const p=pair('first');
function levels(owner,n=1,clipsL=0,clipsR=0){owner.c.levels(.353553,.25,.5,.4,.353553,.25,.5,.4,.1,-.1,clipsL,clipsR,n,0);}
check('the embedded view receives measured pitch, RMS and summed guard samples from one owner',()=>{
 p.owner.c.init();p.strip.c.init();levels(p.owner,1,12,3);p.owner.c.amplitude(.1);p.owner.c.pitch(440);
 for(const name of ['tuner_note','tuner_frequency','tuner_cents','output_rms_l','output_rms_r'])assert.equal(p.strip.obj(name).set,p.owner.obj(name).set,name);
 assert.equal(p.strip.obj('tuner_note').set,'A4');assert.equal(p.strip.obj('guard_status').set,'Guard: 15 samples');
 assert.equal(p.strip.obj('reference_label').set,'A4 = 440.0 Hz');
});
check('source changes use the owner selector once and reflected set messages never echo',()=>{
 const before=events.length;p.strip.c.source(4);
 assert.equal(p.owner.c.selectedSource,4);assert.equal(p.owner.obj('tuner_source').int,4);assert.equal(p.strip.obj('tuner_source').set,4);
 assert.equal(events.slice(before).filter(e=>e[0]==='first-monitor-command'&&e[1]==='source').length,1);
 assert.equal(p.strip.obj('tuner_note').set,'—');
 p.owner.c.source(2);assert.equal(p.strip.obj('tuner_source').set,2);
 assert.equal(events.slice(before).filter(e=>e[0]==='first-monitor-command'&&e[1]==='source').length,1);
 p.owner.c.reference(432);assert.equal(p.strip.obj('reference_label').set,'A4 = 432.0 Hz');
});
check('snapshot restores a late view including unchanged values and source/reference state',()=>{
 clock+=200;levels(p.owner,2);p.owner.c.amplitude(.1);p.owner.c.pitch(432);
 p.strip.obj('tuner_frequency').set='missing';p.strip.obj('tuner_source').set=-1;
 p.strip.c.init();assert.equal(p.strip.obj('tuner_frequency').set,'432.0 Hz');assert.equal(p.strip.obj('tuner_source').set,2);
 const task=p.strip.c.snapshotTask;task.fn.call(task.scope);assert.equal(task.valid,false);assert.equal(p.strip.c.snapshotTask,null);
});
check('stopped DSP and stale pitch clear the embedded pitch instead of leaving a live-looking reading',()=>{
 clock+=310;p.owner.c.tick();assert.equal(p.strip.obj('tuner_note').set,'—');assert.equal(p.strip.obj('tuner_status').set,'Audio stopped');
 clock+=100;levels(p.owner,3);p.owner.c.tick();assert.equal(p.strip.obj('tuner_status').set,'No estimate');
});
check('details and reset use scoped commands and independent instruments remain isolated',()=>{
 const q=pair('second');q.owner.c.init();q.strip.c.init();
 p.strip.c.details();p.strip.c.reset();assert.equal(p.opens,1);assert.equal(p.resets,1);assert.equal(q.opens,0);assert.equal(q.resets,0);
 assert.equal(p.strip.obj('guard_status').set,'Resetting guard');
 p.owner.c.source(5);assert.equal(p.strip.obj('tuner_source').set,5);assert.equal(q.strip.obj('tuner_source').set,0);
});
check('delayed view initialization is canceled safely on reload and deletion',()=>{
 p.strip.c.init();const old=p.strip.c.snapshotTask;p.strip.c.init();const current=p.strip.c.snapshotTask;
 assert.equal(old.valid,false);old.fn.call(old.scope);assert.equal(p.strip.c.snapshotTask,current);assert.equal(current.valid,true);
 p.strip.c.notifydeleted();assert.equal(current.valid,false);assert.equal(p.strip.c.snapshotTask,null);const before=events.length;
 current.fn.call(current.scope);assert.equal(events.length,before);
});
check('the strip is passive, has nonoverlapping controls, and routes commands to one existing measurement engine',()=>{
 const load=f=>JSON.parse(fs.readFileSync(path.join(root,f),'utf8')).patcher;
 const strip=load('Monitor_Strip.maxpat'),owner=load('Monitor.maxpat'),boxes=strip.boxes.map(e=>e.box),ob=owner.boxes.map(e=>e.box);
 assert.equal(boxes.filter(b=>b.maxclass==='inlet').length,2);assert.equal(boxes.filter(b=>b.maxclass==='outlet').length,0);
 assert.equal(boxes.filter(b=>/^(fzero~|gen~|buffer~|record~|dac~)/.test(b.text||'')).length,0);
 assert.equal(ob.filter(b=>/^fzero~/.test(b.text||'')).length,1);assert.equal(ob.filter(b=>b.text==='gen~ monitor_core').length,1);
 const lines=strip.lines.map(e=>e.patchline),byid=Object.fromEntries(boxes.map(b=>[b.id,b]));
 for(const b of boxes.filter(b=>b.maxclass==='inlet')){const taps=lines.filter(l=>l.source[0]===b.id);assert.equal(taps.length,1);assert.equal(byid[taps[0].destination[0]].maxclass,'meter~');}
 const ui=boxes.filter(b=>b.presentation&&!b.background);
 for(const b of ui){const[x,y,w,h]=b.presentation_rect;assert(x>=0&&y>=0&&x+w<=730&&y+h<=90,b.varname||b.text);}
 for(let i=0;i<ui.length;i++)for(let j=i+1;j<ui.length;j++){
  const[x,y,w,h]=ui[i].presentation_rect,[a,b,c,d]=ui[j].presentation_rect;
  assert(!(x<a+c&&x+w>a&&y<b+d&&y+h>b),'overlap '+(ui[i].varname||ui[i].text)+' / '+(ui[j].varname||ui[j].text));
 }
 for(const patch of [strip,owner]){const all=Object.fromEntries(patch.boxes.map(e=>[e.box.id,e.box]));for(const{patchline:l}of patch.lines){assert(all[l.source[0]]&&all[l.destination[0]]);assert(l.source[1]<all[l.source[0]].numoutlets);assert(l.destination[1]<all[l.destination[0]].numinlets);}}
 const route=ob.find(b=>b.varname==='monitor_remote_route'),source=ob.find(b=>b.varname==='tuner_source'),ol=owner.lines.map(e=>e.patchline);
 assert(ol.some(l=>l.source[0]===route.id&&l.source[1]===0&&l.destination[0]===source.id));
 assert.equal(ol.filter(l=>l.source[0]===route.id&&l.source[1]===1).length,2);
 assert.equal(ol.filter(l=>l.source[0]===route.id&&l.source[1]===2).length,1);
});
const hash=f=>crypto.createHash('sha256').update(fs.readFileSync(path.join(root,f))).digest('hex');
const files=['monitor.js','Monitor.maxpat','monitor_strip.js','Monitor_Strip.maxpat'];
fs.writeFileSync(path.join(root,'verification_monitor_strip.json'),JSON.stringify({status:'passed',scope:'Deterministic mocked Max controllers and serialized graph; native UI and audio not executed',source_sha256:Object.fromEntries(files.map(f=>[f,hash(f)])),checks},null,2)+'\n');
console.log(JSON.stringify({monitor_strip_groups:checks.length,passed:true}));
