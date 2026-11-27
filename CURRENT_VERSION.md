# Current release — v0.6.2

[Download the complete 0.6.2 ZIP](https://github.com/modelcollapse/complex-dual-oscillator/releases/download/v0.6.2/Complex_Dual_Oscillator_v0_6_2.zip), extract it and open `Complex_Dual_Oscillator.maxpat` from the complete folder. Desktop Max with Gen is required. Computer audio and Manual/MIDI work without ES-8 hardware.

The instrument opens to Expanded, factory sound 11, with playback stopped and master at −18 dB. All 18 factory sounds recall in Drone. Keys and Pulse remain available manually, and loaded user sounds keep their saved mode. Use one active top-level instrument copy at a time.

## Editing and playback

Choose Expanded Wavetable for A or B, then EDIT WAVES. APPLY commits the selected draft and retains the previous playing/stopped state after success. APPLY & LISTEN commits and starts the current mix after success. Nearby PLAY/STOP controls share the same transport; STOP or PANIC during an update prevents a later restart. The editor distinguishes the selected editing frame from the audible scan. Plaits' Wavetable uses built-in tables; editable frames belong to Expanded.

Wave and partial drafts stay with each A/B frame or row during the session. REVERT discards the selected draft. Material UNDO/REDO retains 16 committed changes; the main UNDO SOUND/REDO retains 32 numeric changes and groups knob drags. SAVE SOUND stores applied material and scenes with source-audio WAV sidecars. Drafts and histories are not saved to sound files, so apply and save work before closing the instance.

Initialization, host material restores and recording leave playback stopped. Ordinary local material edits retain the previous playback state; explicit listening actions start only after successful completion. Failed or canceled operations never start playback.

## Recorded verification

**25 native Max checks passed**, including drafts, Apply/Listen, Stop/PANIC, both histories, complete large-JSON save/load with fresh WAV sidecar decoding, full source loading and four-frame wavetable import. The fixture used an explicit isolated test namespace and captured guarded output with speakers muted. [NATIVE_CHECKS.md](NATIVE_CHECKS.md) and [verification_native_ux.json](verification_native_ux.json) give the exact scope and runtime hashes.

**25 of 26 offline suites passed.** macOS blocked the UBSan runtime before the remaining DSP stress suite could run, so the offline gate remains incomplete. [verification_release.json](verification_release.json) records all suites and [verification_stress_dsp.json](verification_stress_dsp.json) records zero executed instrumented stress cases.

The recorded checks do not establish listening quality, third-party model audio, complete visual quality, real-time CPU stability, ES-8 hardware behavior or concurrent production instances. Earlier fix4/Drone reports and [FIX4_NOTES.md](FIX4_NOTES.md) remain historical evidence for their recorded versions and hashes.
