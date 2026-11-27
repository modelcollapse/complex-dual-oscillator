/* Controller/UI graph verification. Does not run native fzero~ or Max. */
const fs=require('fs'),path=require('path'),vm=require('vm'),assert=require('assert'),crypto=require('crypto');
const root=path.resolve(__dirname,'..');
let clock=1000,objects={},tasks=[];
function obj(name){return objects[name]||(objects[name]={messages:[],message(...a){this.messages.push(a);this[a[0]]=a.length===2?a[1]:a.slice(1);}});}
function MockDate(){this.getTime=()=>clock;}
function Task(fn,scope){this.fn=fn;this.scope=scope;this.valid=true;this.running=false;this.repeat=()=>{this.running=true;};this.cancel=()=>{this.running=false;};this.freepeer=()=>{this.valid=false;};tasks.push(this);}
let context={patcher:{getnamed:obj},jsarguments:['monitor.js','test'],messnamed(){},Task,Date:MockDate,Math,JSON,Number,String,isFinite,post(){},outlet(){},arrayfromargs:a=>Array.prototype.slice.call(a)};
vm.createContext(context);vm.runInContext(fs.readFileSync(path.join(root,'monitor.js'),'utf8'),context);
const checks=[];function check(name,fn){fn();checks.push({name,passed:true});}
function levels(counter=1){context.levels(.353553,.353553,.5,.5,.353553,.353553,.5,.5,.1,-.1,0,0,counter,0);}
check('frequency is measured and note names/reference use correct tuning',()=>{
  context.init();levels(10);context.amplitude(.1);
  for(let i=0;i<5;i++)context.pitch(440);
  assert.strictEqual(obj('tuner_note').set,'A4');assert.strictEqual(obj('tuner_frequency').set,'440.0 Hz');assert.strictEqual(obj('tuner_cents').set,'+0.0 cents');
  context.pitch(261.6255653);assert.strictEqual(obj('tuner_note').set,'C4');
  context.reference(432);context.pitch(432);assert.strictEqual(obj('tuner_cents').set,'+0.0 cents');
  context.reference(440);context.pitch(432);assert.ok(obj('tuner_cents').set.startsWith('-31.8'));
  context.expected(220);assert.ok(obj('expected_pitch').set.startsWith('Played base: 220.00 Hz'));assert.strictEqual(obj('tuner_frequency').set,'432.0 Hz');
});
check('stability requires sufficient level and changing tones do not claim stable',()=>{
  context.source(0);clock+=200;levels(20);context.amplitude(.001);
  for(let i=0;i<6;i++)context.pitch(440);assert.ok(obj('tuner_status').set.startsWith('Changing'));
  context.amplitude(.1);for(let i=0;i<6;i++)context.pitch(440);assert.ok(obj('tuner_status').set.startsWith('Stable'));
  context.pitch(450);assert.ok(obj('tuner_status').set.startsWith('Changing'));
});
check('stale pitch and DSP stop cannot leave a live-looking estimate',()=>{
  clock+=400;levels(30);context.tick();assert.strictEqual(obj('tuner_note').set,'—');assert.ok(obj('tuner_status').set.startsWith('No reliable'));
  context.pitch(440);clock+=310;context.tick();assert.strictEqual(obj('tuner_note').set,'—');assert.ok(obj('tuner_status').set.startsWith('Audio is stopped'));
});
check('source changes flush old analysis before accepting new pitch',()=>{
  context.source(2);context.pitch(440);assert.strictEqual(obj('tuner_note').set,'—');
  clock+=181;levels(40);context.amplitude(.1);context.pitch(220);assert.strictEqual(obj('tuner_note').set,'A3');
});
check('numeric meters label RMS, sample peaks, DC, and guard sample counts',()=>{
  context.levels(.353553,.353553,.5,.5,.6,.6,1.2,1.1,.1,-.1,100,0,50,0);
  assert.strictEqual(obj('output_rms_l').set,'-9.0 dBFS');assert.strictEqual(obj('peak_l').set,'-6.0 dBFS');assert.strictEqual(obj('dc_l').set,'0.10000');
  assert.strictEqual(obj('clips_l').set,'GUARD HIT · 100');assert.ok(obj('meter_status').set.includes('clipped samples'));
  context.levels(0,0,0,0,0,0,0,0,0,0,0,0,60,3);assert.ok(obj('meter_status').set.startsWith('Non-finite'));
});
check('measurement tasks clean up on reload/deletion',()=>{
  const old=context.tickTask;context.init();assert.strictEqual(old.running,false);assert.strictEqual(old.valid,false);
  const next=context.tickTask;context.notifydeleted();assert.strictEqual(next.running,false);assert.strictEqual(next.valid,false);
});
check('serialized graph preserves actual output measurement and correct fzero outlets',()=>{
  const p=JSON.parse(fs.readFileSync(path.join(root,'Monitor.maxpat'),'utf8')).patcher;
  const boxes=p.boxes.map(x=>x.box),byId=Object.fromEntries(boxes.map(b=>[b.id,b]));
  const named=n=>boxes.find(b=>b.varname===n),lines=p.lines.map(x=>x.patchline);
  const native=n=>boxes.find(b=>b.text===n);
  const inlets=boxes.filter(b=>b.maxclass==='inlet').sort((a,b)=>a.patching_rect[0]-b.patching_rect[0]);assert.strictEqual(inlets.length,8);
  const connected=(s,d,so=0,di=0)=>lines.some(l=>l.source[0]===s&&l.source[1]===so&&l.destination[0]===d&&l.destination[1]===di);
  for(let i=0;i<4;i++)assert(connected(inlets[i].id,named('monitor_dsp').id,0,i));
  assert(connected(named('pitch_estimator').id,native('prepend pitch').id,0,0));assert(connected(named('pitch_estimator').id,native('prepend amplitude').id,1,0));
  assert(connected(inlets[0].id,named('output_meter_l').id));assert(connected(inlets[1].id,named('output_meter_r').id));
  for(const l of lines){assert(byId[l.source[0]]);assert(byId[l.destination[0]]);assert(l.source[1]<byId[l.source[0]].numoutlets);assert(l.destination[1]<byId[l.destination[0]].numinlets);}
  for(const b of boxes.filter(b=>b.presentation)){const[x,y,w,h]=b.presentation_rect;assert(x>=0&&y>=0&&x+w<=900&&y+h<=650,b.varname||b.text);}
});
const digest=f=>crypto.createHash('sha256').update(fs.readFileSync(path.join(root,f))).digest('hex');
fs.writeFileSync(path.join(root,'verification_monitor_ui.json'),JSON.stringify({verification:'mocked controller and serialized patch graph; native fzero~ not run',source_sha256:{'monitor.js':digest('monitor.js'),'Monitor.maxpat':digest('Monitor.maxpat')},checks},null,2)+'\n');
console.log(JSON.stringify({monitor_ui_groups:checks.length,passed:true}));
