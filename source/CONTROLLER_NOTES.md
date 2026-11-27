# v0.3 controller behavior

## FLUX source selection

The existing controller receives `external_input 0/1` from the hardware abstraction's actual `cv_enable` message. Switching clears held MIDI/manual notes and cancels pending HIT release tasks. While external input is selected, MIDI note messages, HOLD and HIT do not change performance state. NOTE/HOLD/HIT are dimmed and ignore mouse input; the persistent input label identifies FLUX. Sound presets, scene morphs, model captions and engine changes remain available and preserve this session state. The hardware source and its settings are excluded from sound captures. PANIC clears held manual notes and the parent always sets PLAY to zero; the CV receiver can remain active while playback is muted.

The hardware controller owns calibration, input mapping, continuous expression, gesture routing, source-transition muting, and separate hardware files. Its complete contract is in `FLUX_CONTROLLER_NOTES.md`. The Max signal graph selects the performance streams and performs synthesis. The 25 main-controller test groups include two added cases for source isolation, restoration of Manual/MIDI control, and preservation across presets/scenes.

`oscillator_presets.js` is the generated legacy-Max-JavaScript controller. Edit `source/controller_body.js`, `source/build_controller.py`, or the model descriptions in `source/plaits_models.json`, then run `python source/build_controller.py`. The generator also writes `instrument_spec.json`: 71 sound parameters, their defaults and numeric limits, and 10 factory definitions. The controller has five outlets: output duck, status, held gate, retrigger bang, and normalized velocity.

## Contextual labels and activity

Version 0.2.1 changes interface metadata while keeping the version 2 sound format, all 71 parameter keys, numeric ranges, defaults, and factory values unchanged. The model description table is embedded in the generated JavaScript; it does not need to be read at runtime.

Each Plaits instance independently updates its functional captions, knob hints, and AUX explanation from its selected model. The original Harmonics, Timbre, and Morph parameter names remain visible and retain their values. A caption names the selected model's control; it does not report an asynchronously sampled internal model change. In Drone mode, the three drum models show **Sustained level** for Morph. In Keys and Pulse modes, they return to their model-specific decay captions. The primary source basis is recorded in `source/plaits_models.json` and `source/PLAITS_CONTROL_MAP.md`.

The controller sends `active` only to `live.dial` objects. Common box hints, annotations, `ignoreclick`, and box text colors use `sendbox`. Metadata messages never write numeric parameters, retrigger a note, or change the output duck. Dimmed controls retain their stored values and still accept programmatic preset or scene updates.

- Each core pulse-width dial is active only when that core selects the pulse waveform.
- The timbre envelope, its destination amounts, and the core LFO controls are dimmed while Plaits/Warps is selected. The shared amplitude ADSR remains available.
- A core LFO amount is also inactive when its destination is Off. Its rate remains editable when the coupled core is selected.
- The Pulse-rate number box is dimmed and ignores mouse input outside Pulse mode.
- Shared Plaits internal-envelope/LPG decay is active only when Plaits/Warps and Pulse mode are selected and at least one instance uses a model from 0–10. Its note identifies A, B, or both. Physical/drum models bypass that LPG; their Morph captions and hints describe their own behavior. Inactive-state explanations distinguish this control from the shared amplitude ADSR.

The six direct `ui_changed` inputs are `a_model`, `b_model`, `c_wave_a`, `c_wave_b`, `c_lfo1_target`, and `c_lfo2_target`. Mode, engine, page, initialization, and complete preset/scene writes refresh through their existing handlers. Batched writes suppress intermediate refreshes and update metadata after the complete sound is committed. Cached metadata avoids resending unchanged labels on every continuous morph tick.

## Playing and stopping

MIDI is monophonic, with the most recently pressed held note taking priority. Pitch and MIDI channel identify each held note. A second note-on for the same channel/pitch replaces that entry; one note-off releases it. Releasing the current note restores the previous held pitch and velocity and retriggers it. Releasing another held note leaves the current pitch and articulation alone. Pitch is bounded to the UI's MIDI 12–108 range. The controller sends pitch first, then velocity, gate, and retrigger. The final note-off lowers gate but retains velocity so that the release envelope can decay normally.

**HOLD** latches the manual gate until **RELEASE** is pressed. Manual hold and held MIDI notes combine: releasing either does not release the other. If no MIDI key is held, a manual attack uses full velocity. HOLD does not remember a separate pitch; it uses the current NOTE value.

**HIT** sends a retrigger and holds a gate for a nominal **120 ms**, then releases it. A held MIDI note or manual HOLD remains active after that timeout. HIT uses full velocity when no MIDI note is held, otherwise it retains the held note's velocity. A new HIT replaces the previous timeout. MIDI, manual-gate, mode, and PANIC events invalidate stale HIT callbacks.

HOLD/HIT provide amplitude articulation in Keys mode. Drone forces continuous amplitude; its retriggers restart modulation articulation. Pulse uses the DSP's own clock and gate. The controller's timed HIT is an audition gesture, not a sample-accurate clock.

The controller's `panic()` clears held notes, the manual latch, and the gate. The host PANIC button also explicitly turns PLAY off, so it silences Drone and Pulse too. Presets, MIDI, HIT, pages, and scene morphs never turn PLAY on. Initial load sets PLAY off, MASTER to −18 dB, and scope view 0. Later sound changes preserve PLAY, MASTER, and scope view.

## Pages and snapshots

