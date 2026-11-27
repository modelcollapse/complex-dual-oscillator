# Dual Oscillator v0.3

This is the retained v0.3 guide for the original engines and FLUX controls. Its feature and verification status describe that earlier release. For the expanded sources, tuner, meters, material editing and current release status, use the main README.md.

A Max instrument with an original coupled oscillator core, two Plaits instances feeding Warps, and a four-input CV bridge for **SOMA FLUX → Breakout Box → Expert Sleepers ES-8 → Max**. Version 0.3 adds continuous pitch and expression, two assignable gesture inputs, measured pitch calibration, and separate hardware settings. The model-aware controls introduced in v0.2.1 remain.

**Status:** implementation complete; structural checks, controller tests, and offline numerical DSP checks pass. This package has **not been opened, compiled, or auditioned in native Max** in the build environment. It is a prototype ready for that next check, not a certified hardware emulation.

## Open and play

1. Extract the complete folder. Keep the `.maxpat`, `.gendsp`, JavaScript, and external bundles together.
2. Open **`Complex_Dual_Oscillator.maxpat`** in desktop Max with Gen available. The intended host is Max 8/9 on macOS or Windows; exact host compatibility remains to be checked in Max. The supplied external binaries contain macOS arm64/x86_64 and Windows x86_64 builds.
3. Open the Max Console and confirm that the core compiles and the Plaits/Warps externals load. If an object is missing, keep this folder in Max's search path and reopen the main patch. The original external help files are in `upstream_help/`.
4. Choose **01 Clean coupled pair**, set the audio device through **AUDIO SETTINGS**, then press **PLAY**. The patch opens muted with the master at −18 dB.
5. Try **02 Through-zero pair**, **03 Phase and fold**, and **06 Slow stereo folds** to hear the new interaction controls. These are starting parameter sets, not presets that have already been auditioned in Max.
6. Choose **05 Keys — FM envelope** and use a MIDI keyboard, **HOLD**, or **HIT**. **PANIC** clears held notes and mutes the output.

PLAY starts Max audio and fades this instrument in. MUTE fades this instrument out without stopping other Max audio. The oscillators and both engine paths continue processing while muted; this version does not suspend inactive DSP.

## Play from FLUX through the ES-8

Open the **FLUX / ES-8** button in the main header. Open `Complex_Dual_Oscillator.maxpat` first; the hardware window is its instance-scoped companion. For the complete wiring, calibration, operating ranges, and first hardware checks, read **`FLUX_ES8_SETUP.md`**.

The initial mapping is:

| BoB output | ES-8 physical input / intended Max logical input | Instrument function |
|---|---:|---|
| Voice I Pitch / CV | 1 | Continuous pitch of the A/B voice |
| Voice I VEL | 2 | Continuous loudness, plus the gate detector |
| One timbral sensor | 3 | Gesture 1 |
| Tilt or a second sensor | 4 | Gesture 2 |

Verify the physical-to-logical mapping in Max's Audio I/O Mappings. The patch's channel numbers are logical channels. ES-8 has four physical analog inputs; its larger advertised channel count includes ADAT. Manufacturer references are collected in the setup guide.

1. Select ES-8 in **AUDIO SETTINGS**. A practical first configuration is **48 kHz** with a **64- or 128-sample signal vector**. The reviewed Plaits wrapper processes 16-sample blocks; use a vector of at least 16 and a multiple of 16.
2. Leave PLAY muted. In the hardware window, press **MONITOR INPUTS**. This starts Max DSP for raw readings without enabling the instrument's PLAY control.
3. Hold a known FLUX note, enter its MIDI note number, and press **CAPTURE 1**. Repeat at least an octave away with **CAPTURE 2**, then **APPLY CALIBRATION**. The starting reference fields are MIDI 48 and 60; set them to the notes actually played. No musical note at 0 V is assumed.
4. Capture VEL at rest and full expression. Calibrate the two gesture ranges, choosing **0 to 1** or **−1 to +1** for the connected output. Raw numbers are normalized ADC samples, not calibrated volts.
5. Select **FLUX / ES-8** as the input source. Return to the main window, choose a sound and press **PLAY**. Start with Drone to check continuous pitch and VEL, then try Keys or Pulse.
6. Press **SAVE SETUP** to keep calibration and routing in a separate `.json` file. **LOAD SETUP** restores that configuration with hardware control off. Select the source again after checking the physical patch.

