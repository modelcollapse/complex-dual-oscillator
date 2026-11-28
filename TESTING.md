# Verification and development

The ready-to-open instrument is `Complex_Dual_Oscillator.maxpat`. Desktop Max includes the Node for Max runtime used by saving; no separate Node installation, Python or compiler is needed to play it. The tools below are for rebuilding and checking the source.

## Run the automated gate

The offline gate uses Python 3.12, NumPy, Node.js 22 and a C++17 compiler with undefined-behavior sanitizer support. It has been exercised on Linux with g++. GitHub Actions runs the same command on Ubuntu 24.04.

```bash
python3 -m pip install -r requirements-test.txt
python3 source/verify_all.py
```

The v0.8.0 runner executes 35 suites, validates bundled dependency hashes and parses the patch JSON; each run records its actual executed count. It fails on a failed suite or a code change during the run. `verification_release.json` records the actual run status, commands, durations and hashes of checked source. Coverage descriptions below are not substitutes for the execution reports. The more detailed `verification_*.json` files retain individual assertions and measurements; controller reports are under `source/`.

The final 0.8.0 local gate passed **35 of 35 suites** in 94.457 seconds, including the instrumented DSP stress run. The guarded-preview commit also passed [GitHub Actions run 46096155912](https://github.com/modelcollapse/complex-dual-oscillator/actions/runs/46096155912). Separately, [99 native Max checks](NATIVE_CHECKS.md) passed on the current isolated R3 fixture and additional Keys/HOLD-off preview helper. The final package does not need the environment-block exception described below.

Historical version 0.7.0 passed **51 automated native Max checks** with **five separately recorded observed visual checks**. Its local macOS offline run passed **29 of 30 suites**; DSP stress was blocked before execution by macOS UBSan policy. Those results do not cover changed 0.8.0 files. Read the version and matching runtime hashes in `verification_native_ux.json`, `verification_release.json` and `verification_stress_dsp.json` for current evidence. Linked CI runs have their own platform and result; earlier v0.6.3 totals cover earlier hashes. The retained 0.7.0 native JPEGs have a separate `media/images/screenshots/manifest_v070.json` recording their visible states and source bindings.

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
| Factory modes | All 30 recalls: 21 Drone and nine Pulse; original 18 indices/values retained, including Pulse for 05 at 2 Hz, 08 at 1.2 Hz, 10 at 2.2 Hz and 16 at 0.8 Hz; saved user Keys modes remain intact. |
| Numeric sound history | 32-step history, 250 ms drag coalescing, selective field replay, factory/file/scene baselines, and exclusion of performed MIDI and material bookkeeping. |
| Host and UI | Serialized signal/control routes, parameter contracts, source-specific captions, all 81 Expanded UI combinations, tuner/meter taps and presentation geometry. |
| Shared modulation arithmetic | Two shared LFOs, seven waveforms including Smooth random, slew, two gate-driven ADSRs, saved-BPM division rates/restart, route/master bypass and bounded multi-route sums against the exact delivered Gen source; engine/base-history separation. |
| Shared modulation host | Actual serialized global source/route graph, Coupled/Expanded signal feeds, Plaits/Warps controls, accepted-state proxy buses and actual output/phase snapshot meters. |
| Shared modulation controller/UI | Eight independent amounts and bypasses, /1–/5 imports, strict scene validation, compatibility defaults, destination search/filter remapping, saved selections, Undo/Redo, pending latest edits, silent authoritative queries, context/transport and overlap checks. |
| Wave thumbnails | Actual bank/draft rendering data, starter/custom detection, A/B and frame selection, larger-bank paging, retained drafts and material history reflection. |
| Portable save safety | Current and uncached scene-only audio, immutable sidecars, atomic JSON commit, corrupted source rejection, failure injection and preservation of prior saved bundles. |
| Workspace recovery | Isolated session directories, previous-checkpoint discovery, interrupted close journals, debounce, all draft maps, save callbacks, manual stopped recovery and preservation of newer edits. |
| Selected-frame audition | Exact selected side/frame or unfinished drawing, eleven completed mips before playback, three-second completion, unchanged sound/material/history and cancellation of stale preparation or resumes. |
| Modulation indicators | Accepted-state range rings and assignment badges, contextual inactivity, read-only behavior, route opening and page visibility. |

The DSP stress run renders 10,277,392 samples per output channel in 1,595 calls, totaling 137.358185941 seconds at the mixed sample rates. This is simulated audio duration. Its wall-clock duration is not a real-time performance measurement. The reference checks every output and trace sample, then all History/Data cells after each render call. Missing buffers deliberately use guarded reference fallback; those cases do not establish native Gen buffer behavior.

The original coupled core, CV/trigger conditioning, spectral/sample processing and monitor arithmetic also retain their separate numerical checks. The optional historical zero-CV comparison in `verify_core_cv.py` needs a separate v0.2.1 package and is not part of this self-contained gate.

## Evidence boundaries

For 0.8.0, recovery, audition, portable saving, envelopes and modulation UX results must come from reports matching the new runtime hashes. Earlier 0.7.0, 0.6.3 and 0.6.2 totals are historical after runtime changes. Read the version, hashes, executed checks and actual status in each report; do not infer that a previous native or CI run covers a changed controller.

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
python3 source/build_controller.py
python3 source/build_expanded_host.py
python3 source/build_expanded_performance.py
python3 source/build_global_motion.py
python3 source/global_motion_indicators.py
python3 source/build_monitor.py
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

On a Mac where the system refuses to load `libclang_rt.ubsan_osx_dynamic.dylib` with `Sanitizer load violates platform policy`, the gate records DSP stress as environment-blocked and continues the remaining suites. Packaging normally requires every suite to pass. The explicit `python3 source/package_release.py --allow-environment-blocked` exception accepts only that single loader block with exactly 34 of the 35 suites passed, matching source hashes and current v0.8.0 hash-bound native UX evidence. Its manifest says the offline gate is incomplete and that zero UBSan stress cases ran. It cannot authorize packaging another test failure.

`verification_native_ux.json`, when supplied, binds the native fixture's tested runtime copies to delivered hashes, including the new Global Motion, LFO and thumbnail runtime files. The manifest imports its precise scope and check count. Captured guarded output with a zero-gain speaker route is evidence of native signal flow, not perceptual listening, plugin-model coverage, hardware validation or visual-layout review. Earlier fix4/drone reports remain historical evidence for their recorded hashes.

## First native checks

1. Extract the full package and open `Complex_Dual_Oscillator.maxpat`. Check the Max Console for missing objects and compilation errors.
2. Select your audio device. Startup is Expanded, the wavetable/sine sound, PLAY off and master at −18 dB. Wait for initialization, then press PLAY.
3. Recall all 30 factory presets and compare with the [original factory-mode table](README.md#starting-sounds) and [new examples](README.md#new-factory-examples): 21 Drone and nine Pulse in total. Check that 04 Sync and pulse and 09 Speech + ring stay in Drone. Select Keys/MIDI manually, test notes and HOLD/HIT, save that user sound and reload it; its mode must remain Keys. Then try every source method, direct editor button and engine button, checking the visible captions and main tuner/meters.
4. Choose Clean coupled pair, set NOTE to 69 and tuner Source A. At A4 reference 440 Hz, check the measured source near 440 Hz/A4 and zero cents.
5. Make rapid A/B method changes and play MIDI through a preset transition. Confirm the most recent accepted edits and held pitch survive.
6. Draw a wave and edit a partial. Navigate A/B, frames and rows before applying; confirm drafts survive. Apply from playing and stopped states, then Apply & Listen. Stop or PANIC while updating; confirm playback stays stopped. Compare the edited frame with the reported scan position.
7. Undo/Redo committed waves, partials, imports, source audio and spectra. Check that Revert affects only the selected draft. Drag a sound knob, then use UNDO SOUND/REDO; confirm one drag is one history entry and performed MIDI is not replayed.
8. Record a short take; STOP REC and PANIC must leave playback stopped. Capture spectra with audio running, and stop audio during another capture to verify failure without restart. Save applied material and scenes, move the JSON with its WAV sidecars, and reload. Confirm host material restores keep dirty drafts but do not resume playback.
9. Open GLOBAL MOTION. Route LFO 1 to two destinations with different amounts, add LFO 2 and envelope routes, test Smooth random/slew, saved-BPM divisions/restart, note/HIT/Pulse envelopes, engine/method availability, sound Undo/Redo and save/reload. Test search and filtering without changing saved destinations, per-row ON and global bypass, then click a knob's assignment badge. Confirm moving output/phase bars come from DSP snapshots and base controls stay unchanged.
10. Click waveform thumbnails across both sides and more than eight frames. Confirm starter/custom captions, draft markers, selected-frame reflection and retained audible Position.
11. Audition a dirty frame on each side while another frame is scanning, including an inactive Expanded engine or a non-Wavetable method. Confirm exact-frame preview, unchanged applied banks/base controls/history, normal three-second restoration, and that Stop/PANIC during preparation or playback prevents restart.
12. Save a workspace containing several unapplied A/B wave and partial drafts plus captured scenes with different source audio. Close and reopen the isolated test instance; defaults must not overwrite the previous checkpoint. Recover manually and check applied sound, every draft, selection and stopped playback. Repeat with a pending close journal and with a failed current-workspace preservation save.
13. Check CPU/audio stability at the buffer size and sample rate you intend to use. Test optional FLUX/ES-8 calibration only with the actual hardware available.

Report the operating system, Max version, sample rate, vector size, selected methods and a short repeatable sequence with any failure.
