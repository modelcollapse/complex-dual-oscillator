# v0.12.0 sequencer and tactile interface

The current saved sound contract is `dual-oscillator/9`, with 432 numeric fields: the exact 326 format-8 fields frozen in `source/format8_contract.json`, plus 106 sequencer settings in `source/sequencer_spec.json`. Formats 1–8 preserve their original meanings and receive disabled, neutral sequencer defaults in the current sound and both scenes. Existing modulation destination IDs 0–138 and source IDs 1–6 remain unchanged. Arm/enabled is saved; runtime running state, epoch, performed pitch/gate/velocity and playhead are excluded from saved sounds and never auto-start after loading or recovery.

`source/build_sequencer_core.py` generates `sequencer_core.genexpr` and `sequencer_core.gendsp`. This native Gen DSP is the sole musical clock and note/gate/trigger/velocity/lane performer. JavaScript validates edits, owns manual/transport interlocks and polls display telemetry; deferred JavaScript callbacks never schedule musical steps or releases. The twelve Gen outputs are Note, Gate, one-sample Trigger, Velocity, Lane1, Lane2, Active, Step, TickCount, swing parity, latched interval samples and epoch. TickCount starts at 1 and returns 0 when stopped. Fractional-sample duration carry keeps cumulative boundary error below one sample. A changed epoch resets the engine even if stop/start coalesce within an MSP block.

Each of sixteen steps stores pitch, velocity, Gate fraction and Rest/Note/Tie. Note uses its values and retriggers; a following Tie prevents Note release. Tie holds prior pitch/velocity for the full step without retriggering and ignores its saved pitch/velocity/Gate. Leading Tie is silent; Rest releases a gated note. Drone keeps its held tone through rests; Keys/Pulse use sequencer articulation. Runtime pitch is bounded to MIDI 12–108. Stop zeros sequencer gate, trigger, lane, active and playhead outputs; MIDI/HOLD/HIT take over through the existing manual owner. FLUX, existing held inputs, material work and auditions refuse a conflicting start.

`source/sequencer_host.py` embeds one `gen~ sequencer_core` named `sequencer_audio_core`, with no signal inputs and twelve outputs. The parent selects its performed pitch/gate/trigger/velocity directly in DSP while Active. Core keeps fourteen inputs; Expanded keeps twelve host inputs/fourteen inner Gen inputs, with two dedicated lane signals appended to the original global sources. Both lanes sum with Global Motion across 138 stable targets; master Global Motion bypass does not disable the dedicated lanes. Stop/inactive zeros their source signals. Lane smoothing is a 5 ms signal operation. Control/UI telemetry has no return path into the musical signals.

`Sequence_Editor #0`, `Synth_Perform #0` and the detailed source panels are UI-only. Native Gate boxes use decimal floating-point format 6, not binary integer format 3. Velocity sliders use native offset 0/range 128 and accepted canonical values 1–127; requested 0 is clipped and visibly restored to 1. Multislider bulk reflection uses documented `setlist`, with 16 signed floating-point values per lane. Rest/Tie dim and lock unused pitch/velocity/Gate while retaining their values; out-of-length Note steps remain editable. Panel/Perform navigation is session view state, separate from the canonical waveform-monitor `view`, and never edits sound or Undo. Cached progress updates may skip visual frames; audio performance remains in Gen.

The current delivered runtime has 51 files. The complete offline gate has 47 suites. Release native acceptance requires 39 cases / 67 checks with 38 guarded 21-channel captures: the prior 16 performance/audio taps plus actual DSP Step, TickCount, parity, latched interval samples and epoch. Audio sample offsets establish order and timing; JavaScript Date timestamps are command/UI metadata. The native suite uses actual widgets/pcontrol for 16 Gate, 64 velocity, 64 lane and 192 Perform readbacks, exact current source/runtime bindings, two muted speaker routes, and fresh DSP enable/restoration replies. A pilot, partial/failed attempt, stale hash, screenshot or nonzero audio alone cannot qualify a release. Normal unaliased startup, three native screenshots and actual saved user-workspace restoration are separate observations.

## Canonical rebuild order

Run from the repository root before the complete offline gate and fresh native evidence:

