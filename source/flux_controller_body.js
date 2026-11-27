var host = this;
var settings = {};
var calibration = null;
var captures = [null, null];
var sourceMode = 0;
var cvEnabled = 0;
var flushTask = null;
var enableTask = null;
var sourceGeneration = 0;
var transitionPhase = 'idle';
var physicalQueue = [];
var alive = true;
var rawFrames = [];
var lastCounter = null;
var lastAdvanceAt = null;
var uiCache = {};
var lastStatus = null;
var MAX_FILE_BYTES = 65536;
var MAX_FRAME_AGE_MS = 200;
var MIN_CAPTURE_FRAMES = 8;
var MAX_CAPTURE_FRAMES = 12;
var PITCH_SPREAD_LIMIT = 0.0005;
var INPUT_CLIP_LIMIT = 0.98;

function own(object, key) {
    return Object.prototype.hasOwnProperty.call(object, key);
}

function nowMs() {
    return new Date().getTime();
}

function finiteNumber(value, name) {
    if (typeof value !== 'number' || !isFinite(value)) {
        throw new Error('Finite numeric value required for ' + name);
    }
    return value;
}

function objectOnly(value, name) {
    if (!value || typeof value !== 'object' || value instanceof Array) {
        throw new Error(name + ' must be an object');
    }
}

function exactKeys(value, allowed, name) {
    objectOnly(value, name);
    for (var key in value) {
        if (own(value, key) && !own(allowed, key)) throw new Error('Unknown ' + name + ' key: ' + key);
    }
    for (var required in allowed) {
        if (own(allowed, required) && !own(value, required)) throw new Error('Missing ' + name + ' key: ' + required);
    }
}

function clone(value) {
    var result = {};
    for (var key in value) if (own(value, key)) result[key] = value[key];
    return result;
}

function setUI(name, value, force) {
    if (!force && own(uiCache, name) && uiCache[name] === value) return;
    var object = null;
    try { object = host.patcher.getnamed(name); } catch (ignored) {}
    if (object) object.message('set', value);
    uiCache[name] = value;
}

function status(message) {
    message = String(message);
    if (message === lastStatus) return;
    lastStatus = message;
    outlet(1, message);
}

function physicalMessage(index, value) {
    if (transitionPhase !== 'idle') {
        physicalQueue.push({index:index, value:value.slice(0)});
    } else {
        deliverPhysical(index, value);
    }
}

function deliverPhysical(index, value) {
    // Captures must never mix pre-routing and post-routing ADC frames.
    if (index === 4) resetSamples();
    outlet(index, value);
}

function genParam(key, value) {
    physicalMessage(0, [key, value]);
}

function isGenParameter(key) {
    for (var i = 0; i < fluxContract.gen_parameters.length; i++) {
        if (fluxContract.gen_parameters[i] === key) return true;
    }
    return false;
}

function emitChannels() {
    physicalMessage(4, [settings.ch_pitch, settings.ch_vel, settings.ch_g1, settings.ch_g2]);
}

function emitTargets() {
    physicalMessage(2, ['cv_target1', settings.cv_target1]);
    physicalMessage(2, ['cv_target2', settings.cv_target2]);
}

function validateValue(key, value) {
    if (!own(fluxContract.settings, key)) throw new Error('Unknown setting: ' + key);
    finiteNumber(value, key);
    var rule = fluxContract.settings[key];
    if (value < rule[0] || value > rule[1]) throw new Error(key + ' must be between ' + rule[0] + ' and ' + rule[1]);
    if (rule[3] && value !== Math.floor(value)) throw new Error(key + ' requires an integer');
    return value;
}

