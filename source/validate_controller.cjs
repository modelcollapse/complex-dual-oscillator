/* Deterministic control-layer verification. Does not execute Max or generate audio. */
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const vm = require('node:vm');
const root = process.argv[2] || path.resolve(__dirname, '..');
const specification = JSON.parse(fs.readFileSync(path.join(root, 'instrument_spec.json'), 'utf8'));
const source = fs.readFileSync(path.join(root, 'oscillator_presets.js'), 'utf8');
const legacy = JSON.parse(fs.readFileSync(path.join(root, 'source', 'legacy_spec.json'), 'utf8'));
const modelMetadata = JSON.parse(fs.readFileSync(path.join(root, 'source', 'plaits_models.json'), 'utf8'));
const plain = value => JSON.parse(JSON.stringify(value));
const clone = plain;
const tests = [];
function test(name, body) {
    body();
    tests.push(name);
}
function near(actual, expected, label, tolerance = 1e-10) {
    assert(Math.abs(actual - expected) <= tolerance, `${label}: ${actual} != ${expected}`);
}

function instrument() {
    const values = clone(specification.defaults);
    Object.assign(values, {play:1, master:-9, view:1, gate:0, factory:0,
                          scene_morph:0, tab_core:1, tab_motion:0, tab_plaits:0, tab_expanded:0, shape_anchor:0, hit_button:0});
    const named = Object.create(null);
    const labels = Object.create(null);
    const contextInputs = new Set(['a_model', 'b_model', 'a_aux', 'b_aux', 'a_timbre', 'b_timbre',
                                  'a_harmonics', 'b_harmonics', 'a_speech_words', 'b_speech_words',
                                  'a_speech_speed', 'b_speech_speed', 'a_speech_prosody', 'b_speech_prosody',
                                  'warps_carrier', 'warps_mod_source', 'wet', 'c_wave_a', 'c_wave_b',
                                  'c_lfo1_target', 'c_lfo2_target']);
    const contextLabels = new Set(['a_harmonics_label', 'a_timbre_label', 'a_morph_label',
                                  'b_harmonics_label', 'b_timbre_label', 'b_morph_label',
                                  'a_aux_note', 'b_aux_note', 'core_a_pw_note', 'core_b_pw_note',
                                  'core_scope_note', 'plaits_decay_note', 'core_motion_note',
                                  'pulse_rate_note', 'performance_source', 'transport_status', 'engine_context', 'sound_history_status']);
    const events = [];
    const files = Object.create(null);
    const tasks = [];
    let now = 0, sequence = 0;
    let context;
    function event(data) { events.push({at:now, ...data}); }
    function addObject(name, initial = 0) {
        if (!(name in values)) values[name] = initial;
        named[name] = {
            hidden: false,
            attributes: {active:1, ignoreclick:0},
            message(type, value, ...rest) {
                if (type === 'sendbox') {
                    this.attributes[value] = rest.length === 1 ? rest[0] : rest;
                    event({kind:'metadata', name, type, attribute:value, values:rest});
                    return;
                }
                if (['active', 'textcolor', 'text', 'texton', 'bgcolor', 'bgoncolor', 'textoncolor', 'activebgcolor', 'activebgoncolor', 'activetextcolor', 'activetextoncolor'].includes(type)) {
                    this.attributes[type] = rest.length ? [value, ...rest] : value;
                    event({kind:'metadata', name, type, values:[value, ...rest]});
                    return;
                }
                if (type === 'set' && contextLabels.has(name)) {
                    labels[name] = String(value);
                    event({kind:'label', name, value:String(value)});
                    return;
                }
                assert(['set', 'int', 'float'].includes(type), 'Unexpected UI message: ' + type);
                values[name] = value;
                event({kind:'control', name, type, value});
                // Model UI callback recursion: 'set' is silent; int/float emit.
                if (type !== 'set' && context) {
                    if (specification.v2_parameters.includes(name)) context.live_edit(name, value);
                    if (name === 'engine') context.engine_changed(value);
                    if (name === 'mode') context.mode_changed(value);
                    if (name === 'algorithm') context.algorithm_changed(value);
                    if (name === 'gate') context.manual_gate(value);
                    if (name === 'play') context.play_changed(value);
                    if (contextInputs.has(name)) context.ui_changed(name, value);
                    if (name === 'gm_bypass' || /^gm_route\d+_(target|amount|enabled)$/.test(name)) context.ui_changed(value);
                    if (specification.schema[name]) context.sound_edit(name);
                }
            },
            getvalueof() { return values[name]; }
        };
    }
    Object.keys(values).forEach(name => addObject(name));
    for (const name of contextLabels) addObject(name, '');
    class MockTask {
        constructor(fn, scope) {
            this.fn = fn;
            this.scope = scope;
            this.cancelled = false;
            this.freed = false;
            this.order = ++sequence;
            tasks.push(this);
        }
        schedule(delay) {
            assert(!this.freed, 'A freed Task was reused');
            this.cancelled = false;
            this.due = now + delay;
        }
        cancel() { this.cancelled = true; }
        freepeer() { this.freed = true; }
        get valid() { return !this.freed; }
    }
    function advance(amount) {
        const end = now + amount;
        let count = 0;
        while (true) {
            const ready = tasks.filter(t => !t.cancelled && !t.fired && t.due <= end)
                               .sort((a, b) => a.due - b.due || a.order - b.order)[0];
            if (!ready) break;
            now = ready.due;
            ready.fired = true;
            ready.fn.call(ready.scope);
            assert(++count < 1000, 'Unexpected scheduled Task loop');
        }
        now = end;
    }
    function flush() {
        for (let i = 0; i < 100; i++) {
            const pending = tasks.filter(t => !t.cancelled && !t.fired && t.due !== undefined);
            if (!pending.length) return;
            advance(Math.max(...pending.map(t => t.due)) - now);
        }
        throw new Error('Tasks did not settle');
    }
    class MockFile {
        constructor(name, mode) {
            this.name = name;
            this.mode = mode;
            this.isopen = mode === 'write' || name in files;
            this.position = 0;
        }
        bytes() { return Buffer.isBuffer(files[this.name]) ? files[this.name] : Buffer.from(files[this.name] || '', 'utf8'); }
        get eof() { return this.bytes().length; }
        set eof(size) { files[this.name] = this.bytes().slice(0, size).toString('utf8'); }
        writestring(content) {
            const bytes = Buffer.from(content, 'utf8').slice(0, 32767), previous = this.bytes();
            files[this.name] = Buffer.concat([previous.slice(0, this.position), bytes, previous.slice(this.position + bytes.length)]).toString('utf8');
            this.position += bytes.length;
        }
        readbytes(size) { const bytes=this.bytes().slice(this.position,this.position+size);this.position+=bytes.length;return vm.runInContext('JSON.parse',context)(JSON.stringify(Array.from(bytes))); }
        readstring(size) { return Buffer.from(this.readbytes(Math.min(size,32767))).toString('utf8'); }
        close() { this.isopen = false; }
    }
    context = {
        patcher: {getnamed:name => named[name]},
        Task: MockTask, File: MockFile,
        arrayfromargs:args => Array.from(args),
        outlet:(outlet, value) => event({kind:'outlet', outlet, value}),
        error:message => { throw new Error(message); },
        messnamed:(bus,...args)=>event({kind:'named',bus,args})
    };
    vm.createContext(context);
    vm.runInContext(source, context, {filename:'oscillator_presets.js'});
    // The production bridge uses real atomic filesystem operations, verified by
    // verify_save_safety.cjs. Here it commits the captured manifest so controller
    // tests can exercise the callback protocol without launching Node for Max.
    named.save_bundle_node={message(type,requestPath){
        assert.equal(type,'commit');
        const request=JSON.parse(files[requestPath]);
        event({kind:'save-request',request:plain(request)});
        files[request.destination]=JSON.stringify(request.document,null,2).replace(/[\u007f-\uffff]/g,c=>'\\u'+c.charCodeAt(0).toString(16).padStart(4,'0'));
        delete files[requestPath];
        context.save_bundle_event('saved',request.token,'[]');
    }};
    context.save_bundle_event('ready');
    const result = {
        c:context, values, named, labels, events, files, tasks, advance, flush, addObject,
        get now() { return now; },
        clear() { events.length = 0; },
        last(outlet) { return events.filter(e => e.kind === 'outlet' && e.outlet === outlet).at(-1)?.value; },
        outputs(outlet) { return events.filter(e => e.kind === 'outlet' && e.outlet === outlet).map(e => e.value); },
        state() { return plain(context.capture()); },
        scenes() { return plain({a:context.sceneA, b:context.sceneB}); },
        initialize(startupFactory) { context.init(startupFactory); flush(); events.length = 0; return this; },
        document(values = this.state(), scenes = this.scenes()) {
            return {format:specification.format, engine_models:16, parameters:values,
                    scene_a:scenes.a, scene_b:scenes.b};
        },
        loadDocument(document, filename = 'test.json') {
            files[filename] = JSON.stringify(document);
            context.load_from(filename);
        }
    };
    return result;
}