```bash
python3 source/build_global_lfo.py
python3 source/build_core.py
python3 source/build_flux_controller.py
python3 source/build_flux.py
python3 source/build_expanded_core.py
python3 source/build_materials.py
python3 source/build_speech_catalog.py
python3 source/build_controller.py
python3 source/build_sequencer_core.py
python3 source/build_expanded_host.py
python3 source/build_expanded_performance.py
python3 source/build_global_motion.py
python3 source/global_motion_indicators.py
python3 source/build_monitor.py
python3 source/build_speech_phrases.py
python3 source/build_sequence_editor.py
python3 source/build_synth_perform.py
python3 source/build_instrument.py
python3 source/verify_all.py
```

The sequencer core must be built before the final instrument. `verify_all.py` verifies delivered artifacts; it does not rebuild or launch Max. All code/runtime inputs must stay frozen across the final offline/native/screenshot evidence. Historical sections below describe their recorded versions and are superseded by this current contract.

# v0.11.0 Global Motion — historical

Format8 preserved282 prior fields and appended44 settings for four global LFOs/16 routes, totaling326. The original source IDs1/2 remain LFO1/2 and3/4 remain Envelope1/2; added LFO3/4 use5/6. Formats1–7 received inactive added routes while retaining old values/scenes/materials. The0.11 native LFO report remains historical and does not qualify changes to the0.12 runtime.

# v0.10.0 named speech browser and phrase reader — historical

Current sound format is `dual-oscillator/7`: 282 numeric parameters. The exact 260-field version6 contract and old destination IDs0–132 are frozen in `source/format6_contract.json`. Formats1–6 acquire two LPG-colour defaults of0.5 and20 stopped phrase defaults; formats1–5 additionally retain their legacy vocal defaults. Global Motion appends Speed, Prosody and LPG-colour destinations for A/B at IDs133–138. Existing names and numerical meanings remain unchanged, except the forward target ceiling now permits the six appended IDs.

`source/speech_catalog.json` contains the92 verified built-in words, five banks, stableH choices, decoded boundaries and distinct triggered/Drone coordinates. `build_speech_catalog.py` emits shared pureES5 metadata before `build_controller.py` concatenates the controller and phrase body. Bank/Word menus are derived UI, not additional preset parameters. Triggered addressing uses floor(Morph*N), while Drone scans frame positions. Preserve continuous base knobs, show effective modulated state separately, and never silently change articulation merely to select a word.

`Speech_Phrases.maxpat` is UI-only. The parent owns one bounded, cancellable16-slot phrase scheduler, full-word gate estimates and its64-event diagnostics. Phrase running, current step and pending audition jobs are not saved or resumed at startup/recovery. Applied IDs, target, gap and loop are sound parameters; unfinished text is optional, bounded workspace metadata. Invalid or unsupported typed words never replace the applied phrase. Explicit PREPARE CLEAR WORDS sets Keys/Word controls, a sustaining amplitude envelope and disables target Voice/Word motion in one Undo edit. Normal browser edits retain modulation. HIT/Play audition remains the sharedA+B mix; no dedicated production speech/audio clones are introduced.

The complete offline gate now has42 suites. Native Speech Browser evidence is versioned separately from historical0.9.1 Auto Play evidence; a pilot, nonzero audio alone, or stale screenshot/report hashes cannot establish a complete release. New native coverage compares selected-word features with expected and deliberately different-word references, plus controls, migration and phrase cancellation. Generated runtime and test sources must be frozen before final evidence is assembled.

# v0.9.1 selection Auto Play and v0.9 vocal controls

Version0.9.1 used `dual-oscillator/6`:260 parameters, including ten vocal controls added in0.9.0. Its original behavior below remains historical context; the0.10 section supersedes the current format/count.

AUTO PLAY is session state, enabled at initialization and excluded from saved sounds/scenes. Startup and workspace recovery stay stopped. Loading a sound never starts stopped output. Explicit factory selection, a changed engine, an audible Coupled/Plaits type or an active Expanded method/subchoice requests playback only after accepted state and material work settle. Keys receives a delayed short HIT through the existing manual/MIDI gate owner; FLUX gate ownership remains unchanged. Core Motion navigation, reflected controls and offline Expanded edits do not create playback requests. Turning the preference on alone does not play; Off affects future selections without stopping current output.