function validateSettings(value) {
    exactKeys(value, fluxContract.settings, 'settings');
    var clean = {};
    for (var key in fluxContract.settings) {
        if (own(fluxContract.settings, key)) clean[key] = validateValue(key, value[key]);
    }
    var channels = [clean.ch_pitch, clean.ch_vel, clean.ch_g1, clean.ch_g2];
    for (var i = 0; i < channels.length; i++) {
        for (var j = i + 1; j < channels.length; j++) {
            if (channels[i] === channels[j]) throw new Error('The four input channels must be different');
        }
    }
    if (clean.vel_max <= clean.vel_min) throw new Error('VEL maximum must be above its minimum');
    if (clean.gate_off >= clean.gate_on) throw new Error('Gate thresholds require 0 <= off < on <= 1');
    for (var gesture = 1; gesture <= 2; gesture++) {
        var stem = 'g' + gesture;
        if (clean[stem + '_max'] <= clean[stem + '_min']) throw new Error(stem + ' maximum must be above its minimum');
        if (clean[stem + '_bipolar'] && !(clean[stem + '_min'] < clean[stem + '_center'] && clean[stem + '_center'] < clean[stem + '_max'])) {
            throw new Error(stem + ' bipolar calibration requires minimum < center < maximum');
        }
    }
    return clean;
}

function pointCopy(point) {
    exactKeys(point, {raw:1, note:1}, 'calibration point');
    var raw = finiteNumber(point.raw, 'captured input');
    var note = validateValue('reference_note1', point.note);
    if (Math.abs(raw) >= INPUT_CLIP_LIMIT) throw new Error('Pitch capture is at the clipping limit');
    return {raw:raw, note:note};
}

function deriveCalibration(points) {
    if (!(points instanceof Array) || points.length !== 2) throw new Error('Two captured pitch points are required');
    var first = pointCopy(points[0]);
    var second = pointCopy(points[1]);
    var noteSpan = second.note - first.note;
    var rawSpan = second.raw - first.raw;
    if (Math.abs(noteSpan) < 6) throw new Error('Reference notes must be at least 6 semitones apart');
    if (Math.abs(rawSpan) < 0.01) throw new Error('Pitch captures need at least 0.01 input separation');
    var scale = noteSpan / rawSpan;
    var offset = first.note - scale * first.raw;
    if (!isFinite(scale) || !isFinite(offset) || Math.abs(scale) > 1000) throw new Error('Pitch calibration scale is implausible');
    return {points:[first, second], scale:scale, offset:offset};
}

function refreshCalibrationUI() {
    setUI('calibration_status', calibration ?
        'Calibrated: notes ' + calibration.points[0].note + ' / ' + calibration.points[1].note :
        'Not calibrated. Capture two notes, then Apply.');
    if (!calibration) setUI('live_note', '\u2014');
    for (var i = 0; i < 2; i++) {
        setUI('capture' + (i + 1) + '_status', captures[i] ?
            'Note ' + captures[i].note + ' / raw ' + captures[i].raw.toFixed(6) : 'Not captured');
    }
}

function emitCalibration() {
    genParam('cal_valid', 0);
    genParam('pitch_scale', calibration ? calibration.scale : fluxContract.gen_calibration.pitch_scale);
    genParam('pitch_offset', calibration ? calibration.offset : fluxContract.gen_calibration.pitch_offset);
    genParam('cal_valid', calibration ? 1 : 0);
    refreshCalibrationUI();
}

function cancelNativeTask(task) {
    if (task && task.valid !== false) {
        task.cancel();
        if (typeof task.freepeer === 'function') task.freepeer();
    }
}

function cancelTransitionTasks() {
    sourceGeneration++;
    cancelNativeTask(flushTask);
    cancelNativeTask(enableTask);
    flushTask = null;
    enableTask = null;
}

function drainPhysicalQueue(generation) {
    // Do not coalesce: cal_valid 0 -> coefficients -> cal_valid 1 is ordered.
    // If an outlet synchronously triggers a newer critical request, leave the
    // remaining messages ahead of that request's messages for its later flush.
    while (physicalQueue.length) {
        if (!alive || generation !== sourceGeneration) return false;
        var message = physicalQueue.shift();
        deliverPhysical(message.index, message.value);
    }
    return alive && generation === sourceGeneration;
}

