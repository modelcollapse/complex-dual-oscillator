# Native Max checks — 0.8.0

Version 0.8.0 passed **99 automated native checks in Max 9.2.1 on macOS**: 89 checks in the full R5 host and ten additional Keys/HOLD-off preview checks on that same fixture. [verification_native_ux.json](verification_native_ux.json) records each check's origin, measurements, fixture transformations and matching delivered-runtime hashes. Ten observed visual checks and four native captures are documented separately below; they are not added to the 99-check automated count. The earlier [0.7.0 report](verification_native_ux_v070.json) retains its original version and evidence.

## Current verification scope

The isolated Max fixture confirmed native material editing, transport cancellation, large portable sound saves and fresh source decoding; all 30 factory modes and nonzero guarded audio; all seven LFO waveforms and synchronized rates; simultaneous global routes in each engine; two independent envelope sustain/release outputs and route/master bypass; selected-draft frame preview; and explicit stopped workspace recovery. Recovery preserved the newer workspace first, restored all 250 numeric parameters and exact saved draft keys/values, removed a current-only partial draft, and restored editor selection with playback stopped. Draft revision counters are live identities and are deliberately excluded from content equality.

Ten additional assertions confirmed selected-wave preview from both Coupled and Expanded in Keys mode, with HOLD off and no held notes. Each produced centered nonzero guarded stereo without changing base parameters, applied material or drafts. Stop defeated the delayed preview callback and subsequent captured audio was exactly silent.

The fixture uses its own bus namespace, temporary workspace directory and two zero-gain speaker routes. Its eight captured DSP channels are guarded L/R, LFO1/2, their phases and Envelope1/2. Runtime references use private aliases and JS autowatch is disabled; the report binds both original source hashes and transformed private files. It does not claim byte-identical fixture files. Guarded captures establish signal flow and bounded values, not perceptual quality, every destination/model combination, sustained CPU deadlines, latency, hardware behavior or concurrent production sessions. Recovery creates another isolated session directory and restores through the actual sound loader; a full application crash/relaunch is a separate boundary.

## Interface evidence

Four unmodified native 0.8.0 JPEGs record distinct visible states. [manifest_v080.json](media/images/screenshots/manifest_v080.json) records their hashes, dimensions, playback states, source bindings and observed interactions.

| Capture | Observed state |
|---|---|
| [Global Motion](media/images/screenshots/07-expressive-motion.jpg) | Factory 19 playing, two LFOs and both ADSR cards visible, A/B Position routes at 45% and 35%. |
| [Wave editor and workspace](media/images/screenshots/08-wave-recovery-preview.jpg) | A frame 3 draft marked unapplied, eight starter thumbnails, base scan 3.5 plus global motion, stopped playback and one unfinished edit saved for recovery. |
| [Main playing surface](media/images/screenshots/09-main-factory-motion.jpg) | Factory 19 in Expanded/Drone, assigned A/B Position range rings, active meters and the tuner showing No estimate. |
| [Frame audition](media/images/screenshots/10-frame-audition.jpg) | That same unapplied A frame 3 draft playing through preview, with STOP PREVIEW and its three-second status visible. |

Observed UI actions opened Global Motion from the main button, searched for `fold` and showed two matches while retaining the saved A/B Position destinations and 45%/35% amounts, then cleared the search and stopped playback. Selecting frame 3, drawing, navigating to frame 4 and returning retained the unfinished draft. Clicking AUDITION FRAME entered the captured preview state. These observations are separate from automated signal/control assertions and do not establish perceptual listening.

Earlier [0.7.0 captures](media/images/screenshots/manifest_v070.json) and the [oscillator-type gallery](media/images/screenshots/OSCILLATOR_TYPES.md) retain their original versions and hashes.

## What to check in the new workflows

**Global Motion:** The panel offers two LFOs and two assignable ADSRs, with eight signed routing amounts. Search and engine filtering must preserve existing saved destinations; a row's ON switch and global bypass must retain its settings. Knob range rings and assignment badges are read-only views of accepted settings. New factories 19–30 demonstrate assignments; the original 18 retain global routes Off. Envelope gates follow note / HIT / Pulse, and Drone holds the gate at Sustain after its attack/decay.

**Frame audition:** AUDITION FRAME hears the selected unfinished drawing, or its applied frame when no draft exists, for three seconds. Its isolated path bypasses the normal bank scan and source/engine choice without applying a draft, changing the saved sound or adding history. Completion restores the prior transport state. Stop, PANIC and newer sound/material operations cancel preview work and prevent stale playback restarts.

**Workspace recovery:** SAVE WORKSPACE includes applied sound, scenes and source audio, all wave/partial draft maps, and editor/display selection. Changes also checkpoint automatically after edits settle. A fresh instance must leave the prior checkpoint available rather than save defaults over it. RECOVER WORKSPACE preserves current edits first, restores the earlier checkpoint explicitly and leaves playback stopped. Sound presets still contain applied material only; neither file type restores Undo/Redo history. Close journals and failure-injected disk transactions also have separate filesystem tests.

## Offline verification

The final local 0.8.0 gate passed **35 of 35 suites**, including the instrumented DSP stress run. [verification_release.json](verification_release.json) records the executed commands, durations and matching source hashes; [verification_stress_dsp.json](verification_stress_dsp.json) records its 1,595 render calls and 10,277,392 samples per output channel. The local gate used a non-hardened Python environment. An earlier local attempt encountered the macOS UBSan loader block; it is not the final result and no environment-block exception is needed for this package.

The instrument runtime source at `d2eb349` passed [GitHub Actions run 46151264197](https://github.com/modelcollapse/complex-dual-oscillator/actions/runs/46151264197). CI is offline numerical/mock/graph verification, separate from native Max execution. [TESTING.md](TESTING.md) lists the suite commands and evidence boundaries.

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
