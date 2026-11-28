# Editable source materials — v0.8.0

## Host integration

Object: `js oscillator_materials_v061.js #1` in `Expanded_Oscillators_v061.maxpat`. `#1` is the main patch's `#0` instance namespace. Call `init` after the named buffer objects exist. Initialization generates original factory waves cooperatively and leaves PLAY muted. Shared `Global` methods are installed synchronously when the script is loaded, before `init` runs.

Initialization also generates one second of original harmonic audio per side at48kHz (A110Hz, B220Hz), with10ms edge fades. Spectral and granular sources therefore have material before the user loads a file. These arrays follow the same save-to-WAV-sidecar path as recordings; they are not recordings of hardware or native Max output.

Outlets: 0 status string; 1 reserved; 2 messages `ready 0/1`, `record_begin side`, `record_cancel side`, `history undoCount redoCount`, and `draft waveDirty partialDirty`. Side is 0=A or 1=B; dirty flags describe the selected editors. All playable-buffer commits wait 60 ms for the parent's fade, set `x_ready 0` before writes, and set `x_ready 1` after complete valid buffers. Imports and recording stage independently of the current playable buffers.

Every table/source decode explicitly sets staging `sr` and `sizeinsamps` from validated container metadata, then sends a bounded positive-duration `read`. Native read/import can retain the original one-ms allocation, so automatic resizing is not assumed. Table reads allocate their exact declared frame shape; source reads allocate at most ten seconds/1,920,000 frames and at most two channels. Cache-miss restores allocate the saved source length. Completion rechecks the file header and exact staging allocation; sample rate is never inferred from a possibly rounded millisecond duration.

### Parent transport authority

Accepted operations send `#parent-material-transport material_begin token policy` before busy/mute or staging. The manager retains the same monotonically increasing UX token across asynchronous decoding and commit; this token is distinct from task generations and persists through JS reload in `g.ux_serial`. The parent captures actual prior PLAY and mutes output. The compatibility `#parent-expanded-mute bang` follows begin and must be handled as an internal mute, not a new user Stop.

Policy `keep` retains the previous playing/stopped state after success. `listen` explicitly requests starting the current mix after success. `none` is used by initialization, host material restores and recording; it never resumes. Local mutations default to `keep`. The parent invalidates pending resume when the user issues Stop/PANIC or a newer conflicting transport intention.

`material_success token` is emitted only after commit, `x_ready 1` and `busy(false)`. `material_failure token` ends accepted failures, cancellation, timeouts or deletion without starting playback. A native write or final-activation callback failure attempts to rebuild the preceding committed buffers and restores logical material/history, including the consumed draft; newer draft revisions remain intact. Rejected validation does not begin a transaction or leave a policy armed for later work. Generic `ready 1` is never permission to start PLAY.

Control sends:

- `#parent-expanded-params`: runtime or DSP parameters. `source_frames_a/b`, `source_sr_a/b`, `sp_capture_a/b`, `x_ready`, and the sound fields below.
- `#parent-expanded-ui`: sound fields `x_a_frames`, `x_b_frames`, `x_a_spectral_store`, `x_b_spectral_store`. Parent must mirror these into the saved sound state. The same values also reach Gen directly.
- `#parent-material-control`: root may route to this JS object for `restore` or other public messages.
- `#parent-material-transport`: transaction identity and policy messages above. The manager never writes parent PLAY directly.

Required buffers, scoped with `#1-`:

| Suffix | Shape | Meaning |
| --- | --- | --- |
| wtA, wtB | 720896 samples, mono | 11 mip levels × 32 frame slots × 2048 samples; index `(level*32+frame)*2048+phaseSample`. |
| auditionWT | 22528 samples, mono | Isolated selected-cycle preview: 11 mip levels ×2048 samples; no bank/frame stride. Owned by `frame_audition.js`, not a committed bank. |
| partialA, partialB | 32 samples, 4 channels | Channels: frequency ratio, amplitude, phase cycles, pan −1..1. Additive reads all32 rows; ensemble uses first8. |
| spectralA, spectralB | 512 samples, mono | 16 saved frames ×32 harmonic amplitudes; Gen can write these on capture. |
| sourceA, sourceB | Actual playable length, mono | Loaded/recorded source, capped at10 seconds. |
| recordA, recordB | 10 seconds, mono | Isolated recording buffers; record~ writes these while sourceA/B remain unchanged. |
| tableImport | Native file length | Isolated decoded waveform import. Completion bang → `import_ready`. |
| sourceImport | At most10 seconds | Isolated decoded sample/restore import. Completion bang → `source_import_ready`. |

