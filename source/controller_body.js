var host = this;
var mutating = 0;
var pageGroups = [[], [], [], []];
var currentPage = 0;
var sceneA = null;
var sceneB = null;
var sceneMaterialsA = null;
var sceneMaterialsB = null;
var pendingMaterials = null;
var activeMaterialsSignature = '';
var heldNotes = [];
var manualHeld = false;
var hitHeld = false;
var hitTask = null;
var hitGeneration = 0;
var lastVelocity = 1.0;
var lastGate = 0;
var applyTask = null;
var releaseTask = null;
var transitionPhase = 'idle';
var transitionGeneration = 0;
var pendingValues = null;
var pendingMessage = '';
var pendingScenes = null;
var uiContextCache = {};
var externalInput = false;
var materialRestoreSignature = null;
var materialWaitStarted = 0;

function materialsManager(required) {
    if (typeof Global === 'undefined' || typeof jsarguments === 'undefined') {
        if (required) throw new Error('Material manager is not available');
        return null;
    }
    var g = new Global('dualosc_assets_' + jsarguments[1]);
    if (typeof g.snapshot !== 'function' || typeof g.validate_state !== 'function') {
        if (required) throw new Error('Wait for the material banks to initialize');
        return null;
    }
    return g;
}

function captureMaterials() {
    var g = materialsManager(false);
    if (!g) return null;
    if (g.busy) throw new Error('Wait for the material edit to finish');
    var text = g.snapshot();
    activeMaterialsSignature = text;
    return JSON.parse(text);
}

function validateMaterials(value) {
    if (value === null || value === undefined) return null;
    var text = JSON.stringify(value);
    var g = materialsManager(true);
    var error = g.validate_state(text);
    if (error) throw new Error(String(error));
    return value;
}

function restoreMaterials(value) {
    if (value === null || value === undefined) return;
    var text = JSON.stringify(value);
    if (text === activeMaterialsSignature) return;
    var g = materialsManager(true);
    if (g.busy) throw new Error('Wait for the current material edit to finish');
    var problem = g.validate_state(text);
    if (problem) throw new Error(String(problem));
    // Material replacement can resize audio buffers. Mute before staging it;
    // neither the host nor the material manager ever restarts PLAY.
    control('play').message('int', 0);
    g.restore_state(text);
    materialRestoreSignature = text;
    materialWaitStarted = new Date().getTime();
}

function expanded_edit(key, value) {
    key = String(key);
    if (key.indexOf('x_') !== 0 || !own(schema, key)) return;
    try {
        var next = sanitize(key, Number(value));
        if (pendingValues && (transitionPhase === 'waiting' || transitionPhase === 'materials')) {
            // Keep the original transition deadline and asset restore, but
            // merge the latest edit instead of capturing a half-applied state.
            pendingValues[key] = next;
            if (!schema[key][2]) setControl(key, next);
            return;
        }
        if (schema[key][2] && next !== uiValue(key)) {
            var state = capture(); state[key] = next;
            queueValues(state, 'Expanded oscillator updated.');
        } else setControl(key, next);
    } catch (err) { notify('Control update failed: ' + err.message); }
}

function material_param(key, value) {
    key = String(key);
    if (key.indexOf('x_') === 0 && own(schema, key)) {
        try { setControl(key, sanitize(key, Number(value))); }
        catch (err) { notify('Material control failed: ' + err.message); }
    }
}

function enginePage(engine) { return engine === 2 ? 3 : engine === 1 ? 2 : 0; }

function materials_changed(value) {
    if (Number(value) !== 1) return;
    if (transitionPhase === 'materials') return;
    try {
        var g = materialsManager(false);
        if (g && !g.busy) activeMaterialsSignature = g.snapshot();
    } catch (err) { notify('Material status: ' + err.message); }
}

function expanded_command(command) {
    if (command === 'toggle_play') control('play').message('int', uiValue('play') > 0 ? 0 : 1);
    else if (command === 'hit') hit();
    else if (command === 'panic') { panic(); control('play').message('int', 0); }
}

function own(object, key) {
    return Object.prototype.hasOwnProperty.call(object, key);
}

function notify(text) {
    outlet(1, String(text));
}

function control(name, required) {
    var object = host.patcher.getnamed(name);
    if (!object && required !== false) throw new Error('Missing control: ' + name);
    return object;
}