VEL applies once after the engine mix, including in Drone. In Keys, a hysteresis gate also opens/closes the shared ADSR. Lowering VEL to zero can therefore shorten the audible release tail. Pulse retains its clock while VEL changes loudness. NOTE, HOLD, HIT, and incoming MIDI notes are inactive while FLUX is the selected source; PANIC still mutes the instrument.

Source changes, calibration, and routing/range edits mute PLAY before the physical path changes. They never restart PLAY. Curve, slew, transpose, and gesture Amount can be adjusted live. The hardware controller has an ordered transition delay; that delay applies to configuration changes, not to each played note. The actual playing latency must be measured with the user's hardware.

### Gesture destinations

| Coupled core | Plaits |
|---|---|
| FM/PM index; Fold A+B, A, or B; pulse width A+B; stereo fold; B detune | Harmonics, Timbre, or Morph for A, B, or both |

Both gesture routes have an independent signed Amount and slew time. Their contributions add to the base controls and existing modulation, subject to each destination's limits. They do not overwrite knobs or saved sound values. Routes remain selected when a sound changes: a destination belonging to the other engine will not change the selected engine. Default Gesture 1 targets **Core: Fold A+B** and Gesture 2 targets **Core: FM/PM index**; choose Plaits destinations when playing that engine. Index modulation needs a nonzero FM/PM or feedback depth and room below index 1 for positive movement.

The calibrated incoming pitch is bounded to MIDI 0–120 before synthesis. Plaits B then adds its interval/cents and is also limited by the external's final MIDI-120 ceiling. The core retains its own B/A ratio and internal frequency limits. Plaits accepts a semitone-offset signal at its pitch inlet; the host uses a zero baseline and supplies calibrated MIDI pitch there. The upstream implementation samples controls in blocks, so this does not claim per-sample internal Plaits modulation.

## Retained model-aware controls

Each Plaits instance now displays functional captions above its stable Harmonics, Timbre, and Morph dials. Selecting FM shows operator ratio, FM depth, and feedback path; selecting a wavetable shows bank/interpolation, row, and column. All 16 original models are mapped. A and B update independently, including after factory selection, file loading, and scene changes. Hover help explains the parameter and the AUX output.

The three drum models also account for play mode: Morph is labeled **Sustained level** in Drone and returns to its model decay label in Keys/Pulse. The metadata is based on the original manual and the upstream implementations listed in `source/plaits_models.json`. The exact source revision of the bundled binaries remains unestablished.

Shared controls have explicit locations. **Stereo fold** and **Phase on trigger** occupy a panel spanning A and B. **LPG decay** sits in the shared Plaits mix section. The new labels **Audio level**, **Sine sub mix**, **FM/PM index**, and **Self-PM** describe the existing behavior more precisely.

Inactive controls are dimmed while their stored values are retained:

- Pulse width is active only for the pulse waveform on that core.
- The Pulse rate is active only in Pulse mode.
- The core timbre envelope and core motion controls are inactive when Plaits/Warps is selected; the shared amplitude envelope remains active.
- A core LFO's amount is inactive when its destination is Off.
- LPG decay is active when the Plaits/Warps engine is in Pulse mode and at least one selected model uses the internal LPG. The note identifies A, B, or both. Physical/drum models use their own Morph-based decay; the shared LPG knob does not set that decay.

The 71 sound parameters, numeric ranges, preset format, factory values, and external binaries remain unchanged from v0.2. Existing v0.2 sounds remain compatible. The coupled core now has two extra signal inputs and two runtime destination parameters; numerical comparison against v0.2.1 found exact sample equality across all seven outputs in 12 zero-CV cases. Native Max appearance and behavior still require the loading check described below.

