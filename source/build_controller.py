"""Generate the versioned controller specification and Max ES5 controller."""
from pathlib import Path
import json
import re

ROOT = Path(__file__).resolve().parents[1]
legacy = json.loads((ROOT / 'source/legacy_spec.json').read_text())
model_metadata = json.loads((ROOT / 'source/plaits_models.json').read_text())
models = model_metadata['models']
assert len(models) == 16 and [m['index'] for m in models] == list(range(16))
schema = dict(legacy['schema'])
defaults = dict(legacy['base'])
schema['note'] = [12, 108, 0]
schema['engine'] = [0, 2, 1]
defaults['engine'] = 0
text = (ROOT / 'source/BUILD_CONTRACT.md').read_text()
core = []
for match in re.finditer(r'^- (c_\w+), ([\d.-]+), ([\d.-]+), ([\d.-]+)(.*)$', text, re.M):
    key, low, high, default, desc = match.groups()
    schema[key] = [float(low), float(high), 1 if '(int' in desc else 0]
    defaults[key] = float(default)
    core.append(key)

factories = [
    {'name': '01  Clean coupled pair', 'values': {}},
    {'name': '02  Through-zero pair', 'values': {
        'c_ratio': 2, 'c_fm_ba': 1.6, 'c_fm_ab': 0.14, 'c_level_b': 0.2,
        'c_index': 0.75, 'c_fold_a': 0.08, 'c_lfo1_target': 1,
        'c_lfo1_depth': 0.12, 'c_lfo1_rate': 0.09}},
    {'name': '03  Phase and fold', 'values': {
        'c_ratio': 1.5, 'c_wave_b': 1, 'c_pm_ab': 0.13, 'c_pm_ba': 0.07,
        'c_fold_a': 0.55, 'c_fold_b': 0.35, 'c_feedback': 0.08,
        'c_index': 0.6, 'c_stereo': 0.45, 'c_lfo1_target': 2,
        'c_lfo1_depth': 0.12, 'c_lfo1_rate': 0.1}},
    {'name': '04  Sync and pulse', 'values': {
        'c_wave_a': 2, 'c_wave_b': 3, 'c_ratio': 1.5, 'c_sync': 1,
        'c_pw_b': 0.32, 'c_fold_b': 0.15, 'c_level_a': 0.25,
        'c_level_b': 0.65, 'c_lfo1_target': 3, 'c_lfo1_depth': 0.35,
        'c_lfo1_rate': 0.19}},
    {'name': '05  FM envelope', 'values': {
        'c_ratio': 2, 'c_fm_ba': 1.5, 'c_level_b': 0.12,
        'c_index': 0.08, 'c_env_fm': 0.8, 'c_env_fold': 0.25,
        'c_attack': 4, 'c_decay': 350, 'c_sustain': 0.25, 'c_release': 700,
        'c_mattack': 1, 'c_mdecay': 420, 'c_msustain': 0, 'c_mrelease': 350,
        'c_reset': 1}},
    {'name': '06  Slow stereo folds', 'values': {
        'c_wave_a': 1, 'c_wave_b': 0, 'c_ratio': 1, 'c_detune': 5,
        'c_fold_a': 0.8, 'c_fold_b': 0.45, 'c_stereo': 0.8,
        'c_sub_a': 0.14, 'c_lfo1_target': 2, 'c_lfo1_depth': 0.18,
        'c_lfo1_rate': 0.05, 'c_lfo2_target': 4, 'c_lfo2_depth': 0.2,
        'c_lfo2_rate': 0.03}},
]
for old_index, name in [(1, '07  Plaits — wavetable motion'),
                        (3, '08  Plaits — string + resonator'),
                        (4, '09  Plaits — speech + ring'),
                        (5, '10  Plaits — percussion pair')]:
    values = dict(legacy['factories'][old_index]['values'])
    values['engine'] = 1
    factories.append({'name': name, 'values': values})

