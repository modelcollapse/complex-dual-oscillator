# Native Max checks — 0.6.2

Version 0.6.2 passed **25 native checks in Max 9.2.1 on macOS**. The full-host fixture used byte-identical delivered runtime scripts, actual button/message routes, an explicit isolated test namespace and a zero-gain speaker route. [verification_native_ux.json](verification_native_ux.json) records every check, runtime hash and scope limit.

## What passed

- Startup in Drone with playback stopped, and retention of waveform/partial drafts across A/B, frame/row and page navigation.
- Apply from stopped and playing states, Apply & Listen after successful buffer replacement, and Stop/PANIC canceling a pending restart.
- Material Undo/Redo, separate numeric sound Undo, and reflected local Play/Stop state.
- Guarded native audio output from the edited waveform, captured at a peak of 0.0365389325 while the speaker route was muted.
- Complete save/load of a 1,114,953-byte sound JSON, with the audio cache cleared so both WAV sidecars were decoded from disk. Numeric controls, applied material and unfinished drafts were checked after restoration.
- Load & Listen with the full 48,000-frame source, and import of all four wavetable frames from an audio file.

These checks establish the recorded native behavior. Muted output capture does not establish perceptual listening quality, third-party model audio, real-time CPU stability, latency or ES-8 hardware behavior. The Tables/Banks page was observed to fit, and the README includes native interface captures; neither is a complete typography or visual-quality audit. The isolated test namespace does not establish concurrent production instances: use one active top-level instrument copy at a time.

## Offline verification

The current [26-suite report](verification_release.json) records **25 passed suites and one environment-blocked suite**. macOS refused to load Apple's UBSan runtime with `Sanitizer load violates platform policy`, so no instrumented DSP stress cases ran. [verification_stress_dsp.json](verification_stress_dsp.json) records that block rather than a successful stress result. The overall offline gate remains incomplete. [TESTING.md](TESTING.md) describes the coverage, commands and narrowly scoped packaging exception.

## Check your installation

1. Save applied sounds and their WAV sidecars before closing an older copy. Unfinished drafts and Undo/Redo histories belong to the open instance. Extract the complete [0.6.2 ZIP](https://github.com/modelcollapse/complex-dual-oscillator/releases/download/v0.6.2/Complex_Dual_Oscillator_v0_6_2.zip) and open `Complex_Dual_Oscillator.maxpat`; confirm the main window says v0.6.2. Keep all companion files together.
2. Check the Max Console for fresh missing-object or compiler errors. Wait for material initialization, select your output device, and press PLAY. Startup is Expanded, factory sound 11, Drone, playback stopped and master at −18 dB.
3. Click EDIT WAVES. Draw a waveform, then switch A/B and frames before returning; the unfinished drawing should remain. APPLY commits it and retains the previous playing/stopped state. APPLY & LISTEN commits and starts the current mix after success. The selected editing frame and audible scan position can differ.
4. Press STOP or PANIC while an update is pending; playback should remain stopped after completion. Check material Undo/Redo and Revert, then change a main sound knob and use UNDO SOUND/REDO. Revert discards the selected draft; material Undo restores committed material.
5. Load source audio and test Load & Listen. Save applied material and scenes, keep the JSON with its WAV sidecars, and reload them in a fresh instance. SAVE SOUND stores applied material, not unfinished drafts or either history.
6. Check the Coupled, Plaits/Warps and Expanded engines, CPU/audio stability at your intended sample rate and vector size, and optional hardware only with the actual device connected. These installation checks extend beyond the recorded UX fixture.

For a failure, report the operating system, Max version, sample rate, vector size, selected methods, first fresh console error and a short repeatable sequence. A screenshot helps locate the affected control; it does not replace an audio or compiler check.

## Earlier native repair

The historical [fix4 notes](FIX4_NOTES.md) explain the confirmed Gen `<p` comparison-token ambiguity behind `variable w is not defined`, shared branch-variable initialization and the multislider `setlist`/float-display repair. Those corrections are included in 0.6.2. Older [native fix4](verification_native_fix4.json) and [Drone-default](verification_drone_defaults.json) reports retain evidence for their recorded versions and hashes.
