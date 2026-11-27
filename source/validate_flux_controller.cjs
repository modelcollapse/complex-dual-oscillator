/* Behavioral verification with deterministic Max js / Task / File mocks.
 * Does not execute native Max, DSP, an audio interface, or the SOMA hardware. */
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const vm = require('node:vm');
const root = process.argv[2] || path.resolve(__dirname, '..');
const contract = JSON.parse(fs.readFileSync(path.join(root, 'source/flux_contract.json'), 'utf8'));
const sourceText = fs.readFileSync(path.join(root, 'flux_settings.js'), 'utf8');
const plain = value => JSON.parse(JSON.stringify(value));
const tests = [];
function test(name, body) { body(); tests.push(name); }
function near(actual, expected, label, tolerance = 1e-9) {
    assert(Math.abs(actual - expected) <= tolerance, `${label}: ${actual} != ${expected}`);
}

function hardware() {
    const values = {}, named = {}, events = [], files = {}, tasks = [], openedFiles = [];
    let now = 1000, counter = 0, sequence = 0, play = 1;
    const keys = [...Object.keys(contract.settings), ...contract.meter_arguments,
                  'source_mode', 'calibration_status', 'capture1_status', 'capture2_status'];
    for (const key of keys) {
        named[key] = {
            message(type, value) {
                assert.equal(type, 'set', `UI ${key} emitted instead of updating silently`);
                values[key] = value;
                events.push({kind:'ui', name:key, value, at:now});
            },
            getvalueof() { return values[key]; }
        };
    }
    class ClockDate extends Date {
        constructor(...args) { super(...(args.length ? args : [now])); }
        static now() { return now; }
    }
    class MockTask {
        constructor(fn, scope) {
            Object.assign(this, {fn, scope, order:++sequence, canceled:false, freed:false});
            tasks.push(this);
        }
        schedule(delay) { assert(!this.freed); this.due = now + delay; }
        cancel() { this.canceled = true; }
        freepeer() { assert(!this.freed, 'Task freed twice'); this.freed = true; }
        get valid() { return !this.freed; }
    }
    class MockFile {
        constructor(name, mode) {
            Object.assign(this, {name, mode, isopen:mode === 'write' || Object.hasOwn(files, name)});
            openedFiles.push(this);
        }
        get eof() { return Buffer.byteLength(files[this.name] || '', 'utf8'); }
        set eof(value) { files[this.name] = (files[this.name] || '').slice(0, value); }
        readstring(size) { assert(this.isopen); return files[this.name].slice(0, size); }
        writestring(text) { assert(this.isopen); files[this.name] = text; }
        close() { this.isopen = false; }
    }
    const context = {
        patcher:{getnamed:name => named[name]}, Date:ClockDate, Task:MockTask, File:MockFile,
        arrayfromargs:args => Array.from(args),
        outlet(index, value) {
            events.push({kind:'outlet', index, value:plain(value), at:now});
            if (index === 3) { assert.equal(value, 'bang'); play = 0; }
        }
    };
    vm.createContext(context);
    vm.runInContext(sourceText, context, {filename:'flux_settings.js'});
    function advance(ms) {
        const end = now + ms;
        let count = 0;
        while (true) {
            const ready = tasks.filter(t => !t.canceled && !t.fired && t.due <= end)
                .sort((a, b) => a.due - b.due || a.order - b.order)[0];
            if (!ready) break;
            now = Math.max(now,ready.due);
            ready.fired = true;
            ready.fn.call(ready.scope);
            assert(++count < 100, 'Unexpected Task loop');
        }
        now = end;
    }
    const h = {
        c:context, values, named, events, files, tasks, openedFiles, advance,
        stall(ms) { now += ms; },
        get play() { return play; },
        set play(value) { play = value; },
        get now() { return now; },
        clear() { events.length = 0; },
        outputs(index) { return events.filter(e => e.kind === 'outlet' && e.index === index).map(e => e.value); },
        physicalEvents() { return events.filter(e=>e.kind==='outlet' && [0,2,4].includes(e.index)); },
        param(key, index = 0) { return this.outputs(index).filter(v => Array.isArray(v) && v[0] === key).at(-1)?.[1]; },
        status() { return this.outputs(1).at(-1) || context.lastStatus || ''; },
        document() { return plain(context.settingsDocument()); },
        state() {
            return plain({settings:context.settings, calibration:context.calibration, captures:context.captures,
                          source:context.sourceMode, active:context.cvEnabled, generation:context.sourceGeneration,
                          phase:context.transitionPhase, queue:context.physicalQueue,
                          flushDue:context.flushTask?.due ?? null, enableDue:context.enableTask?.due ?? null,
                          rawFrames:context.rawFrames, lastCounter:context.lastCounter});
        },
        edit(key, value) {
            values[key] = value; // Simulates the UI value already changing before its callback.
            return context.set_param(key, value);
        },
        frame(raw = [0.1, 0.2, 0, 0], extra = {}) {
            advance(extra.ms === undefined ? 40 : extra.ms);
            if (extra.count !== undefined) counter = extra.count;
            else if (!extra.freeze) counter++;
            context.meter(...raw, ...(extra.live || [48, 0.25, 1, 0, 0, 0]), counter);
        },
        steady(pitch, raw = {}, count = 12) {
            for (let i = 0; i < count; i++) this.frame([pitch, raw.vel ?? 0.2, raw.g1 ?? 0, raw.g2 ?? 0]);
        },
        calibrate({raw0 = 0.137, raw1 = 0.237, note0 = 48.25, note1 = 60.25} = {}) {
            this.edit('reference_note1', note0);
            this.edit('reference_note2', note1);
            this.steady(raw0);
            assert.equal(context.capture_pitch(0), true, this.status());
            this.steady(raw1);
            assert.equal(context.capture_pitch(1), true, this.status());
            const applied=context.apply_pitch();
            advance(50);
            return applied;
        },
        load(document, name = 'settings.json') {
            files[name] = JSON.stringify(document);
            context.load_from(name);
        },
        initialize() { context.init(); advance(50); this.clear(); return this; }
    };
    return h;
}

