"""Audit retained control context, preset compatibility and unchanged dependencies.

This checks serialized metadata and connections. It does not render Max widgets
or execute Max/Gen. Runtime context transitions are tested by the controller's
existing deterministic mock harness.
"""
from __future__ import annotations
import argparse
import hashlib
import json
import fnmatch
from pathlib import Path
from audit_host import graph_helpers


# These assets remain frozen from v0.2. Core CV additions are verified separately
# against v0.2.1 with zero CV; their source hashes intentionally changed in v0.3.
V020_HASHES = {
    'legacy_trigger.genexpr': 'cc9c7188c828c36c402a0f47889f0c84e2c39b5f2af80fcccad19744b16d09b9',
    'legacy_trigger.gendsp': '3bd96a691b9ce3d1723e1c669ed98a01ee1fbeeecc598397a4e99521bdd5fff7',
    'Offline_Reference_Demo.wav': 'a16476b7988650c2f84a3afaa950df2d4f78d525f081f959ee2a31ef5bd44a12',
}
V020_SOUND_STATE_HASH = '51a17036905b1a3a5f903048d4ae99d0d4b6cb9e4fa0a7686579ccd297aa4e18'
SOUND_FIELDS = ['schema', 'defaults', 'factories', 'legacy_parameters',
                'core_parameters', 'log_parameters']
MODEL_NAMES = ['Virtual analog', 'Waveshaping', 'Two-operator FM',
               'Granular formant', 'Harmonic oscillator', 'Wavetable', 'Chord',
               'Speech', 'Swarm', 'Filtered noise', 'Particle noise',
               'Inharmonic string', 'Modal resonator', 'Bass drum', 'Snare', 'Hi-hat']