test('Main launch opens Expanded muted while retained factories and sound defaults stay compatible', () => {
    const h=instrument().initialize(specification.startup_factory);
    assert.equal(specification.startup_factory,10);
    assert.equal(h.values.engine,2);assert.equal(h.c.currentPage,3);
    assert.equal(h.values.x_a_model,1);assert.equal(h.values.x_b_model,0);
    assert.equal(h.values.play,0);assert.equal(h.values.master,-18);
    assert.deepEqual(h.state(),plain(h.c.factoryValues(10)));
    assert.equal(h.values.tab_expanded,1);assert.equal(h.values.tab_core,0);assert.equal(h.values.tab_plaits,0);
    assert.equal(h.named.tab_motion.hidden,true);
    h.c.page(0);assert.equal(h.values.engine,0);assert.equal(h.values.tab_core,1);
    assert.equal(h.named.tab_motion.hidden,false);
    h.c.page(1);assert.equal(h.values.engine,0);assert.equal(h.values.tab_core,1);assert.equal(h.values.tab_motion,1);
    h.c.factory(6);h.flush();assert.equal(h.values.engine,1);assert.equal(h.values.tab_plaits,1);assert.equal(h.values.tab_core,0);assert.equal(h.c.currentPage,2);
    h.c.page(0);h.c.page(1);h.c.factory(10);h.flush();assert.equal(h.values.engine,2);assert.equal(h.c.currentPage,3);
});

test('Latest live edits and MIDI survive the pending preset/model transition without losing other edits', () => {
    const h=instrument().initialize(10);
    h.c.expanded_edit('x_a_model',8);const deadline=h.c.applyTask;
    h.c.expanded_edit('x_b_model',7);h.c.expanded_edit('x_a_level',.123);
    h.c.expanded_edit('x_a_model',1);h.c.expanded_edit('x_a_model',8);
    assert.equal(h.c.applyTask,deadline);assert.equal(h.values.x_a_model,1);assert.equal(h.values.x_b_model,0);
    const pending=plain(h.c.pendingValues);h.c.expanded_edit('x_a_model',NaN);h.c.live_edit('note',Infinity);
    assert.deepEqual(plain(h.c.pendingValues),pending,'Rejected edits changed the valid pending target');
    h.flush();assert.equal(h.values.x_a_model,8);assert.equal(h.values.x_b_model,7);assert.equal(h.values.x_a_level,.123);
    h.c.factory(0);h.c.page(3);h.named.mode.message('int',1);h.named.c_attack.message('float',321);h.c.midi(75,100,1);
    h.flush();assert.equal(h.values.engine,2);assert.equal(h.c.currentPage,3);assert.equal(h.values.mode,1);
    assert.equal(h.values.c_attack,321);assert.equal(h.values.note,75);assert.equal(h.c.currentNote().pitch,75);assert.equal(h.last(2),1);
    assert.equal(h.c.transitionPhase,'idle');assert.equal(h.last(0),1);
    h.c.panic();assert.equal(h.last(2),0);
});

test('Schema, defaults and all factories contain valid complete sound states', () => {
    const h = instrument().initialize();
    assert.equal(specification.format, 'dual-oscillator/9');
    assert.equal(specification.version, '0.12.0');
    assert.equal(specification.v8_parameters.length,326,'Version 8 keeps its frozen sound contract');
    assert.equal(specification.sequencer_parameters.length,106);
    assert.equal(specification.defaults.seq_enabled,0);
    for(const n of [1,2])assert.equal(specification.defaults['seq_lane'+n+'_target'],0);
    assert.equal(specification.vocal_parameters.length, 10);
    assert.equal(specification.v5_parameters.length, 250, 'Version 5 keeps its frozen sound contract');
    assert.equal(specification.v6_parameters.length,260,'Version 6 keeps its frozen sound contract');
    assert.equal(specification.speech_parameters.length,2);assert.equal(specification.phrase_parameters.length,20);
    assert.equal(Object.keys(specification.schema).length, 71 + specification.expanded_parameters.length + specification.global_parameters.length + specification.vocal_parameters.length + specification.speech_parameters.length + specification.phrase_parameters.length + specification.sequencer_parameters.length);
    assert.equal(specification.core_parameters.length, 41);
    assert.equal(specification.factories.length, 30);
    assert.deepEqual(h.state(), specification.defaults);
    assert.equal(h.values.play, 0);
    assert.equal(h.values.master, -18);
    assert.equal(h.values.view, 0);
    for (const name of specification.excluded_from_presets) assert(!(name in h.state()), name);
    const expectedModes = [0,0,0,0,2,0,0,2,0,2,0,0,0,0,0,2,0,0,0,0,0,0,0,0,2,2,2,2,2,0];
    assert.deepEqual(specification.factories.map(f => f.values.mode), expectedModes,
        'Envelope, plucked and struck factories declare Pulse; sustained textures declare Drone');
    for (let index = 0; index < specification.factories.length; index++) {
        h.values.play = index % 2;
        h.values.master = -23;
        h.values.view = 1;
        h.values.mode = 1 + index % 2;
        h.c.factory(index);
        h.flush();
        assert.deepEqual(h.state(), plain(h.c.factoryValues(index)));
        assert.equal(specification.factories[index].values.mode, expectedModes[index], 'Each factory explicitly declares its articulation');
        assert.equal(h.values.mode, expectedModes[index], `Factory ${index + 1} must recall its intended articulation`);
        assert.equal(h.values.play, index % 2);
        assert.equal(h.values.master, -23);
        assert.equal(h.values.view, 1);
        for (const [key, [low, high, integer]] of Object.entries(specification.schema)) {
            const value = h.values[key];
            assert(Number.isFinite(value) && value >= low && value <= high, key);
            if (integer) assert(Number.isInteger(value), key);
        }
    }
    for (const [index, rate] of [[4,2],[7,1.2],[9,2.2],[15,.8]]) {
        h.c.factory(index);h.flush();assert.equal(h.values.mode,2);assert.equal(h.values.pulse_rate,rate);
    }
    assert.equal(h.c.factoryValues(3).c_wave_b,3,'The Sync and pulse sound retains its pulse waveform');
    assert.equal(h.c.factoryValues(3).mode,0,'A pulse waveform does not imply clocked articulation');
    assert.equal(h.c.factoryValues(8).a_model,7,'The sustained speech preset still selects Speech');
    assert.equal(h.c.factoryValues(8).mode,0,'The continuous speech/ring texture remains Drone');
});

test('Manual Drone/Keys/Pulse selection and loaded user sound modes remain available', () => {
    const h = instrument().initialize();
    for (const mode of [0, 1, 2]) {
        h.c.factory(4); h.flush();
        h.named.mode.message('int', mode); h.flush();
        assert.equal(h.values.mode, mode, 'Manual mode selection must remain available');
        assert.equal(h.labels.pulse_rate_note, ['Sustained tone','MIDI / HOLD / HIT','Pulse clock active'][mode],
            'The visible mode hint must explain how to hear the selected articulation');
        assert.equal(h.named.pulse_rate.attributes.ignoreclick, mode === 2 ? 0 : 1);
        const document = h.document();
        document.parameters.mode = mode;
        document.scene_a.mode = mode;
        document.scene_b.mode = mode;
        h.c.factory(0); h.flush();
        assert.equal(h.values.mode, 0);
        h.loadDocument(document); h.flush();
        assert.equal(h.values.mode, mode, 'A user sound must retain its saved mode');
    }
});