function optionalSet(name, value) {
    var object = control(name, false);
    if (object) object.message('set', value);
}

// UI metadata is deliberately separate from numeric parameter messages. The
// sound values remain valid in presets, scenes and inactive controls.
function uiValue(name) {
    var object = control(name, false);
    if (!object) return own(base, name) ? base[name] : 0;
    var value = object.getvalueof();
    if (value instanceof Array) value = value[0];
    value = Number(value);
    return isFinite(value) ? value : own(base, name) ? base[name] : 0;
}

function uiMessage(name, property, values, boxAttribute) {
    var object = control(name, false);
    if (!object) return;
    var cacheKey = name + ':' + (boxAttribute ? 'box:' : '') + property;
    var signature = JSON.stringify(values);
    if (uiContextCache[cacheKey] === signature) return;
    // Common box attributes use sendbox; object-specific attributes do not.
    if (boxAttribute) {
        if (values.length === 4) object.message('sendbox', property, values[0], values[1], values[2], values[3]);
        else object.message('sendbox', property, values[0]);
    } else {
        if (values.length === 4) object.message(property, values[0], values[1], values[2], values[3]);
        else object.message(property, values[0]);
    }
    uiContextCache[cacheKey] = signature;
}

function uiLabel(name, text) {
    uiMessage(name, 'set', [String(text)], false);
}

function uiHint(name, text) {
    uiMessage(name, 'hint', [String(text)], true);
    uiMessage(name, 'annotation', [String(text)], true);
}

function uiDialActive(name, active) {
    uiMessage(name, 'active', [active ? 1 : 0], false);
    uiMessage(name, 'textcolor', active ? [0.93, 0.95, 0.95, 1] : [0.45, 0.50, 0.53, 1], false);
}

function uiBoxActive(name, active) {
    uiMessage(name, 'ignoreclick', [active ? 0 : 1], true);
    uiMessage(name, 'textcolor', active ? [0.93, 0.95, 0.95, 1] : [0.45, 0.50, 0.53, 1], true);
}