CORE selects engine 0. PLAITS / WARPS selects engine 1. ENVELOPES / MOTION preserves the selected engine; changing engines while this page is open keeps it visible. Its amplitude envelope can therefore shape the legacy engine. Page objects are hidden via `Maxobj.hidden` without altering their presentation coordinates.

Sound snapshots contain all 71 sound parameters. They exclude PLAY, MASTER, scope view, page and tab state, factory selection, morph position, manual HOLD, and held MIDI notes. Selecting a factory preserves the captured scenes.

Save writes `dual-oscillator/2` JSON with complete current parameters and optional `scene_a` / `scene_b` objects. Load validates the entire parameter state and every supplied scene before queuing any change. Values must be finite numbers; ranges are clamped and integer choices rounded. Incomplete, nonnumeric, unsupported-format, and files larger than **262,144 bytes** are rejected. Unknown keys do not become control messages. A version 1 file imports all 29 legacy parameters, supplies current defaults for the new core controls, selects the legacy engine, and clears unavailable scenes. This is parameter compatibility; the shared amplitude envelope means articulation is not guaranteed to be acoustically identical to v0.1.

## Scenes and transition timing

CAPTURE A/B records the complete committed sound. Capture and save are refused during the initial pending-apply stage, preventing a snapshot of the state before a queued preset takes effect. Initially, scenes A/B contain Clean coupled pair and Through-zero pair.

Morph endpoints exactly reproduce their scenes. Continuous controls interpolate linearly, except positive ratio, envelope time, and modulation/pulse rates, which interpolate logarithmically. NOTE interpolates in MIDI semitones. Discrete engine, model, waveform, mode, sync, reset, and modulation-target choices stay at A below 0.5 and switch to B at 0.5. Warps ALGORITHM remains a continuous control. Morphing sends no note retriggers.

A factory, file load, or discrete scene change requests output duck = 0 immediately, applies the complete target after **25 ms**, and requests duck = 1 after a further **25 ms**. The current host smooths these requests over **15 ms**; an isolated transition therefore nominally finishes its fade-in around **65 ms** after it starts. Task timing can run late under UI load. Continuous morph ticks with unchanged discrete choices apply immediately and do not start another duck. New targets arriving during the first 25 ms replace the pending target without moving its deadline. New discrete targets during the settling stage apply while already ducked, then start a fresh 25 ms settle period. Ordinary continuous morph movement does not postpone an existing fade-in.

Canceled and completed Max Tasks are explicitly freed. Generation checks make late canceled callbacks harmless.

## Factory starting points

These are parameter starting points. They have not been auditioned in native Max in this build environment.

| Factory | Starting behavior |
|---|---|
| 01 Clean coupled pair | Two sine oscillators at 2:1, without cross modulation or folding. |
| 02 Through-zero pair | Strong B → A linear FM, lighter reverse FM, and slow interaction-depth movement. |
| 03 Phase and fold | Bidirectional phase modulation, triangle B, folding, modest self-PM, and stereo variation. |
| 04 Sync and pulse | Saw A resets pulse B; slow pulse-width movement changes the synced tone. |
| 05 Keys — FM envelope | Keys articulation with a fast attack, decaying FM depth, and phase reset on retrigger. |
| 06 Slow stereo folds | Near-unison triangle/sine pair, a sub component, folding, and slow stereo motion. |
| 07 Plaits — wavetable motion | Legacy wavetable pair with modulation and stereo spread. |
| 08 Plaits — string + resonator | Legacy string/modal pair excited in Pulse mode. |
| 09 Plaits — speech + ring | Legacy speech and oscillator pair through ring-style Warps processing. |
| 10 Plaits — percussion pair | Legacy kick/snare pair in Pulse mode. |

## Verification and native API checks

Run `node source/validate_controller.cjs`. Twenty-three test groups exercise the control code using deterministic mocks of Max named objects, Task, and File. The original nineteen groups cover note ordering and release velocity, channel-aware last-note priority, overlapping gates and HIT, cancellation, page recursion, exact/continuous/discrete scene behavior, rapid transitions, file round-trips, atomic rejection, range limits, v1 import, task cleanup, and preserved playback/level. Four additional groups check all sixteen model mappings independently for A/B; metadata/value separation and activity restoration; shared decay applicability; and caption/activity refresh after factory, file, and discrete scene commits. These tests do not prove native Max GUI behavior, file dialogs, MIDI device routing, DSP compilation, CPU use, or audio quality.

The host's page controls use `live.text` in toggle mode. Their numeric left outlet triggers a constant `page N` message, including when a selected tab is clicked again. The controller then silently restores the selected state with `set`. Official documentation specifies that `set` in toggle mode has no outlet output, so this does not create page recursion. HOLD also uses toggle mode. HIT, PANIC, and capture buttons use button mode, whose left outlet emits a bang on mouse activation.

Primary API references, checked 2026-11-27:

- [Max Task](https://docs.cycling74.com/apiref/js/task/): schedule/cancel/freepeer; callbacks run at low priority and timing latency varies.
- [Max File](https://docs.cycling74.com/apiref/js/file/): file opening, byte length, position, readstring and writestring.
- [Maxobj](https://docs.cycling74.com/apiref/js/maxobj/): getvalueof, message and hidden property.
- [live.text](https://docs.cycling74.com/reference/live.text): button/toggle modes, bang/int behavior and silent set messages.
- [live.dial](https://docs.cycling74.com/reference/live.dial): `active` controls mouse output and inactive colors; common box metadata is addressed through `sendbox`.
- [comment](https://docs.cycling74.com/reference/comment/): text updates with `set`, and common box hints/annotations.
