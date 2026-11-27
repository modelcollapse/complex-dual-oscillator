# Complex Dual Oscillator

A Max/MSP instrument with three selectable engines: a coupled oscillator core, two Plaits sources with Warps, and an independently selectable nine-method A/B synthesis section. The Expanded playing controls, shared amplitude envelope, measured tuner and stereo output meters are on the main screen. The FLUX/ES-8 connection is optional.

**Version 0.6.1** · [Download the complete Max package](https://github.com/modelcollapse/complex-dual-oscillator/raw/refs/heads/main/dist/Complex_Dual_Oscillator_v0_6_1.zip) · [Native startup check](NATIVE_CHECKS.md) · [Testing and build instructions](TESTING.md) · [Changes](CHANGELOG.md)

Version 0.6.1 addresses startup errors reported from native Max in 0.6.0. The earlier offline checks missed unsupported host objects, a multislider message mismatch and Gen variable-scope problems. The compatibility checks have been strengthened; confirmation in native Max is still required.

Extract the complete package and open **Complex_Dual_Oscillator.maxpat**. Desktop Max with Gen is required. Computer audio and Manual/MIDI work without ES-8 or a breakout box.

![Main presentation layout preview](UX_Overview.png)

*Preview generated from the delivered patch data; native Max rendering has not been verified in the build environment.*

## Interface views

The same A/B playing surface exposes each method's relevant controls. These are deterministic layout previews of the delivered patch, with inactive controls dimmed and signal displays left empty.

<details>
<summary>Additive + Ensemble</summary>

![Additive and Ensemble layout preview](media/images/Additive_Ensemble.png)

</details>

<details>
<summary>Spectral + Granular</summary>

![Spectral and Granular layout preview](media/images/Spectral_Granular.png)

</details>

## Sound examples

[Listen to the nine method examples](media/audio/README.md). Each short clip demonstrates an Expanded method using the delivered Gen equations and original factory material. The clips are offline reference renders with fixed attenuation and fades; they are not recordings from native Max. No reverb, mastering or external sound libraries are used. The example notes include the exact settings, automation and measured levels.

Start with [Classic dual FM](media/audio/01_classic_dual_fm.mp3), [Wavetable scan](media/audio/02_wavetable_scan.mp3), or [Granular](media/audio/09_granular_factory_source.mp3). Each clip is eight seconds; the full set covers 72 seconds at 48 kHz stereo, encoded as 256 kbps MP3.

## What changed in 0.6.1

- Replaced the two unsupported host `expr~` objects with stock MSP arithmetic and `sqrt~`, preserving the stereo-width equations.
- Changed waveform-editor refresh to the documented silent `multislider setlist` message with flat numeric arguments.
- Corrected Expanded Gen branch-local variables that were used outside their defining scope, and rewrote the BLEP/BLAMP helpers without the failing `w` identifier.
- Added Gen scope checks and stricter native-message/object contracts to the automated gate.

See [NATIVE_CHECKS.md](NATIVE_CHECKS.md) for the reported failures and how to check this build in a fresh Max session.

## What changed in 0.6.0

- Renamed the instrument and main patch **Complex Dual Oscillator**.
- Retained the direct A/B playing surface, visible shared ADSR, tuner, meters and source-specific editor shortcuts.
- Fixed rapid edits being overwritten by pending method/preset transitions, including engine, articulation and held MIDI pitch.
- Fixed a floating-point phase-wrap boundary that could address the next wavetable frame.
- Isolated timed-out file decoders from subsequent imports, and released completed recording-task references.
- Added reproducible numerical, controller and material stress suites, a consolidated verification command and GitHub Actions verification.
- Added interface layout previews and short, reproducible sound examples.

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
| Edit Core modulation | CORE MOTION appears when Coupled is selected. Loading another engine reveals that engine’s controls. |

The source editors retain their detailed pages, but opening them no longer requires a separate performance window. Editor navigation selects A/B and its workspace without changing engine, method, PLAY or recording state. Existing sound parameters and material formats remain compatible.

UX_Overview.png is a layout preview generated from the actual patch rectangles and UI state. It is not a native Max screenshot.

## Start here

1. Close the previous patch. Extract this complete folder and open **Complex_Dual_Oscillator.maxpat** from it. Keep its Gen, JavaScript, external bundles and companion patches together.
2. Use desktop Max with Gen available. The supplied Plaits/Warps externals contain macOS arm64/x86_64 and Windows x86_64 binaries. No new third-party external is required for the expanded engines or tuner.
3. Choose your audio device with **AUDIO SETTINGS**. Your computer audio output works with **Manual / MIDI** selected; ES-8 and the breakout box are not required.
4. The patch opens to **EXPANDED**, with **11 Editable wavetable + sine** selected. Wait for material initialization, then press **PLAY**. It starts muted at −18 dB.
5. Choose the method on either oscillator card and adjust its controls directly. Tuning and levels are below the playing surface. Click **EDIT WAVES**, **EDIT PARTIALS**, **EDIT VOICES**, **EXCITATION AUDIO**, **AUDIO / CAPTURE** or **LOAD / RECORD** when the selected method needs material editing.

The automated checks cover controller behavior, routing, geometry and numerical DSP. This release has not been opened or auditioned in native Max in the build environment; native compilation, font rendering, CPU use and listening remain to be checked on the target installation. See [TESTING.md](TESTING.md) for the exact scope and commands.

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

Click **EDIT WAVES** for the desired Wavetable source, or **EDIT PARTIALS / EDIT VOICES** for Additive or Ensemble. The editor opens on **TABLES / BANKS** with that A/B side already selected. Choose a frame. Draw in the 128-point editor and press **APPLY DRAW**. Drawing is applied explicitly, not continuously during the drag. Imported cycles retain 2048-sample storage; the drawing display is a reduced editable view.

**IMPORT TABLE** accepts WAV/AIFF audio with explicit samples-per-frame (16–16384) and frame-count (1–32) settings. The file must have exactly that shape; unrelated proprietary wavetable container formats are not guessed. Cycles are periodically resampled, DC removed and normalized. The frame arrows reorder adjacent frames. Increasing Frames in bank copies the final existing frame.

Wave generation offers original Fourier, Walsh and Daubechies D4 methods. **GENERATE FRAME** replaces the selected frame; **GENERATE BANK** fills the current bank with variations. These are original mathematical generators, not copied manufacturer banks.

To extract a cycle from loaded/recorded audio, set its start and cycle length in milliseconds, then **CAPTURE FRAME**. This is explicit periodic extraction, not automatic cycle detection. At 110 Hz, one cycle is approximately 9.091 ms.

The partial editor controls frequency ratio, amplitude, phase in cycles and pan for 32 entries. Additive uses up to 32 entries; Ensemble uses the first eight. **APPLY PARTIAL** commits the edited row. **HARMONIC BANK** restores the harmonic default organization. There are no independent per-partial envelopes or MIDI voice allocator in this release.

Material changes mute PLAY before a buffer is replaced. Wait for readiness, then press PLAY. This avoids listening through a half-written table. Ordinary sound-knob changes use the normal parameter and method-transition behavior.

## Load, record and analyze audio

Click **LOAD / RECORD** under Granular, **AUDIO / CAPTURE** under Spectral, or **EXCITATION AUDIO** under Scanned. **AUDIO / SPECTRA** opens with that side identified. It has separate A/B source displays, file loading, recording, and analysis/excitation selection. One-second original factory sources are included through initialization: A at 110 Hz and B at 220 Hz. They make the spectral and granular starting sounds usable before importing audio.

Loaded WAV/AIFF material is capped at ten seconds and the first two channels are averaged to mono. Its sample-rate metadata is preserved. Recording is explicit and uses isolated staging buffers, leaving the current source intact until recording finishes. Choose Input 1 or Input 2 and press RECORD; STOP commits the measured recorded length. A changed sample rate cancels the take and retains the prior source. PANIC in either window cancels pending or active recordings and keeps the previous source.

If a native file decoder times out, its staging buffer is held aside until its late completion arrives. The previous playable source is retained. Wait for the completion message, then retry the import; if the decoder never returns, reopen the patch. Other available decoder paths remain independent. This prevents an old file completion from being accepted as a new file.

For spectral capture:

1. Select **Spectral** on the desired main oscillator card.
2. Click **AUDIO / CAPTURE**, then choose loaded audio or a live input on AUDIO / SPECTRA.
3. Set **Analysis Hz** to the audio source's root; A's factory source is 110 Hz, B's 220 Hz.
4. Use **Live analysis**, allow the response to settle, select a store slot and press **CAPTURE SPECTRUM**.
5. Choose **Stored spectra** and move Spectrum frame to interpolate saved amplitudes.

This is harmonic amplitude analysis with an explicit analysis frequency. It does not perform arbitrary FFT partial tracking, automatic input-pitch detection or preservation of incoming phase. The played note controls resynthesis independently of the analysis tuning.

For granular playback, **Source root MIDI** is the keyboard note that reproduces the source at its original speed. Factory A uses 45 and B 57. This parameter describes your source; it does not detect its pitch. Density is bounded by duration and the 16-grain pool. Very high requested densities can therefore be limited, and a full pool can drop new grains.

## Starting sounds

All 18 starting sounds remain. The Expanded starting sounds are:

11. Editable wavetable + sine
12. Additive spectrum
13. Eight-voice ensemble
14. Phase distortion + FM
15. Wave terrain
16. Scanned string
17. Spectral capture
18. Recorded grains

These are useful parameter starting points and have not been auditioned in native Max here. Factory selection sets controls while retaining your current editable material. It does not silently overwrite your imported waves or recordings.

## Save sounds and scenes

**SAVE SOUND** uses format `dual-oscillator/3`, storing 196 sound parameters plus the current material and captured scene materials. Cycles, partial banks and stored spectral amplitudes are embedded in the JSON. Source audio is written as 32-bit float WAV files beside the preset. Keep the JSON and its WAV sidecars together when moving a sound.

Versions 1 and 2 import into the expanded format, retaining their original parameter meanings and filling new defaults. Hardware calibration and input-routing choices remain separate from sound presets. SAVE SOUND does not save PLAY, master volume or monitoring choices.

Scene morphing interpolates numeric controls with appropriate logarithmic scaling where specified. Discrete methods switch at the midpoint. If the two scenes use different waveform/audio materials, the material replacement is also a midpoint operation and mutes PLAY until it finishes; it is not a seamless crossfade between different recorded assets. The numeric state only commits after its corresponding material restore succeeds. Invalid or missing source files are reported.

## Verification and source

The source generators and verification programs are included under `source/`. Detailed limits are in **source/verification_notes.md**, **source/EXPANDED_DSP_NOTES.md**, **source/SAMPLE_SPECTRAL_NOTES.md**, **source/MATERIALS_CONTRACT.md** and **source/MONITOR_CONTRACT.md**.

Offline checks execute mechanically translated versions of the Gen equations and deterministic mocks of Max's control APIs. Graph audits inspect the actual serialized patch cords, parameter routes and presentation rectangles. They do not execute Max's compiler, native fzero~, audio decoder, dialogs or UI renderer. The package manifest records every delivered file's hash.

The retained **Offline_Reference_Demo.wav** demonstrates the older coupled-core numerical reference only. It is not a recording of this release in Max or of the expanded source engines.

Original host/expanded DSP is MIT-licensed in LICENSE_HOST.txt. Plaits/Warps are by Émilie Gillet, with Max ports by Volker Böhm; their unmodified binaries and notices remain bundled. See THIRD_PARTY.md and dependency_manifest.json.