function refreshControlContext() {
    if (mutating) return;
    uiBoxActive('note', !externalInput);
    uiBoxActive('gate', !externalInput);
    uiBoxActive('hit_button', !externalInput);
    uiLabel('performance_source', externalInput ?
        'Input: FLUX / ES-8 — pitch, VEL and gestures.\nNOTE, HOLD and HIT are inactive.' :
        'Input: Manual / MIDI · last held note takes priority');
    var engine = Math.round(uiValue('engine'));
    var mode = Math.round(uiValue('mode'));
    var coreSelected = engine === 0;
    var motionButton = control('tab_motion', false);
    if (motionButton) motionButton.hidden = !coreSelected;
    uiBoxActive('tab_motion', coreSelected);
    uiHint('tab_motion', 'Core timbre envelope and Core LFOs. Shared amplitude controls stay visible below every engine.');
    var modelIndices = [];
    var sides = ['a', 'b'];
    var parameters = ['harmonics', 'timbre', 'morph'];
    for (var i = 0; i < sides.length; i++) {
        var side = sides[i];
        var modelIndex = Math.max(0, Math.min(15, Math.round(uiValue(side + '_model'))));
        modelIndices.push(modelIndex);
        var model = plaitsModels[modelIndex];
        for (var j = 0; j < parameters.length; j++) {
            var key = parameters[j];
            var label = model.labels[key];
            var help = model.help[key];
            if (modelIndex >= 13 && key === 'morph' && mode === 0) {
                label = 'Sustained level';
                help = 'Without triggers, MORPH sets the sustained drum level. Keys and Pulse modes use it for triggered decay.';
            }
            uiLabel(side + '_' + key + '_label', label);
            uiHint(side + '_' + key, model.name + ': ' + help);
            uiHint(side + '_' + key + '_label', model.name + ': ' + help);
        }
        uiLabel(side + '_aux_note', model.aux_label);
        uiHint(side + '_aux', 'OUT / AUX blend: 0 = main, 1 = auxiliary. ' + model.aux_help);
        uiHint(side + '_aux_note', model.aux_help);
        var pulse = Math.round(uiValue('c_wave_' + side)) === 3;
        uiDialActive('c_pw_' + side, pulse);
        uiLabel('core_' + side + '_pw_note', pulse ? 'Pulse width active.' : 'Pulse width: pulse waveform only.');
        uiHint('c_pw_' + side, pulse ? 'Pulse duty fraction, 0.05 to 0.95.' : 'Inactive for this waveform. The saved width is retained for the Pulse waveform.');
    }

    var envelopeControls = ['c_mattack', 'c_mdecay', 'c_msustain', 'c_mrelease',
                            'c_env_fm', 'c_env_fold'];
    for (var e = 0; e < envelopeControls.length; e++) uiDialActive(envelopeControls[e], coreSelected);
    for (var lfo = 1; lfo <= 2; lfo++) {
        var stem = 'c_lfo' + lfo;
        var target = Math.round(uiValue(stem + '_target'));
        uiDialActive(stem + '_rate', coreSelected);
        uiDialActive(stem + '_depth', coreSelected && target !== 0);
        uiBoxActive(stem + '_target', coreSelected);
        uiHint(stem + '_depth', target === 0 ? 'Select a destination to use this amount; its saved value is retained.' : 'Signed modulation amount. Fold and pulse-width destinations affect both cores.');
    }
    uiLabel('core_motion_note', coreSelected ?
        'Core modulation: fold / pulse width affect A + B.' :
        'Core timbre inactive; amplitude ADSR shapes the selected engine.');
    uiLabel('core_scope_note', 'FM/PM index includes self-PM for A + B.\nAt index 1, positive envelope depth is capped.');
    uiHint('c_env_fm', 'Adds the timbre envelope to shared FM/PM index, then clamps to 0–1. Lower the base index to leave room for a positive amount.');
    uiHint('c_env_fold', 'Adds the timbre envelope to BOTH core fold amounts, then clamps each to 0–4.');

    var eligibleA = modelIndices[0] < 11;
    var eligibleB = modelIndices[1] < 11;
    var decayActive = engine === 1 && mode === 2 && (eligibleA || eligibleB);
    uiDialActive('decay', decayActive);
    var decayNote, decayHelp;
    if (engine !== 1) {
        decayNote = 'Plaits only\nInternal envelope / LPG';
        decayHelp = 'Select Plaits / Warps for this control. Internal envelope / LPG decay is shared.';
    } else if (!eligibleA && !eligibleB) {
        decayNote = 'Model-specific MORPH\nInternal LPG bypassed.';
        decayHelp = 'These physical or drum models use their own MORPH behavior. Their internal LPG is bypassed.';
    } else if (mode !== 2) {
        decayNote = 'Pulse mode only\nInternal envelope / LPG';
        decayHelp = 'The internal LPG is not triggered for these continuous models in this mode. Use Pulse mode for this control.';
    } else if (eligibleA && eligibleB) {
        decayNote = 'Pulse mode: A + B\nInternal envelope / LPG';
        decayHelp = 'Applies to the internal envelope / LPG of both Plaits A and B in Pulse mode.';
    } else {
        decayNote = 'Pulse mode: ' + (eligibleA ? 'A' : 'B') + ' only\n' +
                    (eligibleA ? 'B' : 'A') + ' decay uses MORPH.';
        decayHelp = 'Applies to the internal envelope / LPG of Plaits ' + (eligibleA ? 'A' : 'B') +
                    ' in Pulse mode. ' + (eligibleA ? 'B' : 'A') + ' uses its own MORPH decay.';
    }
    uiLabel('plaits_decay_note', decayNote);
    uiHint('decay', decayHelp + ' This is separate from the shared amplitude ADSR.');
    uiHint('plaits_decay_note', decayHelp);

    uiBoxActive('pulse_rate', mode === 2);
    uiLabel('pulse_rate_note', mode === 2 ? 'Pulse clock active' : 'Pulse mode only');
    uiHint('pulse_rate', mode === 2 ? 'Shared Pulse clock, 0.1–8 Hz, with a 25% high gate.' : 'Inactive outside Pulse mode; the saved clock rate is retained.');
}

function ui_changed() {
    refreshControlContext();
}

function sanitize(name, value) {
    if (!own(schema, name)) throw new Error('Unknown parameter: ' + name);
    if (typeof value !== 'number' || !isFinite(value)) {
        throw new Error('Invalid numeric value for ' + name);
    }
    var bounds = schema[name];
    var number = Math.max(bounds[0], Math.min(bounds[1], value));
    return bounds[2] ? Math.round(number) : number;
}