test('MIDI applies note, velocity and gate before retrigger; note-off retains release velocity', () => {
    const h = instrument().initialize();
    h.c.midi(60, 95, 1);
    const musical = h.events.filter(e => e.kind === 'control' && e.name === 'note' || e.kind === 'outlet' && e.outlet >= 2);
    assert.deepEqual(musical.map(e => e.kind === 'control' ? 'note' : e.outlet), ['note', 4, 2, 3]);
    assert.equal(h.values.note, 60);
    near(h.last(4), 95 / 127, 'MIDI velocity');
    assert.equal(h.last(2), 1);
    assert.equal(h.last(3), 'bang');
    h.clear();
    h.c.midi(60, 0, 1);
    assert.equal(h.last(2), 0);
    assert.deepEqual(h.outputs(4), [], 'Note-off must not zero velocity during the release');
    near(h.c.lastVelocity, 95 / 127, 'Release velocity');
    assert.equal(h.values.play, 0);
});

test('Last-note stack restores pitch and velocity across MIDI channels without a stuck gate', () => {
    const h = instrument().initialize();
    h.c.midi(60, 80, 1);
    h.c.midi(67, 110, 1);
    h.c.midi(60, 50, 2);
    assert.equal(h.values.note, 60);
    assert.equal(h.c.heldNotes.length, 3);
    h.c.midi(60, 0, 2);
    assert.equal(h.values.note, 67);
    near(h.last(4), 110 / 127, 'Restored top-note velocity');
    h.clear();
    h.c.midi(60, 0, 1);
    assert.equal(h.values.note, 67);
    assert.deepEqual(h.outputs(3), [], 'Releasing a non-top note must not retrigger');
    assert.equal(h.last(2), 1);
    h.c.midi(67, 0, 1);
    assert.equal(h.last(2), 0);
    assert.equal(h.c.heldNotes.length, 0);
});

test('Repeated notes, unrelated note-offs, invalid MIDI and extreme pitches have bounded behavior', () => {
    const h = instrument().initialize();
    h.c.midi(64, 80, 1);
    h.c.midi(64, 100, 1);
    assert.equal(h.c.heldNotes.length, 1);
    h.c.midi(64, 0, 2);
    assert.equal(h.c.heldNotes.length, 1);
    assert.equal(h.last(2), 1);
    h.c.midi(64, 0, 1);
    assert.equal(h.last(2), 0);
    h.clear();
    for (const note of [[-1,90,1], [128,90,1], [60,128,1], [60,90,17], [60,90,0], [NaN,90,1]]) h.c.midi(...note);
    assert.equal(h.events.length, 0);
    h.c.midi(0, 127, 1);
    assert.equal(h.values.note, 12);
    h.c.midi(127, 127, 1);
    assert.equal(h.values.note, 108);
    h.c.midi(127, 0, 1);
    assert.equal(h.values.note, 12);
    h.c.midi(0, 0, 1);
    assert.equal(h.last(2), 0);
});

test('Manual gate and held notes combine without dropping an active key', () => {
    const h = instrument().initialize();
    h.c.manual_gate(1);
    assert.equal(h.last(2), 1);
    assert.equal(h.values.gate, 1);
    assert.equal(h.last(4), 1);
    h.c.midi(62, 60, 1);
    h.c.manual_gate(0);
    assert.equal(h.last(2), 1, 'Held key must survive manual gate release');
    h.c.manual_gate(1);
    h.c.midi(62, 0, 1);
    assert.equal(h.last(2), 1, 'Manual gate must survive the final note-off');
    h.c.manual_gate(0);
    assert.equal(h.last(2), 0);
    assert.equal(h.values.play, 0);
});

test('HIT releases after 120 ms, preserves velocity and survives overlap with active notes', () => {
    const h = instrument().initialize();
    h.c.hit();
    assert.equal(h.last(2), 1);
    h.advance(119);
    assert.equal(h.last(2), 1);
    h.advance(1);
    assert.equal(h.last(2), 0);
    assert.equal(h.c.lastVelocity, 1);
    h.c.midi(67, 70, 1);
    h.clear();
    h.c.hit();
    assert.deepEqual(h.outputs(4), [], 'HIT must preserve the velocity of a held note');
    h.advance(120);
    assert.equal(h.last(2), 1, 'HIT timeout must not release a held note');
    h.c.midi(67, 0, 1);
    assert.equal(h.last(2), 0);
    near(h.c.lastVelocity, 70 / 127, 'HIT/keyboard release velocity');
});

test('Repeated HIT, MIDI, manual gate, mode changes and PANIC invalidate stale release Tasks', () => {
    const h = instrument().initialize();
    h.c.hit();
    const stale = h.c.hitTask;
    h.advance(50);
    h.c.hit();
    h.advance(70);
    assert.equal(h.last(2), 1, 'First HIT timeout released the second HIT');
    stale.fn.call(stale.scope); // Simulate a callback already queued before cancellation.
    assert.equal(h.last(2), 1);
    h.c.midi(72, 90, 1);
    h.advance(200);
    assert.equal(h.last(2), 1);
    h.c.hit();
    h.c.manual_gate(1);
    h.c.midi(72, 0, 1);
    h.advance(200);
    assert.equal(h.last(2), 1);
    h.c.panic();
    assert.equal(h.last(2), 0);
    assert.equal(h.values.gate, 0);
    assert.equal(h.c.heldNotes.length, 0);
    h.c.hit();
    const modeStale = h.c.hitTask;
    h.c.mode_changed(2);
    assert.equal(h.last(2), 0);
    h.c.manual_gate(1);
    modeStale.fn.call(modeStale.scope);
    assert.equal(h.last(2), 1);
    h.c.hit();
    const panicStale = h.c.hitTask;
    h.c.panic();
    panicStale.fn.call(panicStale.scope);
    assert.equal(h.last(2), 0);
    assert.equal(h.values.play, 0);
});

test('Engine pages hide complete groups and Core Motion stays within the coupled engine', () => {
    const h = instrument().initialize();
    for (const name of ['core_knob', 'core_label', 'motion_knob', 'legacy_knob']) h.addObject(name);
    h.c.register_page(0, 'core_knob', 'core_label');
    h.c.register_page(1, 'motion_knob');
    h.c.register_page(2, 'legacy_knob');
    assert.equal(h.named.core_knob.hidden, false);
    assert.equal(h.named.motion_knob.hidden, true);
    h.c.page(2);
    assert.equal(h.values.engine, 1);
    assert.equal(h.named.core_label.hidden, true);
    assert.equal(h.named.legacy_knob.hidden, false);
    h.c.page(1);
    assert.equal(h.values.engine, 1, 'Core Motion request changed the selected engine');
    assert.equal(h.named.motion_knob.hidden, true);
    assert.equal(h.c.currentPage, 2);
    h.named.engine.message('int', 0);
    assert.equal(h.c.currentPage, 0);
    h.c.page(1);
    assert.equal(h.named.motion_knob.hidden, false);
    assert.equal(h.c.currentPage, 1);
    assert.equal(h.values.tab_motion, 1);
    h.c.factory(6);
    h.flush();
    assert.equal(h.values.engine, 1);
    assert.equal(h.c.currentPage, 2, 'Loading a Plaits preset must reveal its playing controls');
    h.c.page(0);
    assert.equal(h.values.engine, 0);
    h.named.engine.message('int', 1);
    assert.equal(h.c.currentPage, 2);
    assert.equal(h.values.tab_plaits, 1);
    assert.equal(h.values.tab_core, 0);
    h.c.algorithm_changed(3.4);
    assert.equal(h.values.shape_anchor, 7);
    h.c.algorithm_changed(3);
    assert.equal(h.values.shape_anchor, 3);
});

test('Scene endpoints are exact, continuous morphs use logarithmic rates and semitone pitch', () => {
    const h = instrument().initialize();
    Object.assign(h.values, {c_ratio:0.25, c_attack:2, c_lfo1_rate:0.02, note:24, c_fold_a:0.25});
    h.c.capture_scene(0);
    const a = h.state();
    Object.assign(h.values, {c_ratio:4, c_attack:200, c_lfo1_rate:2, note:84, c_fold_a:3.25});
    h.c.capture_scene(1);
    const b = h.state();
    h.values.play = 1;
    h.values.master = -27;
    h.clear();
    h.c.morph(0);
    assert.deepEqual(h.state(), a);
    h.c.morph(0.5);
    near(h.values.c_ratio, 1, 'Log ratio');
    near(h.values.c_attack, 20, 'Log attack');
    near(h.values.c_lfo1_rate, 0.2, 'Log LFO rate');
    near(h.values.note, 54, 'Semitone pitch');
    near(h.values.c_fold_a, 1.75, 'Linear fold');
    assert.deepEqual(h.outputs(0), [], 'Continuous-only morph unnecessarily ducked the output');
    assert.deepEqual(h.outputs(3), [], 'Morph must not retrigger envelopes for each tick');
    h.c.morph(1);
    assert.deepEqual(h.state(), b);
    assert.equal(h.values.play, 1);
    assert.equal(h.values.master, -27);
});

