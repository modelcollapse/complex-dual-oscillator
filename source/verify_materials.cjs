/* Executes the delivered ES5 source with deterministic Max API substitutes.
 * Numerical checks run actual FFT/wavelet/table code; native Max remains untested.
 */
const fs = require('node:fs');
const vm = require('node:vm');
const assert = require('node:assert/strict');
const path = require('node:path');
const crypto = require('node:crypto');
const root = path.resolve(__dirname, '..');
const source = fs.readFileSync(path.join(root, 'oscillator_materials_v061.js'), 'utf8');
const results = [];
function test(name, fn) { fn(); results.push({name, passed:true}); }
const near = (a,b,t=1e-9) => assert(Math.abs(a-b)<=t, `${a} not near ${b}`);

function environment() {
    let context, now=0, serial=0;
    const tasks=[], events=[], globals={}, buffers={}, files={}, ui={};
    const into = x => vm.runInContext('JSON.parse',context)(JSON.stringify(x));
    function emit(type, detail) { events.push({time:now,type,...detail}); }
    class Task {
        constructor(fn,scope){this.fn=fn;this.scope=scope;this.id=++serial;this.valid=true;tasks.push(this);}
        schedule(delay){this.time=now+delay;this.cancelled=false;this.fired=false;}
        cancel(){this.cancelled=true;}
        freepeer(){this.valid=false;}
    }
    function scheduled(fn, delay) { const t=new Task(fn,null);t.schedule(delay);return t; }
    function advance(ms) {
        const end=now+ms;let count=0;
        while(true){
            const t=tasks.filter(x=>!x.cancelled&&!x.fired&&x.time<=end).sort((a,b)=>a.time-b.time||a.id-b.id)[0];
            if(!t)break;now=t.time;t.fired=true;t.fn.call(t.scope);assert(++count<10000,'Task loop');
        }
        now=end;
    }
    function flush() {
        let steps=0;
        while(true){const pending=tasks.filter(x=>!x.cancelled&&!x.fired&&x.time!==undefined);if(!pending.length)return;
            advance(Math.min(...pending.map(x=>x.time))-now);assert(++steps<10000,'Task backlog');}
    }
    function data(name){return buffers[name]||(buffers[name]={channels:[new Float64Array(0)],sr:48000});}
    class MaxBuffer {
        constructor(name){this.name=name;data(name);}
        framecount(){return data(this.name).channels[0].length;}
        channelcount(){return data(this.name).channels.length;}
        length(){return this.framecount()*1000/data(this.name).sr;}
        peek(channel,start,count){
            const c=data(this.name).channels[channel-1];if(count===undefined)return c[start]||0;
            return into(Array.from(c.slice(start,start+count)));
        }
        poke(channel,start,values){
            emit('poke',{name:this.name,start});
            const c=data(this.name).channels[channel-1];if(!c)throw Error('Missing channel');
            if(typeof values==='number')values=[values];assert(start+values.length<=c.length,'Write exceeds buffer');
            for(let i=0;i<values.length;i++)c[start+i]=values[i];
        }
        send(message,...args){
            emit('buffer',{name:this.name,message,args});const b=data(this.name);
            if(message==='sizeinsamps'){b.channels=Array.from({length:args[1]||b.channels.length},()=>new Float64Array(args[0]));return;}
            if(message==='clear'){for(const c of b.channels)c.fill(0);return;}
            if(message==='sr'){b.sr=args[0];return;}
            if(message==='replace'||message==='import'||message==='read'){
                const file=files[args[0]];assert(file,'No fake audio file');
                scheduled(()=>{
                    let audio=file.audio;
                    if(!audio){
                        assert.equal(file.readUInt16LE(20),3);const n=file.readUInt32LE(52)/4;
                        audio={sr:file.readUInt32LE(24),channels:[Array.from({length:n},(_,i)=>file.readFloatLE(56+i*4))]};
                    }
                    b.sr=audio.sr;
                    // Native read/import with an explicit duration retain the
                    // existing allocation. A preceding sizeinsamps is required.
                    if((message==='read'||message==='import')&&Number(args[2])>=0){
                        const capacity=b.channels[0].length,channels=args[3]||b.channels.length;
                        const start=Math.max(0,Math.floor(Number(args[1]||0)*audio.sr/1000));
                        const count=Math.min(capacity,Math.floor(Number(args[2])*audio.sr/1000));
                        b.channels=Array.from({length:channels},(_,channel)=>{
                            const out=new Float64Array(capacity),input=audio.channels[channel]||[];
                            out.set(input.slice(start,start+count));return out;
                        });
                    }else b.channels=audio.channels.map(x=>Float64Array.from(x));
                    if(this.name.endsWith('tableImport'))context.import_ready();else context.source_import_ready();
                },20);return;
            }
            throw Error('Unhandled buffer message '+message);
        }
    }
    class File {
        constructor(name,mode){this.name=name;this.mode=mode;this.position=0;this.byteorder='native';this.isopen=mode==='write'||name in files;if(mode==='write')files[name]=Buffer.alloc(0);}
        bytes(){
            const file=files[this.name];if(Buffer.isBuffer(file))return file;
            if(!file?.audio)return Buffer.alloc(0);if(file.bytes)return file.bytes;
            const a=file.audio,n=a.channels[0].length,ch=a.channels.length,b=Buffer.alloc(44+n*ch*4);
            b.write('RIFF',0);b.writeUInt32LE(b.length-8,4);b.write('WAVEfmt ',8);b.writeUInt32LE(16,16);b.writeUInt16LE(3,20);b.writeUInt16LE(ch,22);b.writeUInt32LE(a.sr,24);b.writeUInt32LE(a.sr*ch*4,28);b.writeUInt16LE(ch*4,32);b.writeUInt16LE(32,34);b.write('data',36);b.writeUInt32LE(n*ch*4,40);
            for(let i=0;i<n;i++)for(let c=0;c<ch;c++)b.writeFloatLE(a.channels[c][i],44+(i*ch+c)*4);file.bytes=b;return b;
        }
        get eof(){return this.bytes().length;}
        set eof(n){const old=files[this.name];const b=Buffer.alloc(n);if(Buffer.isBuffer(old))old.copy(b,0,0,Math.min(n,old.length));files[this.name]=b;}
        close(){this.isopen=false;}
        readbytes(n){const bytes=this.bytes().slice(this.position,this.position+n);this.position+=bytes.length;return into(Array.from(bytes));}
        append(b){const old=files[this.name];const out=Buffer.alloc(Math.max(old.length,this.position+b.length));old.copy(out);b.copy(out,this.position);files[this.name]=out;this.position+=b.length;}
        writechars(a){this.append(Buffer.from(a.join(''),'ascii'));}
        writeint16(a){const b=Buffer.alloc(a.length*2);a.forEach((x,i)=>b.writeInt16LE(x,i*2));this.append(b);}
        writeint32(a){const b=Buffer.alloc(a.length*4);a.forEach((x,i)=>b.writeInt32LE(x,i*4));this.append(b);}
        writefloat32(a){const b=Buffer.alloc(a.length*4);a.forEach((x,i)=>b.writeFloatLE(x,i*4));this.append(b);}
    }
    context=vm.createContext({
        Task,Buffer:MaxBuffer,File,
        Global:function(name){return globals[name]||(globals[name]={});},
        jsarguments:['oscillator_materials_v061.js','1234'],
        arrayfromargs:a=>into(Array.from(a)),
        outlet:(n,...values)=>emit('outlet',{n,values}),
        messnamed:(name,...values)=>emit('send',{name,values}),
        patcher:{getnamed(name){return {
            message(type,...values){ui[name]=type==='setlist'?into(values):values[0];},
            getvalueof(){return ui[name]===undefined?0:ui[name];}
        };}},
        post:()=>{},error:()=>{}
    });
    vm.runInContext(source,context,{filename:'oscillator_materials_v061.js'});
    return {context,advance,flush,events,buffers,files,ui,globals,into,get now(){return now;}};
}
const e=environment(),c=e.context;
// Commit simulation here checks material staging/restoration; real publication,
// rollback and portability run against disk in verify_save_safety.cjs.
let bundleSerial=0;
function saveMaterials(preset, text) {
    const prepared=JSON.parse(c.prepare_bundle_save(preset,JSON.stringify({materials:JSON.parse(text),scene_materials_a:null,scene_materials_b:null}),'material-test-'+(++bundleSerial)));
    const paths=prepared.assets.map((asset,i)=>{
        const name='test-collected-'+bundleSerial+'-'+i+'.wav',target=c.dirname(preset)+name;
        e.files[target]=Buffer.from(new c.File(asset.path,'read').bytes());
        return {id:asset.id,path:target,name};
    });
    for(const b of prepared.bindings)prepared.states[b.field].sides[b.side].source.path=paths[b.asset].name;
    c.bundle_committed(JSON.stringify(paths));return prepared.states.materials;
}