function setControl(name, value) {
    var number = sanitize(name, value);
    mergePendingParameter(name, number);
    control(name).message(schema[name][2] ? 'int' : 'float', number);
}

function mergePendingParameter(name, value) {
    if (pendingValues && (transitionPhase === 'waiting' || transitionPhase === 'materials')) {
        pendingValues[name] = value;
    }
}

// Main controls already emit to their DSP destinations. This callback only
// retains newer user edits so an older queued sound cannot overwrite them.
function live_edit(name, value) {
    if (mutating) return;
    name = String(name);
    if (!own(schema, name)) return;
    try { mergePendingParameter(name, sanitize(name, Number(value))); }
    catch (err) { notify('Control update failed: ' + err.message); }
}

function clone(values) {
    var result = {};
    for (var key in values) if (own(values, key)) result[key] = values[key];
    return result;
}

function validate(values) {
    if (!values || typeof values !== 'object' || values instanceof Array) {
        throw new Error('A complete parameter object is required');
    }
    var result = {};
    for (var key in schema) {
        if (!own(schema, key)) continue;
        if (!own(values, key)) throw new Error('Missing parameter: ' + key);
        result[key] = sanitize(key, values[key]);
    }
    return result;
}

function capture() {
    if (transitionPhase === 'waiting' || transitionPhase === 'materials') throw new Error('Sound change is still being applied');
    var values = {};
    for (var key in schema) {
        if (!own(schema, key)) continue;
        var value = control(key).getvalueof();
        if (value instanceof Array) value = value[0];
        values[key] = sanitize(key, Number(value));
    }
    return values;
}

function preflight() {
    for (var key in schema) if (own(schema, key)) control(key);
}

function cancelTask(task) {
    if (task && task.valid !== false) {
        task.cancel();
        if (typeof task.freepeer === 'function') task.freepeer();
    }
}

function scheduleOnce(callback, delay) {
    // Max Tasks persist outside JavaScript scope until their native peer is freed.
    var task = new Task(function () {
        try { callback(); }
        finally {
            if (task.valid !== false && typeof task.freepeer === 'function') task.freepeer();
        }
    }, host);
    task.schedule(delay);
    return task;
}

function writeValues(values) {
    preflight();
    mutating++;
    try {
        // Model choice precedes model-dependent values. Mode/engine are applied last.
        setControl('a_model', values.a_model);
        setControl('b_model', values.b_model);
        for (var key in schema) {
            if (own(schema, key) && key !== 'a_model' && key !== 'b_model' && key !== 'mode' && key !== 'engine') {
                setControl(key, values[key]);
            }
        }
        setControl('mode', values.mode);
        setControl('engine', values.engine);
    } finally {
        mutating--;
    }
    algorithm_changed(values.algorithm);
    updatePage(currentPage === 1 && values.engine === 0 ? 1 : enginePage(values.engine));
    refreshControlContext();
}

function finishTransition(generation, message) {
    if (generation !== transitionGeneration) return;
    releaseTask = null;
    transitionPhase = 'idle';
    outlet(0, 1.0);
    if (message) notify(message);
}

function commitPending(generation) {
    if (generation !== transitionGeneration || !pendingValues) return;
    applyTask = null;
    try {
        var g = materialsManager(false);
        if (materialRestoreSignature !== null) {
            if (!g) throw new Error('Material manager was closed during loading');
            if (g.busy) {
                if (new Date().getTime() - materialWaitStarted > 30000) throw new Error('Material load timed out');
                transitionPhase = 'materials';
                applyTask = scheduleOnce(function(){commitPending(generation);},25);
                return;
            }
            if (g.restore_status !== 'success') {
                // A later factory or different asset request can supersede a
                // failed restore. Only fail the target that still needs it.
                var failedSignature = materialRestoreSignature;
                materialRestoreSignature = null;
                if (pendingMaterials && JSON.stringify(pendingMaterials) === failedSignature) {
                    throw new Error(g.restore_error || 'Source audio could not be restored');
                }
            } else activeMaterialsSignature = materialRestoreSignature;
            materialRestoreSignature = null;
        }
        if (pendingMaterials && JSON.stringify(pendingMaterials) !== activeMaterialsSignature) {
            if (g && g.busy) {
                if (!materialWaitStarted) materialWaitStarted = new Date().getTime();
                if (new Date().getTime() - materialWaitStarted > 30000) throw new Error('Material operation did not finish');
            } else restoreMaterials(pendingMaterials);
            transitionPhase = 'materials';
            applyTask = scheduleOnce(function(){commitPending(generation);},25);
            return;
        }
        var values = pendingValues;
        var message = pendingMessage;
        var scenes = pendingScenes;
        pendingValues = null; pendingMessage = ''; pendingScenes = null; pendingMaterials = null;
        materialWaitStarted = 0;
        writeValues(values);
        if (scenes) {
            sceneA = scenes.a;
            sceneB = scenes.b;
            sceneMaterialsA = scenes.ma || null;
            sceneMaterialsB = scenes.mb || null;
            optionalSet('scene_morph', 0);
        }
        transitionPhase = 'settling';
        cancelTask(releaseTask);
        releaseTask = scheduleOnce(function () { finishTransition(generation, message); }, 25);
    } catch (err) {
        pendingValues = null; pendingMessage = ''; pendingScenes = null; pendingMaterials = null;
        materialRestoreSignature = null; materialWaitStarted = 0;
        transitionPhase = 'idle';
        outlet(0, 1.0);
        notify('Sound could not be applied: ' + err.message);
    }
}

