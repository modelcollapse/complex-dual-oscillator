# Editable source materials — v0.4

## Host integration

Object: `js oscillator_materials.js #1` in `Expanded_Oscillators.maxpat`. `#1` is the main patch's `#0` instance namespace. Call `init` after the named buffer objects exist. Initialization generates original factory waves cooperatively and leaves PLAY muted. Shared `Global` methods are installed synchronously when the script is loaded, before `init` runs.

Initialization also generates one second of original harmonic audio per side at48kHz (A110Hz, B220Hz), with10ms edge fades. Spectral and granular sources therefore have material before the user loads a file. These arrays follow the same save-to-WAV-sidecar path as recordings; they are not recordings of hardware or native Max output.

Outlets: 0 status string; 1 reserved; 2 messages `ready 0/1`, `record_begin side`, `record_cancel side`. Side is 0=A or 1=B. All table/source commits send `#parent-expanded-mute bang`, wait 60ms for the parent's fade, then set `x_ready 0` immediately before writing buffers. They set `x_ready 1` when all material writes finish. Staging file imports and recording set the busy flag but preserve current playable buffers until commit. No callback enables PLAY.

Control sends:

- `#parent-expanded-params`: runtime or DSP parameters. `source_frames_a/b`, `source_sr_a/b`, `sp_capture_a/b`, `x_ready`, and the sound fields below.
- `#parent-expanded-ui`: sound fields `x_a_frames`, `x_b_frames`, `x_a_spectral_store`, `x_b_spectral_store`. Parent must mirror these into the saved sound state. The same values also reach Gen directly.
- `#parent-material-control`: root may route to this JS object for `restore` or other public messages.

Required buffers, scoped with `#1-`:

| Suffix | Shape | Meaning |
| --- | --- | --- |
| wtA, wtB | 720896 samples, mono | 11 mip levels × 32 frame slots × 2048 samples; index `(level*32+frame)*2048+phaseSample`. |
| partialA, partialB | 32 samples, 4 channels | Channels: frequency ratio, amplitude, phase cycles, pan −1..1. Additive reads all32 rows; ensemble uses first8. |
| spectralA, spectralB | 512 samples, mono | 16 saved frames ×32 harmonic amplitudes; Gen can write these on capture. |
| sourceA, sourceB | Actual playable length, mono | Loaded/recorded source, capped at10 seconds. |
| recordA, recordB | 10 seconds, mono | Isolated recording buffers; record~ writes these while sourceA/B remain unchanged. |
| tableImport | Native file length | Isolated decoded waveform import. Completion bang → `import_ready`. |
| sourceImport | At most10 seconds | Isolated decoded sample/restore import. Completion bang → `source_import_ready`. |

## Editing API

All numeric indices are zero-based. Messages with path arguments join Max's path atoms with spaces.

| Message | Behavior |
| --- | --- |
| `select_side 0/1` | Select A/B for material editor. |
| `select_frame index` | Select frame, clamped to existing bank length. |
| `select_partial index` | Select one of32 editable rows. |
| `draw_points list...` | Replace selected frame with2–2048 periodic sample points, resampled to2048. |
| `frame_count n` | Set1–32 frames; expanding copies the last frame. |
| `move_frame index delta` / `move_selected delta` | Swap a frame with previous/next; delta−1 or+1. |
| `generate basis shape brightness` | Generate selected frame; no args uses matching editor controls. |
| `generate_bank basis shape brightness` | Fill all existing frames with variations in shape. |
| `set_partial index ratio amplitude phase pan` | Edit ratio0.0625–64, amplitude0–1, phase0–1, pan−1..1. |
| `apply_partial` | Read currently selected partial editor fields. |
| `harmonic_bank` | Restore32 default partial rows. |
| `capture startMs lengthMs` | Convert a selected source-audio slice to one wavetable cycle; no args reads editor fields. This is explicit periodic extraction, not automatic pitch detection. |
| `import_table path` | Decode file, then require exactly cycle-size × frame-count samples per channel. Settings are explicit. |
| `source_file path` | Inspect WAV/AIFF container metadata, decode at most10seconds without padding a shorter source, and average first two channels to mono. |
| `begin_recording side sampleRate` | Validate idle, allocate/clear stagingrecord buffer, set busy, then emit `record_begin side`. Root starts record~ only after this output. |
| `recording_done side frameCount sampleRate` | Root first stops record~ and provides measured audio-sample count. Copy that exact range into source buffer asynchronously. Reject changed sample rate or fewer than2 frames. |
| `cancel_recording` | Emit record_cancel and retain old source. |
| `capture_spectrum side frame` | First set saved destination, then increment that side's capture counter. Audio DSP stores the current analysis magnitudes at next sample. |