test('FFT roundtrip and spectral rejection execute the delivered math',()=>{
    const values=Array.from({length:2048},(_,i)=>0.6*Math.sin(2*Math.PI*7*i/2048)+0.2*Math.cos(2*Math.PI*97*i/2048));
    const re=e.into(values),im=e.into(Array(2048).fill(0));c.fft(re,im,false);c.fft(re,im,true);
    for(let i=0;i<2048;i++)near(re[i],values[i],1e-11);
    const mip=c.mipFromSpectrum(c.spectrumOf(e.into(values)),8);
    for(let i=0;i<2048;i++)near(mip[i],0.6*Math.sin(2*Math.PI*7*i/2048),1e-10);
});
test('Daubechies D4 synthesis preserves energy of orthonormal coefficients',()=>{
    const a=e.into([0.2,-0.4,0.7,0.9]),d=e.into([0.6,0.3,-0.1,0.8]);const x=c.inverseD4(a,d);
    near(Array.from(x).reduce((s,v)=>s+v*v,0),[...a,...d].reduce((s,v)=>s+v*v,0),1e-12);
    const y=c.inverseD4(e.into([1,0,0,0]),e.into([0,0,0,0]));
    const z=c.inverseD4(e.into([0,0,0,0]),e.into([1,0,0,0]));near(Array.from(y).reduce((s,v,i)=>s+v*z[i],0),0,1e-12);
});
test('Factory initialization yields original finite normalized tables with exact layout',()=>{
    c.init();assert.equal(e.globals.dualosc_assets_1234.busy,1);e.advance(59);
    assert(!e.events.some(x=>x.type==='poke'),'No write before mute interval');e.flush();assert.equal(e.globals.dualosc_assets_1234.busy,0);
    for(const name of ['wtA','wtB'])assert.equal(e.buffers['1234-'+name].channels[0].length,2048*32*11);
    assert.equal(e.buffers['1234-partialA'].channels.length,4);assert.equal(e.buffers['1234-spectralA'].channels[0].length,512);
    const state=JSON.parse(c.snapshot());assert.equal(state.sides[0].frames.length,8);
    for(const side of state.sides)for(const wave of side.frames){near(wave.reduce((a,b)=>a+b,0)/2048,0,1e-12);near(Math.max(...wave.map(Math.abs)),0.95,1e-10);}
    const mute=e.events.find(x=>x.type==='send'&&x.name.endsWith('expanded-mute'));
    const write=e.events.find(x=>x.type==='poke');assert(write.time-mute.time>=60);
});
test('All three mathematical bases are finite and distinguishable',()=>{
    const waves=[0,1,2].map(b=>Array.from(c.generatedWave(b,0.37,0.8)));
    for(const wave of waves){assert(wave.every(Number.isFinite));near(Math.max(...wave.map(Math.abs)),0.95,1e-9);near(wave.reduce((a,b)=>a+b,0),0,1e-8);}
    for(let i=1;i<3;i++)assert(waves[i].some((v,k)=>Math.abs(v-waves[0][k])>0.1));
});
test('Model fields and external references reject atomically',()=>{
    const before=c.snapshot();const invalid=JSON.parse(before);invalid.sides[0].partials[0][0]=-1;
    assert(c.validate_state(JSON.stringify(invalid)).includes('range'));assert.throws(()=>c.restore_state(JSON.stringify(invalid)));assert.equal(c.snapshot(),before);
    invalid.sides[0].partials[0][0]=1;invalid.sides[1].source={id:'audio-missing',path:'/missing.wav',frames:48,sample_rate:48000};
    assert(c.validate_state(JSON.stringify(invalid)).includes('Missing'));assert.equal(c.snapshot(),before);
});
test('Current Gen-written spectral captures survive subsequent wavetable editing',()=>{
    e.buffers['1234-spectralA'].channels[0][35]=0.73;
    c.draw_points(...Array.from({length:128},(_,i)=>Math.sin(2*Math.PI*i/128)));e.flush();
    near(JSON.parse(c.snapshot()).sides[0].spectra[35],0.73);near(e.buffers['1234-spectralA'].channels[0][35],0.73);
});
test('Frame count and reordering update DSP and visible source state',()=>{
    c.frame_count(3);e.flush();let state=JSON.parse(c.snapshot());assert.equal(state.sides[0].frames.length,3);const frame=state.sides[0].frames[0];
    c.move_frame(0,1);e.flush();state=JSON.parse(c.snapshot());assert.deepEqual(state.sides[0].frames[1],frame);
    assert(e.events.some(x=>x.type==='send'&&x.name==='1234-expanded-ui'&&x.values[0]==='x_a_frames'&&x.values[1]===3));
});
test('Wavetable import requires exact frame layout and preserves old bank on mismatch',()=>{
    e.ui.mat_import_size=512;e.ui.mat_import_frames=2;e.files['/table.wav']={audio:{sr:48000,channels:[Array.from({length:1024},(_,i)=>Math.sin(2*Math.PI*i/512))]}};
    c.import_table('/table.wav');e.flush();assert.equal(JSON.parse(c.snapshot()).sides[0].frames.length,2);
    const before=c.snapshot();e.ui.mat_import_frames=3;c.import_table('/table.wav');e.flush();assert.equal(c.snapshot(),before);
    assert(e.events.some(x=>x.type==='outlet'&&String(x.values[0]).includes('expected exactly')));
});
test('Source import averages stereo, honors source sample rate and keeps exact length',()=>{
    e.files['/source.wav']={audio:{sr:44100,channels:[Array.from({length:4410},(_,i)=>0.8*Math.sin(2*Math.PI*i/100)),Array.from({length:4410},(_,i)=>0.4*Math.sin(2*Math.PI*i/100))]}};
    c.source_file('/source.wav');e.flush();const src=JSON.parse(c.snapshot()).sides[0].source;assert.equal(src.frames,4410);near(src.sample_rate,44100);
    near(e.buffers['1234-sourceA'].channels[0][25],0.6);assert(e.events.some(x=>x.type==='send'&&x.values[0]==='source_sr_a'&&x.values[1]===44100));
    c.capture(0,1000);e.flush();assert(e.events.some(x=>x.type==='outlet'&&String(x.values[0]).includes('outside source')));
});
test('Recording uses isolated staging and measured sample count',()=>{
    const previous=e.buffers['1234-sourceA'].channels[0].slice();assert(c.begin_recording(0,48000));
    assert.equal(e.globals.dualosc_assets_1234.busy,1);assert.deepEqual(e.buffers['1234-sourceA'].channels[0],previous);
    const rec=e.buffers['1234-recordA'].channels[0];for(let i=0;i<4000;i++)rec[i]=0.2*Math.cos(2*Math.PI*i/109);
    c.recording_done(0,3000,48000);e.flush();const src=JSON.parse(c.snapshot()).sides[0].source;assert.equal(src.frames,3000);assert.equal(e.buffers['1234-sourceA'].channels[0].length,3000);near(e.buffers['1234-sourceA'].channels[0][0],0.2);
    assert(c.begin_recording(1,48000));c.cancel_recording();assert.equal(e.globals.dualosc_assets_1234.busy,0);
});
test('Portable WAV sidecars preserve sample values and relative references',()=>{
    const saved=saveMaterials('/sounds/test.json',c.snapshot()),src=saved.sides[0].source;
    assert(!src.path.includes('/'));const file=e.files['/sounds/'+src.path];assert.equal(file.toString('ascii',0,4),'RIFF');assert.equal(file.length,56+src.frames*4);assert.equal(file.readUInt32LE(4),file.length-8);assert.equal(file.readUInt16LE(20),3);near(file.readFloatLE(56),0.2,1e-7);
    const resolved=JSON.parse(c.resolve_state(JSON.stringify(saved),'/sounds/test.json'));assert.equal(resolved.sides[0].source.path,'/sounds/'+src.path);
    // Clear the in-session cache to exercise disk restoration, not a cached-array shortcut.
    c.audioCache={};c.restore_state(JSON.stringify(resolved));assert.equal(e.globals.dualosc_assets_1234.restore_status,'pending');e.flush();near(e.buffers['1234-sourceA'].channels[0][0],0.2,1e-7);assert.equal(e.globals.dualosc_assets_1234.restore_status,'success');
});
test('An asynchronous source change aborts restoration before playable buffers change',()=>{
    const before=c.snapshot(),audible=e.buffers['1234-sourceA'].channels[0].slice();
    const saved=saveMaterials('/sounds/failure.json',before);
    const resolved=c.resolve_state(JSON.stringify(saved),'/sounds/failure.json');
    c.audioCache={};c.restore_state(resolved);assert.equal(e.globals.dualosc_assets_1234.restore_status,'pending');
    // Simulate a changed/native-decoder result between preflight and completion.
    e.files['/sounds/'+saved.sides[0].source.path].writeUInt32LE(96000,24);
    e.flush();assert.equal(e.globals.dualosc_assets_1234.restore_status,'error');assert(e.globals.dualosc_assets_1234.restore_error.includes('no longer matches'));
    assert.equal(c.snapshot(),before);assert.deepEqual(e.buffers['1234-sourceA'].channels[0],audible);
});
test('Spectral capture destination precedes monotonic capture counter',()=>{
    const start=e.events.length;c.audio_clock(1,48000);c.capture_spectrum(1,7);e.advance(60);c.audio_clock(2,48000);e.flush();const sends=e.events.slice(start).filter(x=>x.type==='send'&&x.name==='1234-expanded-params'&&['x_b_spectral_store','sp_capture_b'].includes(x.values[0]));
    assert.deepEqual(sends.map(x=>x.values[0]),['x_b_spectral_store','sp_capture_b']);assert.equal(sends[0].values[1],7);assert.equal(sends[1].values[1],1);
});