function queueValues(values, message, scenes, materials) {
    var clean = validate(values);
    preflight();
    validateMaterials(materials);
    pendingValues = clean;
    pendingMessage = message || '';
    pendingScenes = scenes || null;
    pendingMaterials = materials || null;
    if (transitionPhase === 'waiting' || transitionPhase === 'materials') return;
    transitionGeneration++;
    var generation = transitionGeneration;
    if (transitionPhase === 'settling') {
        cancelTask(releaseTask);
        releaseTask = null;
        commitPending(generation);
        return;
    }
    transitionPhase = 'waiting';
    outlet(0, 0.0);
    applyTask = scheduleOnce(function () { commitPending(generation); }, 25);
}

function factoryValues(index) {
    var values = clone(base);
    var selected = factories[index];
    for (var key in selected.values) if (own(selected.values, key)) values[key] = selected.values[key];
    return validate(values);
}

function factory(index) {
    var value = Number(index);
    if (!isFinite(value)) return;
    var selected = Math.max(0, Math.min(factories.length - 1, Math.floor(value)));
    try {
        var values = factoryValues(selected);
        optionalSet('factory', selected);
        var suffix = values.mode === 0 ? ' — Drone.' : values.mode === 1 ? ' — play MIDI, use HOLD, or press HIT.' : ' — Pulse mode.';
        queueValues(values, factories[selected].name + suffix);
    } catch (err) {
        notify('Factory sound failed: ' + err.message);
    }
}

function updatePage(index) {
    currentPage = Math.max(0, Math.min(3, Math.round(Number(index))));
    for (var pageIndex = 0; pageIndex < pageGroups.length; pageIndex++) {
        for (var j = 0; j < pageGroups[pageIndex].length; j++) {
            var object = control(pageGroups[pageIndex][j], false);
            if (object) object.hidden = pageIndex !== currentPage;
        }
    }
    var selectedEngine = Math.round(uiValue('engine'));
    optionalSet('tab_core', selectedEngine === 0 ? 1 : 0);
    optionalSet('tab_motion', currentPage === 1 ? 1 : 0);
    optionalSet('tab_plaits', selectedEngine === 1 ? 1 : 0);
    optionalSet('tab_expanded', selectedEngine === 2 ? 1 : 0);
}

function register_page() {
    var args = arrayfromargs(arguments);
    var index = Number(args.shift());
    if (!isFinite(index) || index < 0 || index > 3 || index !== Math.floor(index)) return;
    for (var i = 0; i < args.length; i++) {
        var name = String(args[i]);
        if (pageGroups[index].indexOf(name) < 0) pageGroups[index].push(name);
    }
    updatePage(currentPage);
}

function page(index) {
    var value = Number(index);
    if (!isFinite(value)) return;
    var selected = Math.max(0, Math.min(3, Math.round(value)));
    // Core Motion is relevant only to the coupled engine. The shared amplitude
    // controls are outside all pages, so other engines never need this view.
    if (selected === 1 && Math.round(uiValue('engine')) !== 0) return;
    if (selected !== 1) {
        mutating++;
        try { setControl('engine', selected === 3 ? 2 : selected === 2 ? 1 : 0); }
        finally { mutating--; }
    }
    updatePage(selected);
    refreshControlContext();
}

