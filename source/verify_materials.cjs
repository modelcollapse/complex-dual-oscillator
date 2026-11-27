/* Executes the delivered ES5 source with deterministic Max API substitutes.
 * Numerical checks run actual FFT/wavelet/table code; native Max remains untested.
 */
const fs = require('node:fs');
const vm = require('node:vm');
const assert = require('node:assert/strict');
const path = require('node:path');
const crypto = require('node:crypto');
const root = path.resolve(__dirname, '..');
const source = fs.readFileSync(path.join(root, 'oscillator_materials.js'), 'utf8');
const uiDefinitions = Object.fromEntries(JSON.parse(fs.readFileSync(path.join(root, 'Expanded_Oscillators.maxpat'), 'utf8')).patcher.boxes.map(({box})=>[box.varname,box]));
const results = [];
function test(name, fn) { fn(); results.push({name, passed:true}); }
const near = (a,b,t=1e-9) => assert(Math.abs(a-b)<=t, `${a} not near ${b}`);

function environment() {
    let context, now=0, serial=0;
    const tasks=[], events=[], globals={}, buffers={}, files={}, ui={};
    const into = x => vm.runInContext('JSON.parse',context)(JSON.stringify(x));
    function emit(type, detail) { events.push({time:now,type,...detail}); }
    function uiMessage(name, selector, raw) {
        emit('ui-message',{name,selector,args:raw});
        const spec=uiDefinitions[name];
        if(!spec || spec.maxclass!=='multislider'){ui[name]=raw[0];return;}
        // Documented multislider API: set takes index/value; setlist replaces
        // values silently; list changes values and emits the resulting list.
        // https://docs.cycling74.com/reference/multislider/
        const values=raw.length===1&&Array.isArray(raw[0])?Array.from(raw[0]):raw;
        const numeric=values.every(v=>typeof v==='number'&&Number.isFinite(v));
        const wrongType=()=>new TypeError('multislider: Arguments are wrong type ('+selector+').');
        const cast=v=>spec.settype===0?Math.trunc(v):v;
        if(selector==='set'){
            if(values.length!==2||!numeric)throw wrongType();
            const current=Array.isArray(ui[name])?ui[name].slice():Array(spec.size).fill(0),index=Math.trunc(values[0])-1;
            assert(index>=0&&index<current.length,'multislider: Slider number outside current list.');
            current[index]=cast(values[1]);ui[name]=current;return;
        }
        if(selector==='setlist'||selector==='list'){
            if(!values.length||!numeric)throw wrongType();
            ui[name]=values.map(cast);
            if(selector==='list')emit('ui-output',{name,values:ui[name].slice()});
            return;
        }
        throw new Error('Unhandled multislider message '+selector);
    }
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
                    b.sr=audio.sr;b.channels=audio.channels.map(x=>Float64Array.from(x.slice(0,message==='import'?Math.floor(audio.sr*10):x.length)));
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
        jsarguments:['oscillator_materials.js','1234'],
        arrayfromargs:a=>into(Array.from(a)),
        outlet:(n,...values)=>emit('outlet',{n,values}),
        messnamed:(name,...values)=>emit('send',{name,values}),
        patcher:{getnamed(name){return {
            message(type,...values){uiMessage(name,type,values);},
            getvalueof(){return ui[name]===undefined?0:ui[name];}
        };}},
        post:()=>{},error:()=>{}
    });
    vm.runInContext(source,context,{filename:'oscillator_materials.js'});
    return {context,advance,flush,events,buffers,files,ui,globals,into,get now(){return now;}};
}
const e=environment(),c=e.context;

