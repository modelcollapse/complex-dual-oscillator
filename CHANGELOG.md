# Changes in v0.6.1

This compatibility correction follows a user's native Max report of unsupported `expr~` objects, Gen `variable w is not defined` compilation failures, unknown `cv_target1`/`cv_target2` messages, and incorrect multislider arguments. Passing the previous offline reference did not establish that the patch could compile in Max.

- Replaced both host `expr~` stereo-width expressions with supported MSP arithmetic and `sqrt~` objects.
- Switched the waveform multislider's full-list refresh from `set` to `setlist`, passed as 128 numeric atoms, with explicit floating-point display mode.
- Moved Expanded wavetable/spectral join variables to their enclosing scope and rewrote BLEP/BLAMP helpers with descriptive branchless locals, removing `w`.
- Added a separate Gen lexical-scope gate, an unsupported-object audit and stricter multislider message mocks that reject the previous code.
- Preserved the sound schema and intended numerical equations. Refreshed numerical, controller, material and graph evidence against the corrected generated files.

The reported `w` was assigned before use in the previous helper; its exact native compiler failure was not reproduced here. Removing that helper structure and fixing independently verified scope errors does not substitute for a new native Max run. See `NATIVE_CHECKS.md`.

# Changes in v0.6.0

- Renamed the product to **Complex Dual Oscillator** and the main patch to `Complex_Dual_Oscillator.maxpat`. Kept the existing preset identifiers and parameter meanings.
- Retained the flat Expanded A/B interface, visible ADSR/tuner/meters and direct material-editor buttons from v0.5.
- Merged live knob, engine, articulation and MIDI pitch changes into pending transitions so accepted edits are not overwritten when a preset or method change finishes.
- Allowed a newer factory request to complete after an obsolete material restore fails, while preserving failure rollback for the current request.
- Kept wrapped phases in `[0, 1)` when floating-point subtraction would otherwise round a tiny negative phase to exactly 1.
- Quarantined timed-out source/table decoders until their late completion drains, preventing stale file data from being committed under a new filename. Current playable buffers survive a failed load.
- Removed completed recording Task wrappers from retained UI bookkeeping.
- Added seeded controller and material stress suites, an instrumented numerical DSP matrix, consolidated verification and CI, source hashes and a reproducible release packager.
- Added three accurately labeled interface layout views and nine eight-second offline audio references with exact settings and measured levels.
- Published the complete source, Max package, original third-party notices and verification reports on GitHub.

These are offline numerical, mocked-control and serialized-graph checks. Native Max/Gen compilation, native externals, live audio, hardware and real-time CPU performance remain unverified in this build environment.

# Changes in v0.5

- Replaced the Expanded landing page with A/B source controls, per-source motion and interaction on the main screen.
- Open directly to the Expanded wavetable/sine starting sound, muted at −18 dB.
- Made shared amplitude controls, actual-audio tuner, stereo peak/RMS meters and guard status permanently visible.
- Removed the duplicate Engine menu; the three engine buttons are the visible selector.
- Added contextual A/B editor shortcuts that select the correct side and workspace before opening it.
- Restricted CORE MOTION to Coupled and made cross-engine preset loads reveal the corresponding playing surface.
- Synchronized the compact and detailed tuner views through one existing measurement instance.
- Corrected LFO destination captions for Fold, Pan, Pitch and Level.
- Preserved synthesis equations, parameter meanings, material buffers, preset format and factory sounds.
- Added deterministic layout previews and checks for all 81 performance-panel source combinations. Native Max execution remains unverified here.

# Changes in v0.4

- Added an independent nine-method A/B source engine, 125 new sound parameters and eight starting sounds.
- Added actual-audio tuner, stereo sample peaks/RMS/DC, pre-guard peak hold and guard sample counts.
- Added 1–32 editable user-wavetable frames per side, FFT mip levels, WAV/AIFF import, drawing, frame ordering and audio-cycle capture.
- Added original Fourier, Walsh and Daubechies D4 table generators and editable 32-row ratio/amplitude/phase/pan banks.
- Added eight-oscillator ensembles, phase distortion, terrain and scanned synthesis.
- Added explicit-fundamental 32-harmonic analysis, hold/capture and 16 stored spectra per side.
- Added 16-grain sample playback per side, sample-rate-aware file loading and isolated ten-second recording.
- Added a source/material companion window with method-aware controls, direct A/B FM/PM/sync and separate Expanded gesture destinations.
- Added version 3 sound persistence, portable WAV sidecars, scene material recall, and imports of versions 1/2.
- Preserved the original coupled/Plaits/FLUX DSP and all original sound parameter meanings.
- Added structural, controller, recording, material and numerical integration checks. Native v0.4 Max execution remains unverified in the build environment.

