# Current version: 0.11.0

**GLOBAL MOTION** now has **four independent LFOs and 16 routing rows**, alongside the existing local LFOs and two global envelopes. Each shared LFO has seven shapes, Free Hz or Tempo sync, its own rate/division, trigger restart and slew. Every route has a separate signed amount and bypass across the existing 138 destinations.

Use **LFO 1–2 / LFO 3–4** and **ROUTES 1–8 / ROUTES 9–16** to switch pages. Hidden assignments keep working; summaries show their activity. Assignment badges reveal the matching route page and source bank. Paging changes the view without changing the sound or Undo history. See the [Global LFO guide](source/GLOBAL_LFO_GUIDE.md).

**SAVE SOUND** writes `dual-oscillator/8` with **326 parameters**. Formats 1–7 preserve their original current/scene values and source meanings; 44 added settings receive defaults, with new route destinations Off. Existing source IDs 1/2 remain LFO 1/2 and 3/4 remain Envelope 1/2; the new LFOs use IDs 5/6. **SAVE WORKSPACE** also preserves scenes, materials, source audio, unfinished wave/partial/phrase edits, selection and master level. Keep portable WAV sidecars with their JSON.

Extract the complete folder and open **Complex_Dual_Oscillator.maxpat** in desktop Max with Gen. Startup is Expanded, factory 11, Drone, stopped at −18 dB, with AUTO PLAY enabled for explicit selections. Workspace recovery stays stopped and now accepts only tiny binary64 continuous-control readback differences; discrete selections, scenes and material remain exact. Manual/MIDI computer audio works without ES-8 hardware. Speech's 92 named words and 16-slot phrase reader remain available; [Speech guide](source/SPEECH_BROWSER_GUIDE.md).

Version 0.11.0 passed **43 offline suites with no blocked suites** and a fresh **56-assertion native run across 43 cases and 44 signal captures**, including the revised recovery runtime. Two original native screenshot observations are recorded separately. Native, offline and screenshot evidence bind the current runtime hashes directly. The [offline report](verification_release.json), [focused native report](verification_native_lfo_expansion.json) and [scope notes](NATIVE_CHECKS.md) identify actual completion and bindings. Prior Speech, selection/mouse and every-voice reports retain their historical versions and scope.

[GitHub release](https://github.com/modelcollapse/complex-dual-oscillator/releases/tag/v0.11.0) · [Screenshots and instructions](README.md) · [Checksums](https://github.com/modelcollapse/complex-dual-oscillator/releases/download/v0.11.0/SHA256SUMS.txt)
