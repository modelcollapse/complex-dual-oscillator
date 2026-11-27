# v0.3 verification methods, results, and native boundary

The package has numerical, controller, and serialized-graph checks. **Native Max/MSP, Cycling ’74's Gen compiler, and an ES-8 were not available in this build environment.** Passing these checks does not establish native loading, audio quality, driver behavior, measured playing latency, or hardware tuning.

## Recorded results

| Area | Recorded evidence | Scope |
|---|---|---|
| Coupled oscillator equations | `verification_dsp.json`: 10 passing groups | Mechanical numerical execution of the current six-input core source. |
| External core gesture routes | `verification_core_cv.json`: 5 passing groups | Both gesture inputs, targets, sums, clamps, continuous values, and exact zero-CV comparison to v0.2.1. |
| FLUX input conditioning | `verification_flux_dsp.json`: 10 passing groups | Actual conditioning-source equations at 44.1, 48, and 96 kHz. |
| Legacy trigger conditioner | `verification_trigger.json`: 15 passing groups | Actual unchanged trigger-source equations; wrapper compatibility corrected and checks rerun for v0.3. |
| Main sound controller | `source/controller_validation.json`: 25 passing groups | Deterministic mocks of Max named objects, JavaScript, Tasks, and File. |
| Hardware settings controller | `source/flux_controller_validation.json` | Deterministic controller checks; the report records the final test count and individual cases. |
| Host and presentation structure | Host/control/FLUX audit JSON reports | Object IDs, port references, message paths, source selection, channel/meter order, parameter routing, and declared geometry. |

The JSON reports are the detailed records. Numerical reports identify the canonical source by SHA-256. Structural reports identify the graph files they inspect. Controller mocks and graph inspection are separate forms of evidence; neither runs Max or renders its widgets.

## Coupled-core numerical checks

`dsp_reference.py` mechanically translates the function bodies and scalar sample body from `coupled_core.genexpr` to C++. It adds numeric types, maps a small set of mathematical built-ins, and represents declared Params and Histories as state. It does not maintain a second approximate oscillator model. Inputs and outputs use the internal processing rate; no Max resampler is hidden inside this runner. Six-column input arrays include the two gestures, while legacy four-column arrays are explicitly zero-padded for those inputs.

The current core passes the original ten check groups for pitch/tuning, signed-frequency behavior, envelopes and retriggers, Pulse gating, phase reset and synchronization, stereo behavior, bounded finite outputs, and reference throughput. In the pitch check, a requested 55 Hz sine measures approximately 54.999999999984 Hz from interpolated zero crossings. In the signed-FM case, instantaneous A frequency spans approximately −330 to +550 Hz. Twenty-four legal parameter endpoint combinations retain finite values on all seven outputs. These are sampled cases, not a proof over every parameter trajectory.

The v0.3 core has six signal inputs and seven outputs. Its two added runtime parameters, `cv_target1` and `cv_target2`, are separate from the 71-control sound preset schema. `verify_core_cv.py` checks both routing inputs across IDs 0–16, including no contribution for Off and the host-owned Plaits destinations. It checks additive/canceling routes, shared and individual fold overlap, destination clamps, route symmetry, and continuously changing signal values. The expected 1 ms gesture-smoothing lag is checked analytically on a ramp.

The recorded baseline comparison covers **12 cases and all seven output streams**, spanning all three modes, pitch sweeps, gates/retriggers, FM, PM, feedback, folding, sync, and extreme LFO detune. With zero gesture input, every output sample is exactly equal to the v0.2.1 mechanical reference. This verifies compatibility for those cases; the new core source and six-port wrapper are changed files and must not be described as an unchanged v0.2.1 DSP build.

## FLUX conditioning numerical checks

`flux_dsp_reference.py` is a separate restricted translator for the actual `flux_input.genexpr`. It executes its equations and state transitions with four ADC input streams and twelve outputs. The editable source is also compared to the code embedded in `flux_input.gendsp`.

