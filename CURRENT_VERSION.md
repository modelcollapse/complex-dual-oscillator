# Current version: 0.9.1

**AUTO PLAY** auditions factory sounds and oscillator choices after their settings settle. Turn it off for silent selection; PLAY/STOP and HOLD/RELEASE remain available beside the performance controls.

Extract the complete folder and open **Complex_Dual_Oscillator.maxpat** in desktop Max with Gen. Keep the bundled files together. Manual/MIDI computer audio works without ES-8 hardware.

Startup is Expanded, factory 11, Drone, stopped, with master at −18 dB. **AUTO PLAY** starts enabled for the session: an explicit factory selection or changed engine/waveform/model starts after the selection settles. Keys receives a short HIT while its note, MIDI and HOLD settings are retained. Turn AUTO PLAY off for silent future selections, or use PLAY manually. Toggling it on alone does not play; toggling it off does not stop current playback.

The factory browser contains 30 sounds with their saved Drone/Pulse articulation. Startup and workspace recovery stay stopped. Loading a saved sound never starts stopped playback. Stop, Panic, disabling AUTO PLAY, Undo and newer load/scene/material operations cancel queued starts/HITs. Offline Expanded edits do not start another engine.

Controls now follow each oscillator, output and play mode. Speech adds Word controls, Speed and Prosody; Warps adds internal carriers, carrier Hz, vocoder pre-gain and explicit file/live modulator selection. See [the complete voice guide](VOICE_CONTROLS.md) for every voice, range and dependency. Centered Radial terrain has an explicit OFFSET ORBIT action; it changes selected X to 0.25 and preserves playback state.

Expanded → Wavetable → EDIT WAVES shows the starter/current bank as thumbnails. APPLY commits an edit; APPLY & LISTEN commits and auditions it. AUDITION FRAME previews the selected unfinished drawing without applying it. Nearby Play/Stop and Undo/Redo remain available. The Source Editor banner identifies the selected sound engine and offers ACTIVATE EXPANDED.

SAVE WORKSPACE preserves the applied sound, both scenes, source audio, unfinished wave/partial drafts and editor selection. RECOVER WORKSPACE first preserves current work, then explicitly restores the previous checkpoint with playback stopped. Undo/Redo history belongs to the open instance. SAVE SOUND writes format `dual-oscillator/6` with 260 parameters; formats 1–5 import with legacy vocal routing. AUTO PLAY is a session preference, excluded from saved sounds/scenes. Keep portable source WAV sidecars beside their saved JSON.

Verification requires **38 offline suites**. Native evidence covers **210 automated assertions across 73 cases**, plus **six independent mouse-state checks** from a separate capture. [Scope, reports and limits](NATIVE_CHECKS.md) · [Current CI](https://github.com/modelcollapse/complex-dual-oscillator/actions/runs/46209490559). The comprehensive 847-check voice audit belongs to historical 0.9.0 evidence.

[GitHub release](https://github.com/modelcollapse/complex-dual-oscillator/releases/tag/v0.9.1) · [Screenshots and instructions](README.md) · [Checksums](https://github.com/modelcollapse/complex-dual-oscillator/releases/download/v0.9.1/SHA256SUMS.txt)