## What is in this version

| Area | Implemented behavior |
|---|---|
| Coupled oscillator pair | Sine, triangle, saw, and pulse per core; B/A frequency ratio and detune; independent levels and half-frequency sine subs. |
| Interaction | Linear FM in both directions, including negative frequency; PM in both directions; selectable modulation source; self-PM feedback; shared interaction index. |
| Synchronization | Free-running, A hard-resets B, or A reverses B; optional phase restart on a note or retrigger. |
| Wave shaping | Independent triangular-reflection folders and bias; opposing left/right fold offsets for stereo timbre. |
| Articulation | Shared amplitude ADSR, separate core timbre ADSR, velocity, monophonic MIDI with last-note priority, manual HOLD/HIT, and Pulse mode. |
| Motion | Two core LFOs with signed amounts; index, fold, pulse width, stereo fold, or B detune destinations. The Plaits engine retains its two macro LFOs. |
| Plaits/Warps | Two independent original 16-model Plaits ports, selectable OUT/AUX blends, Warps processing, and dry stereo mixing. |
| Sound states | Ten factory starting points; JSON save/load; two captured scenes; continuous and discrete scene-morph handling; version 1 parameter import. |
| Monitoring | Waveform/spectrum views for the mix, either source, Warps, or either envelope. |
| FLUX / ES-8 | Four logical CV inputs, raw meters, two-note pitch calibration, continuous VEL, gate hysteresis, two calibrated gestures, and separate settings files. |

The coupled core runs at four times the host sample rate. Its feedback paths use one internal sample of delay. Waveform correction and oversampling reduce some aliasing; deep FM/PM, folding, and sync can still alias.

## Two engines, three pages

**CORE** selects the new coupled oscillator engine. **PLAITS / WARPS** selects the existing macro engine. **ENVELOPES / MOTION** keeps the selected engine active, so the amplitude envelope can be edited for either engine. You can also select the engine from the header menu.

The two engines have separate synthesis paths. The coupled core's final stereo output goes to the engine selector. In the legacy path, Plaits A and B feed Warps and the dry mix, then receive the shared amplitude envelope. This version does not route the new core through Warps, or allow cross-FM between a Plaits engine and a new core.

The amplitude envelope applies to both engines. The timbre envelope and the two LFOs on ENVELOPES / MOTION affect the coupled core only. The two LFOs on PLAITS / WARPS affect that page's macro controls.

### Play modes with Manual / MIDI selected

| Mode | Behavior |
|---|---|
| Drone | Holds the amplitude gate high at velocity 1. The envelope settles to its sustain level. MIDI/HIT can restart the timbre envelope without restarting amplitude. |
| Keys | Holds while MIDI notes or HOLD are active. The last pressed held MIDI note takes priority. HIT provides a nominal 120 ms gate. Release retains velocity so the envelope tail is not cut off. |
| Pulse | Uses the core's internal clock, 0.1–8 Hz, with a 25% high gate. MIDI/HIT restarts the pulse phase and provides a fresh high quarter-cycle. |

HOLD and held MIDI notes combine. Releasing one does not release the other. Releasing the current MIDI note restores and retriggers the most recent remaining held note. This is a single playable voice; it is not polyphonic or MPE.

In Keys mode, Plaits models 0–10 run continuously under the shared amplitude envelope. Models 11–15 retain their own triggered excitation. Pulse mode triggers every model. Their internal decay and the shared amplitude envelope both affect the result, so the envelope cannot extend an already-decayed physical/percussive source.

## The core controls that matter first

**B / A ratio** sets B's nominal frequency relative to A, from 1/8 to 8. At ratio 2, B is an octave above A. B detune adds cents around that ratio.

**FM A → B / B → A** set linear frequency deviation relative to the receiving oscillator's nominal frequency. With a full-amplitude bipolar modulator and index 1, depth 1 approaches zero at its lowest point. Greater depth can drive phase backwards. This is actual signed phase travel in the implementation. Extreme increments are limited to ±0.45 cycles per internal sample.

