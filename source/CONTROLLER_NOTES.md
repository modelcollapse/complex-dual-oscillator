# v0.9.1 controller behavior

## Ownership and generated source

`oscillator_presets.js` is the generated legacy-Max-JavaScript controller. Edit `source/controller_body.js`, `source/build_controller.py` or `source/plaits_models.json`, then run `python3 source/build_controller.py`. The generator writes `instrument_spec.json`: 260 sound parameters, defaults/ranges and 30 factory definitions. The controller has five outlets: output duck, status, held gate, retrigger and normalized velocity.

The main controller owns accepted sound values, playback intentions and numeric sound history. The existing Expanded companion owns material buffers, recording, drafts and material history. Hardware calibration/routing belongs to the FLUX controller and is excluded from sound files.

## Selection Auto Play

`AUTO PLAY` begins on for each initialized session, but initialization and toggling on alone never request playback. Explicit GUI `factory_select` requests and changed engine tabs queue audition; Core Motion does not. Changed Coupled waveforms and Plaits models queue only in their selected engine. Expanded model and relevant Classic/Ensemble waveform, PD mapping or terrain surface changes queue only while Expanded is selected. Reflected values, sound imports and offline editor navigation do not queue audition. ACTIVATE EXPANDED follows the same changed-engine path.

The controller debounces for 60 ms, then waits for transitions/material work to finish before using the existing accepted PLAY path. In Keys it schedules HIT 100 ms later; HIT retains its ordinary 120 ms gate and preserves performed notes/HOLD. FLUX owns its gates. Stop, Panic, AUTO PLAY Off, Undo, loads, scenes and superseding material operations invalidate pending starts/HITs. Off affects future choices without stopping current playback. Startup and workspace recovery stay stopped. Loading a saved sound never starts stopped playback. `auto_play` is excluded from sound/scene fields and sound Undo.

## Playback and material transactions

Only the parent's accepted transport output reaches the audio mute/DSP-start graph. Main and editor Play/Stop controls reflect the same actual state. Editor material actions do not write PLAY directly.

The material manager sends `material_begin token policy` on `#parent-material-transport` before busy/muting or staging. The parent captures actual prior PLAY, records the current intent epoch and internally mutes output. Tokens are monotonic; stale or duplicate terminal callbacks are ignored. The compatibility `expanded-mute` route is an internal mute and does not invalidate the captured intention.

- `keep`: ordinary local Apply, generators, imports, captures and material Undo/Redo retain the prior playing/stopped state after successful commit.
- `listen`: explicit Apply & Listen or Load & Listen starts the current mix only after successful commit.
- `none`: initialization, host material restores and recording never resume playback.

`material_success token` arrives only after committed buffers, `x_ready 1` and manager busy=false. The parent may resume only the matching operation whose intent epoch remains current. Failure, timeout and cancellation never start playback. Generic ready notifications only refresh material state; they cannot authorize PLAY.

An explicit Stop or PANIC defeats a pending resume even when PLAY is already zero during an update. A later factory/load/material-scene request also invalidates the old listening intention. Play during an update is rejected; the control remains Stop so the user can cancel pending listening. PANIC additionally clears held notes/manual gate and cancels recording work. Initial load is Expanded factory 11, Drone, PLAY off, MASTER −18 dB and scope view 0.

## Numeric sound Undo/Redo

Main UNDO SOUND/REDO retains at most 32 manual numeric sound changes. Repeated updates to one control are coalesced until a 250 ms pause; changing another control flushes the preceding gesture. A new edit clears Redo. Discrete changes enter history only after the accepted numeric state commits.

History replay changes only fields affected by that entry. Performed MIDI notes, held-note articulation, PLAY, master gain, monitor/routing state and material bookkeeping are excluded. A currently held note retains its performed pitch. Factory, file and scene writes establish a new numeric-history baseline. Numeric Undo/Redo does not restore waveform banks, audio files or drafts; the editor's separate 16-step material history owns those committed assets.

Both histories and editor drafts belong to the open instance and are excluded from sound files. Workspace checkpoints separately preserve drafts for explicit stopped recovery; Undo/Redo history is not restored. SAVE SOUND and scene capture include applied material only. Drafts survive editor navigation, unrelated commits and host material restoration; Revert discards only the selected draft. See `MATERIALS_CONTRACT.md` for draft revision and rollback handling.

## MIDI, manual articulation and FLUX

MIDI is monophonic with channel/pitch-aware last-held-note priority. Repeated note-on for the same channel/pitch replaces that entry. Releasing the current note restores the preceding held pitch/velocity and retriggers it; another note-off leaves the active note alone. Pitch is bounded to MIDI 12–108. Pitch messages precede velocity, gate and retrigger. Final note-off lowers gate while retaining release velocity.

HOLD latches the manual gate until RELEASE. Manual hold and held MIDI notes combine. With no held MIDI note, manual attack uses full velocity and the current NOTE. HIT retriggers and holds a nominal 120 ms gate, then releases without releasing a held MIDI/manual gate. New HIT, MIDI/manual-gate, mode and PANIC events invalidate obsolete HIT callbacks. Task timing is control-rate, not a sample-accurate clock.

Keys uses shared amplitude articulation. Drone sustains continuously while retriggers can restart timbre articulation. Pulse uses the DSP clock/gate. Factory presets recall their saved modes: 21 Drone and nine Pulse. Keys remains a manual performance choice and user sounds retain their saved mode.

