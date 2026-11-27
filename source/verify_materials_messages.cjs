/* Check the delivered materials script against the native multislider protocol.
 * Max documents `set <slider> <value>` and `setlist <values...>` separately.
 * This does not launch Max or establish native rendering behavior.
 */
const fs = require('node:fs');
const path = require('node:path');
const vm = require('node:vm');
const assert = require('node:assert/strict');
const root = path.resolve(__dirname, '..');
const patch = JSON.parse(fs.readFileSync(path.join(root, 'Expanded_Oscillators_v061.maxpat'), 'utf8')).patcher;
const points = patch.boxes.map(entry => entry.box).find(box => box.varname === 'mat_points');
assert(points && points.maxclass === 'multislider', 'Materials waveform must use its multislider');
assert.equal(points.settype, 1, 'Materials waveform must retain fractional sample values');
const messages = [];
const context = vm.createContext({
    jsarguments: ['oscillator_materials_v061.js', 'message-test'],
    Global: function () { return {}; },
    messnamed: function () {},
    outlet: function () {},
    patcher: {getnamed(name) { return {message(...args) {
        if (name === 'mat_points') {
            assert.equal(args[0], 'setlist', 'Waveform refresh must use setlist');
            assert.equal(args.length, 129, 'Waveform refresh must send 128 scalar values');
            assert(args.slice(1).every(v => typeof v === 'number' && Number.isFinite(v)),
                'Waveform values must be finite scalar numbers');
        }
        messages.push({name, args});
    }}; }}
});
vm.runInContext(fs.readFileSync(path.join(root, 'oscillator_materials_v061.js'), 'utf8'), context);
vm.runInContext(`
material = {sides: [{frames: [Array.from({length: N}, function (_, i) {
    return Math.sin(2 * Math.PI * i / N);
})], partials: [[1, 0.5, 0, 0]], source: {frames: 0}}]};
refreshUI();
`, context);
const waveform = messages.find(m => m.name === 'mat_points');
assert(waveform, 'refreshUI must send a waveform update');
assert.equal(waveform.args[1], 0);
assert(Math.abs(waveform.args[33] - 1) < 1e-12);
assert(Math.abs(waveform.args[97] + 1) < 1e-12);
assert.deepEqual(messages.find(m => m.name === 'mat_count').args, ['set', 1],
    'Scalar controls must retain the set message');
console.log(JSON.stringify({status: 'passed', checks: [
    'Delivered waveform refresh sends setlist with 128 finite scalar values',
    'Resampled waveform preserves expected phase and amplitude',
    'Materials waveform multislider explicitly uses float values',
    'Scalar controls retain set messages'
], native_max_executed: false}));
