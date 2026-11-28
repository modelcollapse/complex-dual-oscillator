/* Deterministic material/recording soak test. Native Max decoding and record~
 * are mocked; the delivered material math, state and UI controllers execute.
 * Reuses the shipped harness definitions without running or copying their tests.
 */
const fs=require('node:fs'),path=require('node:path');
const Module=require('node:module'),assert=require('node:assert/strict'),crypto=require('node:crypto');
const portableMaterial=require('./material_bundle_fixture.cjs');
const root=path.resolve(__dirname,'..'),seed=0x51a7e202,start=Date.now();
const checks=[],counts={material_edits:0,busy_rejections:0,table_imports:0,invalid_inputs:0,
  source_imports:0,recording_transactions:0,portable_restores:0,failed_restores:0,
  decoder_timeouts:0,quarantine_rejections:0,ui_record_cycles:0};
let randomState=seed;
const random=()=>{randomState^=randomState<<13;randomState^=randomState>>>17;randomState^=randomState<<5;return(randomState>>>0)/4294967296;};
const plain=x=>JSON.parse(JSON.stringify(x));
const near=(a,b,t=1e-7)=>assert(Math.abs(a-b)<=t,`${a} != ${b}`);
function loadHarness(file,marker,exportName,instrument){
  const filename=path.join(__dirname,file),source=fs.readFileSync(filename,'utf8'),end=source.indexOf(marker);
  assert(end>0,'Harness boundary missing: '+file);
  let code=source.slice(0,end);if(instrument)code=instrument(code);
  const m=new Module(filename,module);m.filename=filename;m.paths=Module._nodeModulePaths(__dirname);
  m._compile(code+'\nmodule.exports={'+exportName+'};\n',filename);return m.exports[exportName];
}
const environment=loadHarness('verify_materials.cjs','const e=environment(),c=e.context;','environment',
  s=>s.replace('return {context,advance,flush,events,','return {tasks,context,advance,flush,events,'));