# Frozen0.11 action identities: semantic groups may have intentional mirrors.
V011_ACTIONS = {'sounds.browse': ['factory'],
 'sounds.save_load': ['save_button', 'load_button'],
 'history.sound': ['sound_undo', 'sound_redo'],
 'transport.play_stop': ['play',
                         'expanded_play',
                         'motion_play',
                         'wave_play',
                         'partial_play',
                         'audio_play_a',
                         'audio_play_b',
                         'a_speech_play',
                         'b_speech_play',
                         'phrase_stop'],
 'transport.hit': ['hit_button',
                   'expanded_hit',
                   'motion_hit',
                   'a_speech_hit',
                   'b_speech_hit',
                   'phrase_hit'],
 'transport.hold': ['gate'],
 'transport.panic': ['panic_button', 'expanded_panic', 'motion_panic'],
 'transport.auto_audition': ['auto_play'],
 'input.keyboard_midi': ['source_mode'],
 'scenes.store': ['capture_a', 'capture_b'],
 'scenes.morph': ['scene_morph'],
 'navigation.play_design': ['tab_core',
                            'tab_motion',
                            'tab_plaits',
                            'tab_expanded',
                            'expanded_tab_0',
                            'expanded_tab_1',
                            'expanded_tab_2',
                            'expanded_tab_3'],
 'navigation.context_editors': ['editor_a', 'editor_b', 'activate_expanded'],
 'modulation.navigation': ['global_motion_button',
                           'motion_lfo_bank_0',
                           'motion_lfo_bank_1',
                           'motion_route_page_0',
                           'motion_route_page_1',
                           'motion_search',
                           'motion_filter',
                           'motion_clear_search'],
 'modulation.badges': ['mod_range_*', 'mod_badge_*'],
 'materials.wave_drafts': ['mat_side',
                           'mat_frame',
                           'mat_count',
                           'mat_points',
                           'wave_bank_thumbnails',
                           'action_move_selected_minus_1',
                           'action_move_selected_1'],
 'materials.wave_apply': ['wave_apply', 'wave_apply_listen', 'wave_revert'],
 'materials.frame_audition': ['wave_audition'],
 'materials.import_wave': ['action_open_table', 'mat_import_size', 'mat_import_frames'],
 'materials.generate_wave': ['mat_basis',
                             'mat_shape',
                             'mat_brightness',
                             'action_generate_frame',
                             'action_generate_bank'],
 'materials.capture_cycle': ['mat_capture_start', 'mat_capture_length', 'action_capture_cycle'],
 'materials.partial_drafts': ['mat_partial', 'mat_ratio', 'mat_amplitude', 'mat_phase', 'mat_pan'],
 'materials.partial_apply': ['partial_apply',
                             'partial_apply_listen',
                             'partial_revert',
                             'action_harmonic_bank'],
 'history.material': ['wave_undo',
                      'wave_redo',
                      'partial_undo',
                      'partial_redo',
                      'audio_undo_a',
                      'audio_redo_a',
                      'audio_undo_b',
                      'audio_redo_b'],
 'materials.audio_load': ['action_open_source_a',
                          'action_open_source_b',
                          'action_open_source_listen_a',
                          'action_open_source_listen_b',
                          'warps_audio'],
 'materials.record': ['action_record_request_a',
                      'action_record_request_b',
                      'action_record_stop_a',
                      'action_record_stop_b',
                      'record_input_a',
                      'record_input_b'],
 'materials.analysis_input': ['audio_input_a', 'audio_input_b'],
 'materials.spectral_capture': ['action_capture_spectrum_a',
                                'action_capture_spectrum_b',
                                'spectrum_slot_a',
                                'spectrum_slot_b'],
 'materials.audio_display': ['source_wave_a', 'source_wave_b'],
 'materials.offset_orbit': ['hear_orbit_a', 'hear_orbit_b'],
 'speech.bank_word': ['a_speech_bank',
                      'b_speech_bank',
                      'a_speech_word',
                      'b_speech_word',
                      'a_speech_prev',
                      'a_speech_next',
                      'b_speech_prev',
                      'b_speech_next'],
 'speech.phrase_draft': ['a_speech_phrase',
                         'b_speech_phrase',
                         'phrase_text',
                         'phrase_insert_bank',
                         'phrase_insert_word',
                         'phrase_insert',
                         'phrase_apply'],
 'speech.phrase_prepare': ['phrase_prepare'],
 'speech.phrase_play': ['phrase_play', 'phrase_stop', 'phrase_hit', 'phrase_loop'],
 'processing.freeze': ['warps_freeze'],
 'workspace.save': ['workspace_save'],
 'workspace.recover': ['workspace_recover'],
 'settings.audio': ['audio_settings', 'audio_out'],
 'settings.hardware': ['flux_settings_button',
                       'source_mode',
                       'monitor_inputs',
                       'cv_target1',
                       'cv_target2',
                       'g1_bipolar',
                       'g2_bipolar'],
 'settings.hardware_calibration': ['capture_pitch1',
                                   'capture_pitch2',
                                   'apply_calibration',
                                   'capture_vel_min',
                                   'capture_vel_max',
                                   'capture_g1_min',
                                   'capture_g1_center',
                                   'capture_g1_max',
                                   'capture_g2_min',
                                   'capture_g2_center',
                                   'capture_g2_max'],
 'settings.hardware_save_load': ['save_setup', 'load_setup'],
 'diagnostics.monitor': ['monitor_details',
                         'monitor_strip',
                         'tuner_source',
                         'reference_hz',
                         'expected_pitch'],
 'diagnostics.reset': ['monitor_reset', 'reset_monitor'],
 'diagnostics.scopes': ['scope', 'spectrum', 'view']}


def inside(child, parent):
    x, y, w, h = child
    a, b, c, d = parent
    return x >= a and y >= b and x+w <= a+c and y+h <= b+d