v2_parameters = list(schema)
expanded = json.loads((ROOT / 'source/expanded_schema.json').read_text())
schema.update(expanded['schema'])
defaults.update(expanded['defaults'])
v3_parameters = list(schema)
global_motion = json.loads((ROOT / 'source/global_motion_spec.json').read_text())
format7_contract = json.loads((ROOT / 'source/format7_contract.json').read_text())
# Build the historical contracts before appending any new motion fields.
schema.update({key: format7_contract['schema'][key] for key in format7_contract['global_parameters']})
defaults.update({key: format7_contract['defaults'][key] for key in format7_contract['global_parameters']})
v4_parameters = v3_parameters + global_motion['v4_global_parameters']
v5_parameters = list(schema)
# New vocal controls are additive. Missing fields in old sounds/workspaces use
# the legacy routing, while new sounds can articulate Speech from a keyboard.
vocal_schema = {}
vocal_defaults = {}
vocal_legacy_defaults = {}
for side in ['a', 'b']:
    for end, bounds, value in [('speech_words', [0, 1, 1], 1),
                               ('speech_speed', [-1, 1, 0], 0),
                               ('speech_prosody', [-1, 1, 0], 0)]:
        key = side+'_'+end
        vocal_schema[key] = bounds
        vocal_defaults[key] = value
        vocal_legacy_defaults[key] = 0
for key, bounds, value in [('warps_pre_gain', [1, 10, 1], 4),
                            ('warps_carrier', [0, 3, 1], 0),
                            ('warps_carrier_hz', [20, 2000, 0], 110),
                            ('warps_mod_source', [0, 4, 1], 0)]:
    vocal_schema[key] = bounds
    vocal_defaults[key] = value
    vocal_legacy_defaults[key] = value
schema.update(vocal_schema)
defaults.update(vocal_defaults)
v6_parameters = list(schema)
format6_contract = json.loads((ROOT / 'source/format6_contract.json').read_text())
assert v6_parameters == format6_contract['parameters'] and len(v6_parameters) == 260
assert global_motion['targets'][:133] == format6_contract['global_targets'], 'Existing global target IDs must remain stable.'
for key in v6_parameters:
    old_bounds = format6_contract['schema'][key]
    expected_bounds = [0, 138, 1] if re.fullmatch(r'gm_route[1-8]_target', key) else old_bounds
    assert schema[key] == expected_bounds and defaults[key] == format6_contract['defaults'][key], key
speech_schema = {side+'_lpg_colour': [0, 1, 0] for side in ['a', 'b']}
speech_defaults = {key: 0.5 for key in speech_schema}
phrase_schema = {
    'sp_phrase_side': [0, 1, 1], 'sp_phrase_length': [1, 16, 1],
    'sp_phrase_gap': [0, 2000, 0], 'sp_phrase_loop': [0, 1, 1],
}
phrase_defaults = {'sp_phrase_side': 0, 'sp_phrase_length': 2, 'sp_phrase_gap': 150, 'sp_phrase_loop': 0}
for index in range(1, 17):
    key = 'sp_phrase_word'+str(index)
    phrase_schema[key] = [-1, 91, 1]
    phrase_defaults[key] = [70, 76][index-1] if index <= 2 else -1
schema.update(speech_schema)
schema.update(phrase_schema)
defaults.update(speech_defaults)
defaults.update(phrase_defaults)
v7_parameters = list(schema)
assert v7_parameters == format7_contract['parameters'] and len(v7_parameters) == 282
assert schema == format7_contract['schema'] and defaults == format7_contract['defaults']
assert global_motion['targets'] == format7_contract['global_targets'], 'Existing destination IDs must remain stable.'
schema.update(global_motion['schema'])
defaults.update(global_motion['defaults'])
lfo_expansion_parameters = [key for key in schema if key not in v7_parameters]
assert len(schema) == 326 and len(lfo_expansion_parameters) == 44
format8_contract = json.loads((ROOT / 'source/format8_contract.json').read_text())
v8_parameters = list(schema)
assert v8_parameters == format8_contract['parameters']
assert schema == format8_contract['schema'] and defaults == format8_contract['defaults']
sequencer = json.loads((ROOT / 'source/sequencer_spec.json').read_text())
assert not set(sequencer['schema']).intersection(schema)
schema.update(sequencer['schema'])
defaults.update(sequencer['defaults'])
assert len(schema) == 432
factories += [
    {'name':'11  Editable wavetable + sine', 'values':{'engine':2,'x_a_model':1,'x_b_model':0,'x_a_lfo_depth':0.25}},
    {'name':'12  Additive spectrum', 'values':{'engine':2,'x_a_model':2,'x_b_level':0,'x_a_partials':24,'x_a_tilt':-0.4}},
    {'name':'13  Eight-voice ensemble', 'values':{'engine':2,'x_a_model':3,'x_a_voices':8,'x_b_level':0,'x_a_ensemble_detune':18}},
    {'name':'14  Phase distortion + FM', 'values':{'engine':2,'x_a_model':4,'x_b_model':0,'x_a_pd_bend':0.55,'x_fm_ba':0.3,'x_b_level':0.15}},
    {'name':'15  Wave terrain', 'values':{'engine':2,'x_a_model':5,'x_b_level':0,'x_a_lfo_target':3,'x_a_lfo_depth':0.3}},
    {'name':'16  Scanned string', 'values':{'engine':2,'x_a_model':6,'x_b_level':0,'pulse_rate':0.8}},
    {'name':'17  Spectral capture', 'values':{'engine':2,'x_a_model':7,'x_b_level':0}},
    {'name':'18  Recorded grains', 'values':{'engine':2,'x_a_model':8,'x_a_grain_root':45,'x_b_level':0}},
]
# Sustained textures open in Drone. Envelope, plucked, drum and struck-string
# presets open in Pulse so their intended articulation is audible without MIDI.
# Keys remains a manual performance choice; loading user sounds keeps their mode.
# 'Sync and pulse' refers to oscillator B's pulse waveform, not this clock mode.
pulse_factory_numbers = {5, 8, 10, 16}
for number, factory in enumerate(factories, 1):
    factory['values']['mode'] = 2 if number in pulse_factory_numbers else 0
