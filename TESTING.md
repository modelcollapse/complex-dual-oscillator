# Verification and development

The ready-to-open instrument is `Complex_Dual_Oscillator.maxpat`. Desktop Max includes the Node for Max runtime used by saving; no separate Node installation, Python or compiler is needed to play it. The tools below are for rebuilding and checking the source.

## Run the automated gate

The offline gate uses Python 3.12, NumPy, Node.js 22 and a C++17 compiler with undefined-behavior sanitizer support. It has been exercised on Linux with g++. GitHub Actions runs the same command on Ubuntu 24.04.

```bash
python3 -m pip install -r requirements-test.txt
python3 source/verify_all.py
```

The revised v0.11.0 recovery runtime passed **43/43 suites with no blocked suites** in 108.993 seconds. The runner validates bundled dependency hashes and parses the patch JSON. It fails on a failed suite or a code change during the run. `verification_release.json` records the actual executed count, status, commands, durations and hashes. Coverage descriptions do not substitute for execution reports; detailed `verification_*.json` files retain assertions and measurements.

The fresh current native LFO run passed **56 assertions across 43 cases**, with **44 signal captures**. Its canonical report is [verification_native_lfo_expansion.json](verification_native_lfo_expansion.json), with a byte-identical `verification_native_ux.json` alias. Two original native screenshot observations are recorded separately in `manifest_v011.json`; both captures have playback stopped and DSP off. The [CI workflow](https://github.com/modelcollapse/complex-dual-oscillator/actions/workflows/verify.yml), [offline report](verification_release.json) and [native scope](NATIVE_CHECKS.md) identify actual execution and source bindings.

The focused native run covers four independent sources, seven shapes, tempo sync, restart/slew, retained envelopes, all 16 routes, bypass/stacking, three engine paths, persistence, actual paging/source-menu callbacks and fresh DSP restoration. It observes production signal taps in an isolated muted fixture. Native callbacks do not establish a full-app physical mouse-click pass, human listening or real-time CPU deadlines.

The 0.10.0 Speech run is historical: **214 assertions across 114 cases**, including 96 word captures, retained in [verification_native_speech_browser_v010.json](verification_native_speech_browser_v010.json). It compared production Speech features with expected-word and adjacent wrong-word external instances, covering 92 fixed identities across A/B plus four endpoint repeats. Its [CI](https://github.com/modelcollapse/complex-dual-oscillator/actions/runs/46215775246) and runtime hashes belong to 0.10.0, not the changed current runtime.

The 0.9.1 run of 210 unattended assertions across 73 cases, with six separate derived mouse-state checks, is historical: [report](verification_native_autoplay_v091.json), [mouse artifacts and protocol distinction](NATIVE_CHECKS.md#historical-native-record--091), [CI](https://github.com/modelcollapse/complex-dual-oscillator/actions/runs/46209490559). Historical 0.9.0 passed 37 offline suites and 847 native checks, including 258 A/B/play-mode voice cases and all 30 factories: [native record](verification_native_voices_v090.json), [CI](https://github.com/modelcollapse/complex-dual-oscillator/actions/runs/46173947717). Those runs do not cover the changed 0.11.0 controller.

The historical 0.8.0 release passed 35 offline suites and 99 native checks. Version 0.7.0 passed 51 native checks and five separate visual observations; its local gate passed 29/30 with a macOS UBSan loader block. Retained reports and screenshot manifests identify their original versions and source hashes.

## Current runtime evidence

The native run binds the current 150-source offline snapshot and all 43 delivered runtime files, including the revised workspace recovery code. The screenshot manifest binds its original image bytes to that same runtime and native report. Rebuilding or changing checked source requires refreshed verification before publication.

The native fixture restored its initial DSP state from 0 back to 0 with a fresh reply after 111 ms, and observed the owned Global Motion window closed after 111 ms. Screenshot observations are separate from those automated checks. A partial run or a report from changed runtime hashes is rejected.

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
| Vocal controls and compatibility | 326-field format-8 contract, frozen 282-field format-7 and 260-field format-6 values/IDs, /1–/7 migration and strict /8 validation, Speech word-bank activity and Morph bridge, Warps carrier/modulator/gain wiring, Freeze/Thaw, AUX dependencies and Drone/Core modulation activity. These checks inspect generated graphs and deterministic controller mocks. |
| Speech catalog and browser | All 92 names/order/frame boundaries verified against bundled binary payloads; every named A/B word/scan mapping, hysteresis-safe bank selection, menu/Prev/Next callbacks, full-word gate estimates, base/live labels, active/offline scope, shared mix, cancellation and atomic sound history. |
| Speech phrases | Up to 16 fixed-vocabulary slots; no partial apply on unsupported text; explicit clear-word preparation; cross-bank selection/settling, Loop/extra Gap, queued and mid-word Stop, MIDI/HOLD ownership, retained Undo history and recoverable text drafts. |
| Native fixture contracts | Current 43-case/56-assertion LFO plan plus retained Speech fixture-generation checks; isolated buses/workspace, muted speaker routes, production signal taps, native callback routes, source bindings and fresh DSP restoration. Fixture-generation checks do not execute Max. |
| Wave thumbnails | Actual bank/draft rendering data, starter/custom detection, A/B and frame selection, larger-bank paging, retained drafts and material history reflection. |
| Portable save safety | Current and uncached scene-only audio, immutable sidecars, atomic JSON commit, corrupted source rejection, failure injection and preservation of prior saved bundles. |
| Workspace recovery | Isolated session directories, previous-checkpoint discovery, interrupted close journals, debounce, all draft maps including unfinished phrase text, save callbacks, manual stopped recovery and preservation of newer edits; narrow binary64 continuous-current readback acceptance with exact discrete, scene and material rejection. |
| Selected-frame audition | Exact selected side/frame or unfinished drawing, eleven completed mips before playback, three-second completion, unchanged sound/material/history and cancellation of stale preparation or resumes. |
| Modulation indicators | Accepted-state range rings and assignment badges for four bipolar LFOs and two unipolar envelopes, contextual inactivity, six-source aggregation, read-only behavior, matching route/source-page opening and all paged geometry combinations. |

The stress suite checks every output and trace sample, then all History/Data cells after each render call. The historical 0.8.0 run rendered 10,277,392 samples per output channel in 1,595 calls, totaling 137.358185941 simulated seconds at mixed sample rates. Use `verification_stress_dsp.json` for the current executed totals. Wall-clock duration is not a real-time performance measurement. Missing buffers deliberately use guarded reference fallback; those cases do not establish native Gen buffer behavior.

The original coupled core, CV/trigger conditioning, spectral/sample processing and monitor arithmetic also retain their separate numerical checks. The optional historical zero-CV comparison in `verify_core_cv.py` needs a separate v0.2.1 package and is not part of this self-contained gate.

## Evidence boundaries

For 0.11.0, the LFO expansion and retained voice, Speech/phrase, Auto Play, compatibility, recovery and modulation checks must come from reports matching the current runtime hashes. The full Speech identity run belongs to 0.10.0. The full every-voice native run belongs to 0.9.0, and the selection/mouse run belongs to 0.9.1. Read each report’s version, hashes, completed cases and actual status; a prior native or CI run does not cover changed code.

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

Its 28 groups use deterministic Max API mocks. They do not count as native audio execution. Current focused native Speech checks are separate from this retained suite and historical selection/voice runs; workspace recovery also has its own mocked suite.

The four additional 0.10.0 suites can run directly:

```bash
python3 source/verify_speech_catalog.py
node source/verify_native_speech_browser.cjs
node source/verify_speech_browser.cjs
node source/verify_speech_phrases.cjs
```

The catalog checks encoded payloads in the delivered macOS arm64/x86_64 and Windows x86_64 binaries; this does not execute Windows audio. The browser and phrase suites use deterministic Max mocks. The native fixture contract checks generated isolation, callback routes and acceptance structure; the separate native run executes those cases in Max.

Filesystem tests use temporary isolated workspace roots and do not write the user's normal recovery directory. Mocked recovery/audition tests exercise lifecycle ordering and preservation; they do not establish audible native preview or a successful Max shutdown/relaunch. Native fixtures must isolate their namespace and workspace root too.

## Current native fixture

Generate a fresh isolated acceptance fixture after rebuilding and passing the offline gate:

```bash
python3 source/native_lfo_expansion_fixture.py --directory /tmp/dualosc011-lfo-r1 --revision r1
```

Use a new directory and revision for every attempt. The generator does not launch Max. Open only its reported fixture through the native UI, keep its speaker routes muted, and close it after verification. Read [NATIVE_CHECKS.md](NATIVE_CHECKS.md) for the complete plan and report boundaries. Preserve and verify the user's workspace/audio before replacing an instrument or restarting Max.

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
python3 source/build_expanded_host.py
python3 source/build_expanded_performance.py
python3 source/build_global_motion.py
python3 source/global_motion_indicators.py
python3 source/build_monitor.py
python3 source/build_speech_phrases.py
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

On a Mac where the system refuses to load `libclang_rt.ubsan_osx_dynamic.dylib` with `Sanitizer load violates platform policy`, the gate records DSP stress as environment-blocked and continues the other suites. This is an incomplete gate, not a passing stress result. The normal 0.11.0 release requires all 43 suites; native evidence cannot turn an unexecuted or failing offline suite into a pass. Any explicitly supported packaging exception must state the incomplete result and match that version’s source hashes.

`verification_native_lfo_expansion.json` binds the complete current native plan to the delivered runtime/suite/fixture hashes; `verification_native_ux.json` must match byte for byte. The packager requires all 43 cases/56 assertions, the two Global Motion captures and `manifest_v011.json`. Image bytes, runtime/report hashes and separate visual observations are checked independently. A partial run is rejected. The 0.10.0 Speech report `verification_native_speech_browser_v010.json` and three-image `manifest_v010.json` retain historical scope, alongside earlier Auto Play/mouse and every-voice artifacts.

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
