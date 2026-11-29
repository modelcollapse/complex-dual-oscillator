# Verification and development

Open `Complex_Dual_Oscillator.maxpat` to use the instrument. Desktop Max includes the Node for Max runtime used by saving; playing needs no separate Python, Node or compiler installation. The commands below rebuild and test the source.

## Current 0.12.0 acceptance

**Verified 0.12.0:** all **47 offline suites** passed with zero blocked suites in 126.035 seconds. The complete native run passed **67 checks across 39 cases**, with **38 real 21-channel captures**, in 287.590 seconds. All **51 runtime files** and **178 checked source hashes** match the tested build. Three original native screenshots and the normal-entrypoint startup observation are separate evidence. Native widget callbacks do not establish a physical mouse or human listening pass.

The offline gate requires **47 suites**, including four additions: sequencer controller/actual-clock graph contracts, sequencer modulation DSP, tactile/Sequence Editor UI and native-fixture analysis. The new Gen clock/core has numerical coverage within the sequencer DSP suite. The completed full native run passed **39 cases, 67 checks and 38 finite 21-channel captures**. The ten-check pilot is a short integration test and never qualifies a release.

```bash
python3 -m pip install -r requirements-test.txt
python3 source/verify_all.py
```

The gate uses Python with NumPy, Node.js and a C++17 compiler with undefined-behavior sanitizer support. `verification_release.json` records status, executed commands and exact source hashes. A failed, blocked, partial or changed-source run is incomplete. Numerical Gen references, deterministic Max mocks and serialized graphs do not launch Max.

Run the four focused additions independently:

```bash
python3 source/verify_sequencer_dsp.py
node source/verify_sequencer_controller.cjs
node source/verify_synth_ui.cjs
node source/verify_native_sequencer.cjs
```

Generate an isolated full fixture only after the exact current offline gate passes:

```bash
python3 source/native_sequencer_fixture.py --directory /tmp/dualosc012-seq-r1 --revision r1 --mode full
```

Use a fresh directory and revision every time. Generation writes files and does not open Max. Open the reported parent via the native UI. The fixture copies the canonical launcher with private aliases, a separate bus/workspace namespace, JavaScript autowatch off and two zero-gain speaker routes. It captures actual sequence and audio signals while Gen DSP owns musical deadlines at the audio sample clock. It never advances steps by directly calling the JavaScript tick/gate-off handlers.

The report file bridge is ordinary on-disk JSON: `native_sequencer_report.json` is written after initialization and each case. Wait for `finished_at`, `cleanup_pending:false`, all planned cases/checks and fresh DSP restoration. The suite closes its Sequence Editor; separately verify that the owned parent was unloaded. Keep the user's workspace/audio backups outside the published fixture and evidence.

Full evidence binds the exact current offline source map, all **51 original runtime files**, transformed fixture files, generator, sequencer spec/body/host, and both acceptance scripts. The executed suite bytes are `native_sequencer_suite.js`, one newline, then `native_sequencer_ui_cases.js`; separate hashes identify both source components. The package rejects a pilot, stale report, missing capture, changed source map or synthetic evidence.

## What the sequencer tests cover

| Layer | Scope |
|---|---|
| Gen audio clock | Actual order, seeded random traversal, lengths 1/7/16, gate width, rest/tie, pitch limits, straight/swing deadlines and all three articulations measured from raw sample positions. |
| Native signal paths | Captured sequence note, active state, host pitch/gate/trigger/velocity, both smoothed lanes, three raw engine pairs, final stereo output before hard speaker mute, and the five Gen boundary/parity/duration/epoch outputs (21 channels total). |
| Lane arithmetic | Each lane independently, signed sums, zero/Off bypass, independence from Global Motion bypass, shared stacking bound, engine/method availability and unchanged bases. |
| Native ownership | MIDI/HOLD/HIT takeover; Stop/restart and Panic; refusal while held/manual, FLUX or asynchronous material import owns transport. |
| Persistence | Actual save worker, 432-field roundtrip, distinct scenes/materials; format-8's 978 old current/scene values plus 318 exact new defaults; stopped workspace recovery and separate Panel/scope selection. |
| Native UI | Production Sequence button/pcontrol, all 64 step widgets/two multisliders, real widget messages, fractional lane values, 192 Perform direct-field readbacks across model remaps, 64 incoming lane-widget readbacks before direct list inputs,16 fractional-Gate roundtrips,64 velocity-boundary readbacks at 1/111/127/0→1, 24 prepared-lane stages/162 native control readbacks across Plaits and Warps, and Panel/Perform navigation with unchanged sound/Undo. |
| Separate observations | Normal unaliased startup, three screenshots and actual user-workspace saved-state comparison. These are outside the 67 assertions. |