# Append examples: original factory indices and sounds remain stable.
target_ids = {target['key']: target['id'] for target in global_motion['targets']}
def example(name, values, routes):
    for index, (source, target, amount) in enumerate(routes, 1):
        values.update({f'gm_route{index}_source': source,
                       f'gm_route{index}_target': target_ids[target],
                       f'gm_route{index}_amount': amount})
    factories.append({'name': f'{len(factories)+1:02d}  '+name, 'values': values})

example('Drone — Full-bank slow sweep', {'engine':2,'mode':0,'x_a_model':1,'x_b_model':1,'x_a_position':.5,'x_b_position':.5,'x_b_cents':7,'x_b_level':.35,'gm_lfo1_rate':.035,'gm_lfo2_rate':.027,'gm_lfo2_wave':1}, [(1,'x_a_position',.45),(2,'x_b_position',.35)])
example('Drone — Harmonic tides', {'engine':2,'mode':0,'x_a_model':2,'x_b_model':2,'x_a_partials':24,'x_b_partials':12,'x_a_tilt':-.5,'x_b_tilt':-.5,'x_b_cents':3,'x_b_level':.3,'gm_lfo1_wave':6,'gm_lfo1_rate':.04,'gm_lfo1_slew':500,'gm_lfo2_rate':.018}, [(1,'x_a_tilt',.12),(2,'x_b_pan',.22)])
example('Drone — Stereo breathing', {'engine':2,'mode':0,'x_a_model':0,'x_b_model':0,'x_a_wave':1,'x_a_level':.55,'x_b_level':.35,'x_a_pan':-.5,'x_b_pan':.5,'gm_lfo1_wave':1,'gm_lfo1_rate':.08,'gm_lfo2_wave':6,'gm_lfo2_rate':.05}, [(1,'x_a_level',.16),(1,'x_b_level',-.12),(2,'pitch',.01)])
example('Drone — Orbit drift', {'engine':2,'mode':0,'x_a_model':5,'x_b_model':5,'x_b_terrain_surface':1,'x_b_level':.3,'gm_lfo1_wave':6,'gm_lfo1_rate':.03,'gm_lfo2_rate':.05}, [(1,'x_a_terrain_x',.12),(1,'x_a_terrain_radius',.07),(2,'x_b_terrain_y',.1)])
example('Drone — Soft grain cloud', {'engine':2,'mode':0,'x_a_model':8,'x_b_model':8,'x_a_grain_root':45,'x_b_grain_root':57,'x_a_grain_ms':180,'x_b_grain_ms':180,'x_a_grain_density':15,'x_b_grain_density':15,'x_b_level':.35,'gm_lfo1_wave':6,'gm_lfo1_rate':.05}, [(1,'x_a_grain_position',.2),(1,'x_b_grain_position',-.15)])
example('Drone — Spectral shimmer', {'engine':2,'mode':0,'x_a_model':7,'x_b_model':7,'x_a_analysis_hz':110,'x_b_analysis_hz':220,'x_a_spectral_blur':.2,'x_b_level':.2,'gm_lfo1_wave':6,'gm_lfo1_rate':.04,'gm_lfo2_rate':.07}, [(1,'x_a_spectral_tilt',.12),(2,'x_a_spectral_blur',.12)])
example('Pulse — Wavetable pluck', {'engine':2,'mode':2,'pulse_rate':1.5,'x_a_model':1,'x_a_position':.05,'x_b_level':0,'c_attack':5,'c_decay':300,'c_sustain':0,'c_release':180,'gm_env1_attack':1,'gm_env1_decay':350,'gm_env1_sustain':0,'gm_env1_release':150}, [(3,'x_a_position',.65)])
example('Pulse — Metallic envelope', {'engine':0,'mode':2,'pulse_rate':1.5,'c_ratio':3.7,'c_fm_ba':1.4,'c_index':.05,'c_level_b':.1,'c_attack':2,'c_decay':300,'c_sustain':0,'c_release':150,'gm_env1_attack':1,'gm_env1_decay':180,'gm_env1_sustain':0,'gm_env1_release':80,'gm_lfo1_wave':6,'gm_lfo1_rate':.1}, [(3,'c_index',.35),(1,'c_ratio',.04)])
example('Pulse — Bouncing scanned string', {'engine':2,'mode':2,'pulse_rate':1.2,'x_a_model':6,'x_b_level':0,'x_a_scan_tension':.2,'x_a_scan_strike':.25,'c_attack':2,'c_decay':500,'c_sustain':.1,'c_release':200,'gm_env2_attack':1,'gm_env2_decay':450,'gm_env2_sustain':0,'gm_env2_release':200}, [(4,'x_a_scan_tension',.25),(3,'x_a_scan_strike',.25)])
example('Pulse — Grain pitch drop', {'engine':2,'mode':2,'pulse_rate':1.1,'x_a_model':8,'x_a_grain_root':45,'x_a_grain_ms':90,'x_a_grain_density':20,'x_b_level':0,'c_attack':2,'c_decay':450,'c_sustain':0,'c_release':180,'gm_env1_attack':1,'gm_env1_decay':350,'gm_env1_sustain':0,'gm_env1_release':100}, [(3,'x_a_grain_pitch',.1)])
example('Pulse — Resonant window', {'engine':2,'mode':2,'pulse_rate':1.2,'x_a_model':4,'x_a_pd_shape':2,'x_a_pd_resonance':4,'x_a_pd_bend':.2,'x_b_level':0,'c_attack':5,'c_decay':500,'c_sustain':0,'c_release':180,'gm_env1_attack':1,'gm_env1_decay':250,'gm_env1_sustain':0,'gm_env1_release':100,'gm_env2_attack':1,'gm_env2_decay':650,'gm_env2_sustain':0,'gm_env2_release':180}, [(3,'x_a_pd_resonance',.18),(4,'x_a_pd_bend',-.2)])
example('Drone — Quiet interval ensemble', {'engine':2,'mode':0,'x_a_model':3,'x_b_model':3,'x_a_voices':6,'x_b_voices':4,'x_ratio':1.5,'x_a_ensemble_detune':8,'x_a_ensemble_spread':.7,'x_b_level':.3,'gm_lfo1_wave':6,'gm_lfo1_rate':.03}, [(1,'x_a_ensemble_detune',.12)])
log_parameters = ['c_ratio', 'c_attack', 'c_decay', 'c_release', 'c_mattack',
                  'c_mdecay', 'c_mrelease', 'c_lfo1_rate', 'c_lfo2_rate',
                  'pulse_rate', 'a_rate', 'b_rate'] + [f'gm_lfo{i}_rate' for i in range(1, global_motion['lfo_count'] + 1)] + expanded['log_parameters']