## Editing API

All numeric indices are zero-based. Messages with path arguments join Max's path atoms with spaces.

UI mutations use `edit command policy ...args`, with `policy` one of `keep`, `listen`, or `none`. The wrapper whitelists apply/draw, partial edits, frame count/order, generators, imports/source loading, cycle/spectrum capture, bank reset, Revert and Undo/Redo commands. Its policy is scoped to that call; an accepted asynchronous request retains its own copy. Initialization, host restore and recording use their dedicated safety paths.

| Message | Behavior |
| --- | --- |
| `select_side 0/1` | Select A/B for material editor. |
| `select_frame index` | Select frame, clamped to existing bank length. |
| `select_partial index` | Select one of32 editable rows. |
| `draft_points 128-scalars...` | Retain unfinished waveform values by A/B + frame; no buffer mutation. |
| `draft_partial key value` | Retain ratio/amplitude/phase/pan edits by A/B + partial row; no buffer mutation. |
| `apply_draw` | Commit the selected dirty waveform draft; reject an unchanged editor. |
| `draw_points list...` | Replace selected frame with2–2048 periodic sample points, resampled to2048. |
| `frame_count n` | Set1–32 frames; expanding copies the last frame. |
| `move_frame index delta` / `move_selected delta` | Swap a frame with previous/next; delta−1 or+1. |
| `generate basis shape brightness` | Generate selected frame; no args uses matching editor controls. |
| `generate_bank basis shape brightness` | Fill all existing frames with variations in shape. |
| `set_partial index ratio amplitude phase pan` | Edit ratio0.0625–64, amplitude0–1, phase0–1, pan−1..1. |
| `apply_partial` | Capture fallback UI fields, then commit the selected dirty partial draft. |
| `harmonic_bank` | Restore32 default partial rows. |
| `capture startMs lengthMs` | Convert a selected source-audio slice to one wavetable cycle; no args reads editor fields. This is explicit periodic extraction, not automatic pitch detection. |
| `import_table path` | Decode file, then require exactly cycle-size × frame-count samples per channel. Settings are explicit. |
| `source_file path` | Inspect WAV/AIFF container metadata, decode at most10seconds without padding a shorter source, and average first two channels to mono. |
| `begin_recording side sampleRate` | Validate idle, allocate/clear stagingrecord buffer, set busy, then emit `record_begin side`. Root starts record~ only after this output. |
| `recording_done side frameCount sampleRate` | Root first stops record~ and provides measured audio-sample count. Copy that exact range into source buffer asynchronously. Reject changed sample rate or fewer than2 frames. |
| `cancel_recording` | Emit record_cancel and retain old source. |
| `audio_clock clock sampleRate` | Silently track the actual advancing DSP clock forwarded by the editor's sample-rate poll. |
| `capture_spectrum side frame` | Require fresh audio, send destination before capture counter, wait 100 ms after requesting capture, require continued clock progress and unchanged sample rate, then read stored magnitudes. |
| `revert_wave` / `revert_partial` | Discard only the selected draft and show the committed values. |
| `undo` / `redo` | Restore committed material from the bounded 16-entry instance history. |

Optional named UI objects: `mat_side`, `mat_frame`, `mat_count`, `mat_points` (128 float values via `setlist`), `mat_partial`, `mat_ratio`, `mat_amplitude`, `mat_phase`, `mat_pan`, `mat_status`, `mat_source_status`, `wave_edit_status`, `partial_edit_status`, `history_status`, and the local operation-status labels. Scalar/label updates use silent `set`. Read controls: `mat_basis`, `mat_shape`, `mat_brightness`, `mat_capture_start`, `mat_capture_length`, `mat_import_size` (default2048), `mat_import_frames` (default1).

### Draft and history ownership

Wave drafts are keyed by side/frame and partial drafts by side/row. Navigation captures displayed UI values as a fallback to explicit draft messages. `refreshUI` displays dirty drafts rather than overwriting them from committed material. Unrelated commits and host restores retain drafts. A successful Apply clears only the revision it consumed; a newer revision made during that operation remains dirty. Revert is local to the selected draft. Editing-frame selection is independent of the audible Position/grid scan; the UI's context line reports that distinction.

