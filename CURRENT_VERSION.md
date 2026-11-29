# Current version: 0.12.0

**SEQUENCE** adds 16 steps with Pitch, Velocity, Gate and Rest / Note / Tie, plus two dedicated bipolar modulation lanes. Length, Tempo, Swing, Direction and Transpose stay beside Start / Stop / Panic. Tie holds previous pitch/velocity for the full step without retriggering, ignoring its saved Pitch, Velocity and Gate. Leading ties remain silent. Keys and Pulse use step gates; Drone holds its tone while pitch and lanes advance. MIDI/HOLD/HIT take over safely, and startup/loading/recovery never starts the sequence.

Gen~ owns every musical note/gate/trigger/lane boundary on the audio clock. JavaScript telemetry is display-only; timing acceptance uses raw sample boundaries, not callback receipt times.

The compact main window offers **Panel / Perform** views and accepted material/motion summaries. Source-specific routes and lanes are grouped under A or B; pair-wide destinations remain under Interaction, with saved target IDs unchanged. View navigation leaves sound parameters, waveform-monitor choice and Undo unchanged. Four global LFOs, two global envelopes and 16 Global Motion rows remain available alongside both sequencer lanes and the existing local LFOs. An Enabled lane with a target and nonzero amount keeps dependent Plaits controls editable while preparing the sequence, even with zero steps and Global Motion bypassed; Disabled, Off or Amount 0 restores the base dependency.

**SAVE SOUND** writes `dual-oscillator/9` with **432 parameters**. Formats 1–8 preserve their meanings and receive 106 disabled/neutral sequencer defaults in the current sound and both scenes. All 138 destination IDs remain stable. **SAVE WORKSPACE** also keeps source audio, scenes, unfinished wave/partial/phrase edits, editor/display selection and master level. Keep WAV sidecars with portable sound JSON.

Extract the complete folder and open **Complex_Dual_Oscillator.maxpat** in desktop Max with Gen. Startup remains Expanded, factory 11, Drone, stopped at −18 dB. Computer audio and Manual/MIDI work without ES-8 hardware.

**Verified 0.12.0:** all **47 offline suites** passed with zero blocked suites in 126.035 seconds. The complete native run passed **67 checks across 39 cases**, with **38 real 21-channel captures**, in 287.590 seconds. All **51 runtime files** and **178 checked source hashes** match the tested build. Three original native screenshots and the normal-entrypoint startup observation are separate evidence. Native widget callbacks do not establish a physical mouse or human listening pass.

The native checks include 24 prepared-lane stages with 162 control readbacks, 192 Perform readouts across model changes, 64 incoming lane values, 16 fractional Gate roundtrips and 64 velocity-boundary readbacks. Generic save/migration and stopped workspace-recovery checks are part of the native scope. The earlier LFO, Speech, selection/mouse and every-voice reports remain historical.

[Release](https://github.com/modelcollapse/complex-dual-oscillator/releases/tag/v0.12.0) · [Instructions](README.md) · [Native scope](NATIVE_CHECKS.md) · [Checksums](https://github.com/modelcollapse/complex-dual-oscillator/releases/download/v0.12.0/SHA256SUMS.txt)