spec = {
    'format': 'dual-oscillator/9', 'version': '0.12.0', 'startup_factory': 10,
    'schema': schema, 'defaults': defaults, 'factories': factories,
    'legacy_parameters': list(legacy['schema']), 'core_parameters': core,
    'v2_parameters': v2_parameters, 'expanded_parameters': list(expanded['schema']),
    'v3_parameters': v3_parameters, 'global_parameters': list(global_motion['schema']),
    'v4_parameters': v4_parameters,
    'v5_parameters': v5_parameters, 'vocal_parameters': list(vocal_schema),
    'v6_parameters': v6_parameters, 'speech_parameters': list(speech_schema),
    'v7_parameters': v7_parameters, 'lfo_expansion_parameters': lfo_expansion_parameters,
    'v8_parameters': v8_parameters, 'sequencer_parameters': list(sequencer['schema']),
    'sequencer_defaults': sequencer['defaults'],
    'speech_defaults': speech_defaults, 'phrase_parameters': list(phrase_schema),
    'phrase_defaults': phrase_defaults, 'legacy_global_target_max': 132,
    'vocal_legacy_defaults': vocal_legacy_defaults,
    'log_parameters': log_parameters,
    'excluded_from_presets': ['play', 'master', 'view', 'page', 'factory', 'auto_play',
                              'scene_morph', 'gate', 'keyboard_state', 'external_input', 'flux_hardware_settings',
                              'a_speech_bank', 'b_speech_bank', 'a_speech_word', 'b_speech_word'],
    'hardware_settings_format': 'dual-oscillator-flux/1',
    'controller_outlets': ['preset_duck', 'status', 'held_gate', 'retrigger', 'velocity',
                           'sequencer_clock_command', 'sequencer_signal_event'],
    'controller_note_priority': 'monophonic last-note priority, keyed by MIDI channel and pitch',
    'scene_switch_policy': 'continuous interpolation; discrete midpoint switch with short output duck',
    'control_context': {
        'model_labels': 'source/plaits_models.json',
        'model_count': 16,
        'preserves_v2_parameter_meanings': True,
        'ui_changed_inputs': ['a_model', 'b_model', 'c_wave_a', 'c_wave_b',
                              'c_lfo1_target', 'c_lfo2_target'],
    },
}
(ROOT / 'instrument_spec.json').write_text(json.dumps(spec, ensure_ascii=False, indent=2)+'\n')

