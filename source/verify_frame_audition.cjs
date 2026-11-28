'use strict';
const fs=require('node:fs'),path=require('node:path'),vm=require('node:vm'),assert=require('node:assert/strict');
const root=path.resolve(__dirname,'..'),checks=[];
function harness(){
 let time=0,queue=[],events=[],named=[],drafts={waves:{},partials:{}},buffers={};
 const sound={engine:0,mode:2,x_a_model:0,x_b_model:8,x_a_position:.75,x_b_row:.65,x_b_column:.2,x_mix:.3};
 const manager={initialized:true,assets:{busy:0},material:{sides:[0,1].map(s=>({frames:Array.from({length:8},(_,f)=>Array(2048).fill((s+1)*(f+1)/20))}))},draft_snapshot:()=>JSON.stringify(drafts),normalizeWave:a=>a,resampleCycle:(a,n)=>Array.from({length:n},(_,i)=>a[Math.floor(i*a.length/n)]),spectrumOf:a=>a,mipFromSpectrum:(a,limit)=>a.slice()};
 let playing=1,resume=0,reservation=null;
 const controller={transitionPhase:'idle',audition_prepare(t){events.push(['prepare',t]);reservation=String(t);resume=playing;playing=0;return true;},audition_start(t,s){events.push(['start',t,s]);if(reservation!==String(t))return false;playing=1;return true;},audition_finish(t){events.push(['finish',t]);if(reservation===String(t)){reservation=null;playing=resume;}},audition_cancel(){events.push(['cancel']);reservation=null;playing=0;}};
 const c={jsarguments:['frame_audition.js',123],JSON,Number,String,Math,Object,isFinite,arrayfromargs:a=>Array.from(a),messnamed(...a){named.push(a);},Buffer:function(name){const b=buffers[name]||(buffers[name]={samples:[],writes:[]});this.send=(...a)=>b.writes.push(a);this.poke=(channel,start,a)=>{b.writes.push(['poke',channel,start,a.length]);for(let i=0;i<a.length;i++)b.samples[start+i]=a[i];};},Task:function(fn){this.valid=true;this.cancelled=false;this.schedule=ms=>{this.at=time+ms;queue.push(this);};this.cancel=()=>this.cancelled=true;this.freepeer=()=>this.valid=false;this.run=fn;}};
 c.patcher={getnamed:name=>name==='controller'?{js:controller}:name==='expanded_engine'?{subpatcher:()=>({getnamed:()=>({js:manager})})}:null};vm.createContext(c);vm.runInContext(fs.readFileSync(path.join(root,'frame_audition.js'),'utf8'),c);
 function advance(ms){const until=time+ms;for(let guard=0;guard<1000;guard++){queue.sort((a,b)=>a.at-b.at);const task=queue[0];if(!task||task.at>until)break;queue.shift();time=task.at;if(task.valid&&!task.cancelled)task.run();}time=until;}
 return{c,manager,controller,events,named,drafts,buffers,sound,advance,get playing(){return playing;},setPlaying:n=>playing=n};
}
function check(name,fn){fn();checks.push({name,passed:true});}
check('B selected frame overrides inactive source only after all eleven mips are ready, without editing sound or material',()=>{
 const h=harness(),before=JSON.stringify([h.sound,h.manager.material]);h.c.preview(1,5);assert.equal(h.c.preparing,true);h.advance(10);assert(!h.events.some(e=>e[0]==='start'));h.advance(1);assert.equal(h.c.active,true);assert.deepEqual(h.events.at(-1).slice(0,1),['start']);assert.equal(h.events.at(-1)[2],1);
 const b=h.buffers['123-auditionWT'];assert.equal(b.samples.length,22528);assert.equal(b.writes.filter(e=>e[0]==='poke').length,11);assert(b.samples.every(x=>Math.abs(x-.6)<1e-12));assert.equal(JSON.stringify([h.sound,h.manager.material]),before);
 h.advance(3000);assert.equal(h.c.active,false);assert.equal(h.playing,1);assert.equal(h.events.at(-1)[0],'finish');
});
check('Unfinished drawing auditions from its draft without applying, discarding or adding history',()=>{
 const h=harness();h.drafts.waves['1:7']={values:Array(128).fill(.23),revision:4};const before=JSON.stringify(h.drafts),applied=JSON.stringify(h.manager.material);h.c.preview(1,7);h.advance(11);assert.equal(h.c.previewDraft,true);assert(h.buffers['123-auditionWT'].samples.every(v=>v===.23));h.advance(3000);assert.equal(JSON.stringify(h.drafts),before);assert.equal(JSON.stringify(h.manager.material),applied);
});
check('Stop during preparation prevents start and delayed finish; stop during playback never resumes',()=>{
 for(const during of [3,20]){const h=harness();h.c.preview(0,0);h.advance(during);h.c.stop();const count=h.events.length;h.advance(4000);assert.equal(h.playing,0);assert.equal(h.c.active,false);assert.equal(h.events.length,count);if(during<11)assert(!h.events.some(e=>e[0]==='start'));}
});
check('Panic, material update and sound change cancellation invalidate all pending preview work',()=>{
 for(const delay of [4,15])for(const reason of ['panic','materials changed','sound edited']){const h=harness();h.c.preview(1,3);h.advance(delay);h.controller.audition_cancel();h.c.cancelled(h.c.token,reason);const count=h.events.length;h.advance(5000);assert.equal(h.playing,0);assert.equal(h.events.length,count);assert.equal(h.c.active||h.c.preparing,false);}
});
check('Original stopped transport remains stopped after a normal preview; invalid and busy selections cannot start',()=>{
 const h=harness();h.setPlaying(0);h.c.preview(0,0);h.advance(3011);assert.equal(h.playing,0);const n=h.events.length;for(const frame of [-1,8,1.5,NaN])h.c.preview(0,frame);h.manager.assets.busy=1;h.c.preview(0,0);assert.equal(h.events.length,n);
});
fs.writeFileSync(path.join(root,'verification_frame_audition.json'),JSON.stringify({status:'passed',scope:'Deterministic mocked Max service lifecycle, draft selection and complete mip preparation; native DSP is verified separately.',checks,checks_passed:checks.length},null,2)+'\n');console.log(JSON.stringify({frame_audition_groups:checks.length,passed:true}));
