# Current release — v0.8.0

[Download the complete 0.8.0 ZIP](https://github.com/modelcollapse/complex-dual-oscillator/releases/download/v0.8.0/Complex_Dual_Oscillator_v0_8_0.zip), extract it and open `Complex_Dual_Oscillator.maxpat` from the complete folder. Desktop Max with Gen is required. Computer audio and Manual/MIDI work without ES-8 hardware. Keep companion patches, JavaScript, Gen files and external bundles together.

The instrument opens to Expanded, factory sound 11, in Drone with playback stopped and master at −18 dB. The 30 factory sounds use **21 Drone** and **nine Pulse** modes. The original 18 indices and values remain stable; twelve added examples demonstrate shared motion and envelope assignments. Keys/MIDI remains a manual choice using MIDI notes or HOLD/HIT, and loaded sounds retain their saved mode. Use one active top-level instrument copy at a time.

## Shared motion and envelopes

**GLOBAL MOTION** is available from every engine. It opens **two shared LFOs**, **two assignable ADSR envelopes** and **eight independent routing rows** across 132 musical destinations. Each row selects a source, destination and signed Amount %. Multiple rows can share a source or add into a destination. Inactive engine/method routes retain their settings and explain their availability.

LFO shapes are Sine, Triangle, Ramp up, Ramp down, Square, Sample & hold and Smooth random. Per-LFO Slew ms softens changes. Free Hz uses the rate control; Tempo sync uses the saved Tempo BPM and nine divisions. Free running preserves phase; On note / HIT / Pulse restarts the source on the shared trigger. Each envelope has Attack, Decay, Sustain and Release and follows the shared note gate. Drone holds its gate and settles at Sustain; Pulse repeats articulation automatically. Actual DSP snapshots drive the meters.

Search and engine filtering narrow the destination menus without replacing saved selections. Each route's ON switch and the global bypass preserve assignments and amounts. Assigned knobs show read-only range rings and clickable assignment badges; their base values remain editable. The original 18 factories keep global routes Off, while the new examples use them. Existing local engine LFOs remain available.

## Wave editing and exact-frame preview

Fresh instances have **eight editable starter frames on both A and B**, from sine to richer harmonic shapes. Thumbnails draw the actual bank, mark unfinished drafts and page banks of up to 32 frames. Factory recall preserves current banks. Selecting a thumbnail changes only the editing frame, leaving the audible Linear/Grid scan unchanged.

**APPLY** commits the selected draft and retains prior playback after success. **APPLY & LISTEN** commits and starts the current mix after success. Nearby Play/Stop, HIT, PANIC, Revert and material Undo/Redo remain available. Stop or PANIC during a material update prevents a delayed restart.

**AUDITION FRAME** solos the selected unfinished drawing, or its applied cycle when no draft exists, for three seconds. It bypasses normal scan movement and source/engine selection without applying the draft or changing saved controls/history. Normal completion restores prior playback. Stop Preview, Stop, PANIC or a newer sound/material change cancels it and keeps playback stopped.

## Workspace recovery and portable sound saves

Wave and partial drafts stay with their A/B frame or row. **SAVE WORKSPACE** and automatic checkpoints retain applied sound, scenes and audio, every unfinished draft and editor/display selection. **RECOVER WORKSPACE** preserves current work first, restores the previous checkpoint explicitly and leaves playback stopped. Fresh startup leaves the earlier checkpoint available. Close journals can finish on a later launch. Undo/Redo histories remain limited to the open instance.

**SAVE SOUND** uses `dual-oscillator/5`: **250 numeric parameters**, including 54 global motion settings, plus applied material and captured scenes. WAV sidecars collect current and scene-only source audio into immutable portable files; the JSON commits atomically last. Keep the JSON and WAVs together when moving a sound. Unfinished drafts belong to Workspace, not ordinary sound presets.

Formats 1–4 import with their original meanings and compatible defaults for added controls. Formats 1–3 acquire disabled global routes; format 4 retains its existing routes. New envelopes remain inaudible until assigned. Hardware calibration and input routing remain separate from sound presets and workspace recovery.

## Current screenshots and verification

Four unmodified native captures show [Global Motion](media/images/screenshots/07-expressive-motion.jpg), [wave editing and workspace status](media/images/screenshots/08-wave-recovery-preview.jpg), the [main factory-motion surface](media/images/screenshots/09-main-factory-motion.jpg), and an [active frame preview](media/images/screenshots/10-frame-audition.jpg). Their playback states, hashes and source bindings are in [manifest_v080.json](media/images/screenshots/manifest_v080.json). The oscillator gallery and earlier 0.7.0/0.6.x captures retain explicit historical labels.

Version 0.8.0 passed **99 automated native Max checks** and **all 35 offline suites**, including instrumented DSP stress. The instrument runtime source passed [GitHub Actions run 46151264197](https://github.com/modelcollapse/complex-dual-oscillator/actions/runs/46151264197). [NATIVE_CHECKS.md](NATIVE_CHECKS.md), [verification_native_ux.json](verification_native_ux.json), [verification_release.json](verification_release.json) and [TESTING.md](TESTING.md) give exact assertions, matching hashes and evidence boundaries. Observed visual checks and the four screenshots are separate from the 99 automated count.

Native guarded audio was captured with zero-gain speaker routes. This establishes signal/control behavior within the isolated fixture, not perceptual sound quality, sustained CPU deadlines, every destination/model combination, full application crash/relaunch or ES-8 hardware behavior.