# Changes in v0.3

- Added FLUX / ES-8 hardware window with four assignable logical input channels and raw ADC meters.
- Added measured two-reference-note pitch calibration, fractional pitch, transpose and adjustable slew. Hardware control requires an applied calibration and begins off.
- Added continuous VEL as one common gain after engine selection, including Drone and Pulse. Keys additionally uses a gate with separate opening/closing thresholds.
- Added two gesture inputs with bipolar/unipolar normalization, measured endpoints/center, signed amounts, slew, and Core/Plaits destinations.
- Extended the coupled core to six signal inputs with separate runtime destination Params. Kept all 71 sound parameters and the existing sound format unchanged.
- Added semitone-domain Plaits pitch signals and additive H/T/M routes alongside its existing LFOs; disabled the external's level patch flag so expression is applied once.
- Selected the same FLUX onset pulse for the core and the Plaits event conditioner. Manual/MIDI performance controls are inactive under FLUX.
- Added independent hardware JSON save/load, strict validation, fresh-input capture checks, and ordered muting before source/routing/calibration changes. Loads never enable the hardware source or PLAY.
- Added numeric, controller, and graph checks plus the hardware setup guide. Zero-CV core outputs matched v0.2.1 exactly across 12 numerical cases. Native Max, actual ES-8/BoB calibration, and playing latency remain unverified.

# Changes in v0.2.1

- Added model-specific functional captions and hover help for both Plaits instances, including all 16 original models and AUX explanations.
- Made the kick, snare, and hi-hat Morph captions reflect sustained-level control in Drone and decay control in Keys/Pulse.
- Moved stereo fold and phase reset into an explicit shared-core panel; moved LPG decay into the shared Plaits mix panel.
- Clarified Audio level, Sine sub mix, FM/PM index, Self-PM, and modulation destinations that affect both cores.
- Added control activity based on waveform, engine, play mode, and LFO destination, preserving saved values while inactive.
- Retained the same 71 sound parameters, preset format, defaults, factory values, DSP algorithms, and bundled externals as v0.2.
- Added integration checks for captions, activity, shared placement, and unchanged synthesis. Native Max loading and rendering remain unverified.

# Changes in v0.2

## Added

- Original two-oscillator Gen core with signed linear FM, bidirectional PM, selectable modulation waveforms, self-PM, hard reset sync, reversal sync, folding/bias, half-frequency sine subs, and stereo fold differences.
- Fourfold core processing through `poly~`; periodic waveform discontinuity/slope correction and explicit one-internal-sample feedback.
- Shared amplitude ADSR with retained release velocity; independent core timbre ADSR; two core LFOs with signed destination amounts.
- Monophonic MIDI with channel-aware last-note priority, previous-note restoration, HOLD, 120 ms HIT, and PANIC.
- Three interface pages with a shared envelope page, engine selection, and extended monitoring.
- Two captured sound states, exact scene endpoints, logarithmic interpolation for positive rates/times/ratios, and discrete midpoint changes with a short output fade.
- Version 2 JSON sounds containing the current sound and optional captured scenes. Version 1 parameters remain importable.
- Ten factory starting points, full editable source, independent numerical checks, structural checks, and a clearly labeled offline audio example.

## Changed

- The legacy Plaits/Warps path uses the shared amplitude envelope. Continuous Plaits models sustain under the outer envelope in Keys mode; physical/percussive models retain triggered excitation.
- Pulse articulation and legacy excitation follow one core pulse clock. A base-rate conditioner suppresses the delayed duplicate clock edge after a manual reset while preserving independent manual events.
- Preset and scene transitions retain PLAY and master volume. Completed and canceled native JavaScript Tasks free their peers, and stale callbacks are generation-guarded.
- Note range extends to MIDI 12–108. Page 1 edits either engine without changing the selection.

## Retained

- Both original 16-model Plaits instances, OUT/AUX blend, Warps processing, two legacy macro LFOs, dry stereo mixing, and explicit master/mute.
- Unmodified macOS and Windows external binaries and original license/help files. Their hashes remain recorded in the dependency manifest.

## Verification boundary

This version was built and checked in a Linux environment. Native Max loading, Gen compilation, external loading, real audio, and native GUI behavior remain unverified. The offline reference executes a mechanical translation of the GenExpr equations; it is not native Max execution.

This is one original instrument informed by the feature audit. It does not claim exact emulation of any named Eurorack module, alias-free operation, or completion of every oscillator category in the audit.
