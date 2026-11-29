# Current version: 0.10.0

Speech now has named **Bank** and **Word** menus for its 92 built-in words, nearby **Prev / Next / HIT / PLAY MIX**, and a **PHRASE** window for sequences of up to 16 words. Drone chooses a scan target; Keys with Word controls speaks whole words. See the [Speech browser guide](source/SPEECH_BROWSER_GUIDE.md).

Two per-source **LPG colour** controls complement shared LPG decay where the native LPG is used. Global Motion now offers **138 destinations**, adding A/B Speech Speed, Prosody and LPG colour. Prosody is labelled accurately: **0 flat, +1 natural recorded contour, −1 inverted contour**. Inactive controls retain their settings.

In the phrase window, write or insert built-in words, **APPLY PHRASE**, then use **PREPARE CLEAR WORDS** if needed and **PLAY PHRASE**. Preparation is one undoable edit: it selects Keys and Word controls, sustains the common amplitude envelope, and disables Voice/Word motion for that source. Gap adds spacing after each word; word duration, control settling and scheduling also affect timing. Unsupported text remains an unfinished draft without changing the applied phrase. Arbitrary text-to-speech is outside this release; your own speech can use existing recorded/imported audio.

Extract the complete folder and open **Complex_Dual_Oscillator.maxpat** in desktop Max with Gen. Manual/MIDI computer audio works without ES-8 hardware. Startup remains Expanded, factory 11, Drone, stopped, with master at −18 dB. AUTO PLAY begins enabled for the session; turning it on alone does not play. Loading a sound and recovering a workspace stay stopped when playback was stopped.

**SAVE SOUND** writes `dual-oscillator/7` with **282 parameters**. Formats 1–6 keep their earlier meanings and acquire LPG/phrase defaults; format 6's 260-field contract and the original 132 modulation target IDs remain stable. **SAVE WORKSPACE** also preserves unfinished wave/partial edits, the phrase text draft, scenes, source audio and editor selection. Recovery first preserves current work and restores explicitly with playback stopped. Keep portable WAV sidecars beside their saved JSON. AUTO PLAY and Undo history are not saved sound parameters.

This release passed **42 offline suites** and **214 native assertions across 114 cases**, including 96 word captures. Actual completion, status and source bindings are recorded in the [native report](verification_native_speech_browser.json) and [offline report](verification_release.json). [Scope and limits](NATIVE_CHECKS.md) · [Current CI](https://github.com/modelcollapse/complex-dual-oscillator/actions/runs/46215775246). The 0.9.1 selection/mouse records and the 847-check 0.9.0 voice run are historical evidence.

[GitHub release](https://github.com/modelcollapse/complex-dual-oscillator/releases/tag/v0.10.0) · [Screenshots and instructions](README.md) · [Checksums](https://github.com/modelcollapse/complex-dual-oscillator/releases/download/v0.10.0/SHA256SUMS.txt)