The parent accepted-transport bus remains the only authority for output/DSP startup. Stop, Panic, preference Off, Undo and superseding sound/scene/material operations invalidate pending selection starts and delayed HITs. Main STOP also cancels a queued start while the actual play value is still zero. The deterministic `verify_auto_play.cjs` suite and the focused native fixture verify this behavior separately from the historical 0.9.0 comprehensive voice audit.

# v0.8.0 recovery, audition and expressive motion

Saved sounds use `dual-oscillator/5`: 250 numeric parameters, including 54 global motion controls. Frozen v3/v4 key lists preserve strict imports of 196/231 fields, supplying defaults for additions. Existing factory indices 1–18 are unchanged; 12 examples append seven Drone and five Pulse sounds. The total is 21 Drone and nine Pulse sounds; Keys remains a manual performance choice.

Global Motion generates two LFOs (seven shapes, optional slew) and two assignable ADSRs once. The Gen source takes conditioned trigger and gate, preserving the first four LFO value/phase outputs and appending envelopes at outputs five/six. Eight routes have independent source, target, amount and enabled state; master bypass preserves route settings. Core consumes ten signals. Expanded exposes eight host inputs and ten Gen inputs because decoded A/B audio occupies two internal inputs. Envelope gate/trigger returns cross control-rate edge boundaries to avoid an MSP graph cycle. Sources 1/2 are bipolar LFOs; sources 3/4 are unipolar envelopes.

Save Sound stages immutable content-addressed WAV sidecars and commits the JSON last using Node for Max and atomic same-filesystem rename. Failure before commit preserves the previous JSON and sidecars. Scene-only audio is collected even without a memory cache. Workspace checkpoints store applied sound/materials, scene materials, unfinished draft maps and editor selection in the user's application support directory; recovery is explicit and remains stopped. A close-time journal can be completed on the next launch. Fresh startup does not replace an earlier recovery checkpoint.

Frame audition uses an instance-local 22528-sample buffer (2048 samples ×11 mip levels), no bank frame stride. It previews a selected draft or committed cycle through an isolated signal path, preserving scan position, base sound, material Undo and sound Undo. Stop, Panic and newer sound/material operations cancel stale previews and pending restarts. Runtime audition_on/side are excluded from saved sound parameters.

Assigned native dials retain their editable base values and show transparent range rings. Verified contained badges open the assigned target in Global Motion. Destination search and active-engine filtering retain stable target IDs and never write a replacement destination merely because a view is filtered.

# v0.7.0 shared modulation and visible banks

The main patch remains `Complex_Dual_Oscillator.maxpat`. Saved sounds now use `dual-oscillator/4`, with 231 numeric parameters: the original 196 meanings plus 35 global settings. The frozen `v3_parameters` list preserves strict 196-field imports of `dual-oscillator/3`; versions 1, 2 and 3 acquire disabled global routes in both current state and scenes. New factories leave all eight shared routes Off. Existing local modulation and the fourteen Drone/four Pulse articulation choices remain.

`source/global_motion_spec.json` is authoritative for two shared LFOs, six waveforms, nine saved-BPM divisions, eight source/target/amount routes and 132 append-only destination IDs. A host `gen~ global_lfo` advances the two phases once and supplies signal values to Coupled, Plaits/Warps and Expanded consumers. Consumers sum their assigned route contributions, apply signed linear or logarithmic offsets within each destination's limits, and never write the modulated values back to the saved base controls. Shared Pitch uses 12 semitones at 100% with a combined ±48-semitone bound. Target 0 and amount 0 disable a route. Structural/file/editor actions are outside the destination catalog.

The shared LFO Gen outputs value1, value2, phase1 and phase2. The Coupled poly~ now has eight signal inputs: its original six followed by LFO1/LFO2 values. The Expanded companion now has six inputs: Hz, trigger, gesture1, gesture2, LFO1 and LFO2; its final two Gen inputs consume those shared values after the companion's loaded/live audio inputs. Existing engine inputs retain their prior meanings. Plaits/Warps receive shared modulation through the host graph.

`Global_Motion #0` is a UI-only companion; the parent passes its instance prefix as child #1. Its 35 proxies send normalized intent to `#1-global-motion-edit`. The parent validates, merges newer edits into pending loads and owns preset/scene/history state. Accepted values return on `#1-global-motion-state` as `reflect key value`; original controls return as `context key value`, while `meter index value phase` contains actual audio snapshots. The child displays amount percentages and one-based LFO source labels without changing stored units. The existing expanded-host-command/editor-command buses provide authoritative Play/Stop/HIT/Panic and transport feedback. No child animation timer substitutes for DSP output.

