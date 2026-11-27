# Native Max checks — 0.7.0

Version 0.7.0 passed **51 automated native checks in Max 9.2.1 on macOS**. **Five additional observed visual checks** are recorded separately under `visual_checks`; they are not added to the 51-check automated count. [verification_native_ux.json](verification_native_ux.json) records the executed checks, fixture scope and matching runtime hashes, including the new main, Global Motion/LFO, editor and thumbnail files. Earlier v0.6.3's 32-check report covers its earlier runtime.

The three current unmodified JPEG captures and their hashes, dimensions, playback states and runtime bindings are recorded in [manifest_v070.json](media/images/screenshots/manifest_v070.json). The Global Motion screenshot shows three independent amounts with actual DSP running; the thumbnail and main captures show stopped transport. All three use the fixture's zero-gain speaker routes. They document visible states, separately from audio and performance evidence.

## Global Motion evidence

The native fixture confirmed that factory sounds leave all eight new routes Off, an authoritative panel query does not start playback, and multiple destinations accept separate signed amounts without changing the saved base knobs. It recorded all six LFO waveforms against their actual DSP phases, verified quarter-note cycles at 120 BPM and checked actual output/phase meter reflection.

The Coupled, Plaits/Warps and Expanded engines each produced nonzero guarded audio with simultaneous shared routes. Native `/4` save/load retained the full route matrix and separate amounts; a `/3` Keys/MIDI user sound retained its mode and acquired disabled new routes. Read the report for the exact settings and measurements. These checks do not enumerate every combination in the 132-destination catalog. Additional installation checks below include phase restart, inactive-route handling and longer listening/CPU runs.

## Waveform thumbnail evidence

Native checks confirmed eight distinct starter frames on each side and thumbnail selection that preserves unfinished edits and the base audible Position. A separate observed click selected frame 3 and its rendered waveform while the base scan remained 0.0 and transport stayed stopped.

The strip draws actual bank/draft data. Starter labeling requires equality with the initial eight waves; changed/imported committed material shows Custom bank. Check draft markers, A/B selection, larger-bank paging, selected Revert and material Undo/Redo as part of the installation sequence. Thumbnail states and audio behavior have separate assertions.

## Retained articulation and editing checks

All 18 native factory recalls retained the expected **14 Drone** and **4 Pulse** defaults, without autoplay or a factory Keys default. The four Pulse sounds are:

| Pulse preset | Expected rate |
|---|---|
| 05 FM envelope | 2 Hz |
| 08 Plaits — string + resonator | 1.2 Hz |
| 10 Plaits — percussion pair | 2.2 Hz |
| 16 Scanned string | 0.8 Hz |

Startup is preset 11, Expanded, Drone, playback stopped and master at −18 dB. Manual MIDI/HOLD/HIT and saved Keys/MIDI modes remain available. New Global Motion routes start Off.

The editing checks cover per-frame/per-partial draft retention, Apply from stopped and playing states, Apply & Listen after successful buffer replacement, Stop/PANIC cancellation, material Undo/Redo, numeric sound Undo and reflected local playback. Large sound JSON, fresh WAV sidecars, full bounded source decoding and requested wavetable import frames retain their own executed checks.

A test-only bus namespace and zero-gain speaker routes isolate a verification fixture from a personal session. Captured guarded output establishes native signal flow within that scope. It does not establish perceptual quality, every third-party model, latency, sustained real-time CPU deadlines, ES-8 hardware behavior or concurrent production instances. Screenshots show interface states separately from audio verification.

## Offline verification

The local v0.7.0 run passed **29 of 30 offline suites**, with the single UBSan environment block described below. [verification_release.json](verification_release.json) gives the actual status, commands and matching source hashes. New suites cover global LFO/routing arithmetic, the shared host graph, Global Motion UI proxies and sound/controller migration.

On a Mac that rejects Apple's UBSan runtime with `Sanitizer load violates platform policy`, DSP stress cannot begin. The narrow packaging exception requires **29 of 30 suites passed**, that exact single environment block, current native evidence and matching source maps. [verification_stress_dsp.json](verification_stress_dsp.json) must disclose zero instrumented cases in that blocked run. Linked CI runs have their own platform and result. [TESTING.md](TESTING.md) describes the evidence boundaries.

## Check your installation

1. Apply and save work in an older copy before closing it. Drafts and Undo/Redo histories belong to the open instance. Extract the complete [0.7.0 ZIP](https://github.com/modelcollapse/complex-dual-oscillator/releases/download/v0.7.0/Complex_Dual_Oscillator_v0_7_0.zip) and open `Complex_Dual_Oscillator.maxpat`; confirm v0.7.0 in the main window. Keep companion files together and use one active top-level copy.
2. Check the Max Console for fresh missing-object or compiler errors. Wait for material initialization, select your output device and press PLAY. Startup should be Expanded, factory 11, Drone and master −18 dB, with playback initially stopped.
3. Open GLOBAL MOTION. Route one source to two audible destinations with different signed amounts. Add another source, try Tempo sync at a known BPM and test phase restart. Change engine/method and confirm inactive routes retain settings. Compare the meter with the actual movement.
4. Recall the factory sounds and compare their modes/rates with the table above. Confirm the new global rows are Off. Select Keys/MIDI manually, use notes and HOLD/HIT, save/reload, and confirm the selected mode and routes survive.
5. Open EDIT WAVES. Inspect eight starter thumbnails, draw a draft and navigate frames/A/B. Check its marker and retained drawing, then apply, Undo/Redo and Revert. Thumbnail selection must not change the audible scan.
6. Test Apply and Apply & Listen from stopped/playing states. Stop or PANIC during an update; playback should remain stopped after completion. Save applied material and scenes with their WAV sidecars and reload in a fresh instance. Unfinished drafts and histories are not stored in sound files.
7. Check CPU/audio stability at your intended sample rate and vector size, and optional FLUX/ES-8 hardware only with the actual device connected. These installation checks extend beyond the recorded fixture.

For failures, report the operating system, Max version, sample rate/vector size, selected methods, first fresh console error and a short repeatable sequence. A screenshot locates a control; compiler and audio checks still need their corresponding evidence.

## Earlier native repair

The historical [fix4 notes](FIX4_NOTES.md) explain the confirmed Gen `<p` comparison-token ambiguity behind `variable w is not defined`, branch-variable initialization and multislider `setlist`/float-display repairs. Those corrections remain included. Older [native fix4](verification_native_fix4.json) and [Drone-default](verification_drone_defaults.json) reports retain evidence for their recorded versions and hashes.