test('Defaults initialize every setting with calibration and hardware source off, and mute without auto-PLAY', () => {
    const h = hardware();
    h.c.init();
    assert.equal(h.play,0,'Initialization must mute before any physical changes');
    assert.deepEqual(h.physicalEvents(),[],'Initialization changed physical routing before the mute hold');
    h.advance(50);
    assert.deepEqual(h.document().settings, Object.fromEntries(Object.entries(contract.settings).map(([k,v]) => [k,v[2]])));
    assert.equal(h.c.calibration, null);
    assert.equal(h.values.source_mode, 0);
    assert.equal(h.param('cv_enable'), 0);
    assert.equal(h.param('cal_valid'), 0);
    assert.equal(h.play, 0);
    assert.deepEqual(h.outputs(4), [[1,2,3,4]]);
    assert.equal(h.param('cv_target1', 2), 2);
    assert.equal(h.param('cv_target2', 2), 1);
    for (const key of contract.gen_parameters) assert.equal(h.param(key), contract.settings[key][2], key);
    assert.equal(h.values.live_note,'\u2014','An uncalibrated pitch display implied a measured musical note');
    assert(!h.status().includes('Native Max/hardware'),'Developer verification text leaked into the product status');
});

test('Source enable needs calibration, mutes first, holds routing for 50 ms, then enables after a further 10 ms', () => {
    const h = hardware().initialize();
    h.values.source_mode = 1;
    h.c.source(1);
    assert.equal(h.values.source_mode, 0);
    assert.equal(h.c.enableTask, null);
    assert.match(h.status(), /Calibrate pitch/);
    assert.equal(h.calibrate(), true);
    h.play = 1; h.clear();
    h.c.source(1);
    assert.equal(h.play, 0);
    assert.deepEqual(h.physicalEvents(),[]);
    assert.equal(h.values.source_mode, 1);
    h.advance(49);
    assert.deepEqual(h.physicalEvents(),[]);
    h.advance(1);
    assert.equal(h.param('cv_enable'), 0);
    h.advance(9);
    assert.equal(h.param('cv_enable'),0);
    h.advance(1);
    assert.equal(h.param('cv_enable'), 1);
    assert.equal(h.play, 0);
    h.c.source(0);
    assert.equal(h.c.cvEnabled,1,'Requested Manual source prematurely disconnected physical CV');
    h.advance(49);
    assert.equal(h.c.cvEnabled,1);
    h.advance(1);
    assert.equal(h.param('cv_enable'), 0);
    assert.equal(h.values.source_mode, 0);
});

