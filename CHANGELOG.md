# Changes in v0.12.0

- Added a native `Gen~` 16-step sequencer running at the audio sample clock with per-step pitch, velocity, gate and Rest / Note / Tie. Length, BPM, alternating swing, forward/reverse/seeded-random traversal and transpose are saved controls. Tie holds previous pitch/velocity for the full step without retriggering, ignoring its saved Pitch, Velocity and Gate. Leading ties remain silent. Rest/Tie keep their unused Pitch/Velocity/Gate values while dimming and locking those controls.
- Added two dedicated 16-value bipolar modulation lanes with independent destination and signed amount. They sum with the existing four-LFO/two-envelope Global Motion system across its unchanged 138 destinations and retain values while Off or at Amount 0.
- Preserved Drone articulation while sequencing. Keys/Pulse use sequencer gates. Runtime pitch/gate/lane signals do not mutate saved base note/mode; Stop, Panic, manual takeover, FLUX and material-update ownership cancel or refuse stale clock events. The host deactivates the sequencer before changing base values or epoch and activates it last on startup.
- Added the compact 1280×900 Panel / Perform layout, A / interaction / B control hierarchy, state-aware direct controls and accepted material/motion summaries. Navigation preserves sound values, monitor selection and sound Undo. Direct numeric fields refresh after model-dependent bounds changes. Source-specific routes and lanes, including common Level/Pan destinations, appear under the correct A/B motion summary; pair-wide destinations stay under Interaction.
- Made armed sequencer lanes part of Plaits/Warps control-availability rules, independently of Global Motion bypass. Enabled, assigned lanes with nonzero signed amounts keep controls available for preparation even with zero step values; disabled, Off and zero-amount lanes retain the base-setting restrictions. Nonzero amount drags and runtime progress avoid unnecessary eligibility redraws.
- Added sound format `dual-oscillator/9` with 432 fields: frozen format-8's 326 plus 106 sequencer values. Formats 1–8 retain original fields, scenes and material; each decoded section gains neutral sequencer defaults. Saved arm state never auto-starts playback. Workspace Panel/Perform selection remains separate from the saved waveform-monitor view.
- Added four offline suites for sequencer controller/clock contracts, modulation DSP, tactile/sequence UI and native-fixture analysis. The required gate is now 47 suites. The completed native run passed 39 cases/67 checks with 38 finite 21-channel captures and 51 runtime-file bindings; it includes native UI callbacks, 192 Perform field comparisons and 64 incoming lane-widget readbacks, 16 fractional-Gate roundtrips, 64 velocity-boundary readbacks and 24 prepared-lane stages with 162 native control readbacks. Musical deadline checks use raw sample boundaries, not JavaScript receipt timestamps. Three screenshots and a normal-entrypoint observation are separate evidence.

**Verified 0.12.0:** all **47 offline suites** passed with zero blocked suites in 126.035 seconds. The complete native run passed **67 checks across 39 cases**, with **38 real 21-channel captures**, in 287.590 seconds. All **51 runtime files** and **178 checked source hashes** match the tested build. Three original native screenshots and the normal-entrypoint startup observation are separate evidence. Native widget callbacks do not establish a physical mouse or human listening pass.

# Changes in v0.11.0 — historical