The ten groups verify:

- Two measured-reference pitch coefficients with positive and negative slopes; fractional notes; transpose; raw-input and pitch bounding.
- Immediate zero-slew behavior and the specified pitch smoothing at three sample rates.
- Asymmetric bipolar gesture centers, unipolar center independence, signed depths, continuous intermediate values, and positive/negative smoothing.
- Velocity curves from 0.25 through 4, plus monotonic attack/release smoothing.
- Schmitt gate behavior at and between the two thresholds, with one retrigger per gate opening. Gate decisions use linear VEL independently of amplitude curve and smoothing.
- Inactive or invalid-calibration states clearing gate, trigger, and gesture outputs, with exactly one new trigger on activation while VEL is held.
- The sample counter advancing while inactive and wrapping at its specified modulus. Only the offline reference's History is seeded near the boundary for this test; this does not claim a native Gen state-injection API.
- NaN, infinities, huge ADC values, and 81 parameter/sample-rate edge cases remaining numerically finite and within the documented output ranges.

Expression and normalized-input meters deliberately remain live while the hardware source is inactive. The host handles the audio-source bypass and continuous expression gain. This was checked as intended behavior, not treated as an inactive-source DSP failure. The pitch coefficient tests do not measure an ES-8: capture validation and coefficient calculation belong to the separate hardware-controller checks, and the physical interface still requires tuning.

## Trigger handling and retained behavior

The `legacy_trigger.genexpr` algorithm is unchanged, and its SHA-256 matches the original trigger report's source. The numerical verification wrapper was updated to allocate the current core translator's six-input row stride, then all 15 trigger check groups were rerun successfully. This avoids a stale four-input test ABI without changing the event algorithm.

The conditioner separates direct performance events from returned Pulse-clock edges. Each distinct direct event passes immediately and starts a 10 ms holdoff for clock edges only. At 44.1, 48, and 96 kHz, tests cover returned edges delayed by 0–9 ms, direct events while the Pulse gate is already high, rapid distinct direct events, an ordinary 8 Hz clock, and resumed clock events after holdoff. The actual round-trip delay through Max's resampler must still be measured against that 10 ms window.

The host thresholds the resampled core gate before differentiating it and restricts those returned edges to Pulse mode. This addresses intermediate levels and ringing around a filtered edge. The core likewise thresholds retrigger impulses with a short refractory interval. Source-level reasoning and scalar event checks do not reproduce the native interpolation filter.

## Controller and graph checks

The main controller's 25 groups include the original preset, scene, gate, MIDI, timing, validation, and contextual-label cases, plus external-source selection. FLUX selection clears stale notes and blocks MIDI/HOLD/HIT; switching back restores Manual/MIDI behavior. Sound snapshots do not capture hardware settings or enable playback.

The hardware-controller report covers startup with the source off, calibrated enable, ordered muting and configuration changes, stable/fresh capture requirements, degenerate or clipped pitch rejection, input ranges, two-point coefficient calculation, separate setup-file round trips, atomic rejection, Task cancellation, and meter handling. Exact test names and the final count are recorded in `source/flux_controller_validation.json`.

The static audits check the six-port coupled voice, FLUX abstraction inlet and outlet order, logical ADC channels, scoped control buses, ordered meter collection, core target messages, selected gate/retrigger paths, unity internal velocity under FLUX, and one common continuous expression gain on each stereo output. They also check Plaits pitch offsets and both gesture routes while retaining existing LFO contributions. Presentation bounds and foreground overlap checks use serialized rectangles. Native font metrics, text fit, inactive styles, tabs, and file dialogs still need inspection in Max.

## Plaits source-review limit

The Max host carries pitch and gestures as signal streams. The original core and FLUX conditioner process their equations per sample at their respective rates. In the reviewed `vb.mi.plts~` source, pitch and timbral modulation values are sampled at the start of internal render blocks; the inspected source uses 16-sample blocks. Therefore signal wiring does not establish per-sample parameter modulation inside the external.