Optional named UI objects, updated silently with `set`: `mat_side`, `mat_frame`, `mat_count`, `mat_points` (128 values), `mat_partial`, `mat_ratio`, `mat_amplitude`, `mat_phase`, `mat_pan`, `mat_status`, `mat_source_status`. Read controls: `mat_basis`, `mat_shape`, `mat_brightness`, `mat_capture_start`, `mat_capture_length`, `mat_import_size` (default2048), `mat_import_frames` (default1).

## Wave generation and mip processing

Cycles are resampled periodically, DC removed and normalized to0.95 peak. Mip construction uses an original radix-2 FFT. Harmonic limits by level are1023,512,256,128,64,32,16,8,4,2,1. DC is removed in every level. Individual levels retain their spectral amplitudes; they are not independently normalized. The DSP selects levels according to pitch. This does not establish alias-free arbitrary modulation.

Basis0 Fourier: weighted sine harmonics; brightness sets count1–64, shape changes spectral falloff, even-harmonic strength and phase offsets. Basis1 Walsh: weighted sequency-ordered Walsh functions; brightness sets component count, shape changes falloff. Basis2 DaubechiesD4: periodic inverse orthonormal wavelet synthesis using the four-tap Daubechies filter; brightness sets active detail scales, shape moves the detail coefficients. These are original waveform generators, not copies of Cursus or any manufacturer's tables.

## Sound and scene persistence

Global name: `dualosc_assets_<parent>`. Public shared methods are callable by the parent Max js:

- `g.busy` is1 during initialization, staging, recording, or commit. Refuse save/capture/restore while busy.
- `g.snapshot()` returns fresh material JSON. It reads Gen-written spectral buffers first; never rely on a cached `.state` after spectral capture.
- `g.validate_state(jsonText)` returns empty string or error, with no buffer mutation. It validates all scalar/range/shape fields and checks audio paths or known in-session audio cache IDs.
- `g.prepare_save(presetPath, optionalStateJson, optionalLabel)` returns JSON suitable for persistence. It writes cached sourceaudio as32-bit-float mono WAV sidecars beside the preset, with unique source IDs in filenames. Pass different labels for current, SceneA and SceneB. The returned references use relative filenames so the preset+sidecars can be moved together. File writes are synchronous and errors throw; the parent must only write the preset after all material preparations succeed.
- `g.resolve_state(jsonText, presetPath)` converts relative audio filenames to paths beside the loading preset. Call for current and both scene material objects before validation/restoration.
- `g.restore_state(jsonText)` validates, stages missing decoded audio, then starts asynchronous commit. It returns after acceptance, not after completion. `.busy` and outletready report completion. No currently playable buffers are modified until all sourcefiles have staged successfully.
- `g.restore_status` is `idle`, `pending`, `success`, or `error`. `g.restore_error` describes an asynchronous restoration error. The parent should apply the associated numeric sound only after busy becomes0 and restore_status is success. An unrelated rejected edit does not change these scoped status fields.
- `restore` message reads JSON from `g.pending` and invokes the same restore path.

Material format `dual-oscillator-materials/1` contains two sides, each with1–32 cycles of2048 numbers,32 four-value partial rows,512 spectral magnitudes, and a source record `{id,path,frames,sample_rate}`. Raw audio is kept in-session by ID for scene restoration; save writes its sidecar. An audio ID alone is not portable. Parent must call prepare_save for every persisted material state. Derived mip buffers are rebuilt. Individual material JSON is limited to8million characters; parent may allow64MiB for the complete sound with both scenes.

## Verification boundary

`verify_materials.cjs` runs the same ES5 implementation in a VM with mocked Max buffer, Task, Global and File objects. It checks numerical FFT/mip and D4 behavior, state validation, task ordering, imports, source persistence and recording. It does not run Cycling'74's native JavaScript engine, native audio decoder, or Gen compiler.

Primary API references: [legacy Buffer](https://docs.cycling74.com/legacy/max8/vignettes/jsbuffer), [buffer~](https://docs.cycling74.com/reference/buffer~/), [legacy File](https://docs.cycling74.com/legacy/max8/vignettes/jsfileobject), [legacy Global](https://docs.cycling74.com/legacy/max8/vignettes/jsglobalobject).