`frame_audition.js` previews the selected wave draft when present, otherwise the committed 2048-sample cycle. It resamples/normalizes a draft, prepares all eleven preview mip levels, then calls the parent's `audition_start(token, side)`. Preview uses a separate buffer and runtime-only `audition_on` / `audition_side` controls. It solos that side through a Wavetable preview path while bypassing scan movement, timbre modulation and the ordinary source/engine choice. It does not commit material, move base controls or write either Undo history. Normal three-second completion restores the captured prior transport state. Stop/PANIC, a new sound/material operation, or explicit Stop Preview invalidates pending work and cannot resume the old sound.

Undo/Redo retains at most 16 successful committed material states, including source metadata and references to cached audio. New successful mutations clear Redo; failed/canceled operations do not enter history or consume Redo. Drafts survive history replay. Audio arrays remain in the existing instance cache so history and scene references can restore them. Numeric sound history belongs to the parent and has a separate 32-entry limit.

The spectral capture check uses an advancing host clock and settling interval, not a dedicated per-capture Gen acknowledgment. It establishes that DSP continued across the request window; native tests must still verify actual stored magnitudes and scheduling behavior. A stopped/changed clock fails the transaction and cancels the pending trigger before buffer recovery.

## Wave generation and mip processing

Cycles are resampled periodically, DC removed and normalized to0.95 peak. Mip construction uses an original radix-2 FFT. Harmonic limits by level are1023,512,256,128,64,32,16,8,4,2,1. DC is removed in every level. Individual levels retain their spectral amplitudes; they are not independently normalized. The DSP selects levels according to pitch. This does not establish alias-free arbitrary modulation.

Basis0 Fourier: weighted sine harmonics; brightness sets count1–64, shape changes spectral falloff, even-harmonic strength and phase offsets. Basis1 Walsh: weighted sequency-ordered Walsh functions; brightness sets component count, shape changes falloff. Basis2 DaubechiesD4: periodic inverse orthonormal wavelet synthesis using the four-tap Daubechies filter; brightness sets active detail scales, shape moves the detail coefficients. These are original waveform generators, not copies of Cursus or any manufacturer's tables.

## Sound and scene persistence

Global name: `dualosc_assets_<parent>`. Public shared methods are callable by the parent Max js:

- `g.busy` is1 during initialization, staging, recording, or commit. Refuse save/capture/restore while busy.
- `g.snapshot()` returns fresh material JSON. It reads Gen-written spectral buffers first; never rely on a cached `.state` after spectral capture.
- `g.validate_state(jsonText)` returns empty string or error, with no buffer mutation. It validates all scalar/range/shape fields and checks audio paths or known in-session audio cache IDs.
- `g.prepare_bundle_save(presetPath, statesJson, token)` validates current and both scene material states before staging audio. `statesJson` contains `materials`, `scene_materials_a`, and `scene_materials_b`. It returns `{states,assets,bindings}` as JSON. Cached audio is staged as bounded32-bit-float mono WAVs beside the destination; uncached scene-only audio is included by file reference and must pass the worker's container/length checks. This preparation does not replace the saved preset or its existing sidecars.
- The parent writes a `.dualosc-save-<token>.request.json` journal and submits it to `save_bundle_node.js`. `save_bundle_store.cjs` validates the entire bundle, creates immutable content-addressed portable WAV sidecars, then atomically renames the final JSON last. A failure preserves the previous JSON and every sidecar it references. Source arrays may be reused from a completed checkpoint without writing another identical WAV.
- `g.bundle_committed(pathsJson)` records durable source paths after the worker confirms success. The parent must wait for that callback before reporting completion. These paths are a cache optimization; sound JSON uses relative sidecar names.
- `g.resolve_state(jsonText, presetPath)` converts relative audio filenames to paths beside the loading preset. Call for current and both scene material objects before validation/restoration.
- `g.restore_state(jsonText)` validates, stages missing decoded audio, then starts asynchronous commit. It returns after acceptance, not after completion. `.busy` and outletready report completion. No currently playable buffers are modified until all sourcefiles have staged successfully.
- `g.restore_status` is `idle`, `pending`, `success`, or `error`. `g.restore_error` describes an asynchronous restoration error. The parent should apply the associated numeric sound only after busy becomes0 and restore_status is success. An unrelated rejected edit does not change these scoped status fields.
- `g.undo_count`, `g.redo_count`, `g.wave_dirty` and `g.partial_dirty` expose current history/selected-draft availability.
- `g.draft_snapshot()` exports all instance drafts with revisions. `g.restore_drafts(jsonText)` validates and merges them for a live handoff. `g.replace_drafts(jsonText)` validates both complete maps before replacing them during explicit workspace recovery, removes current-only keys, and gives restored values fresh monotonically increasing live revisions. A stale Apply marker cannot consume a recovered draft. These methods do not put drafts into ordinary sound presets; `workspace_recovery.js` owns their durable checkpoint scheduling.
- `restore` message reads JSON from `g.pending` and invokes the same restore path.