test('Bundle staging collects unrecalled scene sources and stages each cached identity once',()=>{
    const q=environment(),d=q.context;d.init();q.flush();
    const current=JSON.parse(d.snapshot()),scene=JSON.parse(d.snapshot());
    for(const value of [current,scene])for(const side of value.sides)side.source={id:'',path:'',frames:0,sample_rate:48000};
    current.sides[0].source={id:'audio-cached',path:'',frames:4,sample_rate:48000};
    d.audioCache['audio-cached']={samples:[.1,.2,.3,.4],sample_rate:48000,path:''};
    d.writeWave('/original/unrecalled.wav',[.6,.5,.4,.3],48000);
    scene.sides[1].source={id:'audio-uncached',path:'/original/unrecalled.wav',frames:4,sample_rate:48000};
    const before=Buffer.from(q.files['/original/unrecalled.wav']);
    const r=JSON.parse(d.prepare_bundle_save('/new/sound.json',JSON.stringify({materials:current,scene_materials_a:scene,scene_materials_b:current}),'test-collect'));
    assert.equal(r.assets.length,2);assert.equal(r.bindings.length,3);
    assert.equal(r.assets[0].staged,true);assert.equal(r.assets[0].path,'/new/.dualosc-save-test-collect-source-0.wav');
    assert.equal(r.assets[1].staged,false);assert.equal(r.assets[1].path,'/original/unrecalled.wav');
    assert.deepEqual(q.files['/original/unrecalled.wav'],before);
    assert.deepEqual(r.bindings.map(b=>b.field),['materials','scene_materials_a','scene_materials_b']);
});