test('Discrete scene changes switch only at midpoint under a bounded output duck', () => {
    const h = instrument().initialize();
    h.c.capture_scene(0);
    const a = h.state();
    Object.assign(h.values, {a_model:15, b_model:12, c_wave_a:3, c_mod_a:2,
                           c_sync:2, c_reset:1, c_lfo1_target:5, mode:2, engine:1, c_fold_a:4});
    h.c.capture_scene(1);
    const b = h.state();
    h.c.morph(0);
    h.flush();
    h.clear();
    h.c.morph(0.49);
    assert.deepEqual(h.outputs(0), []);
    for (const [name, bounds] of Object.entries(specification.schema)) if (bounds[2]) assert.equal(h.values[name], a[name]);
    h.c.morph(0.5);
    assert.equal(h.last(0), 0);
    assert.equal(h.values.a_model, a.a_model, 'Discrete switch occurred before the fade-out');
    h.advance(24);
    assert.equal(h.values.a_model, a.a_model);
    h.advance(1);
    for (const [name, bounds] of Object.entries(specification.schema)) if (bounds[2]) assert.equal(h.values[name], b[name]);
    h.advance(25);
    assert.equal(h.last(0), 1);
    for (let i = 0; i <= 100; i++) {
        h.c.morph(i / 100);
        h.advance(5);
        for (const [name, bounds] of Object.entries(specification.schema)) if (bounds[2]) assert(Number.isInteger(h.values[name]), name);
    }
    h.flush();
    assert.deepEqual(h.state(), b);
    assert.deepEqual(h.outputs(3), [], 'Scene switches caused unexpected note retriggers');
    assert.equal(h.last(0), 1);
});

test('Fast preset and morph requests use the latest state without leaving output muted', () => {
    const h = instrument().initialize();
    h.c.factory(0);
    const firstTask = h.c.applyTask;
    h.advance(10);
    h.c.factory(4);
    h.advance(15);
    assert.equal(h.values.c_env_fm, 0.8, 'A newer preset failed to replace a waiting preset');
    assert.equal(h.values.mode, 2, 'The newer FM-envelope factory must start in Pulse');
    h.c.factory(3);
    assert.equal(h.values.c_sync, 1, 'A preset during settle should commit while already ducked');
    h.advance(25);
    assert.equal(h.last(0), 1);
    const stable = h.state();
    firstTask.fn.call(firstTask.scope);
    assert.deepEqual(h.state(), stable, 'A stale apply Task changed the state');
    h.c.capture_scene(1);
    h.c.factory(0); h.flush();
    h.c.capture_scene(0);
    h.clear();
    for (let step = 0; step < 30; step++) {
        h.c.morph(0.55 + step / 100);
        h.advance(3);
    }
    assert(h.outputs(0).includes(1), 'Continuous slider updates starved the duck release');
    assert.equal(h.c.transitionPhase, 'idle');
    assert.equal(h.values.play, 0);
});

test('Capture/save while a sound is awaiting commit cannot snapshot a partial state', () => {
    const h = instrument().initialize();
    const scenes = h.scenes();
    h.c.factory(4);
    h.c.capture_scene(0);
    assert.deepEqual(h.scenes(), scenes);
    assert.match(h.last(1), /still being applied/);
    h.c.save_to('pending.json');
    assert(!('pending.json' in h.files));
    h.advance(25);
    h.c.capture_scene(0);
    assert.deepEqual(h.scenes().a, h.state(), 'A fully committed preset should be capturable during fade-in');
    h.flush();
});

test('Saved sounds round-trip both complete scenes and preserve session playback settings', () => {
    const h = instrument().initialize();
    h.c.factory(2); h.flush(); h.c.capture_scene(0);
    h.c.factory(8); h.flush(); h.c.capture_scene(1);
    const state = h.state(), scenes = h.scenes();
    h.values.play = 1; h.values.master = -31; h.values.view = 1;
    h.c.save_to('/tmp/my sound', 'with spaces.json');
    const saved = JSON.parse(h.files['/tmp/my sound with spaces.json']);
    assert.deepEqual(saved.parameters, state);
    assert.deepEqual(saved.scene_a, scenes.a);
    assert.deepEqual(saved.scene_b, scenes.b);
    for (const name of specification.excluded_from_presets) assert(!(name in saved.parameters));
    h.c.factory(0); h.flush(); h.c.capture_scene(0);
    h.c.load_from('/tmp/my sound', 'with spaces.json');
    h.flush();
    assert.deepEqual(h.state(), state);
    assert.deepEqual(h.scenes(), scenes);
    assert.equal(h.values.play, 1); assert.equal(h.values.master, -31); assert.equal(h.values.view, 1);
});

test('All invalid parameter/scene files reject atomically before ducking or state mutation', () => {
    const h = instrument().initialize();
    const before = h.state(), scenes = h.scenes();
    const invalid = [];
    let document = h.document(); delete document.parameters.c_ratio; invalid.push(document);
    document = h.document(); document.parameters.a_model = '5'; invalid.push(document);
    document = h.document(); document.parameters.c_ratio = null; invalid.push(document);
    document = h.document(); document.scene_a.c_attack = '100'; document.parameters.note = 90; invalid.push(document);
    document = h.document(); delete document.scene_b.mode; document.parameters.note = 90; invalid.push(document);
    document = h.document(); document.scene_a = []; invalid.push(document);
    document = h.document(); document.format = 'something-else'; invalid.push(document);
    document = h.document(); document.engine_models = 24; invalid.push(document);
    for (const document of invalid) {
        h.clear(); h.loadDocument(document); h.flush();
        assert.deepEqual(h.state(), before);
        assert.deepEqual(h.scenes(), scenes);
        assert.deepEqual(h.outputs(0), [], 'Invalid file altered the output duck');
        assert.match(h.last(1), /^Load failed:/);
    }
    h.files['huge.json'] = ' '.repeat(67108865);
    h.c.load_from('huge.json'); h.flush();
    assert.match(h.last(1), /too large/);
    h.files['broken.json'] = '{nope';
    h.c.load_from('broken.json'); h.flush();
    assert.deepEqual(h.state(), before);
    assert.deepEqual(h.scenes(), scenes);
    document = h.document(); document.parameters.c_ratio = Infinity;
    assert.throws(() => h.c.decodePreset(document), /Invalid numeric/);
    document.parameters.c_ratio = NaN;
    assert.throws(() => h.c.decodePreset(document), /Invalid numeric/);
});

test('Valid values clamp to limits, extra session keys are ignored and failed preflight is atomic', () => {
    const h = instrument().initialize();
    h.values.play = 1; h.values.master = -29;
    const document = h.document();
    Object.assign(document.parameters, {note:1000, c_wave_a:2.7, c_ratio:-100, a_model:100,
                                       b_model:-4, play:0, master:0, gate:1, scene_morph:1});
    h.loadDocument(document); h.flush();
    assert.equal(h.values.note, 108);
    assert.equal(h.values.c_wave_a, 3);
    assert.equal(h.values.c_ratio, 0.125);
    assert.equal(h.values.a_model, 15);
    assert.equal(h.values.b_model, 0);
    assert.equal(h.values.play, 1);
    assert.equal(h.values.master, -29);
    assert.equal(h.values.gate, 0);
    const before = h.state(), scenes = h.scenes(), saved = h.named.c_ratio;
    delete h.named.c_ratio;
    h.clear(); h.loadDocument(document); h.flush();
    h.named.c_ratio = saved;
    assert.deepEqual(h.state(), before);
    assert.deepEqual(h.scenes(), scenes);
    assert.deepEqual(h.outputs(0), []);
    assert.match(h.last(1), /Missing control/);
});