The source editor's `wave_bank_thumbnails.js` draws actual A/B bank data from the material manager, including per-frame drafts and selection, with eight-frame paging for banks up to 32 frames. Starter labeling requires equality with the initial eight generated Fourier waves; changed/imported banks show Custom. Clicking a thumbnail only selects the editing frame. It does not change audible Position, apply a draft, replace material or clear another frame's unfinished work. Current material, per-frame drafts and Undo/Redo changes refresh the strip. The material format remains unchanged; session drafts and histories stay outside saved sound files.

The original parameter declarations below remain authoritative and keep their historic values. The v0.7.0 additions supersede older integration-version summaries where they describe the current saved format or parameter count.

# v0.6.0 integration

The main patch is `Complex_Dual_Oscillator.maxpat`; the saved sound identifier remains `dual-oscillator/3`. Every original sound control also sends `live_edit <parameter> <value>` to the main controller. These notifications merge accepted edits into pending transitions and are ignored during controller-owned writes. Expanded edits use their existing validated proxy route. The source generators remain authoritative.

# v0.5 interface integration

Expanded_Performance.maxpat is a UI-only bpatcher (1240×440), with parent #0 passed as child #1. It proxies edits through expanded-edit and reflects accepted expanded-params. Expanded_Oscillators remains the sole DSP/material/recording owner. Direct editor commands select kind and source side before pcontrol opens that existing companion.

Monitor_Strip.maxpat is a passive 730×90 bpatcher with final L/R taps. Its displays mirror the existing Monitor controller; one fzero~ and one measurement Gen remain. Shared amplitude controls are common to all main pages. Engine selection uses buttons; Core Motion applies only to Coupled. Main startup sends init 10, choosing the existing Expanded wavetable/sine factory; existing default parameter meanings and all saved sound formats remain unchanged.

The original core parameter declarations below remain authoritative for generation.

# v0.4 integration additions

The retained v0.3 contract below still defines the original core and hardware connection. Version 0.4 adds engine2 (Expanded sources), page3,196 total numeric sound parameters, and preset format dual-oscillator/3. All original71 parameter meanings survive; imports of versions1 and2 fill the125 new defaults.

Expanded_Oscillators_v061 #0 accepts Hz, the shared conditioned trigger, and two gesture signals. It supplies six outputs: stereoL/R, sourceA/B and actual carrierA/B. The parent applies its existing shared amplitude envelope once and FLUX expression once. The window owns the eight instance-scoped material buffers and selects loaded/live audio for the final two Gen inputs. Expanded_core runs at base rate.

The parent stores each x_ sound parameter in a named hidden number box. Companion edits travel through #parent-expanded-edit and the parent's validated controller. Authoritative values return through #parent-expanded-params to the Gen instance and the companion's silent UI reflection. Runtime material dimensions/readiness and source metadata never enter numeric sound state.

Monitor #0 receives actual finaloutputL/R, preguardL/R, sourceA/B and expanded carrierA/B. It is read-only with respect to audio. Original engine carrier diagnostic inputs are zero; synthetic reference tones are not substituted for a measurement.

Source buffer edits mute PLAY before commit and never restart it. A saved sound includes current and scene material records. The controller validates numeric and material states, waits for asynchronous restoration success, then commits numeric state. Source audio is saved as portable relative WAV sidecars. Material differences during scene morph are midpoint replacements with playback muted, not waveform crossfades.

See expanded_schema.json, MATERIALS_CONTRACT.md, MONITOR_CONTRACT.md and EXPANDED_DSP_NOTES.md for the new exact interfaces. The generators remain authoritative.

---

# v0.3 build contract

The generators are the editable source of the shipped Max/Gen/JavaScript files. The inherited sound contract below remains stable. The v0.3 hardware extension is defined in `flux_contract.json`, `flux_dsp_contract.json`, `core_parameter_contract.json`, and `FLUX_CONTROLLER_NOTES.md`.

## Sound sources and shared host