function engine_changed(value) {
    if (mutating) return;
    var engine = sanitize('engine', Number(value));
    mergePendingParameter('engine', engine);
    updatePage(currentPage === 1 && engine === 0 ? 1 : enginePage(engine));
    refreshControlContext();
}

function algorithm_changed(value) {
    var number = Number(value);
    var anchor = Math.round(number);
    optionalSet('shape_anchor', isFinite(number) && anchor >= 0 && anchor <= 6 && Math.abs(number - anchor) < 0.000001 ? anchor : 7);
}

function capture_scene(index) {
    var selected = Math.round(Number(index));
    if (selected !== 0 && selected !== 1) return;
    try {
        var values = validate(capture());
        var materials = captureMaterials();
        if (selected === 0) { sceneA = values; sceneMaterialsA = materials; }
        else { sceneB = values; sceneMaterialsB = materials; }
        optionalSet('scene_morph', selected);
        notify('Scene ' + (selected === 0 ? 'A' : 'B') + ' captured.');
    } catch (err) {
        notify('Scene capture failed: ' + err.message);
    }
}

function interpolateScenes(amount) {
    if (!sceneA || !sceneB) throw new Error('Capture both scene A and scene B first');
    var a = validate(sceneA);
    var b = validate(sceneB);
    var values = {};
    for (var key in schema) {
        if (!own(schema, key)) continue;
        if (amount <= 0) values[key] = a[key];
        else if (amount >= 1) values[key] = b[key];
        else if (schema[key][2]) values[key] = amount < 0.5 ? a[key] : b[key];
        else if (logParameters.indexOf(key) >= 0 && a[key] > 0 && b[key] > 0) {
            values[key] = Math.exp(Math.log(a[key]) * (1 - amount) + Math.log(b[key]) * amount);
        } else values[key] = a[key] + (b[key] - a[key]) * amount;
    }
    return validate(values);
}

function discreteDifference(a, b) {
    for (var key in schema) if (own(schema, key) && schema[key][2] && a[key] !== b[key]) return true;
    return false;
}

function morph(value) {
    var number = Number(value);
    if (!isFinite(number)) return;
    var amount = Math.max(0, Math.min(1, number));
    try {
        var values = interpolateScenes(amount);
        var materials = amount < 0.5 ? sceneMaterialsA : sceneMaterialsB;
        var materialChange = materials && JSON.stringify(materials) !== activeMaterialsSignature;
        optionalSet('scene_morph', amount);
        // During the first fade, retain the scheduled deadline and use the newest state.
        // Continuous slider events therefore cannot postpone the transition indefinitely.
        if (transitionPhase === 'waiting' || transitionPhase === 'materials') {
            pendingValues = values;
            pendingMessage = 'Scene morph.';
            pendingScenes = null;
            pendingMaterials = materials;
        } else if (materialChange || discreteDifference(capture(), values)) {
            queueValues(values, materialChange ? 'Scene material changed — press PLAY when ready.' : 'Scene morph.', null, materials);
        } else {
            writeValues(values);
            // An existing settle/release Task still runs at its original deadline.
        }
    } catch (err) {
        notify('Morph failed: ' + err.message);
    }
}

function cancelHit() {
    hitGeneration++;
    cancelTask(hitTask);
    hitTask = null;
    hitHeld = false;
}

function emitGate() {
    lastGate = heldNotes.length || manualHeld || hitHeld ? 1 : 0;
    outlet(2, lastGate);
}

function emitVelocity(value) {
    lastVelocity = Math.max(0, Math.min(1, value));
    outlet(4, lastVelocity);
}

function currentNote() {
    return heldNotes.length ? heldNotes[heldNotes.length - 1] : null;
}

function activateNote(note, retrigger) {
    if (note) {
        // Max parameter messages are emitted before the gate and impulse.
        setControl('note', note.pitch);
        emitVelocity(note.velocity / 127.0);
    }
    emitGate();
    if (retrigger) outlet(3, 'bang');
}