Host shutdown deactivates the Gen sequencer before changing base values or its epoch; startup activates it last. The independent DSP regression exercises adverse message interleaving, with the old order as a negative control. Native takeover, Stop/restart and Panic checks must verify that no reset edge leaks into the performed signals.

The UI regression checks source grouping for both Global Motion routes and sequencer lanes, including targets without optional side metadata, negative and zero lane amounts, bypassed assignments and pair-wide destinations. The check preserves the frozen destination metadata and IDs.

The completed native run measured a maximum step-boundary error of 0.5 sample and a short-gate width error of 0.125 sample. The takeover checks found no post-halt gate/trigger leakage. Cleanup closed the Sequence Editor and restored DSP to its prior off state with a fresh native reply in 197 ms.

Musical interval and gate-width evidence comes from captured raw sample boundaries. JavaScript Date/receipt times may bound test orchestration and acquisition bookkeeping, but cannot establish musical deadlines.

Tie holds previous pitch/velocity for the full step without retriggering and ignores its saved Pitch, Velocity and Gate. The native tie/rest case saves Gate 0.25 and checks actual uninterrupted gate continuity to reject an early release.

The prepared-lane check spans Chord OUT/AUX, Speech Voice, Warps Algorithm and Wet dependencies, each through baseline, armed, target Off, Amount 0, disabled and rearmed states. It reads actual Panel/Perform control availability and hints with Global Motion bypassed, both lanes’ step values zero, and playback stopped, then restores all 432 values and the prior view. These 24 stages and 162 readbacks remain within the existing 67-check plan. Eligibility redraws depend on Enabled, destination and zero/nonzero amount changes; a nonzero amount drag or display-only runtime progress must not repaint the rotary controls.

A native widget callback is not a physical mouse-click pass. A finite, nonzero capture establishes signal flow at that setting, not listening quality, all voice/range combinations, sustained CPU or memory growth, latency, underruns, Windows execution or hardware behavior. Display summaries are accepted-state information, not an audio-rate benchmark.

## Historical reports

Version 0.11.0's 43-suite/56-check LFO report, 0.10.0's 214-check Speech report, 0.9.1's selection/mouse report and 0.9.0's every-voice report retain their original hashes and scope. They are regression history, not current 0.12.0 native execution. Retain versioned copies before updating canonical report aliases.

## Workspace recovery and binary64 round-off

Recovery compares current parameter readback with the decoded checkpoint before restoring editor extras. A continuous Max control can return a saved value such as `0.03307086614173224` as `0.03307086614173227`; strict equality previously stopped recovery before drafts, selection and view/volume state could finish restoring.

Only finite, in-range, schema-known continuous current parameters may differ by at most `8 × 2.220446049250313e−16 × max(1, abs(actual), abs(saved))`. Integer/discrete controls remain exact. Scenes and material still use their exact comparisons. Test the small readback difference, missing/unknown/out-of-range/nonfinite values, a meaningful continuous change, a changed discrete selection, and changed scene/material content. Only the tiny valid current-parameter difference should complete recovery, with extras restored and playback stopped. Deterministic recovery tests cover the completion gate; native saved-state comparison must also verify the real recovered workspace.

## What the stress tests cover

