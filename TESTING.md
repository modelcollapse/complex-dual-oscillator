# Verification and development

The ready-to-open instrument is `Complex_Dual_Oscillator.maxpat`. You do not need Python, Node or a compiler to play it in Max. The tools below are for rebuilding and checking the source.

## Run the automated gate

The offline gate uses Python 3.12, NumPy, Node.js 22 and a C++17 compiler with undefined-behavior sanitizer support. It has been exercised on Linux with g++. GitHub Actions runs the same command on Ubuntu 24.04.

```bash
python3 -m pip install -r requirements-test.txt
python3 source/verify_all.py
```

The runner executes 22 suites, validates bundled dependency hashes and parses the patch JSON. It fails on a failed suite or a code change during the run. `verification_release.json` records commands, durations and the hashes of the checked source. The more detailed `verification_*.json` files retain individual assertions and measurements. The controller reports are under `source/`.

The added Gen lexical-scope gate catches variables used outside their declaring block before the C++ reference translator hoists them. The host audit rejects unsupported `expr~` boxes; the material mock enforces the documented distinction between multislider `set` and `setlist`. These additions follow actual native Max failures reported in 0.6.0. They are compatibility checks, not a replacement Gen compiler; see [NATIVE_CHECKS.md](NATIVE_CHECKS.md).

## What the stress tests cover

| Area | Coverage |
|---|---|
| Numerical Expanded DSP | All 81 ordered A/B methods × three profiles × 44.1/48/96 kHz; 729 cases. |
| Rapid DSP changes | 720 seeded method/parameter batches at 2, 5, 10 and 25 ms update periods. |
| DSP boundaries | 90 short/missing-buffer and table-endpoint cases; invalid input containment; valid-buffer bounds. |
| Sustained DSP | Five demanding combinations for ten seconds each at 96 kHz. |
| Controller | Rapid live edits, preset/material races, scene morphing, held-note/gate events, instance isolation and actual main-patch edit routes. |
| Materials and recording | WAV sidecars, transaction failures, late decoder completion, timeout isolation, full and short recording, repeated stop/PANIC, and completed-task cleanup. |
| Host and UI | Serialized signal/control routes, parameter contracts, source-specific captions, all 81 Expanded UI combinations, tuner/meter taps and presentation geometry. |

The DSP stress run renders 10,277,392 samples per output channel in 1,595 calls, totaling 137.358185941 seconds at the mixed sample rates. This is simulated audio duration. Its wall-clock duration is not a real-time performance measurement. The reference checks every output and trace sample, then all History/Data cells after each render call. Missing buffers deliberately use guarded reference fallback; those cases do not establish native Gen buffer behavior.

The original coupled core, CV/trigger conditioning, spectral/sample processing and monitor arithmetic also retain their separate numerical checks. The optional historical zero-CV comparison in `verify_core_cv.py` needs a separate v0.2.1 package and is not part of this self-contained gate.

## Evidence boundaries

The numerical tests mechanically translate the delivered GenExpr into a restricted C++ reference. Controller tests run the delivered JavaScript with deterministic Max API mocks. Graph checks read the actual `.maxpat` JSON. None of these launches Max or its Gen compiler.

Native Max compilation, external loading, platform UI rendering, decoder timing, real-time CPU deadlines, audio underruns, latency, perceptual quality, alias rejection and ES-8/breakout hardware are not established by this gate. Bounded engine output is not a claim that every mix is unclipped; inspect the final meters and guard count while listening.

## Rebuild generated files

The generators under `source/` are the authoritative editable sources. Run them from the repository root in this order:

```bash
python3 source/build_core.py
python3 source/build_flux_controller.py
python3 source/build_flux.py
python3 source/build_expanded_core.py
python3 source/build_materials.py
python3 source/build_controller.py
python3 source/build_expanded_host.py
python3 source/build_expanded_performance.py
python3 source/build_monitor.py
python3 source/build_instrument.py
python3 source/verify_all.py
```

`source/render_layout_preview.py` regenerates the SVG/PNG approximation of the presentation layout. It requires Pillow (`python3 -m pip install Pillow`) and DejaVu Sans at `/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf`; the generated image is not a native Max screenshot. The optional demo renderer in `verify_dsp.py --demo ...` requires SciPy and renders the older coupled core only.

The new nine-method audio set is reproducible separately:

```bash
python3 source/render_audio_examples.py --work-dir /tmp/complex_dual_audio_work
```

This also requires FFmpeg/FFprobe with `libmp3lame`. The delivered MP3s are under `media/audio/`; lossless intermediate WAVs stay in the work directory. `media/audio/manifest.json` records exact parameters, automation, source hashes, encoded-file hashes and decoded measurements. These are dry numerical-reference renders with one fixed gain and endpoint fades, not recordings of the complete native Max host.

## Package a verified release

```bash
python3 source/package_release.py
```

This verifies that the checked code has not changed, writes `package_manifest.json`, builds `dist/Complex_Dual_Oscillator_v0_6_1.zip`, verifies each archived file against its SHA-256 digest, and writes `dist/SHA256SUMS.txt`. The archive excludes `dist/`, caches, local Git metadata and personal sound/recording folders. Original binary contents, credits and notices are retained.

Packaging compares the entire current source-hash map with the verified map, including the dependency manifest, parsed build contract and CI workflow. It also rechecks the bundled third-party hashes. Adding, removing or changing a checked source file requires running the gate again.

## First native checks

1. Extract the full package and open `Complex_Dual_Oscillator.maxpat`. Check the Max Console for missing objects and compilation errors.
2. Select your audio device. Startup is Expanded, the wavetable/sine sound, PLAY off and master at −18 dB. Wait for initialization, then press PLAY.
3. Try all source methods, their direct editor buttons and the three engine buttons. Confirm visible captions match the selected method and the main tuner/meters respond.
4. Choose Clean coupled pair, set NOTE to 69 and tuner Source A. At A4 reference 440 Hz, check the measured source near 440 Hz/A4 and zero cents.
5. Make rapid A/B method changes and play MIDI through a preset transition. Confirm the most recent accepted edits and held pitch survive.
6. Import/edit material, record a short take, then test stop and PANIC. Save a sound and its scenes, move the JSON with its WAV sidecars, and reload it.
7. Check CPU/audio stability at the buffer size and sample rate you intend to use. Test optional FLUX/ES-8 calibration only with the actual hardware available.

Report the operating system, Max version, sample rate, vector size, selected methods and a short repeatable sequence with any failure.
