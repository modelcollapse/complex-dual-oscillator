# Current release — v0.7.0

[Download the complete 0.7.0 ZIP](https://github.com/modelcollapse/complex-dual-oscillator/releases/download/v0.7.0/Complex_Dual_Oscillator_v0_7_0.zip), extract it and open `Complex_Dual_Oscillator.maxpat` from the complete folder. Desktop Max with Gen is required. Computer audio and Manual/MIDI work without ES-8 hardware.

The instrument opens to Expanded, factory sound 11, in Drone with playback stopped and master at −18 dB. Factory recall retains **14 Drone** and **4 Pulse** presets: **05 FM envelope — 2 Hz**, **08 String + resonator — 1.2 Hz**, **10 Percussion pair — 2.2 Hz**, and **16 Scanned string — 0.8 Hz**. The other presets use Drone. Keys/MIDI remains a manual choice using MIDI notes or HOLD/HIT; loaded sounds retain their saved mode. Use one active top-level instrument copy at a time.

## Shared motion

**GLOBAL MOTION** is available from every engine. It opens two shared LFOs and eight independent routing rows across 132 musical destinations. Each row selects LFO 1 or 2, a destination and a signed Amount %. Multiple rows can share a source or add into a destination. Inactive engine/method routes retain their saved settings and explain their availability.

Choose Sine, Triangle, Ramp up, Ramp down, Square or Sample & hold. Free Hz uses the rate control. Tempo sync uses the panel's saved Tempo BPM and nine divisions, from four bars to 1/16 triplets. Free running preserves phase; On note / HIT / Pulse restarts the LFO on the shared trigger. Actual audio snapshots drive the output/phase meters.

Amounts offset linear controls or scale logarithmic controls within their bounds. Shared Pitch uses 12 semitones at 100%, with the combined offset bounded to ±48 semitones. Base sound controls remain editable. All factory routing rows start Off, and existing local engine LFOs remain available.

## Visible waveform banks

Fresh instances have eight editable starter frames on both A and B, from sine to richer harmonic shapes. The thumbnail strip draws the actual current bank, marks the selected editing frame and unfinished drafts, and pages through banks of up to 32 frames. Unchanged initial material is labeled Starter bank; changed/imported committed material is Custom bank. Factory recall preserves current banks.

Click a thumbnail to select a frame for editing. It does not move the audible scan or apply/discard a draft. APPLY commits the selected draft and retains prior playback after success. APPLY & LISTEN commits and starts the current mix after success. Nearby PLAY/STOP, HIT and PANIC use the shared transport; Stop or PANIC during an update prevents a later restart.

Wave and partial drafts stay with each A/B frame or row during the session. REVERT discards the selected draft. Material UNDO/REDO retains 16 committed changes; main UNDO SOUND/REDO retains 32 numeric changes, including deliberate Global Motion edits. SAVE SOUND stores applied material and scenes with source-audio WAV sidecars. Drafts and histories are session-only: apply and save before closing the instance.

## Saved sounds and evidence

SAVE SOUND uses `dual-oscillator/4`: 231 numeric parameters, including 35 shared-modulation settings. Versions 1–3 import with their original meanings and disabled global routes. Version 3 retains its strict 196-control requirements for current sound and scenes. Hardware calibration and routing remain separate from sound presets.

The new native interface captures show [Global Motion](media/images/screenshots/04-global-motion.jpg), [waveform thumbnails](media/images/screenshots/05-wave-thumbnails.jpg) and the [main surface](media/images/screenshots/06-main-shared-motion.jpg). The [oscillator gallery](media/images/screenshots/OSCILLATOR_TYPES.md) retains eleven historical v0.6.3 views; the earlier editing-workflow images and generated illustrations remain labeled v0.6.2.

Version 0.7.0 passed **51 automated native Max checks**, plus **five separate observed visual checks**. The local macOS offline run passed **29 of 30 suites**; DSP stress could not begin because macOS blocked the UBSan runtime. [NATIVE_CHECKS.md](NATIVE_CHECKS.md), [verification_native_ux.json](verification_native_ux.json), [verification_release.json](verification_release.json) and linked CI runs give the exact checks, source hashes and scope. The current screenshots have a [v0.7.0 image manifest](media/images/screenshots/manifest_v070.json). Earlier v0.6.3 native/CI results cover their earlier build.

Native guarded output captured through zero-gain speaker routes establishes signal flow within the recorded fixture. Listening quality, sustained CPU behavior and ES-8 hardware need their corresponding measurements. Screenshot states and numerical references have separate scopes.
