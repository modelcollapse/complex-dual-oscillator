# Tables, partial banks, recordings, and spectra — v0.9.1

Choose an Expanded method on the main A/B cards, then use its contextual **EDIT WAVES**, **EDIT PARTIALS**, **EDIT VOICES** or audio shortcut. **TABLES / BANKS** and **AUDIO / SPECTRA** edit material for that oscillator. Pitch, play mode, amplitude envelope, MIDI/FLUX input, master gain and playback remain shared with the main window. Plaits' Wavetable model has built-in banks; editable frames belong to Expanded.

**AUTO PLAY** starts enabled for a new session. A changed engine or oscillator waveform/model can start playback after acceptance; turn it off for silent sound selection. Opening an editor or selecting a frame does not start playback. The engine banner identifies offline Expanded editing; **ACTIVATE EXPANDED** explicitly changes the engine and follows AUTO PLAY while retaining unfinished drafts. Startup and workspace recovery stay stopped. Loading a saved sound never starts stopped playback.

The first open generates original waveform banks and one-second harmonic source recordings in memory: A is based on110Hz, B on220Hz. This gives the granular and live spectral models a source before importing anything. These are synthesized examples, not hardware recordings.

## Edit a wavetable

1. Choose Expanded **Wavetable** for A or B, then **EDIT WAVES**.
2. On TABLES / BANKS, choose that oscillator and a **Frame**, using its thumbnail or number. The initial eight starter waves are visible as thumbnails; larger banks have paging. Frame numbers start at 0.
3. Draw in the 128-point editor. **Modified · not applied** identifies a draft; drawing alone does not change the bank.
4. Press **APPLY** to commit while retaining the prior playing/stopped state, or **APPLY & LISTEN** to commit and start the current mix after success. The selected frame is resampled to 2048 samples, centered, normalized and rebuilt into pitch-dependent tables. Playback pauses while buffers change.
5. Use nearby **PLAY / STOP** whenever needed. Stop or PANIC during an update prevents its completion from restarting playback. Failed or canceled work does not start playback.

The context line shows the frame being edited and the source's scan context. Selecting an editor frame does not move the audible scan or solo the source. Linear **Position**, grid **Row / Column**, interpolation and LFO motion still determine the frames heard. Apply & Listen plays the current mix with those settings. The editor also identifies when Expanded or the relevant source method is inactive.

**AUDITION FRAME** previews the selected unfinished drawing, or its applied cycle, for three seconds without applying it or moving the scan. It also works while another engine/method is selected. **STOP PREVIEW**, Stop or PANIC cancels preview and prevents a stale restart.

**Frames in bank** sets1–32 frames. Expanding copies the final existing frame, which can then be edited. FRAME←/→ swaps the selected frame with its neighbor. Each oscillator has its own material bank.

## Drafts, Revert and histories

Each A/B frame retains its own waveform draft, and each A/B partial row retains its numeric draft. Navigation, unrelated material changes and host material restores keep those drafts. Applying clears only the draft that was committed; an edit made during an earlier Apply remains unfinished. **REVERT** discards only the selected wave or partial draft.

Material **UNDO / REDO** restores up to 16 committed changes, including tables, partial banks, loaded or recorded source audio and stored spectra. A failed or canceled operation does not enter history. These buttons retain the previous playback state after successful restoration, subject to a later Stop or PANIC.

The main **UNDO SOUND / REDO** is separate: it retains up to 32 numeric sound changes and groups a knob drag until a 250 ms pause. Factory/file/scene recalls establish a new numeric-history baseline. It does not undo a material bank, draft, recording or playback command.

**SAVE SOUND** and scene capture store applied material only; apply a draft before saving it. **SAVE WORKSPACE** preserves applied sound/scenes, source audio, unfinished A/B wave/partial drafts and editor selection across sessions. **RECOVER WORKSPACE** preserves current work first, then explicitly restores the checkpoint with playback stopped. Fresh startup does not overwrite the previous checkpoint. Sound/material Undo histories belong to the open instance and are not restored.

### Import a table