test('Version 1 import restores all legacy values, fills core defaults and selects legacy engine', () => {
    const h = instrument().initialize();
    h.values.play = 1; h.values.master = -25;
    const values = {...legacy.base, ...legacy.factories[3].values};
    h.loadDocument({format:'dual-oscillator/1', engine_models:16, parameters:values}); h.flush();
    for (const name of specification.legacy_parameters) assert.equal(h.values[name], values[name], name);
    for (const name of specification.core_parameters) assert.equal(h.values[name], specification.defaults[name], name);
    assert.equal(h.values.engine, 1);
    assert.equal(h.c.currentPage, 2);
    assert.deepEqual(h.scenes(), {a:null,b:null});
    assert.equal(h.values.play, 1); assert.equal(h.values.master, -25);
    const before = h.state();
    delete values.a_model;
    h.loadDocument({format:'dual-oscillator/1', parameters:values}); h.flush();
    assert.deepEqual(h.state(), before);
});

test('New valid actions supersede pending loads atomically; rejected loads preserve the valid pending action', () => {
    const h = instrument().initialize();
    const scenes = h.scenes();
    const document = h.document();
    document.parameters.note = 75;
    document.scene_a.note = 80;
    h.loadDocument(document);
    const invalid = h.document({...specification.defaults});
    invalid.scene_b.c_ratio = 'invalid';
    h.loadDocument(invalid);
    h.flush();
    assert.equal(h.values.note, 75);
    assert.equal(h.c.sceneA.note, 80);
    h.loadDocument(document);
    h.c.factory(4);
    h.flush();
    assert.deepEqual(h.state(), plain(h.c.factoryValues(4)));
    assert.equal(h.c.sceneA.note, 80, 'Superseded pending load should leave already-existing scenes intact');
    assert.notDeepEqual(h.scenes(), scenes);
    assert.equal(h.last(0), 1);
});

test('Deleting the controller invalidates scheduled HIT and preset callbacks', () => {
    const h = instrument().initialize();
    h.c.hit();
    const hit = h.c.hitTask;
    h.c.factory(4);
    const apply = h.c.applyTask;
    h.c.notifydeleted();
    h.clear();
    hit.fn.call(hit.scope);
    apply.fn.call(apply.scope);
    h.flush();
    assert.equal(h.events.length, 0);
});

test('Every completed or canceled native Task is explicitly freed', () => {
    const h = instrument().initialize();
    for (let i = 0; i < 20; i++) {
        h.c.hit();
        h.advance(i % 2 ? 120 : 20);
        h.c.factory(i % specification.factories.length);
        h.advance(50);
    }
    h.flush();
    assert(h.tasks.length > 40);
    for (const task of h.tasks) assert.equal(task.freed, true, 'A native Task peer remained allocated');
});

test('Model labels and hints update independently for all sixteen models without changing macro values', () => {
    const h = instrument().initialize();
    h.named.mode.message('int', 2);
    h.named.a_harmonics.message('float', 0.13);
    h.named.a_timbre.message('float', 0.27);
    h.named.a_morph.message('float', 0.41);
    h.named.b_harmonics.message('float', 0.58);
    h.named.b_timbre.message('float', 0.69);
    h.named.b_morph.message('float', 0.83);
    const macroNames = ['a_harmonics','a_timbre','a_morph','b_harmonics','b_timbre','b_morph'];
    const before = macroNames.map(k => h.values[k]);
    h.clear();
    for (let index = 0; index < 16; index++) {
        h.named.a_model.message('int', index);
        h.named.b_model.message('int', 15 - index);
        for (const [side, selected] of [['a',index], ['b',15-index]]) {
            const model = modelMetadata.models[selected];
            for (const parameter of ['harmonics','timbre','morph']) {
                assert.equal(h.labels[side+'_'+parameter+'_label'], model.labels[parameter]);
                assert(h.named[side+'_'+parameter].attributes.hint.includes(model.help[parameter]));
            }
            assert.equal(h.labels[side+'_aux_note'], model.aux_label);
            assert(h.named[side+'_aux'].attributes.annotation.includes(model.aux_help));
        }
        assert.deepEqual(macroNames.map(k => h.values[k]), before);
    }
    assert.deepEqual(h.outputs(3), [], 'Model caption changes triggered a note');
    assert.deepEqual(h.outputs(0), [], 'Model caption changes changed output gain');
    for (const drum of [13,14,15]) {
        h.named.a_model.message('int', drum);
        h.named.mode.message('int', 0);
        assert.equal(h.labels.a_morph_label, 'Sustained level');
        h.named.mode.message('int', 1);
        assert.equal(h.labels.a_morph_label, modelMetadata.models[drum].labels.morph);
    }
});

test('Inactive controls retain values and restore activity when waveform, mode or engine changes', () => {
    const h = instrument().initialize();
    assert.equal(h.named.c_pw_a.attributes.active, 0);
    assert.equal(h.named.c_pw_b.attributes.active, 0);
    assert.equal(h.named.pulse_rate.attributes.ignoreclick, 1);
    assert.equal(h.named.c_lfo1_depth.attributes.active, 0);
    assert.equal(h.named.c_lfo1_rate.attributes.active, 1);
    const before = h.state();
    h.clear(); h.c.ui_changed();
    assert.deepEqual(h.state(), before, 'Metadata refresh changed sound values');
    assert.equal(h.events.length, 0, 'Unchanged metadata was needlessly resent');
    h.named.c_pw_a.message('float', 0.73); // Programmatic writes work while inactive.
    h.named.c_wave_a.message('int', 3);
    assert.equal(h.named.c_pw_a.attributes.active, 1);
    assert.equal(h.named.c_pw_b.attributes.active, 0);
    assert.equal(h.values.c_pw_a, 0.73);
    h.named.c_wave_a.message('int', 2);
    assert.equal(h.named.c_pw_a.attributes.active, 0);
    assert.equal(h.values.c_pw_a, 0.73);
    h.named.c_lfo1_target.message('int', 3);
    assert.equal(h.named.c_lfo1_depth.attributes.active, 0, 'Pulse-width LFO amount is inactive with no Pulse waveform');
    h.named.c_wave_b.message('int', 3);
    assert.equal(h.named.c_lfo1_depth.attributes.active, 1, 'Pulse on either core makes the shared width amount relevant');
    h.named.c_wave_b.message('int', 0);
    assert.equal(h.named.c_lfo1_depth.attributes.active, 0);
    h.named.c_lfo1_target.message('int', 2);
    assert.equal(h.named.c_lfo1_depth.attributes.active, 1);
    h.named.c_lfo1_depth.message('float', -0.6);
    h.c.page(2);
    for (const name of ['c_mattack','c_mdecay','c_msustain','c_mrelease','c_env_fm','c_env_fold',
                        'c_lfo1_rate','c_lfo1_depth','c_lfo2_rate','c_lfo2_depth']) {
        assert.equal(h.named[name].attributes.active, 0, name);
    }
    assert.equal(h.named.c_lfo1_target.attributes.ignoreclick, 1);
    assert.equal(h.named.c_attack.attributes.active, 1, 'Shared amplitude envelope became inactive');
    h.c.page(1);
    assert.equal(h.named.c_mattack.attributes.active, 0, 'Core Motion request changed the engine context');
    assert.equal(h.c.currentPage, 2);
    h.named.engine.message('int', 0);
    assert.equal(h.c.currentPage, 0);
    h.c.page(1);
    assert.equal(h.c.currentPage, 1);
    assert.equal(h.named.c_mattack.attributes.active, 1);
    assert.equal(h.named.c_mrelease.attributes.active, 0, 'Settled Drone has no timbre release stage');
    assert.equal(h.named.c_release.attributes.active, 0, 'Settled Drone has no amplitude release stage');
    assert.equal(h.named.c_lfo1_depth.attributes.active, 1);
    assert.equal(h.named.c_lfo2_depth.attributes.active, 0);
    assert.equal(h.named.c_lfo1_target.attributes.ignoreclick, 0);
    assert.equal(h.values.c_lfo1_depth, -0.6);
    h.named.mode.message('int', 2);
    assert.equal(h.named.pulse_rate.attributes.ignoreclick, 0);
    assert.equal(h.named.c_release.attributes.active, 1);
    assert.equal(h.named.c_mrelease.attributes.active, 1);
    h.named.mode.message('int', 1);
    assert.equal(h.named.pulse_rate.attributes.ignoreclick, 1);
    assert.equal(h.named.c_release.attributes.active, 1);
    assert.equal(h.named.c_mrelease.attributes.active, 1);
});