template = ROOT / 'source/controller_body.js'
if template.exists():
    header = '''/* Complex Dual Oscillator v0.12.0 controller.
 * Copyright (c) 2026 Bryan Abdul Collins. MIT; see LICENSE_HOST.txt.
 * Generated by source/build_controller.py from instrument_spec and controller_body.js.
 * Legacy Max js / ES5 compatible. All audio synthesis runs outside this script.
 */
autowatch = 1;
inlets = 1;
outlets = 7;
'''
    for name, value in [('schema', schema), ('base', defaults), ('factories', factories),
                        ('legacyParameters', list(legacy['schema'])),
                        ('logParameters', log_parameters), ('plaitsModels', models),
                        ('v2Parameters', v2_parameters), ('v3Parameters', v3_parameters),
                        ('v4Parameters', v4_parameters),
                        ('v5Parameters', v5_parameters),
                        ('v6Parameters', v6_parameters), ('v7Parameters', v7_parameters),
                        ('v8Parameters', v8_parameters),
                        ('sequencerParameters', list(sequencer['schema'])),
                        ('sequencerDefaults', sequencer['defaults']),
                        ('globalRouteCount', global_motion['route_count']),
                        ('globalSources', global_motion['sources']),
                        ('phraseDefaults', phrase_defaults),
                        ('speechDefaults', speech_defaults), ('legacyGlobalTargetMax', 132),
                        ('vocalLegacyDefaults', vocal_legacy_defaults),
                        ('globalTargets', global_motion['targets']),
                        ('globalParameters', list(global_motion['schema']))]:
        header += 'var '+name+' = '+json.dumps(value, ensure_ascii=False, separators=(',', ':'))+';\n'
    catalog = (ROOT / 'speech_catalog.js').read_text()
    phrase = ROOT / 'source/speech_phrase_body.js'
    (ROOT / 'oscillator_presets.js').write_text(header+'\n'+catalog+'\n'+template.read_text()+
                                               ('\n'+phrase.read_text() if phrase.exists() else '')+
                                               '\n'+(ROOT/'source/sequencer_body.js').read_text())
print(json.dumps({'parameters':len(schema),'core_parameters':len(core),'factories':len(factories),
                  'spec':str(ROOT/'instrument_spec.json'),'controller':template.exists()}))
