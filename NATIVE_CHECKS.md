# Native Max checks — 0.6.3

Version 0.6.3 passed **32 native checks in Max 9.2.1 on macOS**. [verification_native_ux.json](verification_native_ux.json) records every executed check, the fixture scope and matching runtime hashes. The isolated full-host fixture used the delivered runtime scripts and real button/message routes, with a zero-gain speaker route. Earlier 0.6.2 checks remain evidence for that earlier build.

## Factory-mode checks

All 18 native recalls selected the expected **14 Drone** and **4 Pulse** defaults, without autoplay or a factory Keys default. The four Pulse presets produced repeated native gate edges and nonzero guarded audio without MIDI at the rates listed in the [full factory table](README.md#starting-sounds):

| Pulse preset | Expected rate |
|---|---|
| 05 FM envelope | 2 Hz |
| 08 Plaits — string + resonator | 1.2 Hz |
| 10 Plaits — percussion pair | 2.2 Hz |
| 16 Scanned string | 0.8 Hz |

The remaining 14 presets recalled Drone, including 04 Sync and pulse and 09 Speech + ring. Startup was checked as preset 11, Expanded, Drone, playback stopped and master at −18 dB.

Manual MIDI/HOLD gate behavior and native save/reload of a Keys/MIDI user sound passed. The loaded sound retained Keys/MIDI rather than adopting a factory mode. Keys/MIDI remains a manual choice for performed articulation.

## Editing and signal-flow checks

The native fixture passed startup, per-frame/per-partial draft retention, Apply from stopped and playing states, Apply & Listen after successful buffer replacement, Stop/PANIC cancellation, material Undo/Redo, numeric sound Undo and reflected local playback state. Large sound JSON save/load restored fresh WAV sidecars after clearing the audio cache; numeric controls, applied material and unfinished drafts matched after restoration. Source loading retained the full bounded source length, and wavetable import committed the requested frames.

Use the actual native report for the checks and measurements that ran. A fixture using a separate bus namespace and muted speaker routes avoids interference with a personal session. Captured guarded output establishes native signal flow within that scope; it does not establish perceptual quality, third-party model audio, real-time CPU stability, latency, ES-8 hardware behavior or concurrent production instances. Screenshots show interface states and are separate from audio verification.

## Offline verification

Local macOS verification passed **25 of 26 offline suites**. The remaining DSP stress suite could not begin because macOS rejected Apple's UBSan runtime with `Sanitizer load violates platform policy`. [verification_release.json](verification_release.json) records every suite and current source hash; [verification_stress_dsp.json](verification_stress_dsp.json) records zero executed instrumented stress cases. The local offline gate is environment-blocked rather than fully passed. Any linked CI run has its own platform and result. [TESTING.md](TESTING.md) describes coverage and packaging requirements.

## Check your installation

1. Save applied sounds and their WAV sidecars before closing an older copy. Unfinished drafts and Undo/Redo histories belong to the open instance. Extract the complete [0.6.3 ZIP](https://github.com/modelcollapse/complex-dual-oscillator/releases/download/v0.6.3/Complex_Dual_Oscillator_v0_6_3.zip) and open `Complex_Dual_Oscillator.maxpat`; confirm the main window says v0.6.3. Keep all companion files together.
2. Check the Max Console for fresh missing-object or compiler errors. Wait for material initialization, select your output device and press PLAY. Startup should be Expanded, factory sound 11, Drone, playback stopped and master at −18 dB before PLAY is pressed.
3. Recall all 18 factory sounds and compare their play mode and PULSE Hz with the table above. Confirm 05, 08, 10 and 16 retrigger in Pulse, and the other 14 use Drone. Select Keys/MIDI manually, test notes and HOLD/HIT, then save and reload that user sound; its saved mode should remain Keys.
4. Click EDIT WAVES. Draw a waveform, then switch A/B and frames before returning; the unfinished drawing should remain. APPLY commits it and retains the previous playing/stopped state. APPLY & LISTEN commits and starts the current mix after success. The selected editing frame and audible scan position can differ.
5. Press STOP or PANIC while an update is pending; playback should remain stopped after completion. Check material Undo/Redo and Revert, then change a main sound knob and use UNDO SOUND/REDO. Revert discards the selected draft; material Undo restores committed material.
6. Load source audio and test Load & Listen. Save applied material and scenes, keep the JSON with its WAV sidecars, and reload them in a fresh instance. SAVE SOUND stores applied material, not unfinished drafts or either history.
7. Check the Coupled, Plaits/Warps and Expanded engines, CPU/audio stability at your intended sample rate and vector size, and optional hardware only with the actual device connected. These installation checks extend beyond the recorded fixture.

For a failure, report the operating system, Max version, sample rate, vector size, selected methods, first fresh console error and a short repeatable sequence. A screenshot helps locate the affected control; it does not replace an audio or compiler check.

## Earlier native repair

The historical [fix4 notes](FIX4_NOTES.md) explain the confirmed Gen `<p` comparison-token ambiguity behind `variable w is not defined`, shared branch-variable initialization and the multislider `setlist`/float-display repair. Those corrections remain included in 0.6.3. Older [native fix4](verification_native_fix4.json) and [Drone-default](verification_drone_defaults.json) reports retain evidence for their recorded versions and hashes.