| Area | Coverage |
|---|---|
| Gen source syntax | Pass-comparison token ambiguity, embedded/source parity and explicit material-display message selectors. |
| Numerical Expanded DSP | All 81 ordered A/B methods × three profiles × 44.1/48/96 kHz; 729 cases. |
| Rapid DSP changes | 720 seeded method/parameter batches at 2, 5, 10 and 25 ms update periods. |
| DSP boundaries | 90 short/missing-buffer and table-endpoint cases; invalid input containment; valid-buffer bounds. |
| Sustained DSP | Five demanding combinations for ten seconds each at 96 kHz. |
| Controller | Rapid live edits, preset/material races, scene morphing, held-note/gate events, instance isolation and actual main-patch edit routes. |
| Materials and recording | WAV sidecars, transaction failures, late decoder completion, timeout isolation, full and short recording, repeated stop/PANIC, and completed-task cleanup. |
| Material UX | Draft retention by A/B frame/partial; selected Revert; 16-step material Undo/Redo; import policy identity; buffer-write rollback; fresh advancing audio for spectrum capture. |
| Transport UX | Apply preserves prior state; Apply & Listen starts only after successful completion; Stop/PANIC and newer intents defeat stale resume callbacks. Initialization, host restore and recording never resume. |
| Selection Auto Play | 28 deterministic mock groups: accepted GUI selections, active-engine scope, debounce/material settling, Keys HIT with retained pitch/MIDI/HOLD, external-gate ownership, cancellation by Stop/Panic/Off/loads/scene/Undo/newer material work, failures/timeouts/deletion and preference exclusion from saved sounds. |
| Factory modes | All 30 recalls: 21 Drone and nine Pulse; original 18 indices/values retained, including Pulse for 05 at 2 Hz, 08 at 1.2 Hz, 10 at 2.2 Hz and 16 at 0.8 Hz; saved user Keys modes remain intact. |
| Numeric sound history | 32-step history, 250 ms drag coalescing, selective field replay, factory/file/scene baselines, and exclusion of performed MIDI and material bookkeeping. |
| Host and UI | Serialized signal/control routes, parameter contracts, source-specific captions, all 81 Expanded UI combinations, tuner/meter taps and presentation geometry. |
| Shared modulation arithmetic | Four shared LFOs, seven waveforms including Smooth random, slew, two gate-driven ADSRs, saved-BPM division rates/restart, route/master bypass and bounded multi-route sums against the exact delivered Gen source; engine/base-history separation. |
| Shared modulation host | Actual serialized global source/route graph, Coupled/Expanded signal feeds, Plaits/Warps controls, accepted-state proxy buses and actual output/phase snapshot meters. |
| Shared modulation controller/UI | 138 destinations with the original 132 IDs stable; 16 independent amounts and bypasses, /1–/8 imports, strict scene validation, compatibility defaults, destination search/filter remapping, saved selections, Undo/Redo, pending latest edits, silent authoritative queries, context/transport and overlap checks. |
| Every Expanded voice context | All 81 A/B method pairs retain editable reverse sync; base-setting density/response/resonance feedback; unknown/last-observed rate handling; both-side source/grid/spectrum readiness; pair/B pitch scope; explicit engine activation; read-only context polling; centered-Radial detection and OFFSET ORBIT’s selected-X-only edit. |
| Vocal controls and compatibility | 432-field format-9 contract with the frozen 326-field format-8 contract, frozen 282-field format-7 and 260-field format-6 values/IDs, /1–/8 migration and strict /9 validation, Speech word-bank activity and Morph bridge, Warps carrier/modulator/gain wiring, Freeze/Thaw, AUX dependencies and Drone/Core modulation activity. These checks inspect generated graphs and deterministic controller mocks. |
| Speech catalog and browser | All 92 names/order/frame boundaries verified against bundled binary payloads; every named A/B word/scan mapping, hysteresis-safe bank selection, menu/Prev/Next callbacks, full-word gate estimates, base/live labels, active/offline scope, shared mix, cancellation and atomic sound history. |
| Speech phrases | Up to 16 fixed-vocabulary slots; no partial apply on unsupported text; explicit clear-word preparation; cross-bank selection/settling, Loop/extra Gap, queued and mid-word Stop, MIDI/HOLD ownership, retained Undo history and recoverable text drafts. |
| Native fixture contracts | Current 39-case/67-check sequencer plan plus retained historical LFO/Speech fixture-generation checks; isolated buses/workspace, muted speaker routes, production signal taps, native callback routes, source bindings and fresh DSP restoration. Fixture-generation checks do not execute Max. |
| Wave thumbnails | Actual bank/draft rendering data, starter/custom detection, A/B and frame selection, larger-bank paging, retained drafts and material history reflection. |
| Portable save safety | Current and uncached scene-only audio, immutable sidecars, atomic JSON commit, corrupted source rejection, failure injection and preservation of prior saved bundles. |
| Workspace recovery | Isolated session directories, previous-checkpoint discovery, interrupted close journals, debounce, all draft maps including unfinished phrase text, save callbacks, manual stopped recovery and preservation of newer edits; narrow binary64 continuous-current readback acceptance with exact discrete, scene and material rejection. |
| Selected-frame audition | Exact selected side/frame or unfinished drawing, eleven completed mips before playback, three-second completion, unchanged sound/material/history and cancellation of stale preparation or resumes. |
| Modulation indicators | Accepted-state range rings and assignment badges for four bipolar LFOs and two unipolar envelopes, contextual inactivity, six-source aggregation, read-only behavior, matching route/source-page opening and all paged geometry combinations. |