function midi(pitch, velocity, channel) {
    if (externalInput) return;
    var p = Number(pitch), v = Number(velocity), ch = channel === undefined ? 1 : Number(channel);
    if (!isFinite(p) || !isFinite(v) || !isFinite(ch)) return;
    p = Math.round(p); v = Math.round(v); ch = Math.round(ch);
    if (p < 0 || p > 127 || v < 0 || v > 127 || ch < 1 || ch > 16) return;
    cancelHit();
    var previous = currentNote();
    var previousKey = previous ? previous.channel + ':' + previous.pitch : '';
    var key = ch + ':' + p;
    // A repeated note-on replaces the same channel/pitch entry. One note-off releases it.
    for (var i = heldNotes.length - 1; i >= 0; i--) {
        if (heldNotes[i].pitch === p && heldNotes[i].channel === ch) heldNotes.splice(i, 1);
    }
    if (v > 0) {
        heldNotes.push({pitch:p, velocity:v, channel:ch});
        activateNote(currentNote(), true);
    } else {
        var next = currentNote();
        var nextKey = next ? next.channel + ':' + next.pitch : '';
        if (next && nextKey !== previousKey) activateNote(next, true);
        else emitGate();
        // Do not emit velocity zero: the last velocity must scale the release tail.
    }
}

function manual_gate(value) {
    if (mutating || externalInput) return;
    cancelHit();
    manualHeld = Number(value) > 0;
    optionalSet('gate', manualHeld ? 1 : 0);
    if (manualHeld && !currentNote()) emitVelocity(1.0);
    emitGate();
    if (manualHeld) outlet(3, 'bang');
}

function hit() {
    if (externalInput) return;
    cancelHit();
    hitHeld = true;
    if (!currentNote()) emitVelocity(1.0);
    emitGate();
    outlet(3, 'bang');
    var generation = hitGeneration;
    hitTask = scheduleOnce(function () {
        if (generation !== hitGeneration) return;
        hitTask = null;
        hitHeld = false;
        emitGate();
    }, 120);
}

function panic() {
    cancelHit();
    if (typeof messnamed === 'function' && typeof jsarguments !== 'undefined') {
        messnamed(String(jsarguments[1]) + '-expanded-cancel-recording', 'bang');
    }
    heldNotes = [];
    manualHeld = false;
    optionalSet('gate', 0);
    emitGate();
    notify('Held notes cleared.');
}

// Hardware source selection is session state, independent of sound presets.
function external_input(value) {
    var n = Number(value);
    if (!isFinite(n)) return;
    var next = n > 0;
    if (next !== externalInput) {
        panic();
        externalInput = next;
    }
    refreshControlContext();
}

function mode_changed(value) {
    if (mutating) return;
    var mode = sanitize('mode', Number(value));
    mergePendingParameter('mode', mode);
    cancelHit();
    emitGate();
    refreshControlContext();
}

function importLegacy(values) {
    if (!values || typeof values !== 'object') throw new Error('Missing legacy parameters');
    var result = clone(base);
    for (var i = 0; i < legacyParameters.length; i++) {
        var key = legacyParameters[i];
        if (!own(values, key)) throw new Error('Missing legacy parameter: ' + key);
        result[key] = sanitize(key, values[key]);
    }
    result.engine = 1;
    return validate(result);
}

function importVersion2(values) {
    if (!values || typeof values !== 'object') throw new Error('Missing version 2 parameters');
    var result = clone(base);
    for (var i = 0; i < v2Parameters.length; i++) {
        var key = v2Parameters[i];
        if (!own(values, key)) throw new Error('Missing version 2 parameter: ' + key);
        result[key] = sanitize(key, values[key]);
    }
    result.engine = Math.min(1, result.engine);
    return validate(result);
}

function decodePreset(data, filename) {
    if (!data || typeof data !== 'object' || !data.parameters) throw new Error('Choose a Complex Dual Oscillator sound JSON file');
    if (own(data, 'engine_models') && data.engine_models !== 16) throw new Error('This sound expects a different Plaits model set');
    if (data.format === 'dual-oscillator/1') {
        return {values:importLegacy(data.parameters), scenes:{a:null,b:null}};
    }
    var old = data.format === 'dual-oscillator/2';
    if (!old && data.format !== 'dual-oscillator/3') throw new Error('Unsupported sound format');
    var reader = old ? importVersion2 : validate;
    var values = reader(data.parameters);
    if (!old && filename && (data.materials || data.scene_materials_a || data.scene_materials_b)) {
        var gm = materialsManager(true);
        var fields = ['materials','scene_materials_a','scene_materials_b'];
        for (var mi = 0; mi < fields.length; mi++) if (data[fields[mi]]) {
            data[fields[mi]] = JSON.parse(gm.resolve_state(JSON.stringify(data[fields[mi]]), filename));
        }
    }
    // Validate every scene before queuing any parameter mutation.
    var a = data.scene_a === undefined || data.scene_a === null ? null : reader(data.scene_a);
    var b = data.scene_b === undefined || data.scene_b === null ? null : reader(data.scene_b);
    var material = old ? null : validateMaterials(data.materials);
    var ma = old ? null : validateMaterials(data.scene_materials_a);
    var mb = old ? null : validateMaterials(data.scene_materials_b);
    return {values:values, scenes:{a:a,b:b,ma:ma,mb:mb}, materials:material};
}

