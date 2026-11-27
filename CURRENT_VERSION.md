# Current release — v0.6.3

[Download the complete 0.6.3 ZIP](https://github.com/modelcollapse/complex-dual-oscillator/releases/download/v0.6.3/Complex_Dual_Oscillator_v0_6_3.zip), extract it and open `Complex_Dual_Oscillator.maxpat` from the complete folder. Desktop Max with Gen is required. Computer audio and Manual/MIDI work without ES-8 hardware.

The instrument opens to Expanded, factory sound 11, in Drone with playback stopped and master at −18 dB. Factory recall uses **14 Drone** and **4 Pulse** presets. The Pulse sounds are **05 FM envelope — 2 Hz**, **08 String + resonator — 1.2 Hz**, **10 Percussion pair — 2.2 Hz**, and **16 Scanned string — 0.8 Hz**. The other presets remain in Drone, including 04 Sync and pulse and 09 Speech + ring. See the [full factory-mode table](README.md#starting-sounds).

Drone sustains while PLAY is on. Pulse retriggers at PULSE Hz. Keys/MIDI follows incoming notes or manual HOLD/HIT and remains a manual choice; no factory preset recalls Keys. Loaded user sounds retain their saved mode, including Keys. Use one active top-level instrument copy at a time.

## Editing and playback

Choose Expanded Wavetable for A or B, then EDIT WAVES. APPLY commits the selected draft and retains the previous playing/stopped state after success. APPLY & LISTEN commits and starts the current mix after success. Nearby PLAY/STOP controls share the same transport; STOP or PANIC during an update prevents a later restart. The editor distinguishes the selected editing frame from the audible scan. Plaits' Wavetable uses built-in tables; editable frames belong to Expanded.

Wave and partial drafts stay with each A/B frame or row during the session. REVERT discards the selected draft. Material UNDO/REDO retains 16 committed changes; the main UNDO SOUND/REDO retains 32 numeric changes and groups knob drags. SAVE SOUND stores applied material and scenes with source-audio WAV sidecars. Drafts and histories are not saved to sound files, so apply and save work before closing the instance.

Initialization, host material restores and recording leave playback stopped. Ordinary local material edits retain the previous playback state; explicit listening actions start only after successful completion. Failed or canceled operations never start playback.

## Screenshots and verification

The [oscillator gallery](media/images/screenshots/OSCILLATOR_TYPES.md) shows the nine Expanded methods plus Coupled and Plaits / Warps in v0.6.3. Earlier editing-workflow screenshots and generated illustrations retain their v0.6.2 labels.

**32 native Max checks passed** for v0.6.3, including all 18 factory-mode recalls, repeated Pulse gates and nonzero guarded audio from presets 05/08/10/16 without MIDI, manual MIDI/HOLD gates and saved Keys/MIDI recall. **Local macOS offline verification passed 25 of 26 suites**; DSP stress was blocked before execution by the macOS UBSan loader policy. [NATIVE_CHECKS.md](NATIVE_CHECKS.md), [verification_native_ux.json](verification_native_ux.json), [verification_release.json](verification_release.json) and any linked CI run give the exact executed checks, versions and source hashes. Earlier 0.6.2 results establish only their recorded build.

Captured guarded output with a zero-gain speaker route establishes signal flow within the recorded fixture. Listening quality, third-party model audio, complete visual quality, real-time CPU stability, ES-8 hardware behavior and concurrent production instances require separate evidence. Earlier fix4/Drone reports and [FIX4_NOTES.md](FIX4_NOTES.md) remain historical evidence for their recorded versions and hashes.