Main patch: Complex_Dual_Oscillator.maxpat. The two-Plaits -> Warps path is selectable engine 1. The coupled core is engine 0, loaded via poly~ complex_voice 1 up 4 @resampling 1 @args #0. The voice receives parameters on r #1-core-params; parent sends to s #0-core-params. Sound Params use the names below; runtime cv_target1/cv_target2 are separate. Messages mode and pulse_rate also reach the core. poly~ has six signal inputs: base frequency Hz, selected gate, selected retrigger impulse, normalized velocity, gesture 1, gesture 2. Seven signal outputs: final stereo L, final stereo R, oscillator A diagnostic mono, oscillator B diagnostic mono, amplitude envelope including velocity, modulation envelope, effective amplitude gate. Final L/R already include amplitude articulation; diagnostics can be pre-envelope. Under FLUX, velocity is unity and VEL applies once after the parent engine mix. Host uses output7 rising edges only in Pulse mode to excite Plaits. Keys/HIT or FLUX gate onset uses the separate selected retrigger stream. The base-rate legacy_trigger conditioner prioritizes that stream and suppresses returned clock edges for 10 ms afterward, avoiding a delayed duplicate from a Pulse reset.

## FLUX extension

`FLUX_ES8 #0` is a separate settings-window abstraction. Its seven signal outlets, ordered left to right, are calibrated MIDI pitch, continuous VEL, gate, retrigger, signed/depth-scaled gesture 1, gesture 2, and actual active state. Parent chooses manual or CV pitch/gate/trigger using that active signal, supplies unity core velocity under FLUX, and applies VEL once after engine selection. Plaits uses `note 0.` plus a semitone-domain pitch signal; B adds interval/cents in the signal path. Two gesture targets also sum with the existing Plaits H/T/M LFO signals.

The hardware controller sends core targets through `#1-core-params`, Plaits targets through `#1-flux-targets`, source metadata through `#1-flux-source`, and playback mute through `#1-flux-mute`. `#1` resolves the parent instance's `#0`. Hardware source/calibration/settings never enter the 71-parameter sound format. Changes affecting physical routing are staged after playback fades; see `FLUX_CONTROLLER_NOTES.md` for timing and task cancellation.

## Core parameter names, ranges, defaults

Each line: name, min, max, default; int names explicitly marked.

- c_wave_a, 0, 3, 0 (int: sine, triangle, saw, pulse)
- c_wave_b, 0, 3, 0 (int)
- c_pw_a, 0.05, 0.95, 0.5
- c_pw_b, 0.05, 0.95, 0.5
- c_fold_a, 0, 4, 0
- c_fold_b, 0, 4, 0
- c_bias_a, -0.8, 0.8, 0
- c_bias_b, -0.8, 0.8, 0
- c_sub_a, 0, 1, 0
- c_sub_b, 0, 1, 0
- c_level_a, 0, 1, 0.7
- c_level_b, 0, 1, 0.5
- c_ratio, 0.125, 8, 2
- c_detune, -50, 50, 0 (cents)
- c_mod_a, 0, 2, 0 (int: sine, waveform before fold, folded waveform)
- c_mod_b, 0, 2, 0 (int)
- c_fm_ab, 0, 4, 0 (linear FM A -> B, deviation normalized to B nominal frequency)
- c_fm_ba, 0, 4, 0 (linear FM B -> A, deviation normalized to A nominal frequency)
- c_pm_ab, 0, 1, 0 (phase-modulation cycles A -> B)
- c_pm_ba, 0, 1, 0 (phase-modulation cycles B -> A)
- c_feedback, 0, 1, 0 (self-PM amount, implementation scaling documented)
- c_index, 0, 1, 1 (shared interaction depth)
- c_sync, 0, 2, 0 (int: off, B hard-reset by A, B flip by A)
- c_reset, 0, 1, 0 (int: free-running / reset phases on retrigger)
- c_stereo, 0, 1, 0 (stereo fold difference, zero gives mono with identical channels)
- c_attack, 1, 2000, 10 (milliseconds)
- c_decay, 5, 5000, 250
- c_sustain, 0, 1, 0.75
- c_release, 5, 8000, 350
- c_mattack, 1, 2000, 5
- c_mdecay, 5, 5000, 300
- c_msustain, 0, 1, 0
- c_mrelease, 5, 8000, 250
- c_env_fm, -1, 1, 0 (modulation envelope to shared interaction depth; clamp result 0..1)
- c_env_fold, -4, 4, 0 (modulation envelope added to both fold amounts)
- c_lfo1_rate, 0.01, 20, 0.13
- c_lfo2_rate, 0.01, 20, 0.07
- c_lfo1_depth, -1, 1, 0
- c_lfo2_depth, -1, 1, 0
- c_lfo1_target, 0, 5, 0 (int: off, interaction index, folding, pulse width, stereo fold difference, B detune)
- c_lfo2_target, 0, 5, 0 (int)
- mode, 0, 2, 0 (int: drone, keys, pulse)
- pulse_rate, 0.1, 8, 2