test('Shared Plaits decay identifies the applicable instance and never replaces model-owned decay', () => {
    const h = instrument().initialize();
    h.c.page(2);
    h.named.mode.message('int', 2);
    h.named.decay.message('float', 0.77);
    h.named.a_model.message('int', 0);
    h.named.b_model.message('int', 15);
    assert.equal(h.named.decay.attributes.active, 1);
    assert.match(h.labels.plaits_decay_note, /A only/);
    assert.match(h.labels.plaits_decay_note, /Other side bypassed \/ sustained/);
    assert(h.named.b_morph.attributes.hint.includes('decay'), 'Drum decay remains model-owned');
    h.named.a_model.message('int', 11);
    h.named.b_model.message('int', 5);
    assert.equal(h.named.decay.attributes.active, 1);
    assert.match(h.labels.plaits_decay_note, /B only/);
    h.named.a_model.message('int', 0);
    assert.match(h.labels.plaits_decay_note, /A \+ B/);
    h.named.a_model.message('int', 11);
    h.named.b_model.message('int', 15);
    assert.equal(h.named.decay.attributes.active, 0);
    assert.match(h.labels.plaits_decay_note, /Internal LPG bypassed/);
    h.named.b_model.message('int', 5);
    h.named.mode.message('int', 1);
    assert.equal(h.named.decay.attributes.active, 0);
    assert.match(h.labels.plaits_decay_note, /Pulse mode only/);
    h.named.mode.message('int', 2);
    assert.equal(h.named.decay.attributes.active, 1);
    h.c.page(0);
    assert.equal(h.named.decay.attributes.active, 0);
    assert.equal(h.values.decay, 0.77);
    assert(h.labels.plaits_decay_note.length <= 60);
});

test('Full AUX activity follows each voice while global OUT/AUX motion retains editable OUT controls', () => {
    const h=instrument().initialize();h.c.page(2);h.named.mode.message('int',0);
    const cases=[[6,['harmonics']],[10,['harmonics','morph']],[11,['harmonics','morph']],[12,['harmonics','morph']]];
    for(const side of ['a','b'])for(const [model,roles] of cases){
        h.named[side+'_model'].message('int',model);h.named[side+'_aux'].message('float',1);
        const values=['harmonics','timbre','morph'].map(role=>h.values[side+'_'+role]);
        for(const role of roles)assert.equal(h.named[side+'_'+role].attributes.active,0,side+' model '+model+' '+role);
        assert.equal(h.named[side+'_timbre'].attributes.active,1);
        h.named[side+'_aux'].message('float',.5);for(const role of roles)assert.equal(h.named[side+'_'+role].attributes.active,1);
        h.named[side+'_aux'].message('float',1);
        const target=h.c.globalTargets.find(t=>t.key===side+'_aux').id;
        h.c.global_edit('gm_route1_target',target);h.c.global_edit('gm_route1_amount',-.2);h.c.global_edit('gm_route1_enabled',1);h.flush();
        for(const role of roles)assert.equal(h.named[side+'_'+role].attributes.active,1,'AUX modulation can restore OUT');
        h.c.global_edit('gm_route1_enabled',0);h.flush();for(const role of roles)assert.equal(h.named[side+'_'+role].attributes.active,0);
        h.c.global_edit('gm_route1_target',0);h.c.global_edit('gm_route1_amount',0);h.flush();
        assert.deepEqual(['harmonics','timbre','morph'].map(role=>h.values[side+'_'+role]),values);
    }
    h.named.a_model.message('int',12);h.named.a_aux.message('float',1);h.named.mode.message('int',1);
    assert.equal(h.named.a_harmonics.attributes.active,0);assert.equal(h.named.a_morph.attributes.active,1,'Modal struck AUX still responds to damping');
    h.named.a_model.message('int',2);h.named.a_timbre.message('float',0);
    assert.equal(h.named.a_harmonics.attributes.active,1,'Hardware/local motion can raise FM depth');
    assert(h.named.a_harmonics.attributes.hint.includes('Raise FM depth'));
});

test('Factory, file and midpoint scene commits refresh captions and activity from the committed state', () => {
    const h = instrument().initialize();
    const a = {...specification.defaults, ...specification.vocal_legacy_defaults, a_model:2, b_model:5, c_wave_a:3,
               c_wave_b:0, engine:1, mode:2};
    const b = {...specification.defaults, ...specification.vocal_legacy_defaults, a_model:13, b_model:12, c_wave_a:0,
               c_wave_b:3, engine:0, mode:1};
    h.loadDocument({format:'dual-oscillator/2',engine_models:16,parameters:a,scene_a:a,scene_b:b});
    h.flush();
    assert.equal(h.labels.a_timbre_label, 'FM depth');
    assert.equal(h.labels.b_timbre_label, 'Table row');
    assert.equal(h.named.c_pw_a.attributes.active, 1);
    assert.equal(h.named.c_mattack.attributes.active, 0);
    assert.equal(h.named.decay.attributes.active, 1);
    h.c.factory(3); h.flush();
    assert.equal(h.labels.a_harmonics_label, modelMetadata.models[0].labels.harmonics);
    assert.equal(h.named.c_pw_b.attributes.active, 1);
    assert.equal(h.named.c_mattack.attributes.active, 1);
    h.c.morph(0); h.flush();
    assert.deepEqual(h.state(), a);
    h.c.morph(0.49);
    assert.equal(h.labels.a_timbre_label, 'FM depth');
    h.c.morph(0.5);
    h.advance(24);
    assert.equal(h.labels.a_timbre_label, 'FM depth', 'Caption changed before the discrete sound state');
    h.advance(1);
    assert.equal(h.labels.a_timbre_label, modelMetadata.models[13].labels.timbre);
    assert.equal(h.labels.b_morph_label, modelMetadata.models[12].labels.morph);
    assert.equal(h.named.c_pw_a.attributes.active, 0);
    assert.equal(h.named.c_pw_b.attributes.active, 1);
    assert.equal(h.named.c_mattack.attributes.active, 1);
    assert.equal(h.named.decay.attributes.active, 0);
    h.flush(); h.c.morph(1); h.flush();
    assert.deepEqual(h.state(), b);
});

test('FLUX source clears stale notes and blocks MIDI, HOLD and HIT until returning to Manual/MIDI', () => {
    const h = instrument().initialize();
    h.c.midi(60,100,1); h.c.hit();
    h.c.external_input(1);
    assert.equal(h.last(2),0);
    assert.equal(h.c.heldNotes.length,0);
    assert.equal(h.values.gate,0);
    assert.equal(h.named.note.attributes.ignoreclick,1);
    assert.equal(h.named.gate.attributes.ignoreclick,1);
    assert.equal(h.named.hit_button.attributes.ignoreclick,1);
    assert.match(h.labels.performance_source,/FLUX/);
    const current=h.state();
    h.clear();
    h.c.midi(72,127,2); h.c.manual_gate(1); h.c.hit(); h.advance(200);
    assert.deepEqual(h.outputs(3),[]);
    assert.deepEqual(h.state(),current);
    assert.equal(h.c.heldNotes.length,0);
    h.c.external_input(0);
    assert.equal(h.named.note.attributes.ignoreclick,0);
    assert.equal(h.named.hit_button.attributes.ignoreclick,0);
    h.clear(); h.c.midi(67,80,1);
    assert.equal(h.values.note,67);
    assert.equal(h.last(2),1);
    assert.equal(h.last(3),'bang');
    assert.equal(h.values.play,0);
});

test('Sound loads, scenes, engines and panic preserve selected external input without capturing it', () => {
    const h=instrument().initialize();
    h.c.external_input(1);
    h.c.factory(6); h.flush(); h.c.capture_scene(0);
    h.c.factory(2); h.flush(); h.c.capture_scene(1);
    h.c.morph(.7); h.flush();
    assert.equal(h.c.externalInput,true);
    assert.equal(h.named.note.attributes.ignoreclick,1);
    h.c.save_to('sound.json');
    const saved=JSON.parse(h.files['sound.json']);
    assert(!('external_input' in saved.parameters));
    assert(!('cv_target1' in saved.parameters));
    assert.equal(Object.keys(saved.parameters).length,Object.keys(specification.schema).length);
    h.c.load_from('sound.json'); h.flush(); h.c.panic();
    assert.equal(h.c.externalInput,true);
    assert.equal(h.named.gate.attributes.ignoreclick,1);
    assert.equal(h.values.play,0);
});

