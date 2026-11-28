# Native Max checks — 0.8.0

The current 0.8.0 native run is still in progress. Its final status, check count and delivered-runtime bindings will be recorded in [verification_native_ux.json](verification_native_ux.json) before release. An earlier passed report is retained separately as [verification_native_ux_v070.json](verification_native_ux_v070.json); it covers 0.7.0 and does not verify changed 0.8.0 files.

## Current verification scope

The isolated Max fixture exercises native material editing, transport cancellation, large portable sound saves and fresh source decoding; factory articulation; all seven LFO waveforms and synchronized rates; simultaneous global routes in each engine; the two assignable envelopes and route/master bypass; selected-draft frame preview; and explicit stopped workspace recovery. Individual assertions and measurements, rather than a feature list, determine what the final report establishes.

The fixture uses its own bus namespace, temporary workspace directory and zero-gain speaker routes. Its guarded audio captures can establish native signal flow and bounded values. They do not establish perceptual quality, every destination/model combination, sustained CPU deadlines, latency, hardware behavior or concurrent production sessions. The manual recovery fixture creates another isolated session directory and restores through the actual sound loader; a full application crash/relaunch is a separate boundary.

## Interface evidence

Current 0.8.0 captures are planned for the Global Motion panel, wave editor with audition/recovery controls, and main playing surface. Their files, dimensions, playback states, source bindings and observed interactions will be recorded in `media/images/screenshots/manifest_v080.json`. Screenshots document visible states separately from automated audio/control assertions. Earlier [0.7.0 captures](media/images/screenshots/manifest_v070.json) and the [oscillator-type gallery](media/images/screenshots/OSCILLATOR_TYPES.md) retain their original versions and hashes.

## What to check in the new workflows

**Global Motion:** The panel offers two LFOs and two assignable ADSRs, with eight signed routing amounts. Search and engine filtering must preserve existing saved destinations; a row's ON switch and global bypass must retain its settings. Knob range rings and assignment badges are read-only views of accepted settings. New factories 19–30 demonstrate assignments; the original 18 retain global routes Off. Envelope gates follow note / HIT / Pulse, and Drone holds the gate at Sustain after its attack/decay.

**Frame audition:** AUDITION FRAME hears the selected unfinished drawing, or its applied frame when no draft exists, for three seconds. Its isolated path bypasses the normal bank scan and source/engine choice without applying a draft, changing the saved sound or adding history. Completion restores the prior transport state. Stop, PANIC and newer sound/material operations cancel preview work and prevent stale playback restarts.

**Workspace recovery:** SAVE WORKSPACE includes applied sound, scenes and source audio, all wave/partial draft maps, and editor/display selection. Changes also checkpoint automatically after edits settle. A fresh instance must leave the prior checkpoint available rather than save defaults over it. RECOVER WORKSPACE preserves current edits first, restores the earlier checkpoint explicitly and leaves playback stopped. Sound presets still contain applied material only; neither file type restores Undo/Redo history. Close journals and failure-injected disk transactions also have separate filesystem tests.

## Offline verification

The local 0.8.0 run records **34 of 35 suites passed**, with DSP stress blocked before execution by the macOS UBSan loader policy. [verification_release.json](verification_release.json) gives the actual status, commands and matching source hashes. [verification_stress_dsp.json](verification_stress_dsp.json) discloses zero instrumented cases in that blocked run. This is an incomplete offline gate, not a passed stress test.

The narrow packaging exception accepts only that exact `libclang_rt.ubsan_osx_dynamic.dylib` / `Sanitizer load violates platform policy` block, 34 passed suites, current hash-bound native evidence and matching source maps. Other failures cannot use the exception. Linked CI runs have their own platform and result. [TESTING.md](TESTING.md) lists all new suite commands and evidence boundaries.

## Check your installation

1. Preserve work in an older copy before closing it. Extract the complete [0.8.0 ZIP](https://github.com/modelcollapse/complex-dual-oscillator/releases/download/v0.8.0/Complex_Dual_Oscillator_v0_8_0.zip), keep its companion files together and open `Complex_Dual_Oscillator.maxpat`. Confirm v0.8.0 in the main window and check the Max Console for fresh missing-object or compiler errors.
2. Wait for material initialization, select an audio device and press PLAY. Startup should be Expanded, factory 11, Drone and master −18 dB, with playback initially stopped.
3. Open GLOBAL MOTION and assign one source to several destinations with different amounts. Try Smooth random, slew, Tempo sync and both envelopes. Test search/filtering, row/global bypass and an assignment badge. Compare meters and audible movement without changing base knobs.
4. Recall all 30 factories: 21 Drone and nine Pulse. Check the [original modes/rates](README.md#starting-sounds) and [new examples](README.md#new-factory-examples). Select Keys/MIDI manually, test notes/HOLD/HIT, then save and reload that user sound; its mode must remain Keys.
5. In EDIT WAVES, draw different drafts on A/B and several frames. Navigate thumbnails without changing the audible scan. Audition a selected frame while the scan is elsewhere, then test automatic finish, Stop Preview and PANIC. Test Apply, Apply & Listen, Undo/Redo and selected Revert from stopped/playing states.
6. Save a workspace containing several unfinished waves/partials and scenes with different audio. Reopen a test instance, recover explicitly and check every draft, applied sound, editor selection and stopped playback. Confirm that opening defaults did not overwrite the earlier workspace. Keep important portable sound presets separately.
7. Save applied material and scenes, move the JSON together with its WAV sidecars, and reload in a fresh instance. Unfinished drafts belong to workspace recovery. Test CPU/audio stability at your intended sample rate/vector size and FLUX/ES-8 only with the actual hardware available.

For failures, report the operating system, Max version, sample rate/vector size, selected methods, first fresh console error and a short repeatable sequence. A screenshot locates a control; compiler and audio behavior need their corresponding evidence.

## Earlier native repair

The historical [fix4 notes](FIX4_NOTES.md) explain the confirmed Gen `<p` comparison-token ambiguity behind `variable w is not defined`, branch-variable initialization and multislider `setlist`/float-display repairs. Those corrections remain included. Older [native fix4](verification_native_fix4.json), [Drone-default](verification_drone_defaults.json) and [0.7.0 UX](verification_native_ux_v070.json) reports retain evidence for their recorded versions and hashes.