- Expanded shared Global Motion from two to four LFOs and from eight to 16 independent routing rows. Every LFO retains seven shapes, Free Hz/Tempo sync, division, shared-trigger restart and slew; the existing local LFOs and two global envelopes are retained.
- Kept the Global Motion window at 1120×900 with LFO 1–2 / 3–4 banks and Routes 1–8 / 9–16 pages. Hidden assignments remain active, summaries show route activity, and a knob's assignment shortcut reveals a matching route page and source bank. Paging is a view change, not a saved sound edit or Undo step.
- Extended actual source meters and read-only range indicators to all four bipolar LFOs and both unipolar envelopes. Each route still has its own signed amount and bypass; the 138 destination IDs are unchanged.
- Added format `dual-oscillator/8` with 326 parameters: the frozen 282 format-7 values plus 12 LFO settings and 32 extra-route settings. Formats 1–7 import old current/scene values, source meanings and material state; new routes start Off. Original source IDs 1/2 remain LFO 1/2, 3/4 remain Envelope 1/2, and 5/6 select the added LFO 3/4.
- Fixed the workspace completion check rejecting a valid continuous-control UI readback because of binary64 last-bit round-off. Only finite, in-range, schema-known continuous current parameters use the narrow numerical comparison. Discrete values, scene snapshots and material comparisons stay exact; meaningful differences still reject completion before editor extras are restored.
- Verified the revised runtime with all 43 offline suites and a fresh 43-case/56-assertion native LFO run, including 44 signal captures. Two separately observed native screenshots show both banks/pages with playback stopped and DSP off. Native/offline/runtime hashes match directly. The 0.10.0 Speech, 0.9.1 selection/mouse and 0.9.0 every-voice reports retain their historical scope.

# Changes in v0.10.0 — historical

