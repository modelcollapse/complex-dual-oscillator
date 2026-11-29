# Complex Dual Oscillator

Shape sound with two oscillators, four shared LFOs and a **16-step sequencer with two dedicated modulation lanes**. The Max/MSP instrument combines Coupled, Plaits / Warps and nine Expanded A/B methods, with editable waves, shared amplitude controls, a tuner and stereo meters. Computer audio and Manual/MIDI work without the optional FLUX/ES-8 connection.

**Version 0.12.0** · [Complete ZIP](https://github.com/modelcollapse/complex-dual-oscillator/releases/download/v0.12.0/Complex_Dual_Oscillator_v0_12_0.zip) · [Build and testing](TESTING.md) · [Native scope](NATIVE_CHECKS.md) · [Changes](CHANGELOG.md)

Extract the complete folder and open **Complex_Dual_Oscillator.maxpat** in desktop Max with Gen. Startup remains Expanded, factory 11, Drone, PLAY off and master −18 dB. AUTO PLAY is enabled for accepted explicit sound selections; opening or recovering a workspace stays stopped.

**Verified 0.12.0:** all **47 offline suites** passed with zero blocked suites in 126.035 seconds. The complete native run passed **67 checks across 39 cases**, with **38 real 21-channel captures**, in 287.590 seconds. All **51 runtime files** and **178 checked source hashes** match the tested build. Three original native screenshots and the normal-entrypoint startup observation are separate evidence. Native widget callbacks do not establish a physical mouse or human listening pass.

## What changed in 0.12.0

- Added **SEQUENCE**, a native 16-step editor backed by a Gen~ audio-sample clock with Pitch, Velocity, Gate and Rest / Note / Tie on every step. Set Length 1–16, Tempo 30–300 BPM, Swing 0–75%, Forward / Reverse / Random, and Transpose −48…+48 semitones. The performed pitch remains within MIDI 12–108.
- Added **two dedicated modulation lanes**, each with 16 bipolar values, its own destination and a signed amount across the existing 138 targets. They add to Global Motion assignments without using its 16 rows. Off or Amount 0 bypasses a lane while keeping its values. Global Motion's bypass controls its own routes; sequencer lanes stop with the sequencer.
- Kept dependent controls editable while preparing lane motion. With the sequencer **Enabled**, an assigned lane with a nonzero amount can make OUT-only Plaits controls audible by moving OUT/AUX or Speech Voice, so those controls stay available even before START and with zero step values. This is independent of Global Motion bypass. Disabled, Off or Amount 0 restores the base-setting dependency.
- Added **Panel / Perform** views in the compact 1280×900 main window. Perform presents A, interaction and B controls together, with accepted material/motion summaries. Detailed source and engine controls remain available in Panel. Motion summaries group source-specific Global Motion routes and sequencer lanes under A or B, including shared-method Level and Pan destinations; pair-wide destinations stay under Interaction. Positive and negative lane amounts count equally. Navigation preserves the sound, waveform-monitor choice and Undo history.
- Added saved-sound format **`dual-oscillator/9` with 432 parameters**: all 326 format-8 fields plus 106 sequencer fields. Older sounds and scenes receive disabled, neutral sequencer defaults. Loading `seq_enabled` never starts the clock.

## Play a sequence

1. Click **SEQUENCE**. All 16 steps and both lane editors stay visible; Length determines which steps run while retaining the remaining values.
2. Choose **Keys / MIDI** for articulated notes and rests, or **Pulse** to have the sequencer replace the Pulse clock. **Drone** holds the tone through rests while pitch and modulation steps advance.
3. Edit pitches and velocities. Rest/Tie steps retain but dim and lock their unused Pitch, Velocity and Gate controls; switch back to Note to edit them. **Note** retriggers. **Rest** releases a gated note. **Tie** holds the previous pitch and velocity for the full step without retriggering; its saved Pitch, Velocity and Gate are ignored. A leading Tie is silent.
4. Press the editor's **START**. **STOP** releases sequencer ownership, zeros its lanes and stops playback. **PANIC** also clears held MIDI, HOLD and HIT.
5. MIDI notes, HOLD or HIT take over from a running sequence. Release them before starting another sequence. FLUX input, source edits and auditions must finish before START can take ownership.

Gen~ owns note, gate, trigger, velocity and lane boundaries; JavaScript telemetry only updates the interface. The sequencer performs through runtime signals; it does not rewrite the saved base Note or articulation. Keep a comfortable master level when combining modulation routes.

## Current interface captures

Three original native JPEGs were observed with playback and DSP stopped. Panel shows the ordinary unmodified entry point; Perform and Sequence use a private muted preview with staged values. The [screenshot manifest](media/images/screenshots/manifest_v012.json) records their bytes, observed states and matching runtime/report hashes. Interface observations are separate from signal and widget assertions.

![Native Panel with source controls and nearby transport](media/images/screenshots/22-tactile-panel.jpg)

*Normal startup: Expanded, factory 11, Drone, PLAY stopped and AUTO PLAY ON.*

![Native Perform with A, interaction and B controls](media/images/screenshots/23-tactile-perform.jpg)

*Staged Perform view with accepted material and motion summaries, including the stopped sequencer assignment under each source.*

![Native Sequence Editor with all sixteen steps and both modulation lanes](media/images/screenshots/24-step-sequencer.jpg)

*Staged Sequence Editor with all 16 steps, both bipolar lane editors and nearby Start / Stop / Panic. The clock remains stopped.*

The compact header and A / interaction / B hierarchy were informed by the official [Pigments 7 overview](https://support.arturia.com/hc/en-us/articles/23729034214940-Pigments-New-in-Pigments-7), [Phase Plant overview](https://kilohearts.com/docs/phase_plant) and [Twin 3 overview](https://www.fabfilter.com/help/twin/using/overview).

## Earlier changes — 0.11.0

- Expanded Global Motion to **four independent LFOs** and **16 routes**. Each LFO has seven shapes, its own Free Hz or Tempo sync setting, trigger restart and slew. The existing engine-specific LFOs and two global envelopes remain available.
- Added **LFO 1–2 / LFO 3–4** banks and **ROUTES 1–8 / ROUTES 9–16** pages within the same window. Hidden pages keep their assignments; summaries show active and assigned route counts. A knob's assignment badge reveals its matching route page and LFO bank.
- Kept a separate signed amount and bypass on every route across the existing **138 destinations**. One LFO can move several destinations, and several sources can affect one destination.
- Added sound format **`dual-oscillator/8` with 326 parameters**. All 282 format-7 values remain part of the contract; 44 added settings cover the two LFOs and eight extra routes. Formats 1–7 preserve current sound and scene values, old source IDs, and inactive defaults for new routes.
- Fixed workspace recovery stopping on tiny binary64 round-off in continuous knob readback. Discrete controls, scenes and material still require exact agreement; meaningful parameter differences remain errors. A successful recovery restores editor drafts and view/volume state and leaves playback stopped.

## Historical Global Motion interface — 0.11.0

Two original native JPEGs show the paged Global Motion workspace with playback stopped and DSP off. The bars are static; these images locate controls and assignments. The [0.11 manifest](media/images/screenshots/manifest_v011.json) binds original image bytes, observed states and that version's runtime hashes. These two visual observations are separate from the 56 automated assertions.

![Global Motion LFO 1–2 and routes 1–8](media/images/screenshots/20-global-lfos-1-2.jpg)

*LFO 1 Sine at 0.11 Hz and LFO 2 Triangle at 0.07 Hz; route 1 moves A Position at 20%, and route 5 moves B Pan at 10%. Both bank/page summaries retain two active assignments. Envelope cards remain visible; tempo Division and Drone Release controls are dimmed in this context.*

![Global Motion LFO 3–4 and routes 9–16](media/images/screenshots/21-global-lfos-3-4.jpg)

*LFO 3 Ramp up at 0.043 Hz and LFO 4 Smooth random at 0.019 Hz; route 9 moves A Level at 10%, and route 16 moves B Position at 15%. Observed native tab clicks selected this bank and route page while retaining the first-page assignments. Playback and DSP are off.*

## Earlier changes — 0.10.0

- **Bank / Word menus** expose five built-in Speech banks: colours, numbers, letters, phonetic alphabet and synthesis terms. Nearby **Prev / Next / HIT / PLAY MIX** keep selection and audition together. Keys with Word controls speaks a whole word; Drone picks a named scan target. The menus show base settings and explain when modulation moves the live target.
- **PHRASE** opens a fixed-vocabulary phrase editor. Type or insert up to 16 built-in words, apply them, optionally **PREPARE CLEAR WORDS**, then **PLAY PHRASE**. Preparation selects Keys and Word controls, sustains the common amplitude envelope, and turns off Voice/Word motion for the selected source in one undoable edit. Gap is extra spacing after each word; duration and control settling also affect the pace. Unsupported text stays an unfinished draft. Arbitrary text-to-speech is outside this release; recorded/imported audio remains available for your own spoken words.
- Added independent A/B **LPG colour 0–1** where the native LPG is active. Global Motion now has **138 destinations**, including A/B Speech Speed, Prosody and LPG colour. Prosody reads **0 flat, +1 natural recorded contour, −1 inverted contour**.
- Introduced **SAVE SOUND** format **`dual-oscillator/7` with 282 parameters**. Formats 1–6 retain their earlier meanings and receive safe LPG/phrase defaults. Workspace recovery also keeps unfinished phrase text alongside wave/partial drafts.

AUTO PLAY remains enabled at the start of each session. A changed factory, engine or oscillator choice auditions after acceptance; turn it off for silent selection. Turning it on alone does not play. Startup, saved-sound loading from stopped playback, and workspace recovery stay stopped. Stop, Panic and newer sound/material operations cancel pending starts and phrase words. Local speech audition uses the current **A+B / Warps mix**; it does not solo the selected oscillator.

## Historical Speech interface — 0.10.0

The historical 0.10.0 screenshot set records the word browser, phrase editor and Speech destinations in Global Motion. Its [manifest](media/images/screenshots/manifest_v010.json) binds image bytes, visible states and tested runtime hashes. Screenshot observations are separate from audio assertions.

![Speech named bank and word browser](media/images/screenshots/17-speech-word-browser.jpg)

![Speech phrase editor](media/images/screenshots/18-speech-phrases.jpg)

![Speech destinations in Global Motion](media/images/screenshots/19-speech-global-motion.jpg)

The [0.9.1 Auto Play view](media/images/screenshots/16-auto-play-selection.jpg) and [its manifest](media/images/screenshots/manifest_v091.json) are historical, as are the captures below.

## Earlier changes — 0.9.0

- Reviewed controls for every Coupled waveform, all 16 Plaits models and all nine Expanded methods on A and B. Context notes explain retained settings, inactive routes and source readiness.
- Added Speech **Word controls**, signed **Speed** and **Prosody** for triggered LPC word banks. Keys/HIT can articulate words; Drone scans, and **Legacy / scan** preserves the earlier mode-dependent triggering and Morph routing.
- Added Warps **carrier selection**, internal carrier Hz, initialized vocoder pre-gain, **Freeze / Thaw**, and modulator choices for B, loaded/recorded audio A/B, or live input 1/2.
- Kept working Granular reverse sync editable and explained its effect on grain travel. Added base-setting density/response/resonance limits, short-grid and empty-spectrum feedback, and consistent pair/B pitch labels.
- Added a centered-Radial warning and **OFFSET ORBIT**: an explicit X-offset edit that preserves playback, pitch and other settings.
- Added an engine banner on every Source Editor page and an explicit **ACTIVATE EXPANDED** action. Offline edits and unfinished drafts remain available when another engine is selected.
- Added sound format **`dual-oscillator/6` with 260 parameters**. Formats 1–5 import with legacy Speech routing and defaults for the new fields; applied material and workspace drafts remain compatible.

## Historical native interface — 0.9.0

Five unmodified native captures show the three engine views, Source Editor and Global Motion with **transport stopped**. Their [manifest](media/images/screenshots/manifest_v090.json) records image hashes, runtime bindings and visible states. These five visual observations are separate from the 847 automated native checks.

![Coupled waveform controls and inactive Drone Release](media/images/screenshots/11-coupled-voice-controls.jpg)

*Coupled with Sine selected on both sources. A/B Pulse Width and amplitude Release are dimmed in this Drone state. The prominent factory browser and shared controls remain visible.*

![Speech and Warps context in Keys mode](media/images/screenshots/12-speech-vocoder-controls.jpg)

*Speech A has Word controls selected but is in the vowel/phoneme family, so Speed/Prosody are inactive. B is Virtual analog with its Speech controls dimmed. Warps is Analog ring with Carrier A/Modulator B; internal Hz and vocoder pre-gain are inactive. This is a contextual-control view, not an active vocoder or word utterance.*

![Expanded Linear Wavetable A and Classic Sine B](media/images/screenshots/13-expanded-voice-controls.jpg)

*A’s eight-frame Linear Wavetable has Row/Column inactive and EDIT WAVES nearby. B uses Classic Sine, with Pulse Width and its unused local-LFO amount dimmed. Pair/B tuning scope is visible.*

![Source Editor A with starter waves and nearby editing controls](media/images/screenshots/14-source-editor-context.jpg)

*Source Editor A names Expanded as the sound engine and shows Applied frame 0 in an eight-frame Starter bank. Apply, Apply & Listen, Play and Undo/Redo sit beside the wave and partial editors. Save/Recover Workspace and the “Workspace saved” footer are visible; this capture does not demonstrate recovery or an unfinished draft.*

![Global Motion sources, envelopes and route controls](media/images/screenshots/15-global-motion-ranges.jpg)

*Two sine LFOs use Free Hz at 0.11/0.07 Hz, with tempo/divisions inactive. Both ADSR cards and eight independent route rows are visible. The Coupled filter reports 30 matching destinations; every route is Off with zero amount. This shows routing controls, not assigned knob ranges.*

Scope/spectrum traces and LFO bars can remain visible while output playback is stopped. Screenshots locate controls; audio results, perceptual quality and physical-input behavior require their own evidence. Earlier captures below retain their historical versions/manifests.

## Historical interface captures

The captures below record 0.8.0 and earlier builds. They illustrate the retained editing and modulation workflows; their version labels and manifests identify their scope.

![Version 0.8.0 main playing surface with factory motion and assigned knob ranges](media/images/screenshots/09-main-factory-motion.jpg)

*Version 0.8.0 playing factory 19, Full-bank slow sweep, in Drone. Both Position knobs show assigned ranges and the output meters are active; the tuner displays No estimate in this capture.*

### Native screenshots — 0.8.0

![Version 0.8.0 Global Motion with two LFOs, two envelopes and separate route amounts](media/images/screenshots/07-expressive-motion.jpg)

*Two LFOs, two ADSR cards, destination search and bypass controls share one panel. This factory example routes LFO 1 to A Position at 45% and LFO 2 to B Position at 35%, with DSP playing.*

![Version 0.8.0 wave editor with an unfinished frame and saved workspace](media/images/screenshots/08-wave-recovery-preview.jpg)

*A frame 3 draft is marked Modified · not applied beside eight starter thumbnails. The context distinguishes it from the base scan at 3.5 plus global motion. Playback is stopped; the Workspace footer confirms one unfinished edit saved for recovery.*

[**See Audition Frame playing that draft →**](media/images/screenshots/10-frame-audition.jpg) — STOP PREVIEW and the three-second preview status are visible while the draft remains unapplied.

These four unmodified native captures have separate playback states and source bindings in [manifest_v080.json](media/images/screenshots/manifest_v080.json). Screenshots show interface states; audio verification has its own assertions and limits.

[**Browse all oscillator types →**](media/images/screenshots/OSCILLATOR_TYPES.md) — eleven historical v0.6.3 views of the nine Expanded methods, Coupled and Plaits / Warps. Those captures precede Global Motion and thumbnails. Their original [image manifest](media/images/screenshots/types/manifest.json) retains the tested runtime hashes.

<details>
<summary>Earlier shared-motion and thumbnail captures — v0.7.0</summary>

![Earlier v0.7.0 main surface](media/images/screenshots/06-main-shared-motion.jpg)

![Earlier v0.7.0 Global Motion](media/images/screenshots/04-global-motion.jpg)

![Earlier v0.7.0 waveform thumbnails](media/images/screenshots/05-wave-thumbnails.jpg)

*These historical views precede the assignable envelopes, range indicators, frame audition and durable workspace recovery. Their original [image manifest](media/images/screenshots/manifest_v070.json) and [native report](verification_native_ux_v070.json) remain available.*

</details>

<details>
<summary>Earlier editing-workflow captures — v0.6.2</summary>

![Earlier v0.6.2 wave and partial editors](media/images/screenshots/02-wavetable-editor.jpg)

![Earlier v0.6.2 audio and spectral workspace](media/images/screenshots/03-audio-spectra.jpg)

![Earlier v0.6.2 Expanded main surface](media/images/screenshots/01-main-expanded.jpg)

*These retained factory/demo images identify v0.6.2 in their footer. The v0.8.0 captures above are historical too. Screenshots show interface states; audio verification has its own scope and reports.*

</details>

<details>
<summary>Generated layout illustrations</summary>

These additional views are illustrations generated from the 0.6.2 patch data, with inactive controls dimmed and signal displays empty. They are not native Max screenshots. `media/images/preview_manifest.json` records their input hashes, font and rendering overrides.

![Main presentation layout illustration](UX_Overview.png)

![Additive and Ensemble layout illustration](media/images/Additive_Ensemble.png)

![Spectral and Granular layout illustration](media/images/Spectral_Granular.png)

</details>

## Sound examples

[Listen to the nine method examples](media/audio/README.md). Each short clip demonstrates an Expanded method using the delivered Gen equations and original factory material. The clips are offline reference renders with fixed attenuation and fades; they are not recordings from native Max. No reverb, mastering or external sound libraries are used. The example notes include the exact settings, automation and measured levels.

The audio examples and their original source-hash manifest are retained historical DSP reference renders. They do not demonstrate the current editing workflow or constitute current native UX evidence.

Start with [Classic dual FM](media/audio/01_classic_dual_fm.mp3), [Wavetable scan](media/audio/02_wavetable_scan.mp3), or [Granular](media/audio/09_granular_factory_source.mp3). Each clip is eight seconds; the full set covers 72 seconds at 48 kHz stereo, encoded as 256 kbps MP3.

## Earlier changes — 0.8.0

- Added **12 Factory sound presets**, bringing the pulldown to 30: **21 Drone and nine Pulse**. The original 18 entries retain their indices and values.
- Added **two assignable ADSR envelopes**, **Smooth random**, LFO slew, separate route bypasses and a master bypass that preserves every destination and amount.
- Added destination search, active-engine filtering, and range rings on assigned knobs. Click an assignment badge to open its route.
- Added **Save Workspace / Recover Workspace** for unfinished edits and editor selection. Recovery stays stopped; fresh startup leaves the previous checkpoint available.
- Added **Audition Frame / Stop Preview** beside the wave editor. It plays the selected unfinished or committed cycle without applying it, moving the audible scan, or editing the saved sound.
- Made sound saving portable across current and captured scene audio, with staged WAVs and an atomic final JSON commit.

## New factory examples

| Preset | Mode | Demonstrates |
|---|---|---|
| 19 Full-bank slow sweep | Drone | Independent A/B wavetable scans |
| 20 Harmonic tides | Drone | Smooth random spectral tilt |
| 21 Stereo breathing | Drone | Opposite level movement and gentle pitch drift |
| 22 Orbit drift | Drone | Multiple terrain destinations |
| 23 Soft grain cloud | Drone | Grain source movement |
| 24 Spectral shimmer | Drone | Spectral tilt and blur |
| 25 Wavetable pluck | Pulse | Envelope-driven scan |
| 26 Metallic envelope | Pulse | FM index articulation |
| 27 Bouncing scanned string | Pulse | Tension and strike envelopes |
| 28 Grain pitch drop | Pulse | Falling grain pitch |
| 29 Resonant window | Pulse | Resonance and bend envelopes |
| 30 Quiet interval ensemble | Drone | Slowly shifting detune |

AUTO PLAY controls whether a factory selection starts playback. The factory's saved Drone/Pulse articulation is retained; Keys / MIDI remains available for notes, HOLD and HIT.

## What changed in 0.7.0

- Added **two shared LFOs**, six waveforms and eight routes with separate signed amounts, across **132 musical destinations** in the active engine.
- Added free-rate and tempo-synced clocks, nine divisions using the saved Tempo BPM, and optional note/HIT/Pulse phase restart. Audio snapshots drive the visible output/phase meters.
- Made the starter waves visible as selectable thumbnails. The strip reflects current custom material and unfinished drafts, with paging for banks of up to 32 frames.
- Added sound format `dual-oscillator/4` with 231 parameters. Versions 1–3 import with global routes disabled; factory sounds retain their previous character until routes are assigned.

## What changed in 0.6.3

- Factory sounds now recall **14 Drone** and **4 Pulse** modes: FM envelope, string + resonator, percussion pair and scanned string retrigger automatically at their intended rates.
- Added clear Drone, Pulse and Keys/MIDI guidance while preserving the mode stored in loaded user sounds, including Keys.
- Added native screenshots of all nine Expanded oscillator methods plus Coupled and Plaits / Warps in the [oscillator type gallery](media/images/screenshots/OSCILLATOR_TYPES.md).

## What changed in 0.6.2

- Grouped material Apply, Apply & Listen, Play/Stop, Revert and Undo/Redo beside the editors, with local status and reflected playback state.
- Made Apply retain the previous playing/stopped state after a successful update. Apply & Listen explicitly starts the current mix after success; a later Stop or PANIC wins.
- Retained unfinished waveform and partial edits by oscillator and frame/row while navigating or changing other material.
- Added 16-step material Undo/Redo and a separate 32-step numeric sound history, with knob drags grouped into one sound change.
- Clarified Plaits' built-in wavetable banks, Expanded's editable frames, and the difference between the frame being edited and the audible scan position.
- Made all 18 factory presets open in Drone in 0.6.2. Version 0.6.3 replaces that blanket default with the per-preset modes below while preserving loaded user modes.
- Fixed large sound JSON truncation and fresh audio loads that retained a one-millisecond staging buffer, including saved WAV sidecar restoration.

The current saved sound identifier is `dual-oscillator/9`; formats 1–8 import with their original parameter meanings and defaults for added controls. The methods are original implementations and credited Mutable Instruments ports; this project does not claim measured emulation of individual Eurorack modules.

## Direct controls

The patch opens directly to Expanded, using starting sound 11 (Wavetable A / Classic B), muted at −18 dB. The previous Expanded landing page and OPEN SOURCE CONTROLS step are removed. Choose each source method on its card; its controls, LFO and the interaction column remain visible together.

| Action | Direct access |
|---|---|
| Choose a working view | PANEL keeps detailed controls; PERFORM presents rotary controls across A / interaction / B without changing the sound. |
| Sequence notes and modulation | SEQUENCE opens all 16 steps, two lane editors and nearby Start / Stop / Panic. |
| Choose an engine | COUPLED, PLAITS / WARPS or EXPANDED buttons. There is no duplicate Engine menu. |
| Hear selections automatically | AUTO PLAY starts enabled. A changed engine or waveform/model, or an explicit factory selection, starts after the selection settles; turn it off for silent selection. |
| Shape Expanded A/B | Method controls, tuning, level, pan, folding, LFOs and interaction share one view. |
| Set amplitude | Attack, Decay, Sustain and Release stay below every engine. Drone uses Attack/Decay on entry and settles at Sustain; Release is inactive while its gate stays high. |
| Check tuning and level | Tuner, source selector, stereo peak/RMS meters and guard status remain visible. DETAILS opens the full monitor; RESET clears held peaks and guard counts. |
| Edit source material | The contextual button on A or B opens that source’s waves, partials or audio workspace directly. |
| Hear or recover material edits | Local Apply, Apply & Listen, Play/Stop, Audition Frame, Revert and material Undo/Redo sit beside the editor. Save Workspace / Recover Workspace retains unfinished edits across sessions. |
| Recover a sound-control change | UNDO SOUND and REDO near the factory menu affect numeric sound controls. |
| Coordinate movement | GLOBAL MOTION opens four shared LFOs, two assignable envelopes and 16 destination routes from every engine. |
| Edit Core modulation | CORE MOTION appears when Coupled is selected. Loading another engine reveals that engine’s controls. |

The source editors retain their detailed pages, but opening them no longer requires a separate performance window. Editor navigation selects A/B and its workspace without changing engine, method, PLAY or recording state. Existing sound parameters and material formats remain compatible.

## Start here

1. Use one active top-level instrument copy at a time. Workspace checkpoints retain applied sound, scenes, unfinished edits and editor selection; **Recover Workspace** restores them explicitly with playback stopped. Undo histories belong to the open instance. Extract this complete folder and open **Complex_Dual_Oscillator.maxpat** from it. Keep its Gen, JavaScript, external bundles and companion patches together.
2. Use desktop Max with Gen available. The supplied Plaits/Warps externals contain macOS arm64/x86_64 and Windows x86_64 binaries. No new third-party external is required for the expanded engines or tuner.
3. Choose your audio device with **AUDIO SETTINGS**. Your computer audio output works with **Manual / MIDI** selected; ES-8 and the breakout box are not required.
4. The patch opens to **EXPANDED**, with **11 Editable wavetable + sine** selected, PLAY off and master at −18 dB. Wait for material initialization, then press **PLAY**, or choose a sound with **AUTO PLAY** enabled. Merely opening the patch does not play.
5. Choose the method on either oscillator card and adjust its controls directly. Tuning and levels are below the playing surface. Click **EDIT WAVES**, **EDIT PARTIALS**, **EDIT VOICES**, **EXCITATION AUDIO**, **AUDIO / CAPTURE** or **LOAD / RECORD** when the selected method needs material editing.

Use the version and source hashes in the [native report](verification_native_ux.json) and [offline report](verification_release.json) to identify the tested build. The earlier 0.8.0 result was 99 native checks and 35 offline suites; it is historical evidence for that release, as are its [four-image manifest](media/images/screenshots/manifest_v080.json) and [CI run](https://github.com/modelcollapse/complex-dual-oscillator/actions/runs/46151264197). See [NATIVE_CHECKS.md](NATIVE_CHECKS.md) and [TESTING.md](TESTING.md) for current scope and earlier records.

## Check pitch and output level

For a straightforward check, choose **01 Clean coupled pair**, set **NOTE to 69**, and select **Source A** in the tuner. With A4 reference at 440 Hz, its measured frequency should be near 440 Hz, its note A4, and its cents near zero. This procedure measures the source audio; the separately displayed played-base frequency is a reference.

The tuner offers Output L, Output R, Source A, Source B, Expanded carrier A and Expanded carrier B. Source diagnostics are before the shared amplitude envelope and master level, so they can remain measurable with PLAY muted. Expanded carrier choices use actual carrier-phase sine outputs and are silent in the other engines. They are useful when folding or modulation makes the audible waveform's fundamental difficult to identify.

The displayed note convention is **MIDI 60=C4**. A4 reference is adjustable from 400 to 480 Hz in **DETAILS**. The tuner estimates one fundamental. A short stable run of readings gives a stability indication; this is not a calibrated confidence score. Noise, chords, strong modulation and missing fundamentals can create misleading or octave-shifted estimates. Old estimates clear when audio stops or a fresh pitch is unavailable.

The main strip shows stereo output peak bars, RMS and a combined guard count (left plus right altered samples). **DETAILS** adds DC offset, held peaks before the output guard, and separate guard counts for each channel. RMS uses a 100 ms exponential average. Peaks are sample peaks, not intersample true peaks or LUFS. The guard limits the final output to ±0.98; an increasing guard count means the signal before it exceeds that threshold. Lower source levels or the main master to assess the unguarded sound. **RESET PEAKS** clears the held measurements.

## Engines and pages

| Main engine | Contents |
|---|---|
| Coupled core | Original sine/triangle/saw/pulse pair, signed linear FM, PM, sync, folders, stereo shaping, envelopes and motion. |
| Plaits / Warps | Two original 16-model Plaits ports, model-aware macro captions, OUT/AUX blends, and Warps processing. |
| Expanded sources | Two independent source selectors, each with nine methods, plus editable material and sample-level interaction. |

The engine family belongs to the A/B pair; source method choices stay within that family. The shared amplitude controls remain on the main screen for every engine. The **CORE MOTION** page contains the coupled core’s timbre envelope and LFOs; Expanded has its own visible A/B LFOs. Manual/MIDI offers Drone, Keys and Pulse, with HOLD/HIT and last-held-note priority. This remains one played composite voice. The oscillator bank is not an independently articulated polyphonic keyboard allocator.

Existing controls are described in **source/LEGACY_INSTRUMENT_GUIDE.md**. FLUX wiring, calibration and physical input mapping are in **FLUX_ES8_SETUP.md**.

## Voice controls and vocal sounds

[**Every voice: controls, ranges and dependencies →**](VOICE_CONTROLS.md) covers all 29 Coupled, Plaits and Expanded source choices on A/B, plus Speech and Warps routing.

Coupled offers **Sine, Triangle, Saw and Pulse** independently on A and B. Pulse Width is active only for Pulse. A local Core LFO routed to Pulse Width needs at least one Pulse source. Fold, Bias, Sine sub mix and Audio level keep their separate roles; reducing Audio level does not stop outgoing modulation. The Core timbre envelope is distinct from the shared amplitude envelope. Its Release is inactive in settled Drone, while HIT can still retrigger Attack/Decay.

For Speech, select **Plaits / Warps**, choose **Speech** on A or B, then use the named **Bank / Word** menus. Choose **Keys / MIDI** and **Word controls** for whole words; **HIT** auditions the selected target through the current mix after the controls settle. **Prev / Next** wraps within the bank. In Drone, the menu is a **SCAN TARGET** inside the continuous frame scan. Ordinary word selection preserves your mode, routes, mix and held-note settings. Voice/Word modulation can change the live target, so the labels distinguish the base selection from moving CV.

**Speed −1…1** runs slower at negative values and faster at positive values; zero is normal speed. **Prosody −1…1** is **0 flat pitch, +1 natural recorded contour, −1 inverted contour**. Both controls need Word controls, Keys/Pulse and an actual word bank; vowel/phoneme families and Drone leave them inactive. Legacy / scan retains the earlier mode-dependent trigger and direct Morph routing, including Pulse word triggers. The [Speech guide](source/SPEECH_BROWSER_GUIDE.md) explains clear-word setup, OUT/AUX, LPG activity and the phrase editor.

Warps can use **Carrier A** or an internal oscillator. The three internal choices are **Sine / Saw**, **Triangle / Pulse** and **Saw / Noise**: the first name applies to cross-modulation, the second to the vocoder. Internal carrier frequency spans **20–2000 Hz**. Vocoder Noise is unpitched, but Hz remains active as its filter-tone control, with cutoff approximately four times the Hz value and gain compensation. **Pre-gain 1–10** initializes to **4**. **Algorithm** moves through the processing modes, then controls vocoder release toward its freeze endpoint at 8; **Shape** controls formant shift there. **FREEZE / THAW** restores the preceding Algorithm setting. Assigned Algorithm modulation can move away from the freeze endpoint.

Choose **Modulator B**, **Audio source A**, **Audio source B**, **Live input 1**, or **Live input 2**. **LOAD AUDIO** opens the existing source import/recording workspace; choose the matching A/B source there. Loading material does not select the Expanded engine. Dry Balance/Width shape the dry A/B mix and are inaudible at a fully processed mix unless modulation restores some dry signal. The processed Warps signal is mono before the common output stage.

Expanded hides other methods’ controls and retains their settings. **Pair st / Pair cents** on A transpose the A/B pair; **B interval st / B cents** affect B relative to A×ratio. The same scope applies to local **Pair pitch / B pitch** LFO destinations. A/B Levels affect audible output while their modulation remains available.

The method status and control hints explain these effective limits:

| Method | Feedback |
|---|---|
| Wavetable | A short bank fills fewer than 32 grid cells; later cells read its last frame. Thumbnail selection edits a frame without moving the audible scan. |
| Additive | **Odd / even rows** alternates bank rows even after their frequency ratios are edited. |
| Ensemble | One base voice has no detune/spread offset; those settings remain ready for a higher or modulated voice count. |
| Phase distortion | Resonance works in Resonant window and is pitch-limited for antialiasing. Its readout uses base pitch and the observed sample rate; modulation can change the live ceiling. |
| Wave terrain | Radial ripples with X=Y=0 and Y/X=1 traces a fixed radius and can be silent. **OFFSET ORBIT** sets only that side’s X to 0.25; it does not start PLAY or activate an engine. |
| Scanned | HIT/Strike energy or nonzero Audio excitation must excite the spring system. The source note distinguishes loaded audio from live input. |
| Spectral | Response needs at least two analysis cycles. Stored-slot feedback identifies empty frames; Capture Analysis stores the last Live/Held detector result. |
| Granular | The 16-grain pool caps density at `min(100, 15.5 / duration_seconds)` grains/s. Reverse sync changes grain travel; reset sync resets only the unused carrier phase. |

These are base-setting/status readouts, not measurements of every audio-rate modulation sample. The Source Editor names the current sound engine on every page. **ACTIVATE EXPANDED** changes the selected engine explicitly, retains unfinished edits and follows AUTO PLAY. With AUTO PLAY off, it retains playback state.

## Shared Global Motion

Click **GLOBAL MOTION** from the main screen. The panel has **four shared LFOs**, **two assignable envelopes**, and **16 routing rows**. Any source can move several controls on A and B, with an independent amount on each row. Switch **LFO 1–2 / LFO 3–4** to edit a source bank and **ROUTES 1–8 / ROUTES 9–16** to view a route page. These view changes leave hidden sources and routes working. See the [LFO guide](source/GLOBAL_LFO_GUIDE.md) for setup examples.

1. Choose a waveform: **Sine, Triangle, Ramp up, Ramp down, Square, Sample & hold**, or **Smooth random**. Increase **Slew ms** to soften changes in any waveform; zero preserves its original shape.
2. Choose **Free Hz** and set Rate, or **Tempo sync** and set a Division. The saved **Tempo BPM** controls every synchronized LFO. Divisions are 4 bars, 2 bars, 1 bar, 1/2, 1/4, 1/8, 1/16, 1/8 triplet and 1/16 triplet; a bar is four beats.
3. Keep **Free running** for continuous motion, or choose **On note / HIT / Pulse** to restart that LFO on the shared trigger.
4. In a route, select **LFO 1–4, Envelope 1**, or **Envelope 2**, a Destination, and its **Amount %**. Negative amounts reverse the source. Zero amount or Off destination makes that row silent. Several rows may address one destination; their contributions add before bounds are applied.

Each envelope has **Attack ms, Decay ms, Sustain 0–1**, and **Release ms**. It follows the shared note gate and restarts on note / HIT / Pulse events. Keys/MIDI follows held notes; Pulse repeats the envelope automatically. Drone holds the gate and settles at Sustain, so use Pulse or HIT for repeated articulation. The envelopes output 0–1 and affect a sound only through assigned routes. For example, route Envelope 1 to Wavetable A Position with a positive amount for an upward scan, or to Shared Pitch with a negative amount for a pitch drop.

Type a destination name into **Search destinations**. **Current engine + shared** narrows the menus to that engine and shared controls; choose **All engines** when planning another engine's routes. Filtering keeps an existing selection visible and preserves its saved destination. **CLEAR** clears the search. The route status explains when a destination needs a different source method or setting.

Uncheck a route's **ON** box to bypass it while retaining its source, destination and amount. **Bypass all motion** suspends all 16 global routes; select **Motion active** to restore them. Assigned knobs show a range ring and a small badge. Click the badge to open Global Motion with a matching route page and its LFO bank visible. The ring shows the assigned range while the knob continues to edit its base value.

The 138 destinations include shared pitch and amplitude-envelope controls, Coupled timbre, Plaits/Warps controls, and Expanded source/interaction controls. The six additions are A/B Speech Speed, Speech Prosody and LPG colour; their status follows the actual word-bank and LPG context. Routes follow the selected engine and method. A route targeting another engine or an unavailable method remains saved and shows why it is inactive. Ordinary sound controls keep their base values and remain editable; the LFO does not write animated values into them or into Undo history.

Amount is a percentage of the destination's documented range. Positive-valued logarithmic destinations scale the base value; linear destinations add an offset, and effective values remain bounded. **Shared Pitch uses 12 semitones at 100%**, with the combined offset bounded to ±48 semitones. Use small amounts for fine motion. The panel's output/phase bars reflect audio-engine snapshots and remain static while DSP is off.

For a full-bank wavetable sweep, use Expanded Wavetable A with **Position 0.5**, route **LFO 1 → Expanded · A Position** at **50%**, and reduce A's local LFO amount to zero if only the shared sweep is wanted. Add another row from LFO 1 to B's Pan at a smaller amount to hear coordinated motion.

The original 18 factory presets keep their global routes Off. The 12 new examples demonstrate LFO and envelope assignments. SAVE SOUND and scene capture store source settings, routes and bypasses; sound Undo/Redo covers intentional panel edits. The existing local engine LFOs remain available and add their own movement.

## Expanded source methods

Choose **EXPANDED** if another engine is selected. Choose A and B independently on the two oscillator cards. The visible parameters follow the selected method. A's transpose changes the pair; B's interval and cents are relative to A multiplied by the interaction section's B/A ratio.

| Method | Implemented behavior |
|---|---|
| Classic | Sine, triangle, saw and pulse, with periodic discontinuity/slope correction and pulse width. |
| Wavetable | 1–32 user frames, 2048 samples per cycle, smooth/stepped frame traversal, linear scan or an 8×4 grid, eleven spectral mip levels. |
| Additive | Up to 32 editable sine partials, with ratio stretch, spectral tilt, odd/even balance and per-partial frequency/amplitude/phase/pan. |
| Ensemble | Up to 8 oscillators using the first eight bank entries, with detune, stereo spread and waveform choice. |
| Phase distortion | Breakpoint, sinusoidal and resonant-window phase mappings. |
| Wave terrain | A controlled orbit through four mathematical surfaces. |
| Scanned | A bounded 32-point spring system, with independent physical motion and audible scanning pitch, strikes and audio excitation. |
| Spectral | Live 32-harmonic analysis at a specified source fundamental, hold, sixteen stored spectral frames, frame interpolation and spectral transforms. |
| Granular | A 16-grain pool per side using loaded or recorded audio, source position, duration, density, root-note tuning, transpose, reverse, scatter and stereo placement. |

All models are original implementations or, in the separate legacy engine, credited Mutable Instruments ports. The new methods are not measured clones of individual Eurorack modules.

### Interaction and motion

The visible **INTERACTION** column provides signed linear FM in both directions, PM, self-PM feedback, frequency ratio, hard/reversal sync and phase restart. The two sources can use different methods. Modulation uses source signals before their audible level controls, so a source can modulate while its audible level is zero.

PM and reset sync do not remap granular sample positions. Reverse sync reverses Granular B’s travel, and signed FM changes grain read speed; transposition and random pitch factors are fixed at grain birth. Model-specific inactive controls are dimmed and their stored values retained. Each side has a sine LFO with a signed amount; method notes and contextual destination help describe what each route changes.

Expanded processing runs at the host sample rate. Mip tables and waveform correction reduce specific aliasing sources. Strong FM/PM, nonlinear folding, terrain/scanned waveforms and extreme sample transposition can still alias. The original coupled core retains its 4× processing path.

### Hardware gestures

Expanded has its own Gesture 1/2 destinations in the INTERACTION column. The FLUX window still supplies calibrated, depth-scaled gesture signals, pitch and expression. Choose an Expanded destination there in the source controls; its mapping is independent of the Core/Plaits target menu in the hardware window. FLUX VEL applies once after engine selection. The physical setup still uses ES-8's four analog inputs; it does not add FLUX duophonic allocation or MIDI/MPE parsing.

Audio/excitation selectors on AUDIO / SPECTRA are session routing settings and start with loaded audio. If ES-8 inputs 1–4 carry FLUX control voltages, select a genuinely available audio input before recording external audio; the loaded-audio workflow requires no external input.

## Edit waves and partials

Click **EDIT WAVES** for an Expanded Wavetable source, or **EDIT PARTIALS / EDIT VOICES** for Additive or Ensemble. The editor opens on **TABLES / BANKS** with that A/B side selected. Plaits' Wavetable model uses its own built-in banks; these editors belong to Expanded.

A fresh instance starts with **eight independent editable frames on each side**, progressing from a sine wave toward brighter harmonic shapes. The thumbnail strip labels unchanged initial material **Starter bank · 8 frames** and changed/imported committed material **Custom bank**. It draws the actual current waveforms, marks unfinished drafts and keeps the selected frame visible. Click a thumbnail to select its editing frame; use the strip's arrows to page through larger banks. Factory sound recall keeps the current material banks.

Thumbnail selection only changes the frame being edited. It does not move the audible scan, apply a draft or discard work. Each A/B frame retains its own drawing while navigating.

Choose a frame and draw in the 128-point editor. **APPLY** commits the draft and retains the previous playing/stopped state after rebuilding. **APPLY & LISTEN** commits and starts the current mix after success. Playback pauses during buffer replacement. The nearby **PLAY / STOP** control and **PANIC** remain authoritative; stopping during an update prevents a later callback from restarting playback. Apply & Listen does not solo the edited oscillator or move the scan to the edited frame.

The context line distinguishes the frame being edited from the audible Position or grid scan, including motion and an inactive engine/method. Editing frame 3 does not itself select frame 3 for playback. Imported cycles retain 2048-sample storage; the drawing display is a reduced editable view.

Use **AUDITION FRAME** beside the frame context to hear exactly that cycle for three seconds. It previews an unfinished drawing when one exists, otherwise the applied frame. It temporarily solos the selected A/B wave through the preview path, including when that source normally uses another method or engine. Linear/grid scanning and timbre modulation do not move the preview. No draft is applied or discarded, and neither Undo history changes. Normal completion restores the prior playing/stopped state; **STOP PREVIEW**, Stop, PANIC or a newer sound/material change cancels it and keeps playback stopped.

Waveform drafts stay with each A/B frame; partial drafts stay with each A/B row. Navigation, unrelated commits and host material restores retain them. **REVERT** discards only the selected draft. **SAVE SOUND** stores applied material, so apply a draft before including it in a sound preset. **SAVE WORKSPACE** and automatic workspace checkpoints also preserve unfinished drafts for explicit recovery after closing. Both Undo/Redo histories remain limited to the open instance.

**IMPORT TABLE** accepts WAV/AIFF audio with explicit samples-per-frame (16–16384) and frame-count (1–32) settings. The file must have exactly that shape; unrelated proprietary wavetable container formats are not guessed. Cycles are periodically resampled, DC removed and normalized. The frame arrows reorder adjacent frames. Increasing Frames in bank copies the final existing frame.

Wave generation offers original Fourier, Walsh and Daubechies D4 methods. **REPLACE FRAME** generates the selected frame; **REPLACE BANK** fills the current bank with variations. These are original mathematical generators, not copied manufacturer banks.

To extract a cycle from loaded/recorded audio, set its start and cycle length in milliseconds, then **CAPTURE FRAME**. This is explicit periodic extraction, not automatic cycle detection. At 110 Hz, one cycle is approximately 9.091 ms.

The partial editor controls frequency ratio, amplitude, phase in cycles and pan for 32 entries. Additive uses up to 32 entries; Ensemble uses the first eight. Its **APPLY** and **APPLY & LISTEN** buttons commit the selected row. **RESET HARMONIC BANK** restores the harmonic default organization. There are no independent per-partial envelopes or MIDI voice allocator in this release.

Material **UNDO / REDO** restores up to 16 successful committed material changes, including banks, source audio and stored spectra. Failed or canceled work does not create an entry. This history is separate from **UNDO SOUND / REDO**, which retains up to 32 numeric sound changes and groups repeated changes to one control until a 250 ms pause. Factory/file/scene recalls establish a new sound-history baseline. Neither history saves a playback command; Stop and PANIC still win.

## Load, record and analyze audio

Click **LOAD / RECORD** under Granular, **AUDIO / CAPTURE** under Spectral, or **EXCITATION AUDIO** under Scanned. **AUDIO / SPECTRA** opens with that side identified. **LOAD AUDIO** retains the prior playback state after a successful load; **LOAD & LISTEN** explicitly starts the current mix after success. Recording and **STOP REC** leave playback stopped after the take. One-second original factory sources are included through initialization: A at 110 Hz and B at 220 Hz.

Loaded WAV/AIFF material is capped at ten seconds and the first two channels are averaged to mono. Its sample-rate metadata is preserved. Recording is explicit and uses isolated staging buffers, leaving the current source intact until recording finishes. Choose Input 1 or Input 2 and press RECORD; STOP commits the measured recorded length. A changed sample rate cancels the take and retains the prior source. PANIC in either window cancels pending or active recordings and keeps the previous source.

If a native file decoder times out, its staging buffer is held aside until its late completion arrives. The previous playable source is retained. Wait for the completion message, then retry the import; if the decoder never returns, reopen the patch. Other available decoder paths remain independent. This prevents an old file completion from being accepted as a new file.

For spectral capture:

1. Select **Spectral** on the desired main oscillator card.
2. Click **AUDIO / CAPTURE**, then choose loaded audio or a live input on AUDIO / SPECTRA.
3. Set **Analysis Hz** to the audio source's root; A's factory source is 110 Hz, B's 220 Hz.
4. Use **Live analysis**, allow the response to settle, select a store slot and press **CAPTURE ANALYSIS**. Keep Max audio running until capture completes. Capture stores the last Live/Held analysis; Stored does not re-analyze its selected frame.
5. Choose **Stored spectra** and move Spectrum frame to interpolate saved amplitudes.

This is harmonic amplitude analysis with an explicit analysis frequency. It does not perform arbitrary FFT partial tracking, automatic input-pitch detection or preservation of incoming phase. The played note controls resynthesis independently of the analysis tuning.

For granular playback, **Source root MIDI** is the keyboard note that reproduces the source at its original speed. Factory A uses 45 and B 57. This parameter describes your source; it does not detect its pitch. Density is bounded by duration and the 16-grain pool. Very high requested densities can therefore be limited, and a full pool can drop new grains.

## Starting sounds

The 30 factory sounds contain **21 Drone and nine Pulse presets**. The original 18 listed below contain 14 Drone and four Pulse; [12 additional examples](#new-factory-examples) complete the browser. No factory recalls Keys. Startup remains **11 Editable wavetable + sine**, in Drone with playback stopped.

| Play mode | How it plays |
|---|---|
| **Drone** | Sustains continuously while PLAY is on. Use it for continuous oscillators, scanning and evolving textures. |
| **Pulse** | Retriggers automatically at **PULSE Hz** while PLAY is on. The four original Pulse presets below recall their own rates. |
| **Keys / MIDI** | Responds to incoming MIDI notes or the manual HOLD/HIT controls. Select it manually when you want performed articulation. |

Loaded user sounds retain their saved mode, including Keys. Selecting a factory preset recalls that factory's mode; afterward you can choose another mode manually. The word “pulse” in **04 Sync and pulse** describes the oscillator waveform, so that preset stays in Drone. **09 Speech + ring** also stays in Drone.

| Preset | Factory sound | Play mode | Pulse Hz |
|---|---|---|---|
| 01 | Clean coupled pair | Drone | — |
| 02 | Through-zero pair | Drone | — |
| 03 | Phase and fold | Drone | — |
| 04 | Sync and pulse | Drone | — |
| 05 | FM envelope | **Pulse** | **2** |
| 06 | Slow stereo folds | Drone | — |
| 07 | Plaits — wavetable motion | Drone | — |
| 08 | Plaits — string + resonator | **Pulse** | **1.2** |
| 09 | Plaits — speech + ring | Drone | — |
| 10 | Plaits — percussion pair | **Pulse** | **2.2** |
| 11 | Editable wavetable + sine | Drone | — |
| 12 | Additive spectrum | Drone | — |
| 13 | Eight-voice ensemble | Drone | — |
| 14 | Phase distortion + FM | Drone | — |
| 15 | Wave terrain | Drone | — |
| 16 | Scanned string | **Pulse** | **0.8** |
| 17 | Spectral capture | Drone | — |
| 18 | Recorded grains | Drone | — |

These presets are parameter starting points; their listening quality requires auditioning. Factory selection retains your current editable material and imported waves or recordings.

## Save sounds and scenes

**SAVE SOUND** uses format `dual-oscillator/9`, storing 432 sound parameters (the frozen 326 format-8 fields plus 106 sequencer settings) plus the current material and captured scene materials. Cycles, partial banks and stored spectral amplitudes are embedded in the JSON. Current and scene-only source audio is collected into immutable 32-bit float WAV files beside the preset. The JSON commits last; an interrupted or failed save preserves the previous saved sound. Keep the JSON and its WAV sidecars together when moving a sound. Saving uses the Node for Max runtime included with desktop Max; no package installation is needed.

Only applied material and applied phrase settings are saved or captured into scenes. Unfinished wave/partial/phrase drafts and Undo/Redo histories are excluded from sound presets. Use **SAVE WORKSPACE** in the source editor to preserve the current applied sound, captured scenes and their audio, every unfinished wave/partial edit, unfinished phrase text, and editor selection together.

Workspace changes are saved automatically after edits settle. Its footer reports pending saves, completion and unfinished-edit counts. On macOS, checkpoints live under `~/Library/Application Support/Complex Dual Oscillator/Workspaces`, separate from your sound presets. Closing stages the latest checkpoint; the next launch can complete an interrupted disk commit. A fresh instance leaves the previous checkpoint available and starts with normal defaults.

Click **RECOVER WORKSPACE** to restore that earlier workspace. Recovery first preserves the current workspace, then restores the previous applied sound and drafts with playback stopped. It also restores the selected editor, frame/partial, master level and display choices. Recovery is manual and does not restore Undo/Redo history. Hardware calibration and audio-input routing remain separate settings.

Formats 1–8 import with their original parameter meanings. The frozen 326 format-8 fields remain intact in current and captured scene values; each older section gains 106 defaults with the sequencer disabled and lane targets/amounts Off/zero.  Format 7 retains its frozen 282-field contract; the two new LFOs receive defaults and routes 9–16 start Off with zero amounts in the current sound and both scenes. Saved source IDs remain 1/2 for LFO 1/2 and 3/4 for Envelope 1/2; the new LFO 3/4 use IDs 5/6, and all 138 destination IDs stay unchanged. Format 6 retains its frozen 260-field contract and existing Speech choices. Formats 1–6 acquire A/B LPG colour 0.5 and default phrase settings; the original 132 modulation destination IDs remain stable. Formats 1–3 acquire disabled global routes; version 3 still requires all 196 original controls. Version 4 retains all 231 original controls and routes; the added enabled switches default on, master bypass defaults off, and slew defaults to zero. New envelopes remain inaudible until assigned. Formats 1–5 acquire **Legacy / scan** Speech routing, zero Speed/Prosody, Carrier A, Modulator B and the explicit vocoder pre-gain default. The same migration applies to captured scenes and workspace checkpoints. Phrase text is a workspace draft; only applied phrase slots belong to sound presets. Hardware calibration and analysis/recording input choices remain separate settings; the new Warps modulator choice is part of the sound. SAVE SOUND does not save PLAY, master volume or monitoring choices.

Scene morphing interpolates numeric controls with appropriate logarithmic scaling where specified. Discrete methods switch at the midpoint. When scene materials differ, their midpoint replacement stops playback and leaves it stopped; press Play after completion. Host material restores, initialization and recording do not inherit an editor's Apply & Listen request. The numeric state commits only after its corresponding material restore succeeds. Invalid or missing source files are reported.

## Verification and source

The source generators and verification programs are included under `source/`. Detailed limits are in **source/verification_notes.md**, **source/EXPANDED_DSP_NOTES.md**, **source/SAMPLE_SPECTRAL_NOTES.md**, **source/MATERIALS_CONTRACT.md** and **source/MONITOR_CONTRACT.md**.

Offline checks execute mechanically translated versions of the Gen equations and deterministic mocks of Max's control APIs. Graph audits inspect the actual serialized patch cords, parameter routes and presentation rectangles. They do not execute Max's compiler, native fzero~, audio decoder, dialogs or UI renderer. The package manifest records every delivered file's hash.

The retained **Offline_Reference_Demo.wav** demonstrates the older coupled-core numerical reference only. It is not a recording of this release in Max or of the expanded source engines.

Original host/expanded DSP is MIT-licensed in LICENSE_HOST.txt. Plaits/Warps are by Émilie Gillet, with Max ports by Volker Böhm; their unmodified binaries and notices remain bundled. See THIRD_PARTY.md and dependency_manifest.json.
