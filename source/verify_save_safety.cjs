'use strict';
// Exercises real filesystem commits and failures, not a mock of atomic rename.
const assert = require('assert/strict');
const fs = require('fs');
const os = require('os');
const path = require('path');
const {monoWave, nativePath, commitBundle} = require('../save_bundle_store.cjs');
const spec = require('../instrument_spec.json');
const directory = fs.mkdtempSync(path.join(os.tmpdir(), 'dualosc-save-test-'));
const results = [];
let serial = 0;
function test(name, fn) { fn(); results.push(name); }
function wave(filename, samples, channels = 1, rate = 48000) {
    const b = Buffer.alloc(44 + samples.length * 4);
    b.write('RIFF', 0); b.writeUInt32LE(b.length - 8, 4); b.write('WAVEfmt ', 8); b.writeUInt32LE(16, 16); b.writeUInt16LE(3, 20); b.writeUInt16LE(channels, 22); b.writeUInt32LE(rate, 24); b.writeUInt32LE(rate * channels * 4, 28); b.writeUInt16LE(channels * 4, 32); b.writeUInt16LE(32, 34); b.write('data', 36); b.writeUInt32LE(samples.length * 4, 40);
    samples.forEach((value, i) => b.writeFloatLE(value, 44 + i * 4)); fs.writeFileSync(filename, b); return b;
}
function state(id, filename, frames = 4) {
    const side = () => ({frames:[Array(2048).fill(0)],partials:Array.from({length:32},()=>[1,0,0,0]),spectra:Array(512).fill(0),source:{id:'',path:'',frames:0,sample_rate:48000}});
    const value={format:'dual-oscillator-materials/1',cycle_size:2048,sides:[side(),side()]};value.sides[0].source={id,path:filename,frames,sample_rate:48000};return value;
}
function request(destination, assets, fields, workspace) {
    const token = 'test-' + ++serial;
    const document = {format:spec.format,engine_models:16,parameters:{...spec.defaults,note:60},scene_a:{...spec.defaults,note:63},scene_b:{...spec.defaults,note:67},materials:null,scene_materials_a:null,scene_materials_b:null};
    if (workspace) document.workspace = workspace;
    const bindings = [];
    for (let i = 0; i < fields.length; i++) { document[fields[i]] = state(assets[i].id, assets[i].path, assets[i].frames); bindings.push({field:fields[i],side:0,asset:i}); }
    const value = {format:'dual-oscillator-save/1',token,destination,document,assets,bindings};
    const filename = path.join(path.dirname(destination), '.dualosc-save-' + token + '.request.json');
    fs.writeFileSync(filename, JSON.stringify(value)); return {filename,value};
}
function asset(id, filename, frames = 4) { return {id,path:filename,frames,sample_rate:48000,staged:false}; }
const old = path.join(directory, 'old'), saved = path.join(directory, 'new'); fs.mkdirSync(old); fs.mkdirSync(saved);
const destination = path.join(saved, 'sound.json');
const current = path.join(old, 'current.wav'), scene = path.join(old, 'unrecalled-scene.wav');
wave(current, [.2,.4,.6,.8]); wave(scene, [.8,.4,.6,.2,.4,0,.2,-.2], 2);
let knownJson, knownWavs;
function remember() { knownJson = fs.readFileSync(destination); knownWavs = new Map(fs.readdirSync(saved).filter(n => n.endsWith('.wav')).map(n => [n,fs.readFileSync(path.join(saved,n))])); }
function preserved() { assert.deepEqual(fs.readFileSync(destination), knownJson); for (const [name,bytes] of knownWavs) assert.deepEqual(fs.readFileSync(path.join(saved,name)),bytes); }
try {
    test('Collects uncached current and unrecalled scene audio into portable relative WAVs', () => {
        const r = request(destination, [asset('audio-current',current), asset('audio-scene',scene)], ['materials','scene_materials_a']);
        const out = commitBundle(r.filename); assert.equal(out.token,r.value.token);
        const doc = JSON.parse(fs.readFileSync(destination,'utf8'));
        for (const field of ['materials','scene_materials_a']) { const source = doc[field].sides[0].source; assert.equal(path.basename(source.path),source.path); assert(fs.existsSync(path.join(saved,source.path))); }
        const sceneWav = fs.readFileSync(path.join(saved,doc.scene_materials_a.sides[0].source.path));
        assert(Math.abs(sceneWav.readFloatLE(56)-.6)<1e-6); assert.equal(sceneWav.length,72);
        fs.renameSync(old,path.join(directory,'original-folder-removed'));
        const moved = path.join(directory,'moved'); fs.cpSync(saved,moved,{recursive:true});
        const fresh = JSON.parse(fs.readFileSync(path.join(moved,'sound.json'),'utf8'));
        assert(Math.abs(monoWave(path.join(moved,fresh.scene_materials_a.sides[0].source.path),4,48000).readFloatLE(56)-.6)<1e-6);
        remember();
    });
    const changed = path.join(directory,'changed.wav'); wave(changed,[-.1,-.2,-.3,-.4]);
    test('Missing or truncated scene audio preserves the previously saved JSON and every WAV', () => {
        let r = request(destination,[asset('audio-missing',path.join(directory,'missing.wav'))],['scene_materials_b']); assert.throws(()=>commitBundle(r.filename)); preserved();
        const broken = path.join(directory,'truncated.wav'); const b=wave(broken,[1,2,3,4]); fs.writeFileSync(broken,b.subarray(0,b.length-3));
        r=request(destination,[asset('audio-truncated',broken)],['scene_materials_a']); assert.throws(()=>commitBundle(r.filename),/truncated/); preserved();
    });
    test('Partial WAV staging is detected before publishing the new JSON', () => {
        const r=request(destination,[asset('audio-changed',changed)],['materials']);
        assert.throws(()=>commitBundle(r.filename,{hook(event,filename){if(event==='written'&&filename.endsWith('.wav.part'))fs.truncateSync(filename,12);}}),/verification/); preserved();
    });
    test('WAV publication failure rolls back without modifying existing saved files', () => {
        const r=request(destination,[asset('audio-changed',changed)],['materials']);
        assert.throws(()=>commitBundle(r.filename,{hook(event){if(event==='before_audio_commit')throw Error('simulated permission failure');}}),/permission/); preserved();
    });
    test('Truncated JSON staging and final rename failure retain the last complete bundle', () => {
        let r=request(destination,[asset('audio-changed',changed)],['materials']);
        assert.throws(()=>commitBundle(r.filename,{hook(event,filename){if(event==='written'&&filename.endsWith('.json.part'))fs.truncateSync(filename,8);}}),/verification/); preserved();
        r=request(destination,[asset('audio-changed',changed)],['materials']);
        const rename=fs.renameSync; fs.renameSync=(from,to)=>{if(to===destination)throw Error('simulated rename failure');return rename(from,to);};
        try { assert.throws(()=>commitBundle(r.filename),/rename failure/); } finally { fs.renameSync=rename; } preserved();
    });
    test('Successful overwrite preserves immutable old WAVs and reuses identical audio across checkpoints', () => {
        const r=request(destination,[asset('audio-changed',changed)],['materials'],{format:'dual-oscillator-workspace/1',drafts:{wave:[.1,.2]}});
        commitBundle(r.filename); const doc=JSON.parse(fs.readFileSync(destination,'utf8')); assert.deepEqual(doc.workspace.drafts.wave,[.1,.2]);
        for(const [name,bytes] of knownWavs)assert.deepEqual(fs.readFileSync(path.join(saved,name)),bytes);
        const count=fs.readdirSync(saved).filter(n=>n.endsWith('.wav')).length;
        const second=request(path.join(saved,'autosave-b.json'),[asset('audio-changed',changed)],['materials']);commitBundle(second.filename);
        assert.equal(fs.readdirSync(saved).filter(n=>n.endsWith('.wav')).length,count);
        assert(!fs.readdirSync(saved).some(n=>n.endsWith('.part')||n.endsWith('.request.json')));
        remember();
    });
    test('A missing source binding cannot commit an absolute external dependency', () => {
        const r=request(destination,[asset('audio-changed',changed)],['scene_materials_b']);r.value.bindings=[];fs.writeFileSync(r.filename,JSON.stringify(r.value));assert.throws(()=>commitBundle(r.filename),/not collected/);preserved();
    });
    test('A damaged but parseable numeric or material journal cannot replace a complete checkpoint', () => {
        let r=request(destination,[asset('audio-changed',changed)],['materials']);delete r.value.document.parameters.note;fs.writeFileSync(r.filename,JSON.stringify(r.value));assert.throws(()=>commitBundle(r.filename),/parameter/);preserved();
        r=request(destination,[asset('audio-changed',changed)],['materials']);r.value.document.scene_materials_a=state('audio-bad',changed);r.value.document.scene_materials_a.sides[0].frames[0].pop();fs.writeFileSync(r.filename,JSON.stringify(r.value));assert.throws(()=>commitBundle(r.filename),/wavetable/);preserved();
    });
    test('Bounded decoding uses exactly the saved frame count and clamps/averages the first two channels', () => {
        const source=path.join(directory,'long-stereo.wav');wave(source,[2,0,-2,0,NaN,.4,.2,.6,1,1],2);
        const b=monoWave(source,4,48000);assert.equal(b.length,72);assert.equal(b.readFloatLE(56),.5);assert.equal(b.readFloatLE(60),-.5);assert(Math.abs(b.readFloatLE(64)-.2)<1e-6);assert(Math.abs(b.readFloatLE(68)-.4)<1e-6);
    });
    test('Filesystems without hard links retain overwrite safety and reuse verified copied sidecars', () => {
        const source=path.join(directory,'no-hardlinks.wav');wave(source,[.123,.234,.345,.456]);
        const link=fs.linkSync;fs.linkSync=()=>{const error=Error('Hard links unavailable');error.code='EOPNOTSUPP';throw error;};
        try {
            const r=request(path.join(saved,'external-drive.json'),[asset('audio-external',source)],['materials']);commitBundle(r.filename);
            const doc=JSON.parse(fs.readFileSync(path.join(saved,'external-drive.json'),'utf8')),first=doc.materials.sides[0].source.path;
            assert(first.includes(r.value.token));const before=fs.readFileSync(path.join(saved,first));
            const next=request(path.join(saved,'external-drive.json'),[asset('audio-external',source)],['materials']);commitBundle(next.filename);
            const again=JSON.parse(fs.readFileSync(path.join(saved,'external-drive.json'),'utf8'));assert.equal(again.materials.sides[0].source.path,first);assert.deepEqual(fs.readFileSync(path.join(saved,first)),before);
        } finally {fs.linkSync=link;}
    });
    test('Native macOS Max volume paths resolve the actual boot volume and reject unknown volumes', () => {
        if(process.platform!=='darwin')return;
        const boot=fs.readdirSync('/Volumes').find(name=>{try{return fs.realpathSync('/Volumes/'+name)==='/';}catch(_){return false;}});
        assert(boot,'Native fixture requires a verified boot volume alias');
        assert.equal(nativePath(boot+':'+destination),destination);assert.throws(()=>nativePath('Definitely_Not_A_Mounted_Volume:'+destination));
    });
    test('Signed 24-bit AIFF source is collected to the same portable float WAV format', () => {
        const filename=path.join(directory,'source.aiff'),b=Buffer.alloc(66);b.write('FORM',0);b.writeUInt32BE(58,4);b.write('AIFFCOMM',8);b.writeUInt32BE(18,16);b.writeUInt16BE(1,20);b.writeUInt32BE(4,22);b.writeUInt16BE(24,26);
        // 48000 as an IEEE extended 80-bit number.
        b.writeUInt16BE(16383+15,28);b.writeUInt32BE(0xbb800000,30);b.writeUInt32BE(0,34);b.write('SSND',38);b.writeUInt32BE(20,42);b.writeUInt32BE(0,46);b.writeUInt32BE(0,50);
        [.5,-.5,.25,-.25].forEach((v,i)=>b.writeIntBE(v*8388608,54+i*3,3));fs.writeFileSync(filename,b);
        const out=monoWave(filename,4,48000);assert.equal(out.readFloatLE(56),.5);assert.equal(out.readFloatLE(60),-.5);
    });
    const report={all_passed:true,groups:results.length,real_filesystem:true,native_max_executed:false,native_max_volume_path_checked:process.platform==='darwin',tests:results};
    fs.writeFileSync(path.resolve(__dirname,'../verification_save_safety.json'),JSON.stringify(report,null,2)+'\n');
    process.stdout.write(JSON.stringify(report,null,2)+'\n');
} finally { fs.rmSync(directory,{recursive:true,force:true}); }