const uiHarness=loadHarness('verify_expanded_ui.cjs','function check(name,fn)','harness');
function run(name,fn){const at=Date.now(),detail=fn()||{};checks.push({name,passed:true,...detail});console.log(JSON.stringify({check:name,passed:true,elapsed_ms:Date.now()-at}));}
function initialized(){const e=environment();e.context.init();e.flush();return e;}
function playable(e){return Object.fromEntries(['sourceA','sourceB'].map(k=>[k,e.buffers['1234-'+k].channels[0].slice()]));}
function samePlayable(e,before){for(const k of Object.keys(before))assert.deepEqual(e.buffers['1234-'+k].channels[0],before[k],k);}
function idle(e){assert.equal(e.globals.dualosc_assets_1234.busy,0);assert.equal(e.context.pendingRead,null);assert.equal(e.context.operation,null);assert(!e.tasks.some(t=>t.scope&&t.valid),'A native material Task remained live');}
let failure=null;
try{
run('Repeated partial and waveform edits reject competing work and preserve Gen spectra',()=>{
  const e=initialized(),c=e.context,sourceBefore=playable(e);
  // Keep ordinary edit cycles small; full bank dimensions have their own boundary group.
  for(let s=0;s<2;s++){c.select_side(s);c.frame_count(2);e.flush();}
  for(let i=0;i<120;i++){
    const side=i%2,letter=side?'B':'A';c.select_side(side);c.select_frame(i%2);
    const at=e.events.length,slot=i%512,spectrum=0.1+(i%100)/100;
    e.buffers['1234-spectral'+letter].channels[0][slot]=spectrum;
    if(i%12===0)c.draw_points(...Array.from({length:128},(_,j)=>Math.sin(2*Math.PI*j/128)+.2*Math.cos(2*Math.PI*3*j/128)));
    else if(i%12===1)c.generate(i%3,random(),random());
    else if(i%12===2)c.move_frame(i%2,i%2?-1:1);
    else c.set_partial(i%32,.0625+63.9375*random(),random(),random(),2*random()-1);
    counts.material_edits++;
    assert.equal(e.globals.dualosc_assets_1234.busy,1);assert.throws(()=>c.snapshot(),/Wait/);
    const generation=c.generation;c.frame_count(32);assert.equal(c.generation,generation);counts.busy_rejections++;
    e.advance(59);assert(!e.events.slice(at).some(x=>x.type==='poke'),'Playable material was written before the mute interval');
    e.flush();idle(e);near(plain(c.material).sides[side].spectra[slot],spectrum);
    const sends=e.events.slice(at).filter(x=>x.type==='send'&&x.values[0]==='x_ready');
    assert.deepEqual(sends.map(x=>x.values[1]),[0,1]);
    samePlayable(e,sourceBefore);e.events.length=0;
  }
  return {completed_edits:120,rejected_competing_edits:120,live_native_tasks:0};
});
run('Wavetable frame/count boundaries and exact-shape import validation',()=>{
  const e=initialized(),c=e.context;
  for(const [size,count] of [[16,1],[16,32],[16384,1],[16384,32]]){
    e.ui.mat_import_size=size;e.ui.mat_import_frames=count;
    const file='/table-'+size+'-'+count+'.wav';e.files[file]={audio:{sr:48000,channels:[Array.from({length:size*count},(_,i)=>.7*Math.sin(2*Math.PI*(i%size)/size))]}};
    c.import_table(file);e.flush();idle(e);counts.table_imports++;
    assert.equal(c.material.sides[0].frames.length,count);assert.equal(e.buffers['1234-wtA'].channels[0].length,11*32*2048);
    for(const wave of c.material.sides[0].frames){assert.equal(wave.length,2048);assert(wave.every(Number.isFinite));near(Math.max(...wave.map(Math.abs)),.95,1e-9);}
    const before=c.snapshot();e.ui.mat_import_frames=count===1?2:31;c.import_table(file);e.flush();
    assert.equal(c.snapshot(),before);counts.invalid_inputs++;
  }
  for(const bad of [-1,0,33,1.5,NaN,Infinity]){
    const before=c.snapshot();c.frame_count(bad);assert.equal(c.snapshot(),before);idle(e);counts.invalid_inputs++;
  }
  return {valid_layouts:4,maximum_input_samples_per_channel:16384*32,maximum_frames:32};
});
run('Corrupt metadata and malformed states cannot replace current playable material',()=>{
  const e=initialized(),c=e.context,before=c.snapshot(),audio=playable(e);
  const invalidFiles=[Buffer.alloc(0),Buffer.from('not a wave file'),Buffer.from('RIFF\x00\x00\x00\x00WAVE'),Buffer.alloc(50)];
  const valid='/template.wav';e.files[valid]={audio:{sr:48000,channels:[Array(32).fill(.2)]}};
  c.soundFileInfo(valid);const bytes=e.files[valid].bytes;
  const edits=[b=>b.writeUInt32LE(1,24),b=>b.writeUInt16LE(0,22),b=>b.writeUInt16LE(0,32),b=>b.writeUInt16LE(99,20),b=>b.writeUInt32LE(999999,40)];
  for(const edit of edits){const b=Buffer.from(bytes);edit(b);invalidFiles.push(b);}
  for(let i=0;i<invalidFiles.length;i++){e.files['/bad'+i+'.wav']=invalidFiles[i];c.source_file('/bad'+i+'.wav');e.flush();assert.equal(c.snapshot(),before);samePlayable(e,audio);idle(e);counts.invalid_inputs++;}
  const mutations=[
    d=>d.sides[0].frames[0].pop(),d=>d.sides[0].frames[0][0]=3,
    d=>d.sides[0].partials[0][0]=0,d=>d.sides[0].partials[0][1]=2,
    d=>d.sides[0].partials[0][2]=-1,d=>d.sides[0].partials[0][3]=2,
    d=>d.sides[0].spectra[0]=17,d=>d.sides[0].source.frames=1920001,
    d=>d.sides[1].source.sample_rate=4000,d=>d.extra='invalid'
  ];
  for(let round=0;round<5;round++)for(const mutate of mutations){const d=JSON.parse(before);mutate(d);const text=JSON.stringify(d);assert(c.validate_state(text));assert.throws(()=>c.restore_state(text));assert.equal(c.snapshot(),before);samePlayable(e,audio);idle(e);counts.invalid_inputs++;}
  return {malformed_files:invalidFiles.length,malformed_state_attempts:50};
});
run('Source import length, channel averaging and nonfinite containment across rates',()=>{
  const e=initialized(),c=e.context;
  const cases=[[8000,2],[44100,441],[48000,4801],[96000,961],[192000,1920001]];
  for(let k=0;k<cases.length;k++){
    const[sr,n]=cases[k],file='/source'+k+'.wav';
    const a=Array.from({length:n},(_,i)=>i===1?NaN:.8*Math.sin(2*Math.PI*i/17));
    const b=Array.from({length:n},(_,i)=>i===1?Infinity:.4*Math.sin(2*Math.PI*i/17));
    e.files[file]={audio:{sr,channels:[a,b]}};c.source_file(file);e.flush();idle(e);counts.source_imports++;
    const expected=Math.min(n,sr*10),src=c.material.sides[0].source,data=e.buffers['1234-sourceA'].channels[0];
    assert.equal(src.frames,expected);near(src.sample_rate,sr);assert.equal(data.length,expected);assert(data.every(Number.isFinite));
    assert.equal(data[1],0);if(expected>2)near(data[2],.6*Math.sin(4*Math.PI/17));
    assert(data.every(v=>Math.abs(v)<=1));
  }
  return {sample_rates:[8000,44100,48000,96000,192000],long_source_capped_at_frames:1920000};
});
run('Repeated measured recordings, invalid short takes, cancellation and full buffers',()=>{
  const e=initialized(),c=e.context;let commits=0,cancels=0,rejects=0;
  for(let i=0;i<60;i++){
    const side=i%2,letter=side?'B':'A',sr=[8000,44100,48000,96000,192000][i%5];
    const before=c.snapshot(),audio=playable(e);assert.equal(c.begin_recording(side,sr),true);samePlayable(e,audio);
    const rec=e.buffers['1234-record'+letter].channels[0];assert.equal(rec.length,sr*10);
    if(i%6===0){c.cancel_recording();c.cancel_recording();c.recording_done(side,100,sr);e.flush();assert.equal(c.snapshot(),before);samePlayable(e,audio);cancels++;}
    else if(i%6===1){c.recording_done(side,i%2,sr);e.flush();assert.equal(c.snapshot(),before);samePlayable(e,audio);rejects++;}
    else if(i%6===2){c.recording_done(side,64,sr===48000?44100:48000);e.flush();assert.equal(c.snapshot(),before);samePlayable(e,audio);rejects++;}
    else{
      const n=i===59?sr*10:i===3?2:i===4?3:2+(i*97)%4096;
      for(let j=0;j<n;j++)rec[j]=.3*Math.cos(2*Math.PI*j/23);
      c.recording_done(side,n,sr);assert.equal(e.globals.dualosc_assets_1234.busy,1);samePlayable(e,audio);e.advance(59);samePlayable(e,audio);e.flush();
      const data=e.buffers['1234-source'+letter].channels[0];assert.equal(data.length,n);near(data[0],.3);near(data[n-1],.3*Math.cos(2*Math.PI*(n-1)/23));commits++;
    }
    counts.recording_transactions++;idle(e);e.events.length=0;
  }
  return {committed:commits,canceled:cancels,invalid_or_changed_rate:rejects,minimum_committed_frames:2,full_buffer_frames:1920000};
});
run('Portable sidecars round-trip both sources and spectral frames after relocation',()=>{
  const e=initialized(),c=e.context;
  for(let i=0;i<8;i++){
    const side=i%2,letter=side?'B':'A',n=127+i*11;
    assert(c.begin_recording(side,44100));e.buffers['1234-record'+letter].channels[0].fill(.025*(i+1),0,n);c.recording_done(side,n,44100);e.flush();
    e.buffers['1234-spectral'+letter].channels[0][i*32+i]=.13*(i+1);
    const before=JSON.parse(c.snapshot()),snapshotPath='/sounds/recorded '+i+'.json';
    const saved=JSON.parse(portableMaterial(e,snapshotPath,JSON.stringify(before)));
    for(let s=0;s<2;s++){const src=saved.sides[s].source;assert(!/[\\/:]/.test(src.path));e.files['/relocated/'+src.path]=Buffer.from(e.files['/sounds/'+src.path]);}
    const resolved=c.resolve_state(JSON.stringify(saved),'/relocated/recorded '+i+'.json');c.audioCache={};c.restore_state(resolved);e.flush();idle(e);
    assert.equal(e.globals.dualosc_assets_1234.restore_status,'success');const after=JSON.parse(c.snapshot());
    for(let s=0;s<2;s++){
      assert.deepEqual(after.sides[s].frames,before.sides[s].frames);assert.deepEqual(after.sides[s].partials,before.sides[s].partials);assert.deepEqual(after.sides[s].spectra,before.sides[s].spectra);
      assert.equal(after.sides[s].source.frames,before.sides[s].source.frames);assert.equal(after.sides[s].source.sample_rate,before.sides[s].source.sample_rate);
      assert(after.sides[s].source.path.startsWith('/relocated/'));
    }
    near(e.buffers['1234-source'+letter].channels[0][0],.025*(i+1));counts.portable_restores++;
  }
  return {relocated_dual_source_restores:8};
});
run('Repeated asynchronous decoder changes abort before playable buffers change',()=>{
  const e=initialized(),c=e.context;
  for(let i=0;i<16;i++){
    const before=c.snapshot(),audio=playable(e),filename='/sounds/failure'+i+'.json';
    const saved=JSON.parse(portableMaterial(e,filename,before));
    const resolved=c.resolve_state(JSON.stringify(saved),filename);c.audioCache={};c.restore_state(resolved);
    const file=e.files['/sounds/'+saved.sides[i%2].source.path],rate=file.readUInt32LE(24);file.writeUInt32LE(rate===48000?44100:48000,24);
    e.flush();assert.equal(e.globals.dualosc_assets_1234.restore_status,'error');assert(e.globals.dualosc_assets_1234.restore_error);assert.equal(c.snapshot(),before);samePlayable(e,audio);idle(e);counts.failed_restores++;
    // Preserve the current in-memory material's cache before the next failure simulation.
    for(let s=0;s<2;s++){const src=c.material.sides[s].source;c.audioCache[src.id]={samples:Array.from(e.buffers['1234-source'+(s?'B':'A')].channels[0]),sample_rate:src.sample_rate,path:src.path};}
  }
  return {failed_staged_restores:16,failed_first_source:8,failed_second_source_after_first_staged:8,playable_sources_preserved:true};
});
run('Timed-out decoders reject reuse until late callbacks drain without changing current sound',()=>{
  const e=initialized(),c=e.context;
  const nextDecode=()=>{const t=e.tasks.find(t=>!t.scope&&!t.fired&&!t.cancelled);assert(t,'Missing pending mock native decoder');return t;};
  let imported=0,restored=0;
  for(let i=0;i<16;i++){
    const kind=i%2?'table':'source',before=c.snapshot(),audio=playable(e),base=e.now;
    e.ui.mat_import_size=16;e.ui.mat_import_frames=1;
    const first='/timeout-'+i+'.wav',second='/retry-'+i+'.wav',other='/independent-'+i+'.wav';
    e.files[first]={audio:{sr:48000,channels:[Array(16).fill(.1)]}};
    e.files[second]={audio:{sr:48000,channels:[Array(16).fill(.8)]}};
    e.files[other]={audio:{sr:48000,channels:[Array.from({length:16},(_,j)=>.4*Math.sin(2*Math.PI*j/16))]}};
    const load=p=>kind==='source'?c.source_file(p):c.import_table(p);
    load(first);nextDecode().time=base+15010;e.advance(15001);
    assert.equal(e.globals.dualosc_assets_1234.busy,0);assert.equal(c.pendingRead,null);assert.equal(c.decoderQuarantine[kind],true);
    assert.equal(c.snapshot(),before);samePlayable(e,audio);counts.decoder_timeouts++;
    load(second);assert.equal(c.pendingRead,null);assert.equal(c.snapshot(),before);assert(e.ui.mat_status.includes('still finishing'));counts.quarantine_rejections++;
    // Recording uses a separate staging buffer and remains available after timeout.
    assert(c.begin_recording(0,48000));c.cancel_recording();samePlayable(e,audio);
    if(kind==='source'){
      const filename='/sounds/quarantine'+i+'.json',saved=portableMaterial(e,filename,c.snapshot()),resolved=c.resolve_state(saved,filename),cache=c.audioCache;
      c.audioCache={};assert.throws(()=>c.restore_state(resolved),/still finishing/);c.audioCache=cache;
      assert.equal(c.pendingRead,null);assert.equal(e.globals.dualosc_assets_1234.busy,0);counts.quarantine_rejections++;
    }
    // The other native decoder is independent; draining the old callback must
    // not clear this new operation's busy flag or accept its samples.
    if(kind==='source')c.import_table(other);else c.source_file(other);
    assert.equal(e.globals.dualosc_assets_1234.busy,1);e.advance(9);
    assert.equal(c.decoderQuarantine[kind],false);assert.equal(e.globals.dualosc_assets_1234.busy,1);samePlayable(e,audio);e.flush();idle(e);
    load(second);e.flush();idle(e);
    if(kind==='source'){assert.equal(c.material.sides[0].source.path,second);near(e.buffers['1234-sourceA'].channels[0][0],.8);}
    else assert(c.material.sides[0].frames[0].every(v=>v===0));
    imported++;e.events.length=0;
  }
  // Exercise timeout after the first side staged successfully, and on the
  // first side. Neither case may expose a partly restored source pair.
  for(let i=0;i<8;i++){
    const before=c.snapshot(),audio=playable(e),filename='/sounds/restore-timeout'+i+'.json',saved=portableMaterial(e,filename,before),resolved=c.resolve_state(saved,filename),base=e.now;
    c.audioCache={};c.restore_state(resolved);if(i%2)e.advance(20);
    nextDecode().time=base+15010;e.advance(base+15001-e.now);
    assert.equal(e.globals.dualosc_assets_1234.restore_status,'error');assert(e.globals.dualosc_assets_1234.restore_error.includes('still finishing'));
    assert.equal(c.decoderQuarantine.source,true);assert.equal(c.snapshot(),before);samePlayable(e,audio);idle(e);counts.decoder_timeouts++;
    assert.throws(()=>c.restore_state(resolved),/still finishing/);counts.quarantine_rejections++;
    e.advance(9);assert.equal(c.decoderQuarantine.source,false);samePlayable(e,audio);
    c.restore_state(resolved);e.flush();assert.equal(e.globals.dualosc_assets_1234.restore_status,'success');
    for(const k of Object.keys(audio)){const data=e.buffers['1234-'+k].channels[0];assert.equal(data.length,audio[k].length);for(let j=0;j<data.length;j++)near(data[j],audio[k][j],1e-7);}
    idle(e);restored++;
  }
  return {import_timeouts:imported,restore_timeouts:restored,late_callbacks_drained:imported+restored,blocked_reuses:32,independent_decoder_operations:16,partial_restores_exposed:0};
});
run('Rapid record/stop/PANIC cycles invalidate stale callbacks and release native Tasks',()=>{
  const h=uiHarness(),c=h.c;let commits=0,canceled=0,maxLive=0,maxRetained=0;
  for(let i=0;i<300;i++){
    const side=i%2?'b':'a',s=i%2,before=h.matCalls.length,clock=1000+i*100;
    c.sample_rate(48000,clock);c.record_request(side);
    if(i%5===0){c.record_stop(side);c.sample_rate(48000,clock+1);h.advance(700);canceled++;}
    else if(i%5===1){c.cancel_recording();c.sample_rate(48000,clock+1);h.advance(700);canceled++;}
    else{
      c.sample_rate(48000,clock+1);h.advance(60);assert.equal(c.recordSide,s);
      const epoch=c.recordStartEpochs[s]+1,count=i%5===2?200:i%5===3?480000:2000;
      // A queued epoch from the previous take cannot terminate this one.
      c.record_count(side,480000,c.recordStartEpochs[s]);assert.equal(c.stopping,false);
      c.record_count(side,count,epoch);h.object('record_snapshot_'+side).onMessage=a=>{if(a[0]==='bang')c.record_count(side,count,epoch);};
      c.record_stop(side);if(i%5===4){c.panic();canceled++;}else commits++;
      h.advance(100);
    }
    const finished=h.matCalls.slice(before).filter(a=>a[0]==='recording_done');
    assert.equal(finished.length,i%5===2||i%5===3?1:0);if(finished.length)assert.equal(finished[0][2],i%5===2?200:480000);
    assert.equal(c.pendingRecord,null);assert.equal(c.recordSide,-1);assert.equal(c.stopping,false);
    const live=c.tasks.filter(t=>t.valid!==false).length;maxLive=Math.max(maxLive,live);maxRetained=Math.max(maxRetained,c.tasks.length);assert.equal(live,0);assert.equal(c.tasks.length,0,'Completed recording Tasks remain referenced');
    counts.ui_record_cycles++;
  }
  c.notifydeleted();
  return {cycles:300,committed:commits,canceled,max_live_tasks_after_settle:maxLive,max_retained_task_references:maxRetained};
});
}catch(e){failure={message:e.message,stack:e.stack};console.error(e.stack);}
const files=['oscillator_materials_v061.js','expanded_ui.js','source/materials_body.js','source/expanded_ui_body.js','source/verify_materials.cjs','source/verify_expanded_ui.cjs','source/stress_materials.cjs','source/material_bundle_fixture.cjs'];
const report={status:failure?'failed':'passed',seed,scope:'Delivered ES5 material math/state and recording UI under reused deterministic Max mocks; native buffer decoder, record~, Gen and Max runtime are not executed.',counts,total_operations:Object.values(counts).reduce((a,b)=>a+b,0),checks,elapsed_seconds:(Date.now()-start)/1000,source_sha256:Object.fromEntries(files.map(f=>[f,crypto.createHash('sha256').update(fs.readFileSync(path.join(root,f))).digest('hex')])),native_max:false};
if(failure)report.failure=failure;
fs.writeFileSync(path.join(root,'verification_stress_materials.json'),JSON.stringify(report,null,2)+'\n');
console.log(JSON.stringify({status:report.status,groups:checks.length,operations:report.total_operations,elapsed_seconds:report.elapsed_seconds,report:'verification_stress_materials.json'}));
if(failure)process.exitCode=1;