Mode 0 forces amplitude gate high and ignores keyboard velocity (level 1); mode 1 follows gate/velocity signal inputs; mode 2 uses an internal gate pulse at pulse_rate (25% duty) and velocity 1. Trigger input restarts envelopes and optionally phase; pulse-mode rising events also retrigger. Drone retriggers should restart only the modulation envelope, avoiding amplitude dips during continuous MIDI pitch changes. All oscillators continue while silent. Root final gain/mute is separate.

## Host and controller parameters

Retain all 29 v0.1 sound parameters under their original names, plus all c_ parameters and engine [0,1,int] default 0. mode and pulse_rate are shared. note extends to MIDI 12..108. Master/play/view/page/factory/morph-position/keyboard state are excluded from sound snapshots. Core parameter updates go from each control through prepend <name> to s #0-core-params. Base note is converted to Hz by the host and passed as input 1.

Controller outlets: 0 preset duck envelope (0 or 1), 1 status string, 2 held gate (0/1), 3 retrigger bang, 4 velocity (0..1). MIDI handler receives midi pitch velocity channel. It sets the note UI before velocity/gate/retrigger. Monophonic last-note priority, held-note stack, repeated notes handled without permanent latch; note-off restores prior held note or releases gate. panic clears held notes, gate and manual latch. Manual gate is a named UI gate control routed to manual_gate. hit makes one short gate with an explicit release Task; note-offs/panic/new events cancel stale release Tasks. No action may silently enable playback.

Controller functions for root wiring: init(), factory(index), save_to(path atoms), load_from(path atoms), capture_scene(index 0/1), morph(value 0..1), midi(pitch,velocity,channel), manual_gate(0/1), hit(), panic(), page(index), register_page(index, varnames...), engine_changed(0/1), algorithm_changed(value), mode_changed(value).

UI pages 0 core, 1 envelopes/motion, 2 Plaits/Warps. Page 0 selects engine 0; page 2 selects engine 1; page 1 preserves the selected engine. engine_changed updates relevant tab states and pages. register_page receives all presentation-object varnames for hiding/showing. Use Maxobj hidden property, preserve presentation placement. Prevent UI recursion with guards and set messages. Controls tab_core/tab_motion/tab_plaits, status, factory, play, master, view, gate, scene_morph exist. Avoid unknown method errors during startup. Only capture scene state after complete validated presets. JSON format dual-oscillator/2 stores full parameters and optional scene_a/scene_b; import v1 by filling new defaults and choosing legacy engine. Validate whole input and scenes before mutating any state. Reject oversized/non-numeric presets; clamp ranges.

Morph continuous synthesis controls, use log interpolation for ratio/time/rate positive parameters, semitone interpolation for note, and deliberate midpoint switching with a brief output duck for discrete model/engine/mode changes. Never interpolate model IDs fractionally. Master level/playback remain unchanged. Cancel stale Tasks; avoid retriggering for every morph tick.

## Boundaries

This is an original implementation, not an exact named hardware emulation. Fourfold oversampling and waveform discontinuity correction reduce aliasing, but do not establish alias-free FM/PM/folding/sync. The original Linux verification context did not execute Max; current native execution is reported separately. Label offline references and structural verification accurately. No new wavetable editor, spectral capture, or fully independent polyphonic bank is promised in v0.2.

## v0.2.1 control presentation

The sound schema and DSP remain unchanged. Model-specific captions are separate named comments, populated from source/plaits_models.json. Original parameter names stay stable. The host routes model, core waveform, and core LFO destination edits through ui_changed. Engine, mode, preset, and morph handlers also refresh the context after complete parameter changes. Shared core stereo/reset and Plaits LPG decay have explicit shared panels. Control activity must change display/mouse access only, preserving sound values and emitting no note triggers or playback changes. Drum Morph captions follow Drone versus triggered mode.