**PM A → B / B → A** displace the receiving waveform's read phase in cycles. The carrier accumulator continues separately. **Self-PM** adds feedback from each core's own previous folded sample, scaled to a maximum nominal ±0.25 cycles before the index.

**Modulation wave** chooses sine, the selected waveform before folding, or the folded waveform as the outgoing modulator. Thus the sound sent to the other oscillator can differ from the final audible mix. Turning a source's audible level down does not remove its modulation contribution.

**FM/PM index** scales both FM directions, both PM directions, and self-feedback. The timbre envelope and LFOs can add or subtract from it. For positive envelope movement, start below 1 to leave room before the result clamps. It does not scale synchronization or folding.

**Fold** increases triangular reflection of the waveform. **Bias** offsets the input to make the folding asymmetric. **Stereo fold** applies opposing fold offsets to left/right. Its effect depends on the waveform and fold setting; it is not ordinary panning or a stereo delay.

**A resets B** uses A's carrier wrap to force B to a cycle boundary. **A reverses B** changes B's direction on that wrap. The reversal option is this instrument's explicit rule; it is not a measured model of a particular analog soft-sync circuit.

For the full equations, scales, envelope timing, sub-phase behavior, and aliasing limits, see `source/DSP_NOTES.md`.

## Capture and morph sounds

1. Set a sound and press **CAPTURE A**.
2. Change its controls, or select another factory sound, and press **CAPTURE B**.
3. Turn **A → B** to move between the two captured states.

The scenes contain all 71 sound parameters. Playback, master volume, scope view, page selection, held notes, and all FLUX hardware settings/source state are excluded. Scene A/B start as Clean coupled pair and Through-zero pair when the patch opens. Sound loads and scene changes preserve hardware calibration and the selected input source.

Continuous controls interpolate. Ratios, positive envelope times, and rates interpolate logarithmically. Note pitch interpolates in semitones. Engine, model, waveform, mode, and other discrete choices switch at the midpoint under a brief output fade. A scene crossing between engines is a deliberate switch; it is not a continuous transformation between their synthesis algorithms. Moving the morph control does not itself generate note triggers.

SAVE SOUND stores the current parameters and both captured scenes as JSON. Use a `.json` filename. LOAD SOUND validates the complete state before applying it. Version 1 files import their original 29 parameters into the Plaits/Warps engine and fill the new controls with defaults. The new shared envelope means imported sounds are not guaranteed to have exactly the same articulation as v0.1.

## Verification supplied with the package

| Evidence | Scope |
|---|---|
| `verification_host.json` | JSON patch structure, connected parameter/signal routes, Gen port declarations, and serialized presentation bounds/page registration. |
| `verification_control_ui.json` | Model-caption coverage, UI callback routes, shared-control placement, stable v0.2 sound parameters, and unchanged external/trigger/demo assets. |
| `source/controller_validation.json` | Controller test groups using deterministic mocks of Max objects, Tasks, and files, including model captions and control activity across sound changes. |
| `verification_dsp.json` | Numerical checks of a C++ translation generated mechanically from the same GenExpr body used by the patch. Includes pitch, ratio, signed phase travel, envelopes, pulse behavior, stereo, and stress cases. |
| `verification_trigger.json` | Same-source event-conditioner checks at 44.1, 48, and 96 kHz. Manual events remain distinct while delayed clock duplicates within the holdoff are suppressed. |
| `verification_core_cv.json` | Core gesture routing, addition and clamps, continuous response, and 12 exact zero-CV comparisons with v0.2.1. |
| `verification_flux_dsp.json` | Same-source CV conditioning, calibration math, fractional pitch, gesture ranges, VEL curves/slew, hysteresis, inactive behavior, and finite values at 44.1/48/96 kHz. |
| `verification_flux_host.json` | Actual ADC, bridge, core and Plaits connections; outlet ordering; gesture destinations; single expression gain; and hardware-window geometry. |
| `source/flux_controller_validation.json` | Mocked settings validation, calibration captures, stale-DSP rejection, save/load, source transitions, and ordered muting. |

