# Current version: 0.9.0

Extract the complete folder and open **Complex_Dual_Oscillator.maxpat** in desktop Max with Gen. Keep the bundled files together. Manual/MIDI computer audio works without ES-8 hardware.

Startup is Expanded, factory 11, Drone, stopped, with master at −18 dB. The factory browser contains 30 sounds with their saved Drone/Pulse articulation; choose Keys for MIDI or manual notes. Press PLAY to enable the selected sound.

Controls now follow each oscillator, output and play mode. Speech adds Word controls, Speed and Prosody; Warps adds internal carriers, carrier Hz, vocoder pre-gain and explicit file/live modulator selection. See [the complete voice guide](VOICE_CONTROLS.md) for every voice, range and dependency. Centered Radial terrain has an explicit OFFSET ORBIT action; it changes selected X to 0.25 and preserves playback state.

Expanded → Wavetable → EDIT WAVES shows the starter/current bank as thumbnails. APPLY commits an edit; APPLY & LISTEN commits and auditions it. AUDITION FRAME previews the selected unfinished drawing without applying it. Nearby Play/Stop and Undo/Redo remain available. The Source Editor banner identifies the selected sound engine and offers ACTIVATE EXPANDED.

SAVE WORKSPACE preserves the applied sound, both scenes, source audio, unfinished wave/partial drafts and editor selection. RECOVER WORKSPACE first preserves current work, then explicitly restores the previous checkpoint with playback stopped. Undo/Redo history belongs to the open instance. SAVE SOUND writes format `dual-oscillator/6` with 260 parameters; formats 1–5 import with legacy vocal routing. Keep portable source WAV sidecars beside their saved JSON.

Validation: all 37 offline suites passed locally and on [GitHub Actions](https://github.com/modelcollapse/complex-dual-oscillator/actions/runs/46173947717). Native result: **847 automated native checks passed, including 258 A/B/play-mode voice cases and all 30 factory sounds**. The [native report](NATIVE_CHECKS.md) records exact tested cases, source hashes and limits. Signal-flow captures do not establish perceptual sound quality, hardware-input behavior or sustained CPU deadlines.

[GitHub release](https://github.com/modelcollapse/complex-dual-oscillator/releases/tag/v0.9.0) · [Screenshots and instructions](README.md) · [Checksums](https://github.com/modelcollapse/complex-dual-oscillator/releases/download/v0.9.0/SHA256SUMS.txt)