function attachMaterialManager(h, initial={tag:'initial'}) {
    let material=plain(initial);const calls=[];
    const g={busy:0,restore_status:'idle',restore_error:'',fail:false,
        snapshot(){if(this.busy)throw Error('busy');return JSON.stringify(material);},
        validate_state(text){const d=JSON.parse(text);calls.push(['validate',d.tag]);return typeof d.tag==='string'&&d.tag!=='invalid'?'':'invalid material';},
        resolve_state(text,filename){calls.push(['resolve',filename]);return text;},
        prepare_bundle_save(filename,text,token){const states=JSON.parse(text);calls.push(['save',filename,token]);return JSON.stringify({states,assets:[],bindings:[]});},
        bundle_committed(text){calls.push(['committed',JSON.parse(text)]);},
        restore_state(text){calls.push(['restore',JSON.parse(text).tag]);this.busy=1;this.restore_status='pending';this.restore_error='';
            h.c.scheduleOnce(()=>{this.busy=0;if(this.fail){this.restore_status='error';this.restore_error='decoder failed';}
                else{material=JSON.parse(text);this.restore_status='success';}h.c.materials_changed(1);},100);}
    };
    h.c.Global=function(){return g;};h.c.jsarguments=['oscillator_presets.js','test'];h.c.materials_changed(1);
    return {g,calls,get current(){return material;},edit(v){material=plain(v);h.c.materials_changed(1);}};
}
test('Large material sounds round-trip beyond native File string limits with Unicode paths intact',()=>{
    const h=instrument().initialize(10),m=attachMaterialManager(h);
    const material={tag:'user wavetable',path:'Échantillons/波形 🎛️/café.wav',
        sides:[{frames:Array.from({length:16},(_,frame)=>Array.from({length:2048},(_,i)=>.8*Math.sin((frame+1)*2*Math.PI*i/2048)))}]};
    m.edit(material);h.values.note=83;h.c.save_to('/large-sound.json');
    const saved=h.files['/large-sound.json'];assert(Buffer.byteLength(saved,'utf8')>524288);
    assert(Array.from(saved).every(c=>c.charCodeAt(0)<128),'Saved JSON must use safe ASCII escape sequences');
    assert.deepEqual(JSON.parse(saved).materials,material);
    h.c.factory(0);h.flush();m.edit({tag:'replacement'});h.c.load_from('/large-sound.json');h.flush();
    assert.equal(h.values.note,83);assert.deepEqual(m.current,material);assert.equal(h.values.play,0);
});
test('Chunked UTF-8 reading handles multibyte boundaries, BOM and malformed input without partial restore',()=>{
    const h=instrument().initialize(10),m=attachMaterialManager(h);
    for(const character of ['é','漢','🎛'])for(const offset of [4093,4094,4095]){
        const text='x'.repeat(offset)+character+' tail';h.files['boundary.txt']=text;
        const f=new h.c.File('boundary.txt','read');assert.equal(h.c.readPresetText(f),text);f.close();
    }
    const d=h.document();d.parameters.note=87;d.materials={tag:'Unicode 🌀 波形',path:'é/楽器.wav',padding:'a'.repeat(530000)};
    h.files['external.json']='\ufeff'+JSON.stringify(d);h.c.load_from('external.json');h.flush();
    assert.equal(h.values.note,87);assert.deepEqual(m.current,d.materials);
    const state=h.state(),calls=m.calls.filter(c=>c[0]==='restore').length;
    for(const bytes of [[0xC3],[0xE0,0x80,0x80],[0xED,0xA0,0x80],[0xF4,0x90,0x80,0x80]]){
        h.files['bad-utf8.json']=Buffer.from(bytes);h.c.load_from('bad-utf8.json');h.flush();
        assert.deepEqual(h.state(),state);assert.match(h.last(1),/UTF-8/);
    }
    assert.equal(m.calls.filter(c=>c[0]==='restore').length,calls);
});
test('Version 2 imports its 71 controls and fills all expanded defaults',()=>{
    const h=instrument().initialize(),old={};for(const k of specification.v2_parameters)old[k]=specification.defaults[k];
    old.engine=1;old.a_model=5;old.c_ratio=3;
    h.loadDocument({format:'dual-oscillator/2',parameters:old,scene_a:old,scene_b:old});h.flush();
    for(const k of specification.v2_parameters)assert.equal(h.values[k],old[k]);
    for(const k of specification.expanded_parameters)assert.equal(h.values[k],specification.defaults[k]);
    assert.equal(h.c.currentPage,2);
});
test('Expanded page, discrete edits and remote performance controls preserve shared behavior',()=>{
    const h=instrument().initialize();h.addObject('expanded_widget');h.c.register_page(3,'expanded_widget');
    const namedMessages=[];h.c.jsarguments=['oscillator_presets.js','panic-test'];h.c.messnamed=(...args)=>namedMessages.push(args);
    h.c.page(3);assert.equal(h.values.engine,2);assert.equal(h.c.currentPage,3);assert.equal(h.named.expanded_widget.hidden,false);
    h.c.page(1);assert.equal(h.values.engine,2);assert.equal(h.c.currentPage,3);assert.equal(h.named.expanded_widget.hidden,false);
    const before=h.values.x_a_model;h.c.expanded_edit('x_a_model',8);assert.equal(h.values.x_a_model,before);
    h.advance(25);assert.equal(h.values.x_a_model,8);h.flush();
    h.c.expanded_edit('x_a_pan',0.45);assert.equal(h.values.x_a_pan,0.45);
    h.c.expanded_command('toggle_play');assert.equal(h.values.play,1);
    h.c.expanded_command('hit');assert.equal(h.last(2),1);
    h.c.expanded_command('panic');assert.equal(h.values.play,0);assert.equal(h.last(2),0);
    assert.deepEqual(namedMessages.filter(m=>m[0]==='panic-test-expanded-cancel-recording'),[['panic-test-expanded-cancel-recording','bang']]);
    assert(namedMessages.some(m=>m[0]==='panic-test-expanded-editor-command'&&m[1]==='transport_state'&&m[2]===0));
});
test('Material restore finishes before numeric preset commit and never restarts PLAY',()=>{
    const h=instrument().initialize(),m=attachMaterialManager(h);h.values.play=1;const before=h.state();
    const d=h.document();d.parameters.note=83;d.parameters.engine=2;d.materials={tag:'new'};
    h.loadDocument(d);h.advance(25);assert.equal(m.g.busy,1);assert.throws(()=>h.state(),/being applied/);
    assert.equal(h.values.note,before.note);assert.equal(h.values.engine,before.engine);assert.equal(h.values.play,0);
    h.advance(75);assert.equal(h.values.note,before.note);h.flush();
    assert.equal(h.values.note,83);assert.equal(h.values.engine,2);assert.equal(m.current.tag,'new');assert.equal(h.values.play,0);
    assert.equal(m.calls.filter(c=>c[0]==='restore').length,1);
});
test('Invalid scene materials and asynchronous decoder failure preserve numeric state',()=>{
    const h=instrument().initialize(),m=attachMaterialManager(h),before=h.state();
    let d=h.document();d.parameters.note=91;d.materials={tag:'new'};d.scene_materials_b={tag:'invalid'};
    h.clear();h.loadDocument(d);h.flush();assert.deepEqual(h.state(),before);assert.equal(m.calls.filter(c=>c[0]==='restore').length,0);
    assert.equal(h.events.filter(e=>e.kind==='outlet'&&e.outlet===0).length,0);
    m.g.fail=true;d=h.document();d.parameters.note=91;d.materials={tag:'validButUnreadable'};
    h.loadDocument(d);h.flush();assert.deepEqual(h.state(),before);assert.match(h.last(1),/decoder failed/);assert.equal(h.values.play,0);
});
test('A quarantined material decoder can reject synchronously without stranding the transition or scenes',()=>{
    const h=instrument().initialize(10),m=attachMaterialManager(h),before=h.state(),scenes=h.scenes();
    const restore=m.g.restore_state;
    m.g.restore_status='error';m.g.restore_error='decoder timed out';
    m.g.restore_state=function(){throw Error('Wait for the timed-out wavetable decoder callback to finish');};
    const d=h.document(plain(h.c.factoryValues(17)));d.materials={tag:'uncached'};h.values.play=1;
    h.loadDocument(d);h.flush();assert.deepEqual(h.state(),before);assert.deepEqual(h.scenes(),scenes);
    assert.equal(h.c.transitionPhase,'idle');assert.equal(h.c.pendingValues,null);assert.equal(h.c.materialRestoreSignature,null);
    assert.equal(h.c.applyTask,null);assert.equal(h.c.releaseTask,null);assert.equal(h.last(0),1);assert.equal(h.values.play,0);
    assert.equal(h.tasks.filter(t=>t.valid).length,0);assert.equal(m.current.tag,'initial');assert.match(h.last(1),/timed-out wavetable decoder/);
    // An available numeric-only preset remains usable while the decoder is quarantined.
    h.c.factory(0);h.flush();assert.deepEqual(h.state(),plain(h.c.factoryValues(0)));
    m.g.restore_state=restore;h.loadDocument(d);h.flush();assert.deepEqual(h.state(),d.parameters);
    assert.equal(m.current.tag,'uncached');assert.equal(h.values.play,0);
});
test('New requests during material loading commit only the newest numeric state',()=>{
    const h=instrument().initialize(),m=attachMaterialManager(h),d=h.document();d.parameters.note=79;d.materials={tag:'loaded'};
    h.loadDocument(d);h.advance(25);h.c.factory(0);h.flush();assert.deepEqual(h.state(),specification.defaults);
    assert.equal(m.current.tag,'loaded');assert.equal(h.c.transitionPhase,'idle');
    h.c.factory(10);h.flush();m.g.fail=true;d.materials={tag:'willFail'};
    h.loadDocument(d);h.advance(25);h.c.factory(0);h.flush();assert.deepEqual(h.state(),specification.defaults);
    assert.equal(m.current.tag,'loaded');assert.equal(h.c.transitionPhase,'idle');assert.equal(h.values.play,0);
});
test('Save preflights states before sidecars and persists current plus both scene materials',()=>{
    const h=instrument().initialize(),m=attachMaterialManager(h);
    h.c.capture_scene(0);m.edit({tag:'sceneB'});h.c.capture_scene(1);m.edit({tag:'current'});
    h.c.save_to('/tmp/material sound.json');const d=JSON.parse(h.files['/tmp/material sound.json']);
    assert.equal(d.format,specification.format);assert.equal(d.materials.tag,'current');assert.equal(d.scene_materials_a.tag,'initial');assert.equal(d.scene_materials_b.tag,'sceneB');
    assert.equal(m.calls.filter(c=>c[0]==='save').length,1,'All three material banks must share one transaction');
    m.calls.length=0;h.c.sceneB.note=NaN;h.c.save_to('bad.json');assert(!('bad.json' in h.files));assert.equal(m.calls.filter(c=>c[0]==='save').length,0);
});
test('Scene material changes happen at midpoint once with playback muted during replacement',()=>{
    const h=instrument().initialize(),m=attachMaterialManager(h);
    h.c.capture_scene(0);m.edit({tag:'other'});h.values.note=72;h.c.capture_scene(1);
    h.c.morph(0);h.flush();assert.equal(m.current.tag,'initial');m.calls.length=0;h.values.play=1;
    h.c.morph(0.49);assert.equal(m.calls.filter(c=>c[0]==='restore').length,0);
    h.c.morph(0.5);h.advance(25);assert.equal(h.values.play,0);h.flush();assert.equal(m.current.tag,'other');
    h.c.morph(0.7);h.flush();assert.equal(m.calls.filter(c=>c[0]==='restore').length,1);
});