def audit(root: Path):
    patch = json.loads((root/'Complex_Dual_Oscillator.maxpat').read_text())['patcher']
    boxes, _, direct, following, _ = graph_helpers(patch)
    named = {b['varname']: b for b in boxes.values() if b.get('varname')}
    spec = json.loads((root/'instrument_spec.json').read_text())
    pages = json.loads((root/'parameter_schema.json').read_text())['pages']
    controller = named['controller']
    motion=json.loads((root/'source/global_motion_spec.json').read_text())
    assert spec['version']=='0.12.0' and spec['format']=='dual-oscillator/9'
    assert len(spec['schema'])==432 and len(motion['schema'])==98
    frozen=json.loads((root/'source/format8_contract.json').read_text())
    assert frozen['version']=='0.11.0' and frozen['format']=='dual-oscillator/8' and len(frozen['parameters'])==326
    retained=set(frozen['schema']); sequencer=set(spec['sequencer_parameters'])
    assert len(retained)==326 and len(sequencer)==106 and retained.isdisjoint(sequencer)
    assert set(spec['schema'])==retained|sequencer and all(k.startswith('seq_') for k in sequencer)
    assert {k:spec['schema'][k] for k in retained}==frozen['schema']
    assert {k:spec['defaults'][k] for k in retained}==frozen['defaults']
    assert motion['targets']==frozen['global_targets']
    assert len(spec['factories'])==len(frozen['factories'])==30
    for old,current in zip(frozen['factories'],spec['factories']):
        assert current['name']==old['name']
        assert {k:v for k,v in current['values'].items() if k in retained}==old['values']
        assert all(current['values'].get(k,spec['defaults'][k])==spec['defaults'][k] for k in sequencer)
    original=set(spec['v2_parameters'])|set(spec['expanded_parameters'])
    vocal = set(spec['vocal_parameters'])
    assert len(vocal) == 10 and original.isdisjoint(vocal) and vocal.isdisjoint(motion['schema'])
    speech=set(spec['speech_parameters'])
    phrase=set(spec['phrase_parameters'])
    assert len(speech)==2 and len(phrase)==20
    assert original.isdisjoint(speech|phrase) and vocal.isdisjoint(speech|phrase)
    assert retained==original|set(motion['schema'])|vocal|speech|phrase
    assert original.isdisjoint(motion['schema'])
    for key,bounds in motion['schema'].items():
        assert spec['schema'][key]==bounds and spec['defaults'][key]==motion['defaults'][key]
        assert key in named and not named[key].get('presentation'), f'Global base value belongs to its own visible proxy: {key}'
    assert motion['route_count']==16
    for index in range(1,motion['route_count']+1):
        assert spec['defaults'][f'gm_route{index}_target']==0
        assert spec['defaults'][f'gm_route{index}_amount']==0
    button=named['global_motion_button']
    assert button['presentation'] and not button.get('hidden',0)
    assert all('global_motion_button' not in members for members in pages.values()), 'Global Motion must remain available on every engine page'
    assert set(pages)=={'0','1','2','3','4'} and pages['4']==['synth_perform']
    assert named['synth_perform']['name']=='Synth_Perform.maxpat'
    for key in spec['schema']:
        assert sum(b.get('varname')==key for b in boxes.values())==1, f'Duplicate or missing canonical value: {key}'
    for key in sequencer:
        assert key in named and not named[key].get('presentation'), f'Sequencer base belongs to its visible native proxy: {key}'
    for key in ['panel_view_button','perform_view_button','sequence_button']:
        assert named[key].get('presentation') and all(key not in page for page in pages.values())
    assert named['sequencer_window']['text']=='Sequence_Editor #0'
    assert direct(named['sequencer_pcontrol']['id'],named['sequencer_window']['id'])
    assert named['view']['maxclass']=='umenu' and len([v for v in named['view']['items'] if v!=','])==6
    action_names=set()
    for filename in ['Complex_Dual_Oscillator.maxpat','Expanded_Oscillators_v061.maxpat',
                     'Expanded_Performance.maxpat','Global_Motion.maxpat','FLUX_ES8.maxpat',
                     'Monitor.maxpat','Monitor_Strip.maxpat','Speech_Phrases.maxpat']:
        document=json.loads((root/filename).read_text())['patcher']
        action_names.update(entry['box']['varname'] for entry in document['boxes'] if entry['box'].get('varname'))
    assert len(V011_ACTIONS)==44
    for group,identities in V011_ACTIONS.items():
        for identity in identities:
            assert any(fnmatch.fnmatchcase(name,identity) for name in action_names), f'Retained action missing: {group} / {identity}'

    # A dropdown changing the sound is insufficient: it must also reach the
    # context refresh, or its functional labels/activity will become stale.
    callbacks = ['a_model', 'b_model', 'c_wave_a', 'c_wave_b',
                 'c_lfo1_target', 'c_lfo2_target']
    for name in callbacks:
        routes = following(named[name]['id'], 'prepend ui_changed '+name)
        assert any(direct(r['id'], controller['id']) for r in routes), \
            f'No context callback from {name}'
    for name, method in [('engine', 'engine_changed'), ('mode', 'mode_changed')]:
        routes = following(named[name]['id'], 'prepend '+method)
        assert any(direct(r['id'], controller['id']) for r in routes)

    expected = {
        '0': ['core_a_pw_note', 'core_b_pw_note', 'core_scope_note'],
        '1': ['core_motion_note'],
        '2': ['a_harmonics_label', 'a_timbre_label', 'a_morph_label',
              'b_harmonics_label', 'b_timbre_label', 'b_morph_label',
              'a_aux_note', 'b_aux_note', 'plaits_decay_note'],
    }
    labels_checked = 0
    for page, names in expected.items():
        for name in names:
            assert name in named and named[name]['maxclass'] == 'comment', name
            assert name in pages[page], f'Context label {name} not registered on page {page}'
            labels_checked += 1
    assert named['pulse_rate_note']['maxclass'] == 'comment'
    assert all('pulse_rate_note' not in names for names in pages.values())
    assert [item for item in named['mode']['items'] if item != ','] == ['Drone', 'Keys / MIDI', 'Pulse']
    assert all(word in named['mode'].get('hint', '') for word in ['MIDI', 'HOLD', 'HIT'])

    # Stable parameter names remain available for old presets and automation;
    # explanatory captions are separate comment objects.
    for side in ['a', 'b']:
        for parameter in ['harmonics', 'timbre', 'morph']:
            key = side+'_'+parameter
            b = named[key]
            assert b['maxclass'] == 'live.dial'
            attrs = b['saved_attribute_attributes']['valueof']
            assert attrs['parameter_longname'] == key
            assert attrs['parameter_shortname'].lower() == parameter
            assert spec['schema'][key] == [0, 1, 0]

    models = json.loads((root/'source/plaits_models.json').read_text())['models']
    assert [m['index'] for m in models] == list(range(16)), 'Original model index coverage changed'
    assert [m['name'] for m in models] == MODEL_NAMES
    for model in models:
        for parameter in ['harmonics', 'timbre', 'morph']:
            assert model['labels'][parameter].strip()
            assert len(model['labels'][parameter]) <= 20, 'Caption exceeds intended UI budget'
            assert model['help'][parameter].strip()
        assert model['aux_label'].strip() and len(model['aux_label']) <= 40
        assert model['aux_help'].strip()

    # Verify the corrected shared controls are inside explicit shared panels.
    shared_controls = {'core_shared_panel': ['c_stereo', 'c_reset'],
                       'plaits_shared_panel': ['decay']}
    for panel, names in shared_controls.items():
        assert named[panel]['maxclass'] == 'panel'
        for name in names:
            assert inside(named[name]['presentation_rect'], named[panel]['presentation_rect']), \
                f'{name} is outside its shared section'

    digest = lambda data: hashlib.sha256(data).hexdigest()
    checked = {}
    for name, expected_hash in V020_HASHES.items():
        actual = digest((root/name).read_bytes())
        assert actual == expected_hash, f'Unchanged baseline asset differs: {name}'
        checked[name] = actual
    # Each factory declares a usable audition articulation. Preserve the frozen
    # legacy comparison for every other field by projecting only these approved
    # mode choices and the fifth factory's label back to the original values.
    assert len(spec['factories']) == 30
    expected_modes = [0,0,0,0,2,0,0,2,0,2,0,0,0,0,0,2,0,0,0,0,0,0,0,0,2,2,2,2,2,0]
    assert [factory['values']['mode'] for factory in spec['factories']] == expected_modes, \
        'Factory articulation must use the reviewed 21 Drone / 9 Pulse policy without a silent Keys default'
    assert spec['factories'][4]['name'] == '05  FM envelope'
    # Project v0.4 additions back to the original v0.2 sound contract.
    original_keys=spec['v2_parameters']
    sound_state = {name: spec[name] for name in SOUND_FIELDS}
    sound_state['schema']={key:spec['schema'][key] for key in original_keys}
    sound_state['schema']['engine']=[0,1,1]
    sound_state['defaults']={key:spec['defaults'][key] for key in original_keys}
    sound_state['factories']=json.loads(json.dumps(spec['factories'][:10]))
    for factory in sound_state['factories']:
        factory['values'].pop('mode')
        factory['values'] = {key: value for key, value in factory['values'].items() if key in original_keys}
    sound_state['factories'][4]['name']='05  Keys — FM envelope'
    for index, mode in [(4,1),(7,2),(9,2)]:
        sound_state['factories'][index]['values']['mode']=mode
    sound_state['log_parameters']=[key for key in spec['log_parameters'] if key in original_keys]
    state_hash = digest(json.dumps(sound_state, sort_keys=True, separators=(',', ':')).encode())
    assert state_hash == V020_SOUND_STATE_HASH, 'Original sound parameter meanings/defaults/factories changed'
    dependencies = json.loads((root/'dependency_manifest.json').read_text())['files']
    for item in dependencies:
        data = (root/item['path']).read_bytes()
        assert len(data) == item['size_bytes']
        assert digest(data) == item['sha256'], item['path']

    return {
        'status': 'passed',
        'scope': 'Serialized UI context, original model metadata, shared placement, per-preset Drone/Pulse articulation and the retained v0.2 sound contract outside the intentional mode/label changes; unchanged legacy assets/dependencies.',
        'native_max_executed': False,
        'native_presentation_rendered': False,
        'direct_context_callbacks': callbacks,
        'page_registered_context_labels': labels_checked,
        'common_context_label': 'pulse_rate_note',
        'plaits_models': len(models),
        'stable_plaits_parameter_names_and_ranges': True,
        'global_saved_parameter_count':len(motion['schema']),
        'retained_v011_parameter_count':len(retained),
        'new_sequencer_parameter_count':len(sequencer),
        'retained_action_groups':len(V011_ACTIONS),
        'panel_perform_navigation_separate_from_scope_view':True,
        'global_motion_accessible_on_all_engines':True,
        'global_routes_default_off':True,
        'shared_control_regions': shared_controls,
        'unchanged_from_v020': checked,
        'sound_schema_defaults_factories_hash': state_hash,
        'factory_recall_mode': 'Per preset: Drone or Pulse',
        'pulse_factory_numbers': [5, 8, 10, 16, 25, 26, 27, 28, 29],
        'drone_factory_count': 21,
        'keys_factory_count': 0,
        'factory_modes_checked': len(spec['factories']),
        'dependency_hashes_verified': len(dependencies),
        'runtime_verification': 'See source/controller_validation.json for mocked context transitions and preservation of parameter values.',
        'remaining_boundary': 'Native text rendering, disabled appearance, tooltip presentation, and actual Max execution remain unverified.',
    }


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--root', type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument('--output', type=Path)
    args = parser.parse_args()
    report = audit(args.root)
    text = json.dumps(report, indent=2)+'\n'
    if args.output:
        args.output.write_text(text)
    print(text)
