/* Original v0.5 tuner/meter display. One measurement instance, two views. */
autowatch = 1;
inlets = 1;
outlets = 1;
var host = this;
var parentId = String(jsarguments[1]);
var referenceHz = 440;
var selectedSource = 0;
var peakAmplitude = 0;
var lastPitchAt = 0;
var lastPitchHz = 0;
var ignorePitchUntil = 0;
var pitchHistory = [];
var lastClock = -1;
var lastClockAt = 0;
var tickTask = null;
var lastValues = [];
var displayed = {};
var colors = {};
var pitchNames = ['C','C#','D','D#','E','F','F#','G','G#','A','A#','B'];

function now() { return new Date().getTime(); }
function finite(v) { return typeof v === 'number' && isFinite(v); }
function broadcast(kind, name, value) {
    messnamed(parentId + '-monitor-display', kind, name, value);
}
function text(name, value) {
    value = String(value);
    if (displayed[name] === value) return;
    var object = null;
    try { object = host.patcher.getnamed(name); } catch (e) {}
    if (object) object.message('set', value);
    displayed[name] = value;
    broadcast('field', name, value);
}
function color(name, active) {
    var object = host.patcher.getnamed(name);
    if (object) object.message('textcolor', active ? 0.73 : 0.93, active ? 0.90 : 0.95, active ? 0.43 : 0.95, 1);
    colors[name] = active ? 1 : 0;
    broadcast('style', name, active ? 1 : 0);
}
function snapshot() {
    for (var name in displayed) if (displayed.hasOwnProperty(name)) broadcast('field', name, displayed[name]);
    for (var name in colors) if (colors.hasOwnProperty(name)) broadcast('style', name, colors[name]);
    broadcast('state', 'source', selectedSource);
    broadcast('state', 'reference', referenceHz);
}
function db(value) {
    return !finite(value) || value <= 0.000001 ? '\u2212\u221e dBFS' : (20 * Math.log(value) / Math.LN10).toFixed(1) + ' dBFS';
}
function noteFromHz(value, reference) {
    var midi = 69 + 12 * Math.log(value / reference) / Math.LN2;
    var nearest = Math.round(midi);
    var index = ((nearest % 12) + 12) % 12;
    return {midi:midi,note:pitchNames[index] + String(Math.floor(nearest / 12) - 1),cents:100 * (midi - nearest)};
}
function clearPitch(message) {
    text('tuner_note', '\u2014');
    text('tuner_frequency', 'No estimate');
    text('tuner_cents', '\u2014 cents');
    text('tuner_status', message);
    pitchHistory = [];
    color('tuner_cents', false);
}
function init() {
    if (tickTask) { tickTask.cancel(); if (tickTask.freepeer) tickTask.freepeer(); }
    tickTask = new Task(tick, host);
    tickTask.interval = 100;
    tickTask.repeat();
    clearPitch('Waiting for audio');
    snapshot();
}
function source(value) {
    selectedSource = Math.max(0,Math.min(5,Math.round(Number(value) || 0)));
    lastPitchAt = 0;
    peakAmplitude = 0;
    ignorePitchUntil = now() + 180;
    clearPitch('Changing measurement source');
    broadcast('state', 'source', selectedSource);
}
function reference(value) {
    value = Number(value);
    if (!finite(value) || value < 400 || value > 480) return;
    referenceHz = value;
    broadcast('state', 'reference', referenceHz);
    pitchHistory = [];
    if (lastPitchHz > 0 && now() - lastPitchAt < 250) displayPitch(lastPitchHz);
}
function amplitude(value) { peakAmplitude = Math.max(0, Number(value) || 0); }
function pitch(value) {
    value = Number(value);
    if (!finite(value) || value < 20 || value > 6000 || now() < ignorePitchUntil) return;
    lastPitchAt = now();
    lastPitchHz = value;
    displayPitch(value);
}
function displayPitch(value) {
    var data = noteFromHz(value, referenceHz);
    pitchHistory.push(data.midi);
    while (pitchHistory.length > 5) pitchHistory.shift();
    var lo = Math.min.apply(Math,pitchHistory);
    var hi = Math.max.apply(Math,pitchHistory);
    var steady = pitchHistory.length >= 4 && hi-lo < 0.05 && peakAmplitude >= 0.003;
    text('tuner_note', data.note);
    text('tuner_frequency', value.toFixed(value < 100 ? 2 : 1) + ' Hz');
    text('tuner_cents', (data.cents >= 0 ? '+' : '') + data.cents.toFixed(1) + ' cents');
    text('tuner_status', steady ? 'Stable estimate · check a carrier for complex sounds' : 'Changing estimate · hold a steady tone');
    color('tuner_cents', steady && Math.abs(data.cents) <= 3);
}
function expected(value) {
    value = Number(value);
    text('expected_pitch', finite(value) && value > 0 ? 'Played base: ' + value.toFixed(2) + ' Hz · reference only; tuner above measures audio' : 'Played base: \u2014 Hz');
}
function levels() {
    var values = arrayfromargs(arguments);
    if (values.length !== 14) return;
    for (var i=0;i<values.length;i++) if (!finite(Number(values[i]))) return;
    lastValues = values;
    if (values[12] !== lastClock) { lastClock = values[12]; lastClockAt = now(); }
    text('output_rms_l',db(values[0]));text('output_rms_r',db(values[1]));
    text('peak_l',db(values[2]));text('peak_r',db(values[3]));
    text('prepeak_l',db(values[6]));text('prepeak_r',db(values[7]));
    text('dc_l',Number(values[8]).toFixed(5));text('dc_r',Number(values[9]).toFixed(5));
    var l=Math.round(values[10]),r=Math.round(values[11]),bad=Math.round(values[13]);
    text('clips_l',(l?'GUARD HIT · ':'')+l);text('clips_r',(r?'GUARD HIT · ':'')+r);
    text('guard_status',bad?'Invalid samples':l||r?'Guard: '+(l+r)+' samples':'Guard clear');
    if(bad) text('meter_status','Non-finite input detected: '+bad+' samples.');
    else if(l||r) text('meter_status','The final guard has clipped samples. Lower master level or source levels; reset to measure again.');
    else text('meter_status','No guard activity since reset. Held peaks are measured before the 0.98 output guard.');
}
function reset() { text('meter_status','Resetting held peaks and guard counters.'); text('guard_status','Resetting guard'); }
function tick() {
    if (now()-lastClockAt > 300) {
        clearPitch('Audio is stopped or no fresh measurements');
        text('meter_status','Audio is stopped; displayed held peaks remain until reset.');
    } else if (now()-lastPitchAt > 350) {
        clearPitch('No reliable estimate · quiet, complex, or outside 20–6000 Hz');
    }
}
function notifydeleted() { if(tickTask){tickTask.cancel();if(tickTask.freepeer)tickTask.freepeer();tickTask=null;} }