test('Committed cached audio is reused without serializing PCM again on each workspace checkpoint',()=>{
    const q=environment(),d=q.context;d.init();q.flush();const state=JSON.parse(d.snapshot());
    for(const side of state.sides)side.source={id:'',path:'',frames:0,sample_rate:48000};
    state.sides[0].source={id:'audio-durable',path:'',frames:4,sample_rate:48000};d.audioCache['audio-durable']={samples:[.1,.2,.3,.4],sample_rate:48000,path:''};
    const states=JSON.stringify({materials:state,scene_materials_a:null,scene_materials_b:null});
    const first=JSON.parse(d.prepare_bundle_save('/workspace/autosave-a.json',states,'first-checkpoint'));
    const durable='/workspace/dualosc-audio-content.wav';q.files[durable]=Buffer.from(q.files[first.assets[0].path]);
    d.bundle_committed(JSON.stringify([{id:'audio-durable',path:durable,name:'dualosc-audio-content.wav'}]));
    const before=Object.keys(q.files).length,second=JSON.parse(d.prepare_bundle_save('/workspace/autosave-b.json',states,'second-checkpoint'));
    assert.equal(second.assets[0].staged,false);assert.equal(second.assets[0].path,durable);assert.equal(Object.keys(q.files).length,before);
    delete q.files[durable];const third=JSON.parse(d.prepare_bundle_save('/workspace/autosave-b.json',states,'third-checkpoint'));
    assert.equal(third.assets[0].staged,true,'Deleting a previous workspace folder must fall back to the retained cache');
});

const report={format:'dual-oscillator/materials-verification-1',source_sha256:crypto.createHash('sha256').update(source).digest('hex'),checks:results,all_passed:true,native_max:false};
fs.writeFileSync(path.join(root,'verification_materials.json'),JSON.stringify(report,null,2)+'\n');
console.log(JSON.stringify({all_passed:true,groups:results.length,report:'verification_materials.json'}));