The reviewed port's second signal inlet takes a pitch offset in semitones. The host sets the Plaits base note to zero and supplies the calibrated MIDI-note signal, with B's interval and cents added in the signal path. These are the software port's units: the physical BoB pitch CV is converted through the input calibration first.

The primary source references are pinned to commit `cd3a5c99f054fbba98168a1f0f57736398be3c3f`:

- [Max wrapper: control values copied at render-block boundaries, trigger handling, and note message](https://github.com/v7b1/vb.mi-dev/blob/cd3a5c99f054fbba98168a1f0f57736398be3c3f/source/projects/vb.mi.plts_tilde/vb.mi.plts_tilde.cpp)
- [Voice implementation: base note plus modulation in semitone units](https://github.com/v7b1/vb.mi-dev/blob/cd3a5c99f054fbba98168a1f0f57736398be3c3f/source/mutableSources64/plaits/dsp/voice.cc)
- [DSP definitions: `kBlockSize = 16`](https://github.com/v7b1/vb.mi-dev/blob/cd3a5c99f054fbba98168a1f0f57736398be3c3f/source/mutableSources64/plaits/dsp/dsp.h)
- [Port reference: second signal inlet specified in semitones](https://github.com/v7b1/vb.mi-dev/blob/cd3a5c99f054fbba98168a1f0f57736398be3c3f/docs/vb.mi_ref/vb.mi.plts~.maxref.xml)

The pitch/timbre inlet scaling and trigger-patched behavior were reviewed in that source. The bundled binaries were not rebuilt, and their exact source commit is not established. The inspected revision includes additional engines absent from the bundled original 16-model binary. See `THIRD_PARTY.md` for the archive, binary/model evidence, and this qualification. Native loading and listening remain necessary to confirm the shipped binary behavior.

## Existing offline demo

`Offline_Reference_Demo.wav` is retained from the earlier baseline build. It is a 13-second stereo 48 kHz numerical reference render, using SciPy FIR downsampling and fixed attenuation. Its four sections demonstrate the core's pure tone, FM/folding, stereo phase/fold motion, and Pulse articulation. It contains no FLUX CV performance and no Plaits/Warps recording. It was not recorded in Max. The zero-CV regression supports the retained baseline behavior for the checked cases; the WAV is not a recording of the new hardware path.

## Native checks that remain

1. Open `Complex_Dual_Oscillator.maxpat` with its adjacent files. Confirm all Gen patches compile and the bundled external objects load without errors.
2. Select the ES-8 in Max, verify logical-to-physical input and output mappings, and inspect raw samples from the four intended BoB outputs.
3. Capture known notes, confirm tuning over the played range, set VEL and gesture endpoints, and match bipolar/unipolar behavior to the BoB mode.
4. Check continuous pitch/loudness and both gesture routes in the coupled and Plaits engines. Check one expected excitation per gate or Pulse event.
5. Verify source/configuration changes, preset loads, and PANIC behavior at the chosen audio vector size. Check file dialogs and the native presentation.
6. Listen and measure actual playing latency, Max CPU, and resampler behavior on the target computer. Offline C++ throughput is not a Max performance measurement.

## Official API references

- [`poly~`: positional `up 4`, final `args`, resampling, and voice ports](https://docs.cycling74.com/reference/poly~/)
- [GenExpr declarations, functions, scope, and `inN`/`outN`](https://docs.cycling74.com/userguide/gen/gen_genexpr/)
- [Gen operators, History, and samplerate](https://docs.cycling74.com/userguide/gen/gen~_operators/)
- [`adc~`: logical input channel arguments](https://docs.cycling74.com/reference/adc~/)
- [Audio channel mappings](https://docs.cycling74.com/userguide/audio_channels/)
- [Reviewed port repository](https://github.com/v7b1/vb.mi-dev)

These references establish API conventions. The report files establish the performed offline checks. Neither substitutes for native or physical testing.