Set **Samples / frame** and **Frames in file** before pressing **IMPORT TABLE**. The audio must contain exactly that number of consecutive single-cycle frames. The supported frame-size range is16–16384 samples; each imported frame is converted to2048 samples. This version accepts PCM/floating-point WAV and AIFF containers that Max can decode. It does not infer proprietary wavetable metadata or automatically find individual cycles in a recording.

The first two channels, when present, are averaged. Every frame is DC-centered and peak-normalized to0.95. Incorrect dimensions are rejected before the active bank is replaced.

### Generate table material

The generator has three original mathematical bases. **REPLACE FRAME** generates the selected cycle. **REPLACE BANK** fills the existing bank with shape variations. Both are committed material changes and can be undone.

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

On TABLES / BANKS, select A or B and a **Partial / voice** index. Edit frequency ratio, amplitude, phase in cycles and pan. Its **APPLY** preserves the prior playback state after success; **APPLY & LISTEN** explicitly starts the current mix after success.

- **Additive** uses up to32 rows, subject to its source controls and high-frequency suppression.
- **Ensemble** uses the first eight rows. Their ratios can form unison, chords, or other tunings.
- **RESET HARMONIC BANK** restores integer ratios and falling amplitudes.

The bank forms one composite sound under the instrument's shared articulation. It is not an eight-note MIDI voice allocator.

## Load or record source audio

Use **LOAD AUDIO** on side A or B to retain the prior playback state after success, or **LOAD & LISTEN** to start the current mix once loading succeeds. The first ten seconds are retained, with exact source sample-rate metadata; shorter files retain their actual duration. The first two channels are averaged to mono. This audio supplies granular playback and can be looped into spectral analysis.

To record, choose the logical input channel, press **RECORD**, then **STOP REC**. The maximum is ten seconds. The patch measures duration in audio samples. Recording uses a separate staging buffer; the old source remains available until the take is committed. Empty recordings and sample-rate changes during a take are rejected. Recording, completion and cancellation leave playback stopped; use Play afterward.

When using the ES-8 for FLUX control, choose the recording/analysis inputs deliberately: logical channels1 and2 may carry control voltage rather than audio. Loaded files and the generated examples work without any external interface.

## Capture spectral material

Choose **Spectral** on SOURCES. Set its analysis frequency to the fundamental of the source being analyzed; the starting generated source roots are110Hz forA and220Hz forB. The engine measures32 harmonic amplitudes. This is harmonic analysis with an explicit source root, not unrestricted tracking of arbitrary spectral peaks.

On AUDIO / SPECTRA, choose a source and a destination spectral frame, then **CAPTURE ANALYSIS** with Max audio running. Keep audio running until completion. The manager waits briefly for an advancing audio clock and reads the stored magnitudes after settling; the developer contract describes the limits of that check. Sixteen frames are available per side; Spectral can read and interpolate them. The played note controls output pitch independently of analysis frequency.

## Save and recall

Use **SAVE SOUND** in the main window. It saves the numeric sound, scenes, editable cycles, partial banks, and stored spectral amplitudes. Source audio is written as float WAV sidecars next to the JSON preset. Keep the JSON and its WAV files together when moving the sound.

Scene captures retain applied material. Changes between different waveform/audio/spectral banks are discrete. Host scene/file material restores stop playback while rebuilding and leave it stopped, preserving any editor drafts. Continuous parameter morphing remains available; the patch does not continuously interpolate whole audio files or waveform banks.

Local feedback reports work in progress, success or failure. Wait for completion before scene capture, another sound load or saving. Initialization and host material restores leave playback stopped; they do not inherit an earlier Apply & Listen request.

## Verification status

The table math, file/state handling and staging order have automated numerical/controller checks. [Current and historical native evidence](../NATIVE_CHECKS.md) identifies the cases actually executed against each version; the focused 0.9.1 Auto Play run is separate from earlier comprehensive voice checks. Listening and physical-input verification on the target setup remain separate. Mip tables reduce wavetable aliasing at static pitches; they do not make strong FM, PM, sync or nonlinear processing alias-free.