The stress suite checks every output and trace sample, then all History/Data cells after each render call. The historical 0.8.0 run rendered 10,277,392 samples per output channel in 1,595 calls, totaling 137.358185941 simulated seconds at mixed sample rates. Use `verification_stress_dsp.json` for the current executed totals. Wall-clock duration is not a real-time performance measurement. Missing buffers deliberately use guarded reference fallback; those cases do not establish native Gen buffer behavior.

The original coupled core, CV/trigger conditioning, spectral/sample processing and monitor arithmetic also retain their separate numerical checks. The optional historical zero-CV comparison in `verify_core_cv.py` needs a separate v0.2.1 package and is not part of this self-contained gate.

## Evidence boundaries

For 0.12.0, the focused sequencer native checks and all 47 offline suites must bind the current source/runtime hashes. The full four-LFO native run belongs to 0.11.0, full Speech identities to 0.10.0, every-voice native coverage to 0.9.0, and selection/mouse coverage to 0.9.1. Read each report's version, hashes, completed cases and actual status; historical native or CI runs do not cover changed code.

The numerical tests mechanically translate the delivered GenExpr into a restricted C++ reference. Controller tests run the delivered JavaScript with deterministic Max API mocks. Graph checks read the actual `.maxpat` JSON. None of these launches Max or its Gen compiler.

Native Max compilation, external loading, platform UI rendering, decoder timing, real-time CPU deadlines, audio underruns, latency, perceptual quality, alias rejection and ES-8/breakout hardware are not established by this gate. Bounded engine output is not a claim that every mix is unclipped; inspect the final meters and guard count while listening.

The retained UX suites are `node source/verify_material_ux.cjs`, `node source/verify_transport_ux.cjs` and `node source/verify_sound_history.cjs`. Global additions are `python3 source/verify_global_motion.py`, `python3 source/verify_global_motion_host.py`, `node source/verify_global_motion_ui.cjs` and `node source/verify_global_motion_controller.cjs`. Thumbnail checks are included in the material/UI coverage. Spectrum capture checks an advancing native audio clock and allows a 100 ms settling interval before reading stored magnitudes. This is not a dedicated per-capture Gen acknowledgment; verify stored spectra under real DSP as well as mocks.

The five additional 0.8.0 suites can also run individually:

```bash
node source/verify_save_safety.cjs
node source/verify_workspace_paths.cjs
node source/verify_workspace_recovery.cjs
node source/verify_frame_audition.cjs
node source/verify_global_motion_indicators.cjs
```

The two additional 0.9.0 suites can run directly without rebuilding package files:

```bash
node source/verify_expanded_context.cjs
node source/verify_vocal_controls.cjs
```

The vocal suite captures generation in memory. It checks the built routing rather than relying on control counts alone. Neither suite executes the bundled externals; native Speech, vocoder and imported-audio checks remain separate.

The additional 0.9.1 suite can run directly:

```bash
node source/verify_auto_play.cjs
```

Its 28 groups use deterministic Max API mocks. They do not count as native audio execution. The historical focused native Speech checks are separate from this retained suite and historical selection/voice runs; workspace recovery also has its own mocked suite.

The four additional 0.10.0 suites can run directly:

```bash
python3 source/verify_speech_catalog.py
node source/verify_native_speech_browser.cjs
node source/verify_speech_browser.cjs
node source/verify_speech_phrases.cjs
```

The catalog checks encoded payloads in the delivered macOS arm64/x86_64 and Windows x86_64 binaries; this does not execute Windows audio. The browser and phrase suites use deterministic Max mocks. The native fixture contract checks generated isolation, callback routes and acceptance structure; the separate native run executes those cases in Max.

Filesystem tests use temporary isolated workspace roots and do not write the user's normal recovery directory. Mocked recovery/audition tests exercise lifecycle ordering and preservation; they do not establish audible native preview or a successful Max shutdown/relaunch. Native fixtures must isolate their namespace and workspace root too.