- Exposed the existing 92 Speech words in five named Bank/Word menus on A/B, with nearby Prev/Next, duration-aware HIT and shared PLAY/STOP MIX. Keys/Word controls selects whole words; Drone chooses a named frame-scan target. Base/live labels explain modulation without moving the saved menu selection.
- Added PHRASE for up to 16 fixed-vocabulary words/pauses, extra Gap and Loop. PREPARE CLEAR WORDS explicitly selects Keys/Word controls, a sustaining shared amp and target Voice/Word motion off in one undoable edit. Unsupported text remains an unfinished draft without partly applying it. Existing recorded/imported audio remains available for custom speech; arbitrary text-to-speech is outside this release.
- Added independent A/B LPG colour, default 0.5, with activity following native LPG use. Added six Global Motion destinations for A/B Speech Speed, Prosody and LPG colour, preserving the original 132 IDs and bringing the total to 138.
- Corrected Prosody guidance to 0 flat, +1 natural recorded contour and −1 inverted contour. Clarified OUT/AUX dependencies, triggered-word controls and shared-mix audition.
- Settled accepted bank/word selections before triggering and retained longer-word gate estimates. Stop, Panic and superseding sound/material/MIDI/HOLD/HIT operations cancel pending auditions and phrase steps while retaining sound history. Ordinary cancellation preserves MIDI/HOLD ownership; PANIC clears held notes and HOLD.
- Phrase Apply, preparation and target/settings changes now wait during an active sound update. Rejected edits preserve exact unfinished text, dirty state, pending factory/load values and Undo history.
- Added sound format `dual-oscillator/7` with 282 parameters: the frozen previous 260, two LPG colour values and 20 phrase settings. Formats 1–6 migrate with original meanings and safe defaults. Workspace checkpoints also retain unfinished phrase text.
- Added compiled-catalog, browser, phrase and native-fixture contract regression coverage. The release requires 42 offline suites; the focused native plan requires 214 assertions across 114 cases with 96 word captures. Reports and [0.10.0 CI](https://github.com/modelcollapse/complex-dual-oscillator/actions/runs/46215775246) record actual execution and source bindings. Earlier 0.9.1 selection/mouse and 0.9.0 every-voice evidence remains historical.

# Changes in v0.9.1 — historical

- Added **AUTO PLAY**, enabled at the beginning of a session, for explicit factory selections and changed engine/waveform/model choices. Expanded selections start only when Expanded is the selected engine; offline editing stays offline.
- Corrected mouse toggling for AUTO PLAY, PLAY/STOP and HOLD/RELEASE. Native mouse-state verification uses actual callbacks separately from unattended selection cases; scripted values alone do not verify the click interaction.
- Removed the missing `context_query` console error when opening Global Motion.
- Debounced accepted selections and waited for pending material work. Keys receives a short HIT without editing note, MIDI or HOLD state; FLUX retains control of its own gates.
- Stop, Panic, disabling AUTO PLAY, Undo, loads, scene operations and superseding material work cancel queued starts/HITs. Turning the preference on alone does not play, and turning it off leaves current playback running. Startup and workspace recovery stay stopped. Loading a saved sound never starts stopped playback.
- Kept AUTO PLAY out of saved sound/scene parameters. Sound format `dual-oscillator/6`, its 260 fields and format 1–5 imports are unchanged.
- Added the selection Auto Play suite, bringing the required offline gate to 38. Current native evidence focuses on this selection/transport behavior; the 847-check 0.9.0 voice audit and its five screenshots remain historical.

# Changes in v0.9.0 — historical

- Reviewed all Coupled waveforms, 16 Plaits models and nine Expanded methods on A/B. Added clearer source/AUX dependencies, inactive settings, excitation readiness and pitch scope.
- Added opt-in Speech Word controls for Keys/HIT/Pulse, signed Speed and Prosody, and bank/articulation status. Preserved Morph modulation through the triggered-word routing and retained legacy mode-dependent trigger/Morph routing for older sounds.
- Added Warps internal carrier selection and Hz, explicit vocoder pre-gain initialization, Freeze/Thaw, and modulator routing from B, loaded/recorded A/B audio or live input1/2. Clarified carrier waveform changes between cross-modulation and vocoder modes.
- Kept Granular reverse sync editable because it reverses grain read speed; documented reset sync’s carrier-only effect. Preserved the existing DSP and saved Sync values.
- Added base-setting grain-density, spectral-response and resonance-limit feedback, empty stored-spectrum status, short-bank grid notes, bank-row parity labels and one-voice Ensemble guidance.
- Explained centered Radial-ripples orbits that produce DC/silence. Added **OFFSET ORBIT** for that base condition: only the selected source’s X offset changes to 0.25; playback and other settings are retained. DSP/defaults remain unchanged.
- Added a sound-engine banner on every Source Editor page and an explicit Activate Expanded action that retains playback state and unfinished edits.
- Corrected Drone Release and Core Pulse Width LFO activity. Modulation context now distinguishes unavailable routes from temporarily saturated or inaudible settings while retaining assignments.
- Added sound format `dual-oscillator/6` with 260 parameters. Formats 1–5 import with legacy vocal routing and defaults for the ten added controls; scene and workspace import use the same migration.
- Extended the required offline gate to 37 suites with every-Expanded-voice context and vocal/routing/compatibility regressions. Native counts, runtime hashes and current CI results belong to the 0.9.0 reports; earlier results remain historical.

# Changes in v0.8.0 — historical

- Appended 12 factory examples: slow wavetable sweep, harmonic tides, stereo breathing, orbit drift, grain cloud, spectral shimmer, wavetable pluck, metallic envelope, scanned string, grain pitch drop, resonant window and interval ensemble. Presets now total 21 Drone and nine Pulse sounds; original indices remain stable.
- Added two assignable ADSR modulation envelopes, Smooth random LFO shape, per-LFO slew, eight independent route bypasses and a master bypass that retains all routing settings.
- Added searchable destinations, active-engine filtering, and modulation range rings with route shortcuts on assigned dials.
- Added durable workspace checkpoints and explicit stopped recovery of unfinished edits and editor selection. The latest edits are journaled on close.
- Added isolated selected-frame audition for draft or committed waveforms without applying edits or moving the sound's scan position.
- Reworked Save Sound to collect scene-only audio and commit staged WAV/JSON bundles atomically, retaining the previous save on failure.
- Added sound format `dual-oscillator/5` with 250 parameters. Formats 1–4 import with their original values and safe defaults for new controls.

# Changes in v0.7.0

- Added two shared LFOs and eight independently assigned routing rows across 132 musical destinations. Each row chooses its source, target and signed amount, while the saved base controls remain editable.
- Added six waveforms, Free Hz and saved-BPM Tempo sync with nine divisions, optional note/HIT/Pulse restart, and read-only output/phase meters driven by actual audio snapshots.
- Added the Global Motion workspace with local authoritative Play/Stop, HIT and Panic, contextual inactive-route explanations and saved settings that survive engine/method changes.
- Made the eight starter waves on each side visible through waveform thumbnails. The strip reflects current custom banks and unfinished drafts, pages banks of up to 32 frames and selects editing frames without moving the audible scan or discarding drafts.
- Added `dual-oscillator/4` with 231 numeric parameters, including 35 new shared-modulation settings. Versions 1–3 import with disabled new routes; version 3 still validates all 196 original fields in the current sound and scenes. Factories retain their v0.6.3 articulation and start with global routes Off.
- Extended sound Undo/Redo, scene capture/morphing and latest-edit handling to shared modulation. Added four new offline suites for global arithmetic, host graph, controller and UI, bringing the release gate to 30 suites.
- Added current main, Global Motion and thumbnail screenshots. Earlier oscillator-type and editing-workflow captures keep their v0.6.3/v0.6.2 labels. Executed native/offline results belong to their matching source hashes and reports.

# Changes in v0.6.3

- Replaced the blanket Drone factory setting with 14 Drone and four Pulse presets. FM envelope recalls 2 Hz; Plaits string + resonator 1.2 Hz; Plaits percussion pair 2.2 Hz; Scanned string 0.8 Hz.
- Kept 04 Sync and pulse and 09 Speech + ring in Drone. The former's “pulse” refers to its oscillator waveform rather than the automatic trigger clock.
- Clarified Drone, Pulse and Keys/MIDI guidance. No factory preset recalls Keys; manually selected modes and modes saved in user sounds, including Keys, remain available.
- Added native screenshots of all nine Expanded methods plus the Coupled and Plaits / Warps engines, with a linked oscillator-type gallery.
- Added full factory-mode and saved-user-mode regression expectations. Execution counts and status belong to the matching native/offline reports and CI run; earlier 0.6.2 results are not reused for a changed controller.

# Changes in v0.6.2

- Put Apply, Apply & Listen, reflected Play/Stop, Revert and material Undo/Redo beside wave and partial editing, with local operation feedback and inactive controls while work is pending.
- Made ordinary material edits retain the prior playback state after successful completion. Apply & Listen and Load & Listen explicitly start the current mix after success; Stop, PANIC and newer transport intentions defeat stale callbacks. Initialization, host material restores and recording leave playback stopped.
- Retained unfinished wave/partial drafts per A/B frame or row across navigation, unrelated commits and host restores. Revert discards the selected draft; sound files continue to contain applied material only.
- Added bounded 16-step material Undo/Redo, retaining source-audio metadata and in-session samples, plus a separate 32-step numeric sound history with 250 ms drag coalescing.
- Added material transaction identity, rollback after a failed native buffer write, timeout/cancellation failure handling and advancing-audio-clock checks around spectral capture.
- Fixed large material sound files being truncated by Max's per-string file-write limit; chunked JSON save/load now preserves the complete sound and Unicode content.
- Fixed fresh saved-source and table loads retaining the decoder buffer's original one-ms allocation. All decode paths now preallocate the validated bounded length before reading, including cache-miss WAV sidecar restoration.
- Clarified the edited frame versus scan position, Expanded editable tables versus Plaits built-in banks, and the scope of whole-bank replacement actions.
- Set all 18 factory presets to Drone; manual Keys/Pulse and saved user sound modes remain available.
- Added focused material UX, transport and sound-history suites. The full gate contains 26 suites; actual execution status is recorded in `verification_release.json`. Native UI and DSP behavior require the corresponding native checks.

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