Material format `dual-oscillator-materials/1` contains two sides, each with1–32 cycles of2048 numbers,32 four-value partial rows,512 spectral magnitudes, and a source record `{id,path,frames,sample_rate}`. Raw audio is kept in-session by ID for scene restoration; save collects its sidecar. An audio ID alone is not portable. The bundle transaction must include every persisted current or captured scene material state. Derived mip buffers are rebuilt. Individual material JSON is limited to8million characters; parent may allow64MiB for the complete sound with both scenes.

Snapshots, scene capture and SAVE SOUND include committed material only. Unfinished drafts and both Undo/Redo histories are excluded from ordinary sound JSON. Workspace checkpoints add the drafts and selection as a separate top-level `workspace` record; neither Undo/Redo history is persisted.

## Workspace checkpoint ownership

`workspace_recovery.js` runs in the main instance. It captures the full applied sound, numeric/material scenes and all wave/partial draft maps, plus the selected side/frame/row/editor, parent page, master level, view and scene-morph display. It uses the same portable bundle transaction as SAVE SOUND. The footer exposes explicit Save Workspace and Recover Workspace actions and pending/durable status.

Pure startup initialization and navigation do not arm automatic saving. Actual sound, material, draft or master-level edits do; after edits settle, the service alternates completed `autosave-a.json` and `autosave-b.json` slots in its private session directory. Close stages the newest snapshot synchronously as a journal, including newer edits while a prior slot is saving. It does not block shutdown on user input.

`workspace_paths.cjs` discovers earlier complete checkpoints without overwriting them. On a later launch it may finish a valid newer pending autosave journal before offering recovery; incomplete journals leave a previous complete slot available. Capture timestamps determine the latest checkpoint, rather than asynchronous completion order. Tests supply an explicit isolated workspace root; production defaults to the platform's application-support/state directory.

Recovery is explicit and stopped. It validates the candidate, saves the current workspace first, then asks the normal sound loader to restore applied state. Newer edits during that preservation save cancel recovery. Once the sound/material restore succeeds, it replaces both draft maps with the saved keys/values and restores editor/display selection, then issues PANIC. Draft revisions identify live edit incarnations and are regenerated; they are not persisted sound content. A fresh launch never silently replaces its current sound with the recovery candidate. Hardware calibration and input-routing choices remain outside workspace recovery.

## Verification boundary

`verify_materials.cjs` runs the same ES5 implementation in a VM with mocked Max buffer, Task, Global and File objects. It checks numerical FFT/mip and D4 behavior, validation, ordering, imports, persistence and recording. `verify_material_ux.cjs` adds draft/history/transaction, rollback and audio-clock cases; `verify_transport_ux.cjs` checks the parent authority separately. These suites do not run Cycling '74's native JavaScript engine, decoder or Gen compiler. Actual execution status belongs to the verification reports.

`verify_save_safety.cjs` exercises the real Node filesystem bundle committer with temporary files and failure injection. `verify_workspace_paths.cjs` checks isolated discovery, journal replay and incomplete-checkpoint fallback. `verify_workspace_recovery.cjs` and `verify_frame_audition.cjs` use deterministic Max mocks for debounce, lifecycle cancellation, draft preservation and manual stopped restoration. Native Max compilation, actual preview audio and close/relaunch behavior require matching native evidence separately.

Primary API references: [legacy Buffer](https://docs.cycling74.com/legacy/max8/vignettes/jsbuffer), [buffer~](https://docs.cycling74.com/reference/buffer~/), [legacy File](https://docs.cycling74.com/legacy/max8/vignettes/jsfileobject), [legacy Global](https://docs.cycling74.com/legacy/max8/vignettes/jsglobalobject).