## Rebuild generated files

The generators under `source/` are the authoritative editable sources. Run them from the repository root in this order:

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

`source/render_layout_preview.py` regenerates the SVG/PNG approximation of the presentation layout using Pillow. Its default font path is Linux DejaVu Sans; the supplied 0.6.2 previews override `FONT_PATH` with installed macOS Arial and update the renderer's historical title/footer labels. `media/images/preview_manifest.json` records input hashes, selected methods and these rendering overrides. These are illustrations of the main interface, not native Max screenshots or source-editor views. The optional demo renderer in `verify_dsp.py --demo ...` requires SciPy and renders the older coupled core only.

The new nine-method audio set is reproducible separately:

```bash
python3 source/render_audio_examples.py --work-dir /tmp/complex_dual_audio_work
```

This also requires FFmpeg/FFprobe with `libmp3lame`. The delivered MP3s are under `media/audio/`; lossless intermediate WAVs stay in the work directory. `media/audio/manifest.json` records exact parameters, automation, source hashes, encoded-file hashes and decoded measurements. These are dry numerical-reference renders with one fixed gain and endpoint fades, not recordings of the complete native Max host.

## Package a verified release

```bash
python3 source/package_release.py
```

This verifies that the checked code has not changed, writes `package_manifest.json`, builds the versioned archive under `dist/`, verifies each archived file against its SHA-256 digest, and writes `dist/SHA256SUMS.txt`. The archive excludes `dist/`, caches, local Git metadata and personal sound/recording folders. Original binary contents, credits and notices are retained.

Packaging compares the entire current source-hash map with the verified map, including the dependency manifest, parsed build contract and CI workflow. It also rechecks the bundled third-party hashes. Adding, removing or changing a checked source file requires running the gate again.

On a Mac where the system refuses to load `libclang_rt.ubsan_osx_dynamic.dylib` with `Sanitizer load violates platform policy`, the gate records DSP stress as environment-blocked and continues the other suites. This is an incomplete gate, not a passing stress result. The 0.12.0 release requires all 47 suites; native evidence cannot turn an unexecuted or failing offline suite into a pass. Any explicitly supported packaging exception must state the incomplete result and match that version’s source hashes.

`verification_native_sequencer.json` must bind the complete 0.12.0 native plan to the delivered runtime/suite/fixture hashes; `verification_native_ux.json` must match byte for byte. The packager requires all 39 cases/67 assertions, 38 real 21-channel captures, all 51 runtime-file bindings, three original JPEGs with `manifest_v012.json`, and the separate normal-entrypoint report. Image bytes, runtime/report hashes and separate visual observations are checked independently. A partial run is rejected. The 0.11.0 LFO report and two-image `manifest_v011.json`, 0.10.0 Speech report `verification_native_speech_browser_v010.json` and three-image `manifest_v010.json` retain historical scope, alongside earlier Auto Play/mouse and every-voice artifacts.

The historical 0.9.0 fixture generator is `source/native_voice_fixture.py`; its suite enumerated A/B voices and play modes, read native controls and captured guarded stereo before fixture-only zero-gain speaker routes. Captured output establishes only the cases actually recorded in its report. It does not establish perceptual quality, every parameter combination, hardware inputs or visual layout. Earlier fix4/Drone/0.8.0 reports remain historical evidence for their recorded hashes.

Historical 0.9.0 native Radial-ripples sound cases explicitly used the visible **OFFSET ORBIT** action before audition and verified that only selected X changes to 0.25 while playback intent is retained. The unchanged centered base orbit can produce only DC/silence. Spectral Hold/Stored cases first analyzed/captured source audio; sample-based cases received deterministic loaded material. A passing case with these preconditions is not a claim that every untouched setting is audible.

## First native checks

