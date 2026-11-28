'use strict';
// Runs in Node for Max, outside Max's scheduler. No shell or third-party codec.
const fs = require('fs');
const path = require('path');
const crypto = require('crypto');
const MAX_FRAMES = 1920000;
const MAX_JSON = 64 * 1024 * 1024;

function validateDocument(document) {
    const spec = require('./instrument_spec.json');
    if (!document || !['dual-oscillator/4', spec.format].includes(document.format) || document.engine_models !== 16) throw Error('Invalid saved sound format');
    const keys = document.format === 'dual-oscillator/4' ? spec.v4_parameters : Object.keys(spec.schema);
    function numeric(value) {
        if (!value || typeof value !== 'object' || Array.isArray(value)) throw Error('Saved sound parameters are missing');
        for (const key of keys) {
            const v = value[key], bound = spec.schema[key];
            if (typeof v !== 'number' || !Number.isFinite(v) || v < bound[0] || v > bound[1] || (bound[2] && !Number.isInteger(v))) throw Error('Invalid saved sound parameter: ' + key);
        }
    }
    function finite(value, low, high) { return typeof value === 'number' && Number.isFinite(value) && value >= low && value <= high; }
    function material(value) {
        if (value === null || value === undefined) return;
        if (value.format !== 'dual-oscillator-materials/1' || value.cycle_size !== 2048 || !Array.isArray(value.sides) || value.sides.length !== 2) throw Error('Invalid saved material state');
        for (const side of value.sides) {
            if (!Array.isArray(side.frames) || side.frames.length < 1 || side.frames.length > 32 || side.frames.some(frame => !Array.isArray(frame) || frame.length !== 2048 || frame.some(v => !finite(v, -2, 2)))) throw Error('Invalid saved wavetable');
            if (!Array.isArray(side.partials) || side.partials.length !== 32 || side.partials.some(row => !Array.isArray(row) || row.length !== 4 || !finite(row[0], .0625, 64) || !finite(row[1], 0, 1) || !finite(row[2], 0, 1) || !finite(row[3], -1, 1))) throw Error('Invalid saved partials');
            if (!Array.isArray(side.spectra) || side.spectra.length !== 512 || side.spectra.some(v => !finite(v, 0, 16))) throw Error('Invalid saved spectra');
            const source = side.source;
            if (!source || typeof source.id !== 'string' || source.id.length > 200 || typeof source.path !== 'string' || source.path.length > 4096 || source.path.includes('\0') || !Number.isInteger(source.frames) || source.frames < 0 || source.frames > MAX_FRAMES || !finite(source.sample_rate, 8000, 192000) || source.frames > Math.ceil(source.sample_rate * 10) || (source.frames && !/^audio-[A-Za-z0-9_-]+$/.test(source.id))) throw Error('Invalid saved audio source');
        }
    }
    numeric(document.parameters);
    for (const field of ['scene_a', 'scene_b']) if (document[field] !== null && document[field] !== undefined) numeric(document[field]);
    for (const field of ['materials', 'scene_materials_a', 'scene_materials_b']) material(document[field]);
    return document;
}