test('Two measured notes produce correct offset and slope while preserving fractional notes, slides, and reversed polarity', () => {
    const h = hardware().initialize();
    assert.equal(h.calibrate(), true);
    near(h.param('pitch_scale'), 120, 'scale');
    near(h.param('pitch_offset'), 31.81, 'offset');
    const f = input => h.c.calibration.scale * input + h.c.calibration.offset;
    near(f(0.137), 48.25, 'first reference');
    near(f(0.237), 60.25, 'second reference');
    near(f(0.187), 54.25, 'intermediate fractional pitch');
    near(f(0.1871) - f(0.187), 0.012, 'small continuous movement');
    near(f(0.337), 72.25, 'extrapolated octave');
    assert.equal(h.calibrate({raw0:0.4, raw1:0.2, note0:36.5, note1:60.5}), true);
    near(h.c.calibration.scale, -120, 'negative polarity');
    near(h.c.calibration.scale * 0.3 + h.c.calibration.offset, 48.5, 'negative polarity midpoint');
});

test('Captures require enough advancing DSP frames; repeated counters and old histories cannot fake freshness', () => {
    const h = hardware().initialize();
    assert.equal(h.c.capture_pitch(0), false);
    h.steady(0.2, {}, 7);
    assert.equal(h.c.capture_pitch(0), false);
    h.frame([0.2,0.2,0,0]);
    assert.equal(h.c.capture_pitch(0), true);
    const before = plain(h.c.captures);
    for (let i = 0; i < 6; i++) h.frame([0.2,0.2,0,0], {freeze:true});
    assert.equal(h.c.capture_pitch(1), false);
    assert.match(h.status(), /fresh advancing/);
    assert.deepEqual(plain(h.c.captures), before);
    h.frame([0.2,0.2,0,0]);
    assert.equal(h.c.rawFrames.length, 1, 'History survived a >200 ms interruption');
    assert.equal(h.c.capture_pitch(1), false);
    const count = h.c.rawFrames.length;
    h.c.meter(1,2,3);
    h.c.meter(0.2,0.2,0,0,48,1,1,0,0,0,NaN);
    assert.equal(h.c.rawFrames.length, count);
    h.steady(0.2, {}, 7);
    assert.equal(h.c.capture_pitch(1), true);
});

test('Moving or clipped pitch is rejected; unrelated movement does not obstruct a stable pitch capture', () => {
    const h = hardware().initialize();
    for (let i = 0; i < 12; i++) h.frame([0.2 + (i % 2) * 0.001, i / 20, 0, 0]);
    assert.equal(h.c.capture_pitch(0), false);
    assert.match(h.status(), /Pitch is moving/);
    h.steady(0.98);
    assert.equal(h.c.capture_pitch(0), false);
    assert.match(h.status(), /clipping/);
    for (let i = 0; i < 12; i++) h.frame([0.25 + (i % 2) * 0.0002, i / 20, -0.3 + i / 20, 0]);
    assert.equal(h.c.capture_pitch(0), true);
    near(h.c.captures[0].raw, 0.2501, 'rolling mean');
});