1. Extract the full package and open `Complex_Dual_Oscillator.maxpat`. Check the Max Console for missing objects and compilation errors.
2. Select your audio device. Startup is Expanded, the wavetable/sine sound, PLAY off, AUTO PLAY on and master at −18 dB. Wait for initialization. A changed engine/waveform/model or explicit factory selection should start after acceptance; Keys should get one HIT without changing pitch/MIDI/HOLD; triggered Speech words use a duration-aware gate. Turn AUTO PLAY off to test silent selections. Turning it on alone must not play, and Off must not stop current playback. Stop/Panic/Off during pending selection/material work must prevent a late start. Loading a saved sound must never start stopped playback; workspace recovery must stay stopped. Offline Expanded edits must not start another engine.
3. Recall all 30 factory presets and compare with the [original factory-mode table](README.md#starting-sounds) and [new examples](README.md#new-factory-examples): 21 Drone and nine Pulse in total. Check that 04 Sync and pulse and 09 Speech + ring stay in Drone. Select Keys/MIDI manually, test notes and HOLD/HIT, save that user sound and reload it; its mode must remain Keys. Then try every source method, direct editor button and engine button, checking the visible captions and main tuner/meters.
4. Choose Clean coupled pair, set NOTE to 69 and tuner Source A. At A4 reference 440 Hz, check the measured source near 440 Hz/A4 and zero cents.
5. Make rapid A/B method changes and play MIDI through a preset transition. Confirm the most recent accepted edits and held pitch survive.
6. Draw a wave and edit a partial. Navigate A/B, frames and rows before applying; confirm drafts survive. Apply from playing and stopped states, then Apply & Listen. Stop or PANIC while updating; confirm playback stays stopped. Compare the edited frame with the reported scan position.
7. Undo/Redo committed waves, partials, imports, source audio and spectra. Check that Revert affects only the selected draft. Drag a sound knob, then use UNDO SOUND/REDO; confirm one drag is one history entry and performed MIDI is not replayed.
8. Record a short take; STOP REC and PANIC must leave playback stopped. Capture spectra with audio running, and stop audio during another capture to verify failure without restart. Save applied material and scenes, move the JSON with its WAV sidecars, and reload. Confirm host material restores keep dirty drafts but do not resume playback.
9. Open GLOBAL MOTION. Route LFO 1 to two destinations with different amounts, add LFO 2–4 and envelope routes across both route pages, test Smooth random/slew, saved-BPM divisions/restart, note/HIT/Pulse envelopes, engine/method availability, sound Undo/Redo and save/reload. Test search and filtering without changing saved destinations, per-row ON and global bypass, then click a knob's assignment badge to reveal the matching route page/source bank. Switch both LFO banks and route pages without changing sound/history or stopping hidden assignments. Confirm moving output/phase bars come from DSP snapshots and base controls stay unchanged.
10. Click waveform thumbnails across both sides and more than eight frames. Confirm starter/custom captions, draft markers, selected-frame reflection and retained audible Position.
11. Audition a dirty frame on each side while another frame is scanning, including an inactive Expanded engine or a non-Wavetable method. Confirm exact-frame preview, unchanged applied banks/base controls/history, normal three-second restoration, and that Stop/PANIC during preparation or playback prevents restart.
12. Save a workspace containing several unapplied A/B wave and partial drafts plus captured scenes with different source audio. Close and reopen the isolated test instance; defaults must not overwrite the previous checkpoint. Recover manually and check applied sound, every wave/partial draft, unfinished phrase text, selection and stopped playback. Repeat with a pending close journal and with a failed current-workspace preservation save.
13. Check CPU/audio stability at the buffer size and sample rate you intend to use. Test optional FLUX/ES-8 calibration only with the actual hardware available.
14. On both Plaits sides, exercise Speech vowels/phonemes and all five named word banks in Drone, Keys and Pulse. Test Prev/Next wrap, nearby HIT/shared PLAY MIX and actual mouse interaction. Compare Word controls/Legacy, signed Speed, Prosody 0 flat/+1 natural/−1 inverted, base/live motion labels and LPG colour/decay activity. Build a two-bank phrase, test clear-word preparation/Undo, extra Gap, Loop, Stop before/mid-word, MIDI/HOLD interruption and unsupported draft retention. In Warps, test each internal carrier, Freeze/Thaw and B/file/live modulators after restore.
15. In Expanded, retain Reverse Sync while B is Granular, then switch methods and compare its travel effect and enabled control. Check base-setting caps, short-grid/empty-spectrum feedback and Activate Expanded retaining drafts while following the AUTO PLAY preference. For Radial ripples at X=Y=0,Y/X=1, compare the centered base with OFFSET ORBIT; only selected X should become 0.25, without starting playback or changing engine.

Report the operating system, Max version, sample rate, vector size, selected methods and a short repeatable sequence with any failure.