function save_to() {
    var filename = arrayfromargs(arguments).join(' ');
    if (!filename) return;
    var file = null;
    try {
        // Preflight every numeric state before writing any source sidecar.
        var numeric = validate(capture());
        var numericA = sceneA ? validate(sceneA) : null;
        var numericB = sceneB ? validate(sceneB) : null;
        var g = materialsManager(false);
        if (g && g.busy) throw new Error('Wait for the material edit or recording to finish');
        var material = g ? JSON.parse(g.prepare_save(filename, g.snapshot(), 'sound')) : null;
        var ma = g && sceneMaterialsA ? JSON.parse(g.prepare_save(filename, JSON.stringify(sceneMaterialsA), 'sceneA')) : null;
        var mb = g && sceneMaterialsB ? JSON.parse(g.prepare_save(filename, JSON.stringify(sceneMaterialsB), 'sceneB')) : null;
        var data = {format:'dual-oscillator/3', version:'0.4', engine_models:16, parameters:numeric,
                    scene_a:numericA, scene_b:numericB,
                    materials:material, scene_materials_a:ma, scene_materials_b:mb};
        var content = JSON.stringify(data, null, 2);
        file = new File(filename, 'write');
        if (!file.isopen) throw new Error('File could not be opened');
        file.eof = 0;
        file.position = 0;
        file.writestring(content);
        file.close();
        notify('Sound, scenes and material references saved. Keep the WAV sidecars with the JSON.');
    } catch (err) {
        if (file && file.isopen) file.close();
        notify('Save failed: ' + err.message);
    }
}

function load_from() {
    var filename = arrayfromargs(arguments).join(' ');
    if (!filename) return;
    var file = null;
    try {
        file = new File(filename, 'read');
        if (!file.isopen) throw new Error('File could not be opened');
        if (file.eof > 67108864) throw new Error('The selected file is too large (64 MB sound limit)');
        var content = file.readstring(file.eof);
        file.close();
        var decoded = decodePreset(JSON.parse(content), filename);
        queueValues(decoded.values, decoded.materials ? 'Sound materials loaded — press PLAY when ready.' : 'Saved sound loaded.', decoded.scenes, decoded.materials);
    } catch (err) {
        if (file && file.isopen) file.close();
        notify('Load failed: ' + err.message);
    }
}

function init(startupFactory) {
    var requested = Number(startupFactory);
    var selected = isFinite(requested) && requested >= 0 && requested < factories.length && requested === Math.floor(requested) ? requested : 0;
    uiContextCache = {};
    cancelTask(applyTask); cancelTask(releaseTask);
    applyTask = null; releaseTask = null;
    transitionGeneration++;
    transitionPhase = 'idle'; pendingValues = null; pendingScenes = null; pendingMaterials = null;
    materialRestoreSignature = null; materialWaitStarted = 0;
    mutating++;
    try {
        control('play').message('int', 0);
        control('master').message('float', -18.0);
        control('view').message('int', 0);
        optionalSet('scene_morph', 0);
    } finally { mutating--; }
    panic();
    emitVelocity(1.0);
    sceneA = factoryValues(0);
    sceneB = factoryValues(1);
    sceneMaterialsA = null; sceneMaterialsB = null;
    updatePage(enginePage(factoryValues(selected).engine));
    refreshControlContext();
    factory(selected);
}

function notifydeleted() {
    transitionGeneration++;
    cancelTask(applyTask); cancelTask(releaseTask);
    applyTask = null; releaseTask = null;
    pendingValues = null;
    pendingMaterials = null;
    cancelHit();
    heldNotes = [];
    manualHeld = false;
}