function scheduleEnable(generation) {
    transitionPhase = 'settling';
    var task = new Task(function () {
        try {
            if (!alive || generation !== sourceGeneration || sourceMode !== 1 || !calibration) return;
            enableTask = null;
            // Live edits arriving in the final settle interval also precede
            // physical enable; they must not overtake earlier queued edits.
            if (!drainPhysicalQueue(generation)) return;
            transitionPhase = 'idle';
            cvEnabled = 1;
            outlet(0, ['cv_enable', 1]);
            status('FLUX/ES-8 enabled. Press PLAY when ready.');
        } finally {
            if (task.valid !== false && typeof task.freepeer === 'function') task.freepeer();
        }
    }, host);
    enableTask = task;
    // This delay starts at the ACTUAL flush callback, not at the initial
    // request. A late scheduler callback therefore cannot skip settling.
    task.schedule(10);
}

function disableSource(mute) {
    if (mute) outlet(3, 'bang');
    cancelTransitionTasks();
    sourceMode = 0;
    setUI('source_mode', 0, true);
    transitionPhase = 'muting';
    var generation = sourceGeneration;
    var task = new Task(function () {
        try {
            if (!alive || generation !== sourceGeneration) return;
            flushTask = null;
            transitionPhase = 'flushing';
            // Parent PLAY has had 50 ms to complete its 35 ms fade. Keep the
            // old CV path (including VEL gain) physically intact until here.
            cvEnabled = 0;
            outlet(0, ['cv_enable', 0]);
            if (!drainPhysicalQueue(generation)) return;
            if (sourceMode === 1 && calibration) scheduleEnable(generation);
            else transitionPhase = 'idle';
        } finally {
            if (task.valid !== false && typeof task.freepeer === 'function') task.freepeer();
        }
    }, host);
    flushTask = task;
    task.schedule(50);
}

function source(value) {
    if (!alive) return;
    try {
        finiteNumber(value, 'source');
        if (value !== 0 && value !== 1) throw new Error('Source must be Manual/MIDI (0) or FLUX/ES-8 (1)');
        if (value === 1 && !calibration) throw new Error('Calibrate pitch before enabling FLUX/ES-8');
        disableSource(true);
        if (value === 0) {
            status('Manual/MIDI selected. Playback remains muted.');
            return;
        }
        sourceMode = 1;
        setUI('source_mode', 1, true);
        status('Switching to FLUX/ES-8; playback is muted.');
    } catch (error) {
        setUI('source_mode', sourceMode, true);
        status('Source rejected: ' + error.message);
    }
}

function resetSamples() {
    rawFrames = [];
    lastCounter = null;
    lastAdvanceAt = null;
}

function canUpdateLive(key) {
    return key === 'transpose' || key === 'vel_curve' || key === 'g1_depth' || key === 'g2_depth' || /_slew_ms$/.test(key);
}

function set_param(key, value) {
    if (!alive) return false;
    key = String(key);
    if (key === 'source_mode') { source(value); return true; }
    try {
        validateValue(key, value);
        var candidate = clone(settings);
        candidate[key] = value;
        candidate = validateSettings(candidate);
        var changed = settings[key] !== value;
        if (changed && !canUpdateLive(key)) disableSource(true);
        settings = candidate;
        setUI(key, value, true);
        if (changed && /^ch_/.test(key)) resetSamples();
        if (changed && key === 'ch_pitch') {
            calibration = null;
            captures = [null, null];
            emitCalibration();
        }
        if (changed && (key === 'reference_note1' || key === 'reference_note2')) {
            captures[key === 'reference_note1' ? 0 : 1] = null;
            refreshCalibrationUI();
        }
        if (/^ch_/.test(key)) emitChannels();
        if (key === 'cv_target1' || key === 'cv_target2') physicalMessage(2, [key, value]);
        if (isGenParameter(key)) genParam(key, value);
        if (changed) status(canUpdateLive(key) ? 'Updated ' + key + '.' : 'Updated ' + key + '; playback muted, hardware control switching off.');
        return true;
    } catch (error) {
        if (own(settings, key)) setUI(key, settings[key], true);
        status('Setting rejected: ' + error.message);
        return false;
    }
}