test('Degenerate note intervals, too-small raw spans, and implausible scales leave the previous calibration intact', () => {
    const h = hardware().initialize();
    assert(h.calibrate());
    const active = plain(h.c.calibration);
    for (const scenario of [
        {raw0:0.2,raw1:0.3,note0:48,note1:53.99},
        {raw0:0.2,raw1:0.205,note0:48,note1:60},
        {raw0:0.2,raw1:0.215,note0:24,note1:60},
        {raw0:0.2,raw1:0.2,note0:48,note1:60}
    ]) {
        assert.equal(h.calibrate(scenario), false);
        assert.deepEqual(plain(h.c.calibration), active);
        assert.match(h.status(), /^Calibration rejected:/);
    }
});

test('Invalid values and cross-field settings reject atomically, restore UI, and preserve an enabled source', () => {
    const h = hardware().initialize();
    assert(h.calibrate()); h.c.source(1); h.advance(60); h.play = 1;
    const before = h.state();
    for (const [key,value] of [
        ['ch_pitch',2], ['ch_vel',2.5], ['ch_g1',1025], ['gate_off',0.04],
        ['gate_on',0.01], ['vel_min',0.8], ['g1_center',0.5], ['g2_max',-0.1],
        ['vel_curve',NaN], ['transpose',Infinity], ['g1_depth','0.5'], ['g2_depth',null]
    ]) {
        h.clear(); assert.equal(h.edit(key,value), false, key);
        assert.deepEqual(h.state(), before, key);
        assert.equal(h.values[key], before.settings[key], 'Rejected UI value was not restored');
        for (const index of [0,2,3,4]) assert.deepEqual(h.outputs(index), [], 'Rejected setting changed routing/audio');
        assert.equal(h.play, 1);
    }
    h.c.set_param('__proto__', 1);
    assert.deepEqual(h.state(), before);
});

test('Live controls preserve enable; mapping/range/target edits mute; pitch-channel edits invalidate calibration and captures', () => {
    const h = hardware().initialize();
    assert(h.calibrate()); h.c.source(1); h.advance(60); h.play = 1; h.clear();
    for (const [key,value] of [['transpose',0.5],['vel_curve',2],['g1_depth',-0.6],['g2_depth',0.8],['pitch_slew_ms',10],['vel_slew_ms',15],['g1_slew_ms',20],['g2_slew_ms',25]]) {
        assert.equal(h.edit(key,value), true);
        assert.equal(h.c.cvEnabled, 1);
    }
    assert.equal(h.play, 1);
    const active = plain(h.c.calibration);
    h.edit('reference_note1',49);
    assert.equal(h.c.sourceMode, 0); assert.equal(h.play, 0);
    assert.equal(h.c.cvEnabled,1,'A critical edit disconnected CV before the fade');
    assert.equal(h.c.captures[0], null);
    assert(h.c.captures[1]);
    assert.deepEqual(plain(h.c.calibration), active, 'Editing a pending reference erased active calibration');
    h.advance(50);
    h.c.source(1); h.advance(60); h.play = 1;
    h.edit('cv_target1',16);
    assert.equal(h.c.cvEnabled,1); assert.equal(h.play,0);
    h.advance(50);
    assert.equal(h.c.cvEnabled,0);
    assert.equal(h.param('cv_target1',2), 16);
    h.clear(); h.edit('cv_target1',16);
    assert.equal(h.param('cv_target1',2),16, 'Unchanged target was not propagated');
    h.edit('ch_pitch',9);
    assert.equal(h.c.calibration,null);
    assert.deepEqual(plain(h.c.captures),[null,null]);
    assert.equal(h.c.rawFrames.length,0);
    h.advance(50);
    assert.equal(h.param('cal_valid'),0);
    assert.equal(h.values.live_note,'\u2014');
    assert.deepEqual(h.outputs(4).at(-1),[9,2,3,4]);
});

