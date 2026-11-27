# Complex Dual Oscillator

A Max/MSP instrument with three selectable engines: a coupled oscillator core, two Plaits sources with Warps, and an independently selectable nine-method A/B synthesis section. The Expanded playing controls, shared amplitude envelope, measured tuner and stereo output meters are on the main screen. The FLUX/ES-8 connection is optional.

**Version 0.6.3** · [Download the complete ZIP](https://github.com/modelcollapse/complex-dual-oscillator/releases/download/v0.6.3/Complex_Dual_Oscillator_v0_6_3.zip) · [Native checks](NATIVE_CHECKS.md) · [Build and testing](TESTING.md) · [Changes](CHANGELOG.md)

Extract the complete package and open **Complex_Dual_Oscillator.maxpat**. Desktop Max with Gen is required. Computer audio and Manual/MIDI work without ES-8 or a breakout box.

![Wavetable A/B playing surface in native Max](media/images/screenshots/types/02-wavetable.jpg)

*Native Max screenshot of the v0.6.3 Wavetable A/B playing surface in a factory/demo state.*

## Native interface screenshots

The [oscillator type gallery](media/images/screenshots/OSCILLATOR_TYPES.md) contains current v0.6.3 views. The two editing-workflow captures below are retained from v0.6.2; their footer identifies that version.

[**Browse all oscillator types →**](media/images/screenshots/OSCILLATOR_TYPES.md) — native views of all nine Expanded methods, plus the Coupled and Plaits / Warps engines.

![Wavetable and partial editing in native Max](media/images/screenshots/02-wavetable-editor.jpg)

*Wave and partial editors put Apply, Apply & Listen, Play/Stop, Undo/Redo and Revert beside the material. Edit status identifies work that has not been applied.*

![Audio and spectral workspace in native Max](media/images/screenshots/03-audio-spectra.jpg)

*Audio/Spectra provides local loading, recording, playback and spectral-capture controls. These captures use factory/demo material. Screenshots show the interface; audio behavior and test limits are documented separately.*

<details>
<summary>Earlier main-screen capture — v0.6.2</summary>

![Earlier v0.6.2 Expanded playing surface in native Max](media/images/screenshots/01-main-expanded.jpg)

*Retained factory/demo capture from v0.6.2. The current v0.6.3 oscillator views are in the gallery above.*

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

The saved sound identifier remains `dual-oscillator/3` for compatibility. The methods are original implementations and credited Mutable Instruments ports; this project does not claim measured emulation of individual Eurorack modules.

## Direct controls

The patch opens directly to Expanded, using starting sound 11 (Wavetable A / Classic B), muted at −18 dB. The previous Expanded landing page and OPEN SOURCE CONTROLS step are removed. Choose each source method on its card; its controls, LFO and the interaction column remain visible together.

| Action | Direct access |
|---|---|
| Choose an engine | COUPLED, PLAITS / WARPS or EXPANDED buttons. There is no duplicate Engine menu. |
| Shape Expanded A/B | Method controls, tuning, level, pan, folding, LFOs and interaction share one view. |
| Set amplitude | Attack, Decay, Sustain and Release stay below every engine. They articulate Keys/Pulse; Drone sustains continuously. |
| Check tuning and level | Tuner, source selector, stereo peak/RMS meters and guard status remain visible. DETAILS opens the full monitor; RESET clears held peaks and guard counts. |
| Edit source material | The contextual button on A or B opens that source’s waves, partials or audio workspace directly. |
| Hear or recover material edits | Local Apply, Apply & Listen, Play/Stop, Revert and material Undo/Redo sit beside the editor. |
| Recover a sound-control change | UNDO SOUND and REDO near the factory menu affect numeric sound controls. |
| Edit Core modulation | CORE MOTION appears when Coupled is selected. Loading another engine reveals that engine’s controls. |

The source editors retain their detailed pages, but opening them no longer requires a separate performance window. Editor navigation selects A/B and its workspace without changing engine, method, PLAY or recording state. Existing sound parameters and material formats remain compatible.

## Start here

1. Use one active top-level instrument copy at a time. Save applied material before closing the previous patch; drafts and histories belong to that open instance. Extract this complete folder and open **Complex_Dual_Oscillator.maxpat** from it. Keep its Gen, JavaScript, external bundles and companion patches together.
2. Use desktop Max with Gen available. The supplied Plaits/Warps externals contain macOS arm64/x86_64 and Windows x86_64 binaries. No new third-party external is required for the expanded engines or tuner.
3. Choose your audio device with **AUDIO SETTINGS**. Your computer audio output works with **Manual / MIDI** selected; ES-8 and the breakout box are not required.
4. The patch opens to **EXPANDED**, with **11 Editable wavetable + sine** selected. Wait for material initialization, then press **PLAY**. It starts muted at −18 dB.
5. Choose the method on either oscillator card and adjust its controls directly. Tuning and levels are below the playing surface. Click **EDIT WAVES**, **EDIT PARTIALS**, **EDIT VOICES**, **EXCITATION AUDIO**, **AUDIO / CAPTURE** or **LOAD / RECORD** when the selected method needs material editing.

Version 0.6.3 passed **32 native Max checks**, including all 18 factory-mode recalls, repeated Pulse gates and nonzero guarded audio for presets 05/08/10/16 without MIDI, manual MIDI/HOLD gates and saved Keys/MIDI recall. **Local macOS offline verification passed 25 of 26 suites**; macOS blocked the UBSan runtime before DSP stress could execute. The [native report](verification_native_ux.json), [offline report](verification_release.json) and any linked CI run give their exact source hashes and scope. Earlier 0.6.2 results remain historical. Listening quality, real-time CPU stability and ES-8 hardware behavior require separate evidence; screenshots show interface states. See [NATIVE_CHECKS.md](NATIVE_CHECKS.md) and [TESTING.md](TESTING.md).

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

The shared amplitude controls remain on the main screen for every engine. The **CORE MOTION** page contains the coupled core’s timbre envelope and LFOs; Expanded has its own visible A/B LFOs. Manual/MIDI offers Drone, Keys and Pulse, with HOLD/HIT and last-held-note priority. This remains one played composite voice. The oscillator bank is not an independently articulated polyphonic keyboard allocator.

Existing controls are described in **source/LEGACY_INSTRUMENT_GUIDE.md**. FLUX wiring, calibration and physical input mapping are in **FLUX_ES8_SETUP.md**.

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

PM and periodic sync do not remap granular sample positions. Granular signed FM changes grain read speed; transposition and random pitch factors are fixed at grain birth. Model-specific inactive controls are dimmed and their stored values retained. Each side has a sine LFO with a signed amount; method notes and contextual destination help describe what each route changes.

Expanded processing runs at the host sample rate. Mip tables and waveform correction reduce specific aliasing sources. Strong FM/PM, nonlinear folding, terrain/scanned waveforms and extreme sample transposition can still alias. The original coupled core retains its 4× processing path.

### Hardware gestures

Expanded has its own Gesture 1/2 destinations in the INTERACTION column. The FLUX window still supplies calibrated, depth-scaled gesture signals, pitch and expression. Choose an Expanded destination there in the source controls; its mapping is independent of the Core/Plaits target menu in the hardware window. FLUX VEL applies once after engine selection. The physical setup still uses ES-8's four analog inputs; it does not add FLUX duophonic allocation or MIDI/MPE parsing.

Audio/excitation selectors on AUDIO / SPECTRA are session routing settings and start with loaded audio. If ES-8 inputs 1–4 carry FLUX control voltages, select a genuinely available audio input before recording external audio; the loaded-audio workflow requires no external input.

## Edit waves and partials

Click **EDIT WAVES** for an Expanded Wavetable source, or **EDIT PARTIALS / EDIT VOICES** for Additive or Ensemble. The editor opens on **TABLES / BANKS** with that A/B side selected. Plaits' Wavetable model uses its own built-in banks; these editors belong to Expanded.

Choose a frame and draw in the 128-point editor. **APPLY** commits the draft and retains the previous playing/stopped state after rebuilding. **APPLY & LISTEN** commits and starts the current mix after success. Playback pauses during buffer replacement. The nearby **PLAY / STOP** control and **PANIC** remain authoritative; stopping during an update prevents a later callback from restarting playback. Apply & Listen does not solo the edited oscillator or move the scan to the edited frame.

The context line distinguishes the frame being edited from the audible Position or grid scan, including motion and an inactive engine/method. Editing frame 3 does not itself select frame 3 for playback. Imported cycles retain 2048-sample storage; the drawing display is a reduced editable view.

Waveform drafts stay with each A/B frame; partial drafts stay with each A/B row. Navigation, unrelated commits and host material restores retain them. **REVERT** discards only the selected draft. Drafts and both histories last while this instrument instance remains open. **SAVE SOUND** stores applied material, so apply a draft before saving it.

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
4. Use **Live analysis**, allow the response to settle, select a store slot and press **CAPTURE SPECTRUM**. Keep Max audio running until capture completes.
5. Choose **Stored spectra** and move Spectrum frame to interpolate saved amplitudes.

This is harmonic amplitude analysis with an explicit analysis frequency. It does not perform arbitrary FFT partial tracking, automatic input-pitch detection or preservation of incoming phase. The played note controls resynthesis independently of the analysis tuning.

For granular playback, **Source root MIDI** is the keyboard note that reproduces the source at its original speed. Factory A uses 45 and B 57. This parameter describes your source; it does not detect its pitch. Density is bounded by duration and the 16-grain pool. Very high requested densities can therefore be limited, and a full pool can drop new grains.

## Starting sounds

Factory recall selects the play mode that suits each sound: **14 Drone presets and 4 Pulse presets**. No factory preset starts in Keys mode. Startup remains **11 Editable wavetable + sine**, in Drone with playback stopped.

| Play mode | How it plays |
|---|---|
| **Drone** | Sustains continuously while PLAY is on. Use it for continuous oscillators, scanning and evolving textures. |
| **Pulse** | Retriggers automatically at **PULSE Hz** while PLAY is on. The four Pulse presets below recall their own rates. |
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

**SAVE SOUND** uses format `dual-oscillator/3`, storing 196 sound parameters plus the current material and captured scene materials. Cycles, partial banks and stored spectral amplitudes are embedded in the JSON. Source audio is written as 32-bit float WAV files beside the preset. Keep the JSON and its WAV sidecars together when moving a sound.

Only applied material is saved or captured into scenes. Unfinished editor drafts remain in the open instance; draft and Undo/Redo histories are not part of the sound file.

Versions 1 and 2 import into the expanded format, retaining their original parameter meanings and filling new defaults. Hardware calibration and input-routing choices remain separate from sound presets. SAVE SOUND does not save PLAY, master volume or monitoring choices.

Scene morphing interpolates numeric controls with appropriate logarithmic scaling where specified. Discrete methods switch at the midpoint. When scene materials differ, their midpoint replacement stops playback and leaves it stopped; press Play after completion. Host material restores, initialization and recording do not inherit an editor's Apply & Listen request. The numeric state commits only after its corresponding material restore succeeds. Invalid or missing source files are reported.

## Verification and source

The source generators and verification programs are included under `source/`. Detailed limits are in **source/verification_notes.md**, **source/EXPANDED_DSP_NOTES.md**, **source/SAMPLE_SPECTRAL_NOTES.md**, **source/MATERIALS_CONTRACT.md** and **source/MONITOR_CONTRACT.md**.

Offline checks execute mechanically translated versions of the Gen equations and deterministic mocks of Max's control APIs. Graph audits inspect the actual serialized patch cords, parameter routes and presentation rectangles. They do not execute Max's compiler, native fzero~, audio decoder, dialogs or UI renderer. The package manifest records every delivered file's hash.

The retained **Offline_Reference_Demo.wav** demonstrates the older coupled-core numerical reference only. It is not a recording of this release in Max or of the expanded source engines.

Original host/expanded DSP is MIT-licensed in LICENSE_HOST.txt. Plaits/Warps are by Émilie Gillet, with Max ports by Volker Böhm; their unmodified binaries and notices remain bundled. See THIRD_PARTY.md and dependency_manifest.json.