`external_input 0/1` follows the hardware abstraction's actual `cv_enable`. Switching clears held MIDI/manual notes and pending HIT releases. Under FLUX, MIDI, HOLD and HIT do not change performance state; NOTE/HOLD/HIT are dimmed and the persistent input label identifies FLUX. Presets, scenes and model controls remain available. PANIC stops playback while the CV receiver may remain active. Calibration, gesture routing and separate hardware files are described in `FLUX_CONTROLLER_NOTES.md`.

## Pages, context and inactive controls

COUPLED selects engine 0, PLAITS / WARPS engine 1 and EXPANDED engine 2. CORE MOTION is available only for Coupled. Common amplitude, tuning/meter and performance controls remain visible. Contextual editor shortcuts select a workspace/A-or-B side without changing engine, source method, playback or recording.

Plaits functional captions, hints and AUX descriptions follow the selected model independently for A/B. Parameter names and stored values remain stable. In Drone, drum Morph captions describe sustained level; Keys/Pulse use model-specific decay captions. Plaits Wavetable refers to built-in banks, while Expanded Wavetable provides editable frames. The material editor distinguishes its selected frame from the accepted Position/grid scan and motion context; selecting an editor frame does not retune that scan.

`active` is sent to `live.dial`; shared box hints, annotations, `ignoreclick` and text colors use `sendbox`. Inactive controls retain values and accept programmatic updates. Pulse width requires Pulse waveform. Pulse rate is inactive outside Pulse mode. Core motion belongs to Coupled. Plaits LPG decay applies to eligible continuous models in Pulse, and to Speech vowels/phonemes using Word controls in Keys. Physical/drum models and triggered LPC word banks bypass the internal LPG. Expanded method/target combinations likewise retain inactive values. Batched accepted-state writes refresh metadata after commit, with unchanged metadata cached.

## Files, scenes and transitions

SAVE SOUND writes `dual-oscillator/6` JSON with complete numeric parameters, optional scenes, current applied material and scene material references. Cycles, partial rows and spectra are embedded; source audio becomes 32-bit-float WAV sidecars beside the JSON, with the JSON committed last. Prepare every sidecar before writing the preset. PLAY, AUTO PLAY, master, scope/page/tab/factory selection, morph position, held notes and hardware settings are excluded.

Legacy Max File writes cap a single string at 32,767 bytes. The controller escapes non-ASCII JSON and writes bounded 4,096-character chunks with position checks. Loading reads bounded byte chunks and validates streaming UTF-8 before JSON decoding. Native validation includes a complete 1,114,953-byte material sound round-trip; normal sound size validation still applies.

Load validates the entire current state and all supplied scenes before mutation. Values must be finite; ranges are clamped and integer choices rounded. Unknown keys are not control messages. Unsupported, incomplete or nonnumeric state and files exceeding 64 MiB are rejected. Versions 1–5 import their supported fields and fill newer defaults, including legacy vocal routing. Relative source filenames resolve beside the preset. Numeric state commits only after its material restore succeeds. Host material restores use policy none, retain dirty editor drafts and leave playback stopped.

STORE SCENE A/B captures committed sound/material, not editor drafts. Capture/save is refused during pending apply/material work. Initial numeric scenes are Clean coupled pair and Through-zero pair. Continuous scene fields interpolate linearly, except positive ratios/rates/times use logarithmic interpolation; NOTE interpolates in MIDI semitones. Discrete choices switch at 0.5. Warps Algorithm remains continuous. A differing material bank is replaced discretely at that midpoint, with no automatic playback resume; it is not a continuous audio-file crossfade.

A factory, file load or discrete scene change ducks output immediately, applies after nominally 25 ms, and requests fade-in after another 25 ms. Host smoothing is 15 ms. New targets during the first stage replace the pending target without postponing its deadline. Discrete targets during settle apply while already ducked and restart settle; continuous morph motion does not postpone release. MIDI and later accepted edits survive queued transitions. Completed/canceled native Tasks are freed and generation checks reject obsolete callbacks.

## Verification

Run `node source/validate_controller.cjs`, `node source/verify_auto_play.cjs`, `node source/verify_transport_ux.cjs` and `node source/verify_sound_history.cjs`; material behavior has its own suites. These execute delivered ES5 under deterministic Max object/Task/File mocks. They cover selection Auto Play, transport authority, history, MIDI order, transitions, contexts, files and instance isolation. Actual counts/status and source hashes belong to their reports and `verification_release.json`; this document does not assert a full-gate pass. Native rendering, dialogs, MIDI routing, DSP compilation, decoder timing and listening require native evidence matching the tested version.

Primary API references:

- [Max Task](https://docs.cycling74.com/apiref/js/task/): schedule/cancel/freepeer and low-priority callbacks.
- [Max File](https://docs.cycling74.com/apiref/js/file/): file access and string reads/writes.
- [Maxobj](https://docs.cycling74.com/apiref/js/maxobj/): getvalueof, message and hidden.
- [live.text](https://docs.cycling74.com/reference/live.text): button/toggle modes and silent set.
- [live.dial](https://docs.cycling74.com/reference/live.dial): active state and common metadata.
- [comment](https://docs.cycling74.com/reference/comment/): text and box metadata.
