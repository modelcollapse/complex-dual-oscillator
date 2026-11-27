# Recorded grains and harmonic spectral synthesis

These are original GenExpr implementations, inserted into the same codebox as
the expanded A/B oscillator cores. `expanded_sample_parts.py` is the editable
source. Their feedback therefore requires no Max-level signal feedback loop.

## Spectral engine

Each side analyzes 32 harmonics of an explicit **Analysis Hz** setting. Every
component is multiplied by sine and cosine references and passed through two
cascaded one-pole low-pass filters. Twice the resulting quadrature magnitude
estimates that harmonic's amplitude. Analysis response uses the larger of the
specified response time and two analysis-fundamental periods, limiting leakage
between adjacent components. Components beyond 0.45×sample rate are excluded.

This is **harmonic amplitude analysis**, not a general FFT analyzer, automatic
pitch tracker, arbitrary inharmonic partial tracker, or a measured Spectraphon
implementation. Input tuning matters. Analysis tuning is independent of the
played resynthesis note. The resulting amplitudes drive up to 32 harmonic sine
components, with a short smoothing stage and a taper near Nyquist. Output is
normalized by the greater of one or the summed component amplitudes.

Modes are Live analysis, Hold analysis, and Stored spectra. Hold freezes the
analyzed magnitudes. A capture-counter change stores those 32 magnitudes in one
of 16 slots. Stored mode linearly interpolates adjacent slots. Spectral tilt,
nearest-neighbor blur and integer partial shifts transform the magnitude
distribution. Spectra preserve amplitudes, not incoming waveform phase.

`spectralA` and `spectralB` buffers contain 512 mono samples, in frame-major
order: `frame*32 + partial`. Gen writes captures directly, so the material
controller must read those buffers when saving or capturing sound state.
`sp_capture_a/b` are runtime counters, not sound parameters. A capture requires
the corresponding source to be in Spectral mode and DSP to be running.

The modulation destinations map as follows: Position moves through 15 stored
frame intervals, Column changes blur, and Shape changes spectral tilt by two
units. These controls affect stored and/or synthesized spectra as indicated by
their method labels. They do not retune the analysis automatically.

## Granular engine

Each side reads its own mono source buffer using a pool of 16 grains. Position,
duration, random pitch factor and pan are fixed at birth. A Hann window starts
and ends each grain at zero. Linear sample interpolation and circular source
boundaries permit forward or reverse traversal. Sample positions are scaled
by source sample rate / host sample rate. The **Source root MIDI** value tells
the engine which played note should reproduce the source at its original
speed; it does not detect the source's pitch. Transpose and pitch scatter are
applied in semitones.

Signed effective oscillator frequency continuously changes every active grain's
sample-read speed, so linear FM can reverse traversal. Grain positions do not
implement periodic phase modulation or oscillator sync. A note trigger emits a
grain and resets the emission clock; it does not steal all currently sounding
grains. The host's shared amplitude envelope still controls articulation.

Scheduled density is limited to `15.5 / duration_seconds`. Free slots are used;
if repeated triggers or parameter changes fill all 16 slots, the new emission
is dropped. Audio is normalized by the greater of one or the actual sum of
active Hann windows, preventing overlap bursts from multiplying source peaks.
Source samples beyond ±8 are bounded, and non-finite source samples are zeroed.

The modulation destinations map as follows: Position adds to source position,
Column adds stereo spread, and Shape multiplies grain density by up to a
16-fold factor in either direction, subject to the density and pool limits.

Runtime parameters `source_frames_a/b` and `source_sr_a/b` must reflect the
actual buffer after every import/recording/resize. A zero frame count silences
the engine. Buffer edits occur while the host is muted. No input audio is
recorded simply by enabling this synthesis method; recording is explicit.

Linear interpolation is not a band-limited sample-rate converter. Very high
transposition or deep FM may alias. The spectral sine bank's Nyquist taper
does not establish alias-free PM/FM. Native Max performance and sound still
need listening checks on the target machine.

## Verification

`verify_sample_spectral.py` mechanically compiles the same GenExpr fragment
arithmetic into a scalar C++ reference. It checks two known input harmonics,
analysis/pitch independence, hold/capture, stored-frame interpolation, source
rate conversion at 44.1/48/96 kHz, octave transpose, reverse traversal, finite
pool bounds, missing/corrupt buffers, and the independent meter DSP. It does
not run Cycling '74's Gen compiler or the native pitch-estimation object.