test('Input captures use the selected raw channel, accept moving gestures, enforce ranges, and respect bipolar centers', () => {
    const h = hardware().initialize();
    for (let i=0;i<12;i++) h.frame([0.1+i*0.002,0.1,-0.2+i*0.01,0.1]);
    assert.equal(h.c.capture_input('g1_center'),true, h.status());
    near(h.c.settings.g1_center,-0.145,'gesture mean');
    assert.equal(h.c.capture_input('vel_min'),true);
    near(h.c.settings.vel_min,0.1,'expression channel');
    const before = h.document();
    h.steady(0.2,{vel:0.05,g1:0.6});
    assert.equal(h.c.capture_input('vel_max'),false);
    assert.equal(h.c.capture_input('g1_center'),false);
    assert.deepEqual(h.document(),before);
    h.edit('g1_bipolar',0);
    assert.equal(h.edit('g1_center',0.75),true,'Unipolar center need not lie inside min/max');
    assert.equal(h.edit('g1_bipolar',1),false,'Invalid center entered bipolar mode');
    assert.equal(h.c.settings.g1_bipolar,0);
    h.steady(0.2,{g2:-0.98});
    assert.equal(h.c.capture_input('g2_min'),false);
    h.advance(201);
    assert.equal(h.c.capture_input('vel_min'),false);
});

test('Complete hardware JSON round-trips calibrated and uncalibrated settings with source and playback off', () => {
    const h = hardware().initialize();
    h.edit('ch_pitch',9);
    assert(h.calibrate());
    h.edit('vel_curve',1.7); h.edit('g1_depth',-0.35); h.edit('cv_target2',16);
    const before = h.document();
    h.c.source(1); h.advance(60); h.play = 1;
    h.c.save_to('/tmp/my', 'FLUX setup.json');
    const saved = JSON.parse(h.files['/tmp/my FLUX setup.json']);
    assert.deepEqual(saved,before);
    assert(!Object.hasOwn(saved,'source_mode'));
    assert(!Object.hasOwn(saved.settings,'source_mode'));
    assert(!Object.hasOwn(saved.calibration,'scale'),'Stored coefficients must be derived from points');
    assert.equal(h.play,1,'Saving should not change playback');
    h.edit('transpose',12);
    h.c.load_from('/tmp/my', 'FLUX setup.json');
    assert.deepEqual(h.document(),before);
    assert.equal(h.c.sourceMode,0); assert.equal(h.play,0);
    assert.equal(h.c.cvEnabled,1,'Loading disconnected CV before the fade');
    h.advance(50);
    assert.equal(h.c.cvEnabled,0);
    assert.equal(h.values.ch_pitch,9);
    assert.equal(h.c.rawFrames.length,0);
    near(h.c.calibration.scale,120,'re-derived scale');
    const uncalibrated = hardware().initialize().document();
    h.load(uncalibrated);
    h.advance(50);
    assert.equal(h.c.calibration,null);
    assert.equal(h.param('cal_valid'),0);
    assert.equal(h.openedFiles.every(f=>!f.isopen),true);
});

test('Malformed, oversized, incomplete, extra-key, and invalid calibration files leave all working state untouched', () => {
    const h = hardware().initialize();
    assert(h.calibrate()); h.c.source(1); h.advance(60); h.play = 1;
    const before = h.state();
    const valid = h.document();
    const invalid = [];
    const change = fn => { const doc=plain(valid); fn(doc); invalid.push(JSON.stringify(doc)); };
    change(d=>d.format='wrong-format');
    change(d=>delete d.settings.gate_off);
    change(d=>d.settings.vel_curve='2');
    change(d=>d.settings.ch_pitch=d.settings.ch_vel);
    change(d=>d.settings.source_mode=1);
    change(d=>d.source_mode=1);
    change(d=>d.calibration.points[1].raw=d.calibration.points[0].raw);
    change(d=>d.calibration.points[1].note=d.calibration.points[0].note+2);
    change(d=>d.calibration.points[0].raw=0.98);
    change(d=>d.calibration.points[0].note=null);
    change(d=>d.calibration.scale=120);
    change(d=>delete d.calibration);
    invalid.push('{broken', ' '.repeat(65537), '[]', 'null', JSON.stringify(valid).replace('"vel_curve":1','"vel_curve":1e309'));
    for (const text of invalid) {
        h.files['bad.json']=text; h.clear(); h.c.load_from('bad.json');
        assert.deepEqual(h.state(),before);
        assert.equal(h.play,1);
        for (const index of [0,2,3,4]) assert.deepEqual(h.outputs(index),[]);
        assert.match(h.status(),/^Load failed:/);
    }
    assert(h.openedFiles.every(f=>!f.isopen),'Rejected read left a file open');
});