function nativePath(value, platform = process.platform) {
    if (typeof value !== 'string' || !value || value.length > 8192 || value.includes('\0')) throw Error('Invalid file path');
    // Max slash paths use Volume:/folder on macOS. Resolve the actual mounted
    // volume, including the boot volume's /Volumes symlink; never strip its name.
    if (platform === 'darwin' && /^[^/:]+:\//.test(value)) {
        const colon = value.indexOf(':'), volume = value.slice(0, colon);
        if (volume === '.' || volume === '..') throw Error('Invalid volume name');
        return path.join(fs.realpathSync('/Volumes/' + volume), value.slice(colon + 2));
    }
    return path.resolve(value);
}
function readExact(fd, length, position) {
    const data = Buffer.alloc(length); let at = 0;
    while (at < length) { const n = fs.readSync(fd, data, at, length - at, position + at); if (!n) throw Error('Audio file is truncated'); at += n; }
    return data;
}
function extended80(b, at) {
    const sign = b[at] & 128 ? -1 : 1, exp = ((b[at] & 127) << 8) | b[at + 1];
    return sign * (b.readUInt32BE(at + 2) * 4294967296 + b.readUInt32BE(at + 6)) * Math.pow(2, exp - 16383 - 63);
}
function audioInfo(fd) {
    const size = fs.fstatSync(fd).size;
    if (size < 12) throw Error('Audio file is truncated');
    const h = readExact(fd, 12, 0), magic = h.toString('ascii', 0, 4), type = h.toString('ascii', 8, 12);
    const wave = (magic === 'RIFF' || magic === 'RIFX') && type === 'WAVE';
    const aiff = magic === 'FORM' && (type === 'AIFF' || type === 'AIFC');
    if (!wave && !aiff) throw Error('Use uncompressed WAV or AIFF source audio');
    let le = wave && magic === 'RIFF';
    const u16 = (b, at) => le ? b.readUInt16LE(at) : b.readUInt16BE(at);
    const u32 = (b, at) => le ? b.readUInt32LE(at) : b.readUInt32BE(at);
    const declared = (wave ? u32(h, 4) : h.readUInt32BE(4)) + 8;
    if (declared > size || declared < 12) throw Error('Audio file is truncated');
    let result = null, data = null, count = 0;
    for (let at = 12; at + 8 <= declared;) {
        if (++count > 4096) throw Error('Too many audio chunks');
        const ch = readExact(fd, 8, at), name = ch.toString('ascii', 0, 4), len = wave ? u32(ch, 4) : ch.readUInt32BE(4), start = at + 8;
        if (start + len > declared) throw Error('Audio chunk is truncated');
        if (wave && name === 'fmt ') {
            if (len < 16 || len > 65536) throw Error('Invalid WAV format chunk');
            const b = readExact(fd, Math.min(len, 40), start);
            let encoding = u16(b, 0);
            if (encoding === 65534) {
                if (len < 40 || u16(b, 16) < 22) throw Error('Invalid extensible WAV format');
                encoding = u16(b, 24);
                const guid = b.subarray(26, 40).toString('hex');
                if (guid !== '000000001000800000aa00389b71') throw Error('Unsupported WAV codec');
            }
            result = {channels:u16(b, 2), sampleRate:u32(b, 4), block:u16(b, 12), bits:u16(b, 14), float:encoding === 3, little:le, unsigned:encoding === 1 && u16(b, 14) === 8};
            if (encoding !== 1 && encoding !== 3) throw Error('Use uncompressed WAV source audio');
        } else if (wave && name === 'data' && !data) data = {offset:start, bytes:len};
        else if (aiff && name === 'COMM') {
            if (len < (type === 'AIFC' ? 22 : 18)) throw Error('Invalid AIFF format chunk');
            const b = readExact(fd, Math.min(len, 22), start), codec = type === 'AIFC' ? b.toString('ascii', 18, 22) : 'NONE';
            if (!['NONE', 'sowt', 'fl32', 'FL32', 'fl64', 'FL64'].includes(codec)) throw Error('Use uncompressed AIFF source audio');
            result = {channels:b.readUInt16BE(0), declaredFrames:b.readUInt32BE(2), bits:b.readUInt16BE(6), sampleRate:extended80(b, 8), little:codec === 'sowt', float:/^fl(32|64)$/i.test(codec), unsigned:false};
            result.block = result.channels * result.bits / 8;
        } else if (aiff && name === 'SSND' && !data) {
            if (len < 8) throw Error('Invalid AIFF sound chunk');
            const b = readExact(fd, 8, start), offset = b.readUInt32BE(0);
            if (offset > len - 8) throw Error('Invalid AIFF sound offset');
            data = {offset:start + 8 + offset, bytes:len - 8 - offset};
        }
        at = start + len + (len & 1);
    }
    if (!result || !data || !Number.isFinite(result.sampleRate) || result.sampleRate < 8000 || result.sampleRate > 192000 || !Number.isInteger(result.channels) || result.channels < 1 || result.channels > 64) throw Error('Invalid source audio metadata');
    if (!(result.float ? [32, 64] : [8, 16, 24, 32]).includes(result.bits) || result.block !== result.channels * result.bits / 8 || data.bytes % result.block) throw Error('Invalid or unsupported source audio sample format');
    result.frames = data.bytes / result.block;
    if (result.declaredFrames !== undefined && result.declaredFrames > result.frames) throw Error('AIFF audio is truncated');
    return Object.assign(result, data);
}
function monoWave(filename, frames, sampleRate) {
    if (!Number.isInteger(frames) || frames < 1 || frames > MAX_FRAMES || !Number.isFinite(sampleRate) || sampleRate < 8000 || sampleRate > 192000 || frames > Math.ceil(sampleRate * 10)) throw Error('Invalid saved source duration/rate');
    const fd = fs.openSync(filename, 'r');
    try {
        const info = audioInfo(fd);
        if (Math.abs(info.sampleRate - sampleRate) > .1 || info.frames < frames) throw Error('Saved source metadata no longer matches ' + filename);
        const output = Buffer.alloc(56 + frames * 4);
        output.write('RIFF', 0); output.writeUInt32LE(output.length - 8, 4); output.write('WAVEfmt ', 8); output.writeUInt32LE(16, 16);
        output.writeUInt16LE(3, 20); output.writeUInt16LE(1, 22); output.writeUInt32LE(Math.round(sampleRate), 24); output.writeUInt32LE(Math.round(sampleRate) * 4, 28); output.writeUInt16LE(4, 32); output.writeUInt16LE(32, 34);
        output.write('fact', 36); output.writeUInt32LE(4, 40); output.writeUInt32LE(frames, 44); output.write('data', 48); output.writeUInt32LE(frames * 4, 52);
        const width = info.bits / 8, channels = Math.min(2, info.channels);
        for (let at = 0; at < frames; at += 4096) {
            const count = Math.min(4096, frames - at), input = readExact(fd, count * info.block, info.offset + at * info.block);
            for (let i = 0; i < count; i++) {
                let value = 0;
                for (let c = 0; c < channels; c++) {
                    const p = i * info.block + c * width; let sample;
                    if (info.float) sample = width === 4 ? (info.little ? input.readFloatLE(p) : input.readFloatBE(p)) : (info.little ? input.readDoubleLE(p) : input.readDoubleBE(p));
                    else if (width === 1) sample = info.unsigned ? (input[p] - 128) / 128 : input.readInt8(p) / 128;
                    else sample = (info.little ? input.readIntLE(p, width) : input.readIntBE(p, width)) / Math.pow(2, info.bits - 1);
                    value += (Number.isFinite(sample) ? Math.max(-1, Math.min(1, sample)) : 0) / channels;
                }
                output.writeFloatLE(value, 56 + (at + i) * 4);
            }
        }
        return output;
    } finally { fs.closeSync(fd); }
}
function hash(bytes) { return crypto.createHash('sha256').update(bytes).digest('hex'); }
function sameBytes(filename, bytes) { return fs.statSync(filename).size === bytes.length && hash(fs.readFileSync(filename)) === hash(bytes); }
function safeRemove(filename) { try { fs.unlinkSync(filename); } catch (_) {} }
function writeVerified(filename, bytes, hook) {
    const fd = fs.openSync(filename, 'wx');
    try {
        let at = 0;
        while (at < bytes.length) { const n = fs.writeSync(fd, bytes, at, Math.min(65536, bytes.length - at)); if (!n) throw Error('File could not be written completely'); at += n; }
        fs.fsyncSync(fd);
    } finally { fs.closeSync(fd); }
    if (hook) hook('written', filename);
    if (!sameBytes(filename, bytes)) throw Error('Saved file verification failed');
}
function commitBundle(requestFile, options = {}) {
    requestFile = nativePath(requestFile);
    if (fs.statSync(requestFile).size > MAX_JSON) throw Error('Save request exceeds 64 MB');
    const raw = fs.readFileSync(requestFile);
    const request = JSON.parse(raw.toString('utf8'));
    if (request.format !== 'dual-oscillator-save/1' || typeof request.token !== 'string' || !/^[A-Za-z0-9_-]{1,160}$/.test(request.token) || !request.document || !Array.isArray(request.assets) || !Array.isArray(request.bindings) || request.assets.length > 6) throw Error('Invalid save request');
    const destination = nativePath(request.destination), directory = path.dirname(destination);
    if (path.dirname(requestFile) !== directory || path.basename(requestFile) !== '.dualosc-save-' + request.token + '.request.json') throw Error('Save request must be staged beside its destination');
    const document = validateDocument(JSON.parse(JSON.stringify(request.document))), temporary = [], paths = [], hook = options.hook;
    try {
        for (let i = 0; i < request.assets.length; i++) {
            const asset = request.assets[i], source = nativePath(asset.path), bytes = monoWave(source, asset.frames, asset.sample_rate), digest = hash(bytes);
            let name = 'dualosc-audio-' + digest + '.wav', target = path.join(directory, name);
            if (!fs.existsSync(target)) {
                // On drives without hard links, prior copies use a unique suffix.
                // Reuse only a complete file whose bytes match this exact audio.
                const prefix = 'dualosc-audio-' + digest + '-';
                const prior = fs.readdirSync(directory).find(n => n.startsWith(prefix) && n.endsWith('.wav') && sameBytes(path.join(directory, n), bytes));
                if (prior) { name = prior; target = path.join(directory, prior); }
            }
            if (fs.existsSync(target)) { if (!sameBytes(target, bytes)) throw Error('An existing audio sidecar has changed: ' + name); }
            else {
                const stage = path.join(directory, '.dualosc-save-' + request.token + '-' + i + '.wav.part'); temporary.push(stage);
                writeVerified(stage, bytes, hook);
                if (hook) hook('before_audio_commit', target);
                // link is an atomic, no-overwrite publication. Existing/reused WAVs
                // are immutable and never need rollback or a destructive backup.
                try { fs.linkSync(stage, target); }
                catch (error) {
                    if (error.code === 'EEXIST') { if (!sameBytes(target, bytes)) throw error; }
                    else if (['EPERM','EOPNOTSUPP','ENOTSUP','ENOSYS','EXDEV'].includes(error.code)) {
                        // COPYFILE_EXCL cannot touch an existing WAV. Its unique
                        // name is unreferenced until the verified JSON commits.
                        // A crash can leave an orphan, but never a partial file
                        // behind a previously saved sound's source reference.
                        name = 'dualosc-audio-' + digest + '-' + request.token + '.wav';target = path.join(directory, name);
                        try { fs.copyFileSync(stage, target, fs.constants.COPYFILE_EXCL); }
                        catch (copyError) { if (copyError.code !== 'EEXIST' || !sameBytes(target, bytes)) throw copyError; }
                        const fd = fs.openSync(target, 'r');try { fs.fsyncSync(fd); } finally { fs.closeSync(fd); }
                        if (!sameBytes(target, bytes)) throw Error('Saved audio verification failed');
                    } else throw error;
                }
                safeRemove(stage);
            }
            paths.push({id:asset.id || '', path:target, name:name});
        }
        const fields = ['materials', 'scene_materials_a', 'scene_materials_b'];
        const bound = {};
        for (const binding of request.bindings) {
            if (!fields.includes(binding.field) || !Number.isInteger(binding.side) || binding.side < 0 || binding.side > 1 || !Number.isInteger(binding.asset) || !paths[binding.asset]) throw Error('Invalid source binding');
            const side = document[binding.field] && document[binding.field].sides && document[binding.field].sides[binding.side];
            if (!side || !side.source || !side.source.frames) throw Error('Source binding has no material audio');
            const asset = request.assets[binding.asset];
            if (side.source.frames !== asset.frames || Math.abs(side.source.sample_rate - asset.sample_rate) > .1 || side.source.id !== asset.id) throw Error('Source binding metadata mismatch');
            side.source.path = paths[binding.asset].name; bound[binding.field + ':' + binding.side] = true;
        }
        for (const field of fields) if (document[field] && Array.isArray(document[field].sides)) document[field].sides.forEach((side, i) => { if (side.source && side.source.frames && !bound[field + ':' + i]) throw Error('Audio source was not collected'); });
        const content = Buffer.from(JSON.stringify(document, null, 2).replace(/[\u007f-\uffff]/g, c => '\\u' + c.charCodeAt(0).toString(16).padStart(4, '0')), 'utf8');
        if (content.length > MAX_JSON) throw Error('Saved sound exceeds 64 MB');
        const stage = path.join(directory, '.dualosc-save-' + request.token + '.json.part'); temporary.push(stage);
        writeVerified(stage, content, hook); JSON.parse(fs.readFileSync(stage, 'utf8'));
        if (hook) hook('before_json_commit', destination);
        // The only overwrite is the final atomic rename, after every dependency
        // has been published and verified. Any earlier error leaves old bytes intact.
        fs.renameSync(stage, destination);
        // Directory fsync is best effort on platforms which do not support it.
        try { const fd = fs.openSync(directory, 'r'); try { fs.fsyncSync(fd); } finally { fs.closeSync(fd); } } catch (_) {}
        return {token:request.token, destination, paths};
    } finally {
        temporary.forEach(safeRemove);
        // Published content-addressed WAVs are harmless if the JSON commit fails.
        // Keep them: another instrument instance may already have reused one.
        // Cached Max stages are transaction-owned. Durable paths and external
        // imported sources are never deleted by the save worker.
        for (const asset of request.assets) if (asset.staged) {
            try { const p = nativePath(asset.path); if (path.dirname(p) === directory && path.basename(p).startsWith('.dualosc-save-' + request.token + '-source-')) safeRemove(p); } catch (_) {}
        }
        safeRemove(requestFile);
    }
}
module.exports = {nativePath, audioInfo, monoWave, commitBundle, validateDocument};