test('Multislider mock rejects a waveform sent to set and distinguishes silent setlist from list',()=>{
    const local=environment(),points=local.context.patcher.getnamed('mat_points');
    const wave=Array.from({length:128},(_,i)=>.71*Math.sin(2*Math.PI*i/128));
    assert.throws(()=>points.message('set',wave),/Arguments are wrong type/);
    assert.throws(()=>points.message('set',...wave),/Arguments are wrong type/);
    assert.throws(()=>points.message('setlist',1,'invalid'),/Arguments are wrong type/);
    points.message('setlist',...wave);assert.deepEqual(local.ui.mat_points,wave);
    points.message('set',2,.125);assert.equal(local.ui.mat_points[1],.125);
    assert(!local.events.some(v=>v.type==='ui-output'));
    points.message('list',...wave);assert.equal(local.events.filter(v=>v.type==='ui-output').length,1);
});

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
test('Initialization and editor refresh send 128 flat floating samples using silent setlist',()=>{
    assert.equal(e.ui.mat_points.length,128);
    for(let side=0;side<2;side++){
        c.select_side(side);
        for(let frame=0;frame<8;frame++){
            c.select_frame(frame);
            const expected=Array.from(c.resampleCycle(c.material.sides[side].frames[frame],128));
            assert.deepEqual(e.ui.mat_points,expected);
        }
    }
    c.select_side(0);c.select_frame(0);
    const updates=e.events.filter(v=>v.type==='ui-message'&&v.name==='mat_points');
    assert(updates.length>=19);
    for(const update of updates){assert.equal(update.selector,'setlist');assert.equal(update.args.length,128);assert(update.args.every(v=>typeof v==='number'&&Number.isFinite(v)));}
    assert(e.ui.mat_points.some(v=>v!==Math.trunc(v)),'Fractional waveform values were quantized to integers');
    assert(!e.events.some(v=>v.type==='ui-output'&&v.name==='mat_points'),'UI reflection emitted drawing output');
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
    const saved=JSON.parse(c.prepare_save('/sounds/test.json',c.snapshot(),'sceneA')),src=saved.sides[0].source;
    assert(!src.path.includes('/'));const file=e.files['/sounds/'+src.path];assert.equal(file.toString('ascii',0,4),'RIFF');assert.equal(file.length,56+src.frames*4);assert.equal(file.readUInt32LE(4),file.length-8);assert.equal(file.readUInt16LE(20),3);near(file.readFloatLE(56),0.2,1e-7);
    const resolved=JSON.parse(c.resolve_state(JSON.stringify(saved),'/sounds/test.json'));assert.equal(resolved.sides[0].source.path,'/sounds/'+src.path);
    // Clear the in-session cache to exercise disk restoration, not a cached-array shortcut.
    c.audioCache={};c.restore_state(JSON.stringify(resolved));assert.equal(e.globals.dualosc_assets_1234.restore_status,'pending');e.flush();near(e.buffers['1234-sourceA'].channels[0][0],0.2,1e-7);assert.equal(e.globals.dualosc_assets_1234.restore_status,'success');
});
test('An asynchronous source change aborts restoration before playable buffers change',()=>{
    const before=c.snapshot(),audible=e.buffers['1234-sourceA'].channels[0].slice();
    const saved=JSON.parse(c.prepare_save('/sounds/failure.json',before,'sound'));
    const resolved=c.resolve_state(JSON.stringify(saved),'/sounds/failure.json');
    c.audioCache={};c.restore_state(resolved);assert.equal(e.globals.dualosc_assets_1234.restore_status,'pending');
    // Simulate a changed/native-decoder result between preflight and completion.
    e.files['/sounds/'+saved.sides[0].source.path].writeUInt32LE(96000,24);
    e.flush();assert.equal(e.globals.dualosc_assets_1234.restore_status,'error');assert(e.globals.dualosc_assets_1234.restore_error.includes('no longer matches'));
    assert.equal(c.snapshot(),before);assert.deepEqual(e.buffers['1234-sourceA'].channels[0],audible);
});
test('Spectral capture destination precedes monotonic capture counter',()=>{
    const start=e.events.length;c.capture_spectrum(1,7);const sends=e.events.slice(start).filter(x=>x.type==='send'&&x.name==='1234-expanded-params');
    assert.deepEqual(sends.map(x=>x.values[0]),['x_b_spectral_store','sp_capture_b']);assert.equal(sends[0].values[1],7);assert.equal(sends[1].values[1],1);
});

const report={format:'dual-oscillator/materials-verification-1',source_sha256:crypto.createHash('sha256').update(source).digest('hex'),api_references:['https://docs.cycling74.com/reference/multislider/','https://docs.cycling74.com/apiref/js/maxobj/'],checks:results,all_passed:true,native_max:false};
fs.writeFileSync(path.join(root,'verification_materials.json'),JSON.stringify(report,null,2)+'\n');
console.log(JSON.stringify({all_passed:true,groups:results.length,report:'verification_materials.json'}));