function meter() {
    if (!alive) return;
    var values = arrayfromargs(arguments);
    if (values.length !== fluxContract.meter_arguments.length) {
        status('Meter rejected: expected 11 ordered values.');
        return;
    }
    for (var i = 0; i < values.length; i++) {
        if (typeof values[i] !== 'number' || !isFinite(values[i])) {
            status('Meter rejected: non-finite sample.');
            return;
        }
    }
    for (var j = 0; j < values.length; j++) {
        var name = fluxContract.meter_arguments[j];
        setUI(name, name === 'live_note' ? (calibration ? values[j].toFixed(3) : '\u2014') : values[j]);
    }
    var counter = values[10];
    if (counter === lastCounter) return;
    var time = nowMs();
    if (lastAdvanceAt !== null && (time - lastAdvanceAt > MAX_FRAME_AGE_MS || time < lastAdvanceAt)) rawFrames = [];
    lastCounter = counter;
    lastAdvanceAt = time;
    rawFrames.push({at:time, raw:values.slice(0, 4)});
    if (rawFrames.length > MAX_CAPTURE_FRAMES) rawFrames.shift();
}

function captureStats(inputIndex, requirePitchStability) {
    for (var queued = 0; queued < physicalQueue.length; queued++) {
        if (physicalQueue[queued].index === 4) throw new Error('Input mapping is still switching; wait for live readings');
    }
    var age = lastAdvanceAt === null ? Infinity : nowMs() - lastAdvanceAt;
    if (age < 0 || age > MAX_FRAME_AGE_MS) throw new Error('No fresh advancing DSP input; start audio and wait for live readings');
    if (rawFrames.length < MIN_CAPTURE_FRAMES) throw new Error('Wait for at least 8 advancing input frames');
    var sum = 0;
    var minimum = Infinity;
    var maximum = -Infinity;
    for (var i = 0; i < rawFrames.length; i++) {
        var sample = rawFrames[i].raw[inputIndex];
        if (Math.abs(sample) >= INPUT_CLIP_LIMIT) throw new Error('Input is at the clipping limit; check the source and mapping');
        sum += sample;
        minimum = Math.min(minimum, sample);
        maximum = Math.max(maximum, sample);
    }
    if (requirePitchStability && maximum - minimum > PITCH_SPREAD_LIMIT) {
        throw new Error('Pitch is moving; hold the reference note steadily for about half a second');
    }
    return {mean:sum / rawFrames.length, minimum:minimum, maximum:maximum};
}

function capture_pitch(index) {
    if (!alive) return false;
    try {
        if (index !== 0 && index !== 1) throw new Error('Pitch capture index must be 0 or 1');
        var measured = captureStats(0, true);
        var point = {raw:measured.mean, note:settings[index === 0 ? 'reference_note1' : 'reference_note2']};
        disableSource(true);
        captures[index] = point;
        refreshCalibrationUI();
        status('Pitch point ' + (index + 1) + ' captured. Apply after capturing both notes.');
        return true;
    } catch (error) {
        status('Capture rejected: ' + error.message);
        return false;
    }
}

function apply_pitch() {
    if (!alive) return false;
    try {
        if (!captures[0] || !captures[1]) throw new Error('Capture both reference notes first');
        var candidate = deriveCalibration(captures);
        disableSource(true);
        calibration = candidate;
        emitCalibration();
        status('Pitch calibration applied. Select FLUX/ES-8 and press PLAY when ready.');
        return true;
    } catch (error) {
        status('Calibration rejected: ' + error.message);
        return false;
    }
}