test('Rapid source changes, settings loads, deletion, and init cancel stale Tasks and free native peers', () => {
    const h = hardware().initialize();
    assert(h.calibrate());
    const doc=h.document();
    h.c.source(1); const old=h.tasks.at(-1);
    h.advance(20); h.c.source(0); h.clear();
    old.fn.call(old.scope); h.advance(100);
    assert.equal(h.param('cv_enable'),0,'Manual source did not complete its mute hold');
    assert(!h.outputs(0).some(v=>v[0]==='cv_enable' && v[1]===1),'Canceled source enabled');
    h.c.source(1); const superseded=h.tasks.at(-1);
    h.advance(10); h.c.source(1);
    superseded.fn.call(superseded.scope);
    h.advance(49); assert.equal(h.c.cvEnabled,0);
    h.advance(1); assert.equal(h.c.cvEnabled,0);
    h.advance(10); assert.equal(h.c.cvEnabled,1);
    h.c.source(1); const preLoad=h.tasks.at(-1);
    h.load(doc); h.clear(); preLoad.fn.call(preLoad.scope); h.advance(49);
    assert.equal(h.c.cvEnabled,1); assert.deepEqual(h.physicalEvents(),[]);
    h.advance(1); assert.equal(h.c.cvEnabled,0);
    assert(!h.outputs(0).some(v=>v[0]==='cv_enable' && v[1]===1));
    h.c.source(1); h.advance(50); const staleEnable=h.c.enableTask;
    h.c.source(0); h.clear(); staleEnable.fn.call(staleEnable.scope); h.advance(50);
    assert(!h.outputs(0).some(v=>v[0]==='cv_enable' && v[1]===1),'Canceled settle Task enabled CV');
    h.c.source(1); const preDelete=h.tasks.at(-1);
    h.c.notifydeleted(); h.clear(); preDelete.fn.call(preDelete.scope); h.advance(50);
    assert.equal(h.events.length,0);
    h.c.init(); h.advance(50);
    assert.equal(h.c.calibration,null); assert.equal(h.c.cvEnabled,0);
    assert(h.tasks.every(t=>t.freed),'A native Task peer was not freed');
});