These checks do not execute Cycling '74's Gen compiler or the bundled Plaits/Warps binaries. They do not establish the native presentation appearance, actual resampling latency, target-machine CPU use, or audio-device behavior. Detailed boundaries and the first native checks are in `source/verification_notes.md`.

The legacy trigger conditioner gives manual events priority and ignores returned clock edges for 10 ms after a manual event. This prevents a pulse-clock reset from being counted again after the oversampled gate returns. Independent manual events are not subject to that clock holdoff. Actual Max resampler timing still needs checking.

### Offline audio example

`Offline_Reference_Demo.wav` is the retained 13-second stereo, 48 kHz baseline core example from v0.2. It is **not a recording from Max or a FLUX performance** and contains no Plaits/Warps audio. Its four sections are:

| Start | Section |
|---|---|
| 0:00 | Pure tone |
| 0:03.25 | Coupled FM and folding |
| 0:06.50 | Stereo phase and fold motion |
| 0:09.75 | Pulse articulation |

The offline renderer runs the core at 192 kHz and uses a SciPy FIR converter for the final 48 kHz file. Max's resampling implementation may produce differences.

## Broader oscillator work still remaining

This version adds the FLUX/ES-8 performance connection to the existing engines. The broader Eurorack feature coverage still needs a user-loadable wavetable engine, a larger independently controlled oscillator/partial bank, live spectral analysis/resynthesis, sample/granular capture, and a polyphonic voice allocator. A full audio-rate routing matrix and measured models of specific analog circuits are also separate work. FLUX duophonic voice allocation and BoB MIDI/MPE parsing are not implemented here.

Plaits already provides its own wavetable, harmonic, chord, formant, physical, and percussion models. That does not provide the independent editing, routing, and control of dedicated engines in those categories. The bundled Plaits binary has the original 16 models; it does not include the additional models from later source revisions.

The next decisive development step is native Max loading and listening: confirm compilation, one onset per event, envelope release, and the interface. Further engine expansion should follow that working baseline.

## Source and rebuild

All new host, controller, and core source is included. Rebuilding requires Python; controller verification also requires Node.js. Offline DSP verification requires NumPy, SciPy, and a C++17 compiler. These development tools are not required to open the generated Max patch.

From this folder:

```sh
python3 source/build_core.py
python3 source/build_flux.py
python3 source/build_flux_controller.py
python3 source/build_controller.py
python3 source/build_instrument.py
node source/validate_controller.cjs
node source/validate_flux_controller.cjs
python3 source/audit_host.py
python3 source/audit_flux_host.py
python3 source/audit_control_ui.py
python3 source/verify_dsp.py
python3 source/verify_core_cv.py
python3 source/verify_flux_dsp.py
python3 source/verify_trigger.py
```

`source/build_core.py` generates the main DSP and Gen patch. `source/build_flux.py` generates the CV conditioner and hardware window; `source/build_flux_controller.py` generates its settings controller. `source/build_controller.py` combines sound definitions, `source/plaits_models.json`, and `source/controller_body.js`. `source/build_instrument.py` creates the host and legacy trigger conditioner. Regenerating overwrites those generated files. The optional `--baseline PATH_TO_V021_FOLDER` argument to `verify_core_cv.py` runs the exact old-version comparison; the recorded build report includes it, while the default runs the four self-contained CV routing groups.

## Attribution

The new host, controller, and coupled core use the MIT license in `LICENSE_HOST.txt`. The Plaits/Warps Max ports are by Volker Böhm, based on Mutable Instruments code by Émilie Gillet. Their original MIT notices, help patchers, bundle contents, and provenance are included. See `THIRD_PARTY.md` and `dependency_manifest.json`.

Useful original source repositories:

- https://github.com/v7b1/vb.mi-dev
- https://github.com/pichenettes/eurorack