test('Version 4 imports exactly its frozen 231 parameters and fills new motion defaults in every scene',()=>{
    const h=instrument().initialize(),old={};assert.equal(specification.v4_parameters.length,231);
    for(const key of specification.v4_parameters)old[key]=specification.defaults[key];
    old.note=77;old.gm_lfo1_rate=.23;old.gm_route1_target=5;old.gm_route1_amount=.42;
    const a={...old,note:55},b={...old,note:89};
    h.loadDocument({format:'dual-oscillator/4',engine_models:16,parameters:old,scene_a:a,scene_b:b});h.flush();
    for(const [key,value] of Object.entries(old))assert.equal(h.values[key],value,key);
    for(const key of Object.keys(specification.schema).filter(k=>!specification.v4_parameters.includes(k))){const expected=Object.prototype.hasOwnProperty.call(specification.vocal_legacy_defaults,key)?specification.vocal_legacy_defaults[key]:specification.defaults[key];assert.equal(h.values[key],expected,key);assert.equal(h.c.sceneA[key],expected,key);assert.equal(h.c.sceneB[key],expected,key);}
    assert.equal(h.c.sceneA.note,55);assert.equal(h.c.sceneB.note,89);
    const before=h.state(),bad={...old};delete bad.gm_route1_amount;h.loadDocument({format:'dual-oscillator/4',parameters:bad});h.flush();assert.deepEqual(h.state(),before);
});

test('Queued workspace saves capture immutable sound and draft data before Node starts',()=>{
    const h=instrument().initialize(10),m=attachMaterialManager(h,{tag:'snapshot'}),captured=[];
    h.c.capture_scene(0);const capturedNote=h.values.note;h.c.saveBundleReady=false;
    h.named.save_bundle_node.message=(type,requestPath)=>{assert.equal(type,'commit');captured.push(JSON.parse(h.files[requestPath]));};
    const extra={format:'dual-oscillator-workspace/1',drafts:{wave:[.2,.3]},selection:{side:1,frame:4}};
    const token=h.c.workspace_save_to('/workspaces/autosave-a.json',JSON.stringify(extra),'workspace-test','checkpoint-1');
    assert.equal(h.c.save_status(token),'pending');assert.equal(captured.length,0);
    h.values.note=93;m.edit({tag:'newer'});extra.drafts.wave[0]=9;
    h.c.save_bundle_event('ready');assert.equal(captured.length,1);
    assert.equal(captured[0].document.parameters.note,capturedNote);assert.equal(captured[0].document.materials.tag,'snapshot');assert.equal(captured[0].document.workspace.drafts.wave[0],.2);
    h.c.save_bundle_event('saved',token,'[]');assert.equal(h.c.save_status(token),'saved');
    assert(h.events.some(e=>e.kind==='named'&&e.bus==='workspace-test'&&e.args[0]==='saved'&&e.args[1]==='checkpoint-1'));
    assert.equal(h.values.note,93);assert.equal(h.values.play,0);
});

test('Worker failures are correlated to their request without changing audio or the last saved file',()=>{
    const h=instrument().initialize(),before=h.state();let pending;
    h.files['sound.json']='known complete sound';h.named.save_bundle_node.message=(type,requestPath)=>{pending=JSON.parse(h.files[requestPath]);};
    const token=h.c.save_to('sound.json');assert.equal(h.c.save_status(token),'pending');
    h.c.save_bundle_event('failed','unrelated-token','other failure');assert.equal(h.c.save_status(token),'pending');
    h.c.save_bundle_event('failed',pending.token,'disk full');assert.equal(h.c.save_status(token),'failed');assert.equal(h.c.save_error(token),'disk full');assert.equal(h.files['sound.json'],'known complete sound');assert.deepEqual(h.state(),before);
});

test('A short Max request write cannot truncate an existing saved sound or dispatch a commit',()=>{
    const h=instrument().initialize(),original=h.c.File.prototype.writestring;let commits=0;
    h.files['sound.json']='known complete sound';h.named.save_bundle_node.message=()=>{commits++;};
    h.c.File.prototype.writestring=function(text){if(this.name.endsWith('.request.json'))return original.call(this,text.slice(0,7));return original.call(this,text);};
    const token=h.c.save_to('sound.json');assert.equal(h.c.save_status(token),'failed');assert.match(h.c.save_error(token),/completely/);assert.equal(h.files['sound.json'],'known complete sound');assert.equal(commits,0);
});

console.log(JSON.stringify({status:'passed',
    scope:'Deterministic Node VM mocks of Max js, Task, named UI objects and File; no native Max or audio execution',
    parameters:Object.keys(specification.schema).length,
    factories:specification.factories.length,
    test_groups:tests.length,
    source_sha256:Object.fromEntries(['oscillator_presets.js','instrument_spec.json','source/validate_controller.cjs'].map(f=>[f,require('node:crypto').createHash('sha256').update(fs.readFileSync(path.join(root,f))).digest('hex')])),
    tests
}, null, 2));