test('An enabled zero-VEL source remains physically intact through the mute hold; queued edits flush in order before a separately timed enable', () => {
    const h=hardware().initialize();
    assert(h.calibrate()); h.c.source(1); h.advance(60);
    h.frame([0.2,0,0,0],{live:[55,0,0,0,0,1]});
    h.play=1; h.clear();
    h.edit('vel_max',0.7);
    const firstFlush=h.c.flushTask;
    assert.equal(h.play,0);
    assert.equal(h.c.cvEnabled,1,'Zero-VEL CV disconnected before parent fade');
    assert.equal(h.values.source_mode,0,'UI must show the requested Manual source during fade');
    assert.equal(h.events.filter(e=>e.kind==='outlet')[0].index,3,'Mute was not the first emitted event');
    assert.deepEqual(h.physicalEvents(),[]);
    h.advance(20);
    h.edit('vel_curve',2);
    h.edit('cv_target1',16);
    h.edit('ch_g1',9);
    h.frame([0.2,0,0.4,0],{ms:5,live:[55,0,0,0,0,1]});
    assert.equal(h.c.capture_input('g1_center'),false,'Capture used a mapping that was still queued');
    h.advance(5);
    assert.equal(h.c.apply_pitch(),true); // Preserve ordered cal_valid 0 -> coefficients -> 1.
    h.c.source(1);
    const pending=h.state();
    h.edit('gate_off',1);
    assert.deepEqual(h.state(),pending,'A rejected edit altered a valid pending transition');
    firstFlush.fn.call(firstFlush.scope);
    h.advance(49);
    assert.equal(h.c.cvEnabled,1);
    assert.deepEqual(h.physicalEvents(),[],'A Gen, target or channel update escaped before the 50 ms hold');
    h.advance(1);
    const physical=h.physicalEvents();
    assert.deepEqual(physical[0].value,['cv_enable',0]);
    const signatures=physical.map(e=>[e.index,e.value]);
    assert.deepEqual(signatures.slice(1,5),[
        [0,['vel_max',0.7]], [0,['vel_curve',2]], [2,['cv_target1',16]], [4,[1,2,9,4]]
    ],'Physical settings/routing did not retain FIFO order');
    assert.deepEqual(h.outputs(0).filter(v=>v[0]==='cal_valid').map(v=>v[1]),[0,1]);
    assert.equal(h.c.cvEnabled,0);
    assert.equal(h.c.rawFrames.length,0,'ADC flush retained readings from the previous physical mapping');
    const afterFlush=h.physicalEvents().length;
    h.edit('g1_depth',-0.4);
    assert.equal(h.physicalEvents().length,afterFlush,'A live edit overtook the pending settle');
    h.advance(9); assert.equal(h.c.cvEnabled,0);
    h.advance(1); assert.equal(h.c.cvEnabled,1);
    assert.deepEqual(h.outputs(0).slice(-2),[['g1_depth',-0.4],['cv_enable',1]]);
    assert.equal(h.play,0,'Transition automatically resumed playback');
    assert.equal(h.c.physicalQueue.length,0);

    // Model a busy Max scheduler: a late flush must still leave a full 10 ms
    // after its actual execution, never use the obsolete original deadline.
    h.c.source(1); h.stall(120); h.advance(0);
    assert.equal(h.c.cvEnabled,0);
    assert.equal(h.c.enableTask.due,h.now+10);
    h.advance(9); assert.equal(h.c.cvEnabled,0);
    h.advance(1); assert.equal(h.c.cvEnabled,1);

    // Reset while active follows the same fade-before-update rule and drops
    // obsolete queued changes in favor of a complete set of defaults.
    h.edit('g1_depth',0.2);
    h.c.init(); h.clear(); h.advance(49);
    assert.equal(h.c.cvEnabled,1); assert.deepEqual(h.physicalEvents(),[]);
    h.advance(1); assert.equal(h.c.cvEnabled,0);
    assert.equal(h.c.calibration,null);
    assert.equal(h.param('g1_depth'),contract.settings.g1_depth[2]);
    assert(h.tasks.every(t=>t.freed));
});

test('Meter order matches the contract, displays update silently, unchanged status is not spammed, and history is bounded', () => {
    const h=hardware().initialize();
    h.c.meter(0.2,0.3,-0.4,0.5,55.125,0.375,1,-0.25,0.75,1,999);
    for (const [index,key] of contract.meter_arguments.entries()) {
        assert.equal(h.values[key],key==='live_note'?'\u2014':[0.2,0.3,-0.4,0.5,55.125,0.375,1,-0.25,0.75,1,999][index]);
    }
    assert(h.calibrate());
    h.c.meter(0.2,0.3,-0.4,0.5,55.12547,0.375,1,-0.25,0.75,1,9999);
    assert.equal(h.values.live_note,'55.125','Calibrated pitch should display three decimal places');
    h.c.meter(0.2,0.3,-0.4,0.5,55,0.375,1,-0.25,0.75,1,10000);
    assert.equal(h.values.live_note,'55.000');
    h.clear(); h.steady(0.2,{},50);
    assert.equal(h.c.rawFrames.length,12);
    assert.deepEqual(h.outputs(1),[],'Ordinary meter updates spammed status');
    h.c.meter(1,2,3); h.c.meter(1,2,3);
    assert.equal(h.outputs(1).length,1,'Unchanged status was repeated');
});

console.log(JSON.stringify({status:'passed',
    scope:'Deterministic Node VM mocks of Max js, Task, File and named UI controls; no native Max, DSP or hardware execution',
    settings:Object.keys(contract.settings).length, test_groups:tests.length, tests},null,2));
