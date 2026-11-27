# Tables, partial banks, recordings, and spectra

Open **Expanded Oscillators** from the main instrument. The **SOURCES** page chooses a method independently for A and B. The **TABLES / BANKS** and **AUDIO / SPECTRA** pages edit the material those methods use. Pitch, play mode, amplitude envelope, MIDI/FLUX input, master gain, and PLAY remain shared with the main window.

The first open generates original waveform banks and one-second harmonic source recordings in memory: A is based on110Hz, B on220Hz. This gives the granular and live spectral models a source before importing anything. These are synthesized examples, not hardware recordings.

## Edit a wavetable

1. On SOURCES, choose **Wavetable** for A or B.
2. On TABLES / BANKS, select that oscillator. Choose **Frame** to inspect a cycle. All frame numbers start at0.
3. Draw in the128-point waveform editor and press **APPLY DRAW**. Merely drawing does not change the playing bank.
4. The selected frame is resampled to2048 samples, centered and normalized. The manager rebuilds its pitch-dependent mip tables. Wait for ready status, then press PLAY.
5. Return to SOURCES. Linear navigation scans **Position**. Grid navigation uses **Row** and **Column** across an eight-column/four-row map; shorter banks clamp at their last available frame. Choose smooth or stepped interpolation.

**Frames in bank** sets1–32 frames. Expanding copies the final existing frame, which can then be edited. FRAME←/→ swaps the selected frame with its neighbor. Each oscillator has its own material bank.

### Import a table

Set **Samples / frame** and **Frames in file** before pressing **IMPORT TABLE**. The audio must contain exactly that number of consecutive single-cycle frames. The supported frame-size range is16–16384 samples; each imported frame is converted to2048 samples. This version accepts PCM/floating-point WAV and AIFF containers that Max can decode. It does not infer proprietary wavetable metadata or automatically find individual cycles in a recording.

The first two channels, when present, are averaged. Every frame is DC-centered and peak-normalized to0.95. Incorrect dimensions are rejected before the active bank is replaced.

### Generate table material

The generator has three original mathematical bases. **GENERATE FRAME** replaces the selected cycle. **GENERATE BANK** fills the existing bank with shape variations.

| Basis | Shape | Brightness |
| --- | --- | --- |
| Fourier | Changes harmonic falloff, even-harmonic weight, and phase offsets. | Sets the harmonic count from1 to64. |
| Walsh | Changes weighting across sequency-ordered binary functions. | Sets the number of components. |
| DaubechiesD4 | Moves the wavelet detail coefficients. | Sets the number of active detail scales. |

DaubechiesD4 uses the periodic four-tap orthonormal wavelet transform. These generated tables are original algorithms, not copied waveforms or an exact emulation of a Noise Engineering oscillator.

### Capture a cycle from audio

Load or record audio on AUDIO / SPECTRA first. Return to TABLES / BANKS, select the corresponding A/B side, enter **Start ms** and **Cycle length ms**, and press **CAPTURE FRAME**. The selected slice becomes one periodic cycle.

Choose a duration that corresponds to the intended cycle. For example, one cycle at110Hz is approximately9.09ms. The capture operation does not automatically detect or correct the recording's pitch.

## Edit additive and ensemble components

On TABLES / BANKS, select A or B and a **Partial / voice** index. Edit frequency ratio, amplitude, phase in cycles, and pan, then press **APPLY PARTIAL**.

- **Additive** uses up to32 rows, subject to its source controls and high-frequency suppression.
- **Ensemble** uses the first eight rows. Their ratios can form unison, chords, or other tunings.
- **HARMONIC BANK** restores integer ratios and falling amplitudes.

The bank forms one composite sound under the instrument's shared articulation. It is not an eight-note MIDI voice allocator.

## Load or record source audio

Use **LOAD AUDIO** on sideA orB. The first ten seconds are retained, with exact source sample-rate metadata; shorter files retain their actual duration. The first two channels are averaged to mono. This audio supplies granular playback and can be looped into spectral analysis.

To record, choose the logical input channel, press **RECORD**, then **STOP**. The maximum is ten seconds. The patch measures duration in audio samples. Recording takes place in a separate staging buffer; the old source remains available until the completed recording is committed. Empty recordings and sample-rate changes during a take are rejected.

When using the ES-8 for FLUX control, choose the recording/analysis inputs deliberately: logical channels1 and2 may carry control voltage rather than audio. Loaded files and the generated examples work without any external interface.

## Capture spectral material

Choose **Spectral** on SOURCES. Set its analysis frequency to the fundamental of the source being analyzed; the starting generated source roots are110Hz forA and220Hz forB. The engine measures32 harmonic amplitudes. This is harmonic analysis with an explicit source root, not unrestricted tracking of arbitrary spectral peaks.

On AUDIO / SPECTRA, choose a source and a destination spectral frame, then request capture while Max audio is running. The DSP writes that frame on its next processing sample. Sixteen frames are available per side; the Spectral method can read and interpolate those stored amplitudes. The output pitch remains controlled by the played note independently of the source analysis frequency.

## Save and recall

Use **SAVE SOUND** in the main window. It saves the numeric sound, scenes, editable cycles, partial banks, and stored spectral amplitudes. Source audio is written as float WAV sidecars next to the JSON preset. Keep the JSON and its WAV files together when moving the sound.

Scene captures retain their material state. Changes between different waveform/audio/spectral banks are discrete, and material replacement mutes PLAY while buffers are rebuilt. Continuous parameter morphing remains available for numeric controls; the patch does not continuously interpolate the underlying audio files or entire waveform banks.

Material operations report busy/ready. Wait for completion before capturing a scene, loading another sound, or saving. No material operation starts playback automatically.

## Verification status

The table math, file/state handling, and staging order have automated numerical/controller checks. The implementation still requires native Max execution and listening on the target computer. Mip tables reduce wavetable aliasing at static pitches; they do not make strong FM, PM, sync, or nonlinear processing alias-free.