function capture_input(key) {
    if (!alive) return false;
    key = String(key);
    var inputs = {vel_min:1, vel_max:1, g1_min:2, g1_center:2, g1_max:2, g2_min:3, g2_center:3, g2_max:3};
    try {
        if (!own(inputs, key)) throw new Error('Unknown input capture: ' + key);
        var measured = captureStats(inputs[key], false);
        if (!set_param(key, measured.mean)) return false;
        status('Captured ' + key + '.');
        return true;
    } catch (error) {
        status('Capture rejected: ' + error.message);
        return false;
    }
}

function settingsDocument() {
    return {format:fluxContract.format, settings:validateSettings(settings),
        calibration:calibration ? {points:[pointCopy(calibration.points[0]), pointCopy(calibration.points[1])]} : null};
}

function decodeDocument(data) {
    exactKeys(data, {format:1, settings:1, calibration:1}, 'file');
    if (data.format !== fluxContract.format) throw new Error('Unsupported hardware settings format');
    var clean = validateSettings(data.settings);
    var calibrated = null;
    if (data.calibration !== null) {
        exactKeys(data.calibration, {points:1}, 'calibration');
        calibrated = deriveCalibration(data.calibration.points);
    }
    return {settings:clean, calibration:calibrated};
}

function publishAll() {
    for (var key in settings) if (own(settings, key)) setUI(key, settings[key], true);
    for (var i = 0; i < fluxContract.gen_parameters.length; i++) {
        var name = fluxContract.gen_parameters[i];
        genParam(name, settings[name]);
    }
    emitTargets();
    emitChannels();
    emitCalibration();
}

function save_to() {
    if (!alive) return;
    var filename = arrayfromargs(arguments).join(' ');
    if (!filename) return;
    var file = null;
    try {
        var content = JSON.stringify(settingsDocument(), null, 2);
        if (content.length > MAX_FILE_BYTES) throw new Error('Settings document is too large');
        file = new File(filename, 'write');
        if (!file.isopen) throw new Error('File could not be opened');
        file.eof = 0;
        file.position = 0;
        file.writestring(content);
        file.close();
        status('Hardware settings saved. Source and playback state are not saved.');
    } catch (error) {
        if (file && file.isopen) file.close();
        status('Save failed: ' + error.message);
    }
}

function load_from() {
    if (!alive) return;
    var filename = arrayfromargs(arguments).join(' ');
    if (!filename) return;
    var file = null;
    try {
        file = new File(filename, 'read');
        if (!file.isopen) throw new Error('File could not be opened');
        if (file.eof > MAX_FILE_BYTES) throw new Error('Selected file is too large (64 KiB maximum)');
        var content = file.readstring(file.eof);
        file.close();
        var decoded = decodeDocument(JSON.parse(content));
        // Everything is validated before the source, sound, settings or UI change.
        disableSource(true);
        settings = decoded.settings;
        calibration = decoded.calibration;
        captures = calibration ? [pointCopy(calibration.points[0]), pointCopy(calibration.points[1])] : [null, null];
        resetSamples();
        publishAll();
        status('Hardware settings loaded. Hardware control is off; check the physical patch before enabling.');
    } catch (error) {
        if (file && file.isopen) file.close();
        status('Load failed: ' + error.message);
    }
}

function init() {
    alive = true;
    uiCache = {};
    lastStatus = null;
    // A reset supersedes old queued state with the complete defaults below.
    physicalQueue = [];
    disableSource(true);
    settings = {};
    for (var key in fluxContract.settings) {
        if (own(fluxContract.settings, key)) settings[key] = fluxContract.settings[key][2];
    }
    settings = validateSettings(settings);
    calibration = null;
    captures = [null, null];
    resetSamples();
    publishAll();
    for (var i = 0; i < fluxContract.meter_arguments.length; i++) {
        var name = fluxContract.meter_arguments[i];
        setUI(name, name === 'live_note' ? '\u2014' : 0, true);
    }
    status('Hardware control off. Map inputs, capture two known notes, then Apply.');
}

function notifydeleted() {
    alive = false;
    cancelTransitionTasks();
    physicalQueue = [];
    transitionPhase = 'idle';
    rawFrames = [];
}
