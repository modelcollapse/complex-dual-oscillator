# Coupled oscillator DSP: implementation and limits

This is an original digital oscillator design. It combines synthesis methods found across modular instruments; its oscillator cores, folders, envelopes and synchronization rules do not reproduce a particular manufacturer's circuit or firmware.

## Files and signal contract

- `coupled_core.genexpr` contains the complete scalar sample algorithm.
- `coupled_core.gendsp` embeds exactly that text in a Gen codebox, connected to six Gen inputs and seven outputs.
- `complex_voice.maxpat` connects six `in~` objects to `gen~ coupled_core`, receives parameter messages through `r #1-core-params`, and exposes seven `out~` objects.
- `source/build_core.py` regenerates those three files and `core_parameter_contract.json`.
- `source/dsp_reference.py` mechanically translates the same GenExpr function bodies and sample body into a numerical C++ reference. It does not maintain a separate approximation of the DSP equations.

The host creates `poly~ complex_voice 1 up 4 @resampling 1 @args #0`. Fourfold processing belongs to this host wrapper. Loading `gen~ coupled_core` directly runs at the enclosing sample rate without adding oversampling automatically.

| Port | Input | Units / interpretation |
|---|---|---|
| 1 | Base frequency | Positive Hz; smoothed with a 1 ms time constant. |
| 2 | Keyboard gate | Nominally 0 or 1; input hysteresis changes high above 0.6 and low below 0.4. |
| 3 | Retrigger | A positive impulse. Rising above 0.5 triggers, with a 0.25 ms refractory interval. |
| 4 | Velocity | Normalized 0–1; smoothed with a 1 ms time constant. The last key velocity remains active during release. |
| 5 / 6 | Gesture 1 / 2 | Calibrated and signed-depth-scaled by the host. Clamped to −1…+1 and smoothed with a 1 ms time constant inside the core. |

| Port | Output | Behavior |
|---|---|---|
| 1 / 2 | Left / right | Mixed oscillators, DC removal, fixed headroom and velocity-scaled amplitude envelope. |
| 3 / 4 | A / B diagnostic | Center-folded oscillator plus its sub, before amplitude articulation and DC removal. |
| 5 | Amplitude envelope | Amplitude ADSR multiplied by smoothed velocity; suitable for the shared legacy-engine articulation. |
| 6 | Modulation envelope | Raw modulation ADSR, 0–1. |
| 7 | Effective gate | The selected drone, keyboard or internal pulse gate, exactly 0 or 1 inside Gen. |

Poly~ resamples all signal ports. Consequently, the host receives filtered versions of outputs 5–7, and input impulses/gates also pass through interpolation. The core thresholds and briefly debounces retrigger input rather than treating every positive resampling sidelobe as another trigger. The host must threshold the returned pulse gate before detecting its rising edge.

## Two oscillator cores and interaction

Each oscillator has a signed phase increment and a two-cycle phase accumulator. Accumulators continue to advance while the amplitude envelope is silent. A two-cycle coordinate yields both the carrier phase and a sine sub at half the carrier's frequency. Linear FM can pass through zero and reverse phase travel; the sub reverses with the carrier.

The nominal frequencies are:

```text
nominal_A = smoothed input frequency
nominal_B = nominal_A × ratio × 2^((clamp(detune + CV detune, −50, 50) + LFO detune) / 1200)

frequency_A = nominal_A × (1 + effective_index × FM_BA × previous_mod_B)
frequency_B = nominal_B × (1 + effective_index × FM_AB × previous_mod_A)
```

FM depth is a deviation relative to the receiving oscillator's nominal frequency. For example, depth 1 with a full-range bipolar modulator sweeps approximately from zero to twice nominal frequency; depths above 1 can reverse direction. Each phase increment is clamped to ±0.45 cycles per internal sample. At a 48 kHz host rate with fourfold processing, that corresponds to ±86.4 kHz. Extreme high-ratio/deep-FM patches can reach this clamp, changing their behavior.

Each oscillator selects its outgoing modulator from sine, the selected waveform before folding, or the center-folded waveform. Source choices crossfade with a 5 ms time constant. Both cross-modulation directions use the previous internal sample, so the update is symmetric and has one internal-sample delay. At a 48 kHz host rate this delay is approximately 5.21 microseconds. Changing sample rate changes this delay and can change a strongly coupled feedback timbre.

Cross-PM depth is measured in cycles of bipolar phase displacement. PM changes the waveform read phase; it does not rewrite the stored carrier accumulator. Self-feedback uses the previous center-folded output, with this explicit scaling:

```text
PM_A = effective_index × (PM_BA × previous_mod_B
                         + 0.25 × feedback × previous_fold_A)
PM_B = effective_index × (PM_AB × previous_mod_A
                         + 0.25 × feedback × previous_fold_B)
```

Thus full self-feedback can add up to ±0.25 cycles before other PM, subject to the modulating waveform's actual amplitude. No host-vector feedback delay is used.

## Waveforms, folding and stereo

Each core offers sine, triangle, saw and variable-width pulse. Waveform choices crossfade with a 5 ms time constant. Saw and pulse use a polynomial BLEP correction around periodic value discontinuities. Triangle uses the integrated polynomial correction around its slope changes. These are phase-domain corrections, with widths derived from the magnitude of traversal; they work for either steady positive or steady negative frequency without multiplying the correction amplitude by the direction sign.

For modulated read phase, correction width uses the magnitude of the carrier increment plus the change in PM displacement and is limited to 0.45 cycles. This is an approximation under rapid modulation. It is not an event-by-event reconstruction of every PM or sync discontinuity.

Folding uses continuous triangular reflection:

```text
driven = (waveform + bias) × (1 + 2 × fold_amount)
folded = triangular_reflection(driven), bounded to −1…+1
```

At zero fold and zero bias the mapping preserves a waveform within −1…+1. Bias shifts the folding symmetry and can create DC; the final audio path removes DC with a 5 Hz one-pole high-pass section. Diagnostic outputs and feedback sources are taken before that filter. The diagnostic bias/shape behavior can therefore differ from the final audio at very low frequencies.

The sub control sets the amount of the half-frequency sine relative to its folded carrier. Their sum is divided by `1 + sub_amount`, so a sub amount of 1 gives equal carrier/sub contribution without doubling their combined peak bound. PM affects the carrier read phase, while the sub follows the underlying signed carrier accumulator.

Stereo is produced by opposing fold offsets: A's left fold increases and right fold decreases by up to 0.5; B receives the opposite offsets. The offsets are clamped to the ordinary 0–4 fold range. This changes timbre between channels; it is not a delay, chorus or panning algorithm. Starting at zero stereo produces bit-identical left and right outputs in the reference. Returning from a nonzero setting to zero allows the control smoothing and DC-filter difference to decay, so identity is approached as those states settle.

The two level-scaled voices are mixed with a fixed factor of 0.5. A second fixed factor of 0.5 after DC removal provides additional headroom for DC-filter transients. There is no automatic gain normalization, limiter or compressor in this core. The host master and mute are separate.

## Synchronization and note reset

| Setting | Exact behavior |
|---|---|
| Sync 0 | A and B advance independently, with their configured FM/PM coupling. |
| Sync 1 | A's carrier wrap hard-resets B's carrier to a cycle boundary. Both forward and reverse A wraps count. |
| Sync 2 | A's carrier wrap flips B's persistent traversal direction. A subsequent wrap flips it back. |
| Phase reset 0 | Notes and HIT leave carrier phases free-running. |
| Phase reset 1 | Retrigger/gate-rise resets both carrier and sub phases to zero, clears the modulation samples used on that event, and sets B's initial direction to forward. |

Sync 2 is a simple reversal-sync rule. It is not a model of a named hardware soft-sync circuit, capture region or phase-dependent reset threshold.

The A-wrap event is located fractionally within an internal sample. B advances to that position, undergoes its reset or reversal, then advances for the remainder. For hard sync, B's two-cycle coordinate moves to the next cycle boundary in its present direction; this also makes the sub respond to the carrier's forced cycle boundary. Hard sync and note phase resets can intentionally introduce discontinuities. The core does not add a dedicated BLEP correction for these individual events.

## Envelopes, mode and trigger handling

The amplitude and modulation envelopes are independent linear ADSRs. Attack begins at the current envelope level and approaches 1. Decay approaches the sustain parameter. A falling gate starts release from the current level, including during attack or decay. Retrigger likewise begins a new attack from the current level; it does not force the envelope instantly to zero. These rules prevent the usual envelope reset step, although an explicitly requested oscillator phase reset may still create an audio discontinuity.

Attack/decay/release parameters set segment times when held constant. They are themselves smoothed, and a time change during a segment changes its progress rate. Sustain is also smoothed. Envelope timing is therefore not a promise of a fixed duration while the corresponding parameter is moving.

| Mode | Gate and trigger behavior |
|---|---|
| Drone | Amplitude gate remains high; velocity targets 1. External triggers restart only the modulation ADSR, allowing the amplitude to remain steady during keyboard pitch changes. Phase reset still applies if explicitly enabled. |
| Keys | Follows the held-key gate. Note/HIT retrigger starts a fresh attack from the current amplitude/modulation levels. Last velocity is retained on release. A retrigger without a held gate does not leave an envelope indefinitely open. |
| Pulse | Internal pulse gate at the requested rate, with a 25% high portion and velocity 1. Each rising edge retriggers both ADSRs. Entering this mode or receiving an external trigger resets the pulse phase to zero, yielding an immediate fresh high quarter-cycle. |

All modes run the oscillators continuously. The pulse-rate parameter is smoothed; 25% describes duty in pulse phase, so a rate changing within a cycle can alter its measured time ratio. At constant rate the time duty is 25% to sample resolution.

## Modulation envelope and LFO destinations

The modulation ADSR adds `env_fm × envelope` to the shared interaction index, then clamps the result to 0–1. It adds `env_fold × envelope` to each core's fold amount, then clamps to 0–4. The index controls both directions of FM/PM and both self-feedback paths.

The LFOs are independent free-running sine waves. LFO 1 starts at phase 0; LFO 2 starts a quarter-cycle ahead. Notes do not reset them. Each depth is bipolar, and target changes crossfade with a 5 ms time constant.

| LFO target | Full signed depth from one LFO | Resulting destination limit |
|---|---|---|
| Off | No destination contribution | — |
| Index | ±1 | Index 0–1 after summed modulation |
| Fold | ±2 fold units, applied to both cores | Fold 0–4 |
| Pulse width | ±0.4, applied to both cores | Width 0.05–0.95 |
| Stereo fold difference | ±1 | Stereo control 0–1 |
| B detune | ±50 cents | Added to base detune; two LFOs may add ±100 cents |

Two LFO contributions sum when assigned to the same destination. The index and fold envelope contributions sum with the LFO contributions before clamping.

## External gesture inputs

Version 0.3 adds two continuous signal inputs and two runtime routing parameters, `cv_target1` and `cv_target2`. They are kept in the `runtime_parameters` part of `source/core_parameter_contract.json`, separate from the existing sound-parameter dictionary. They are hardware/session state and must not be added to the 71-control sound preset schema.

Each gesture input already includes its signed depth from the FLUX receiver. Inside this core it receives a 1 ms one-pole smoothing stage at the internal sample rate. The amount and destination scaling are:

| Target ID | Core destination | Contribution for gesture value +1 |
|---|---|---|
| 0 | Off | None |
| 1 | Shared FM/PM index | +1 index unit |
| 2 | Fold A and B | +4 fold units to both |
| 3 | Fold A | +4 fold units to A |
| 4 | Fold B | +4 fold units to B |
| 5 | Pulse width A and B | +0.45 to both pulse widths |
| 6 | Stereo fold | +1 stereo-fold unit |
| 7 | B detune | +50 cents |
| 8–16 | Plaits routes | No contribution in this core; the host routes the signals to Plaits. |

The two gestures add when they address the same destination. Shared-fold and single-fold destinations can overlap. Index, fold, pulse-width and stereo contributions are summed with their existing base/envelope/LFO modulation and then use the existing destination clamps. Detune is handled as `clamp(base + external CV, −50, 50)` before adding the existing LFO detune; this keeps the base range while preserving the old LFO behavior exactly when external CV is zero.

Target IDs are rounded to the nearest integer after clamping to 0–16. The target selection itself does not crossfade in the core; the host must mute the transition when changing routes. Signal smoothing remains continuous and does not convert gestures to UI-rate messages. Pitch input processing is unchanged.

Continuous FLUX loudness is applied by the host after engine mixing. The core's four original inputs and Drone/Keys/Pulse amplitude rules remain unchanged. In particular, Drone still targets velocity 1 inside the core; the separate host expression gain is what makes VEL audible in that mode.

With both gesture inputs zero, all seven core output streams are sample-identical to the v0.2.1 mechanical numerical reference in the regression cases. This is an offline regression result, not an assertion about native Max output, resampling or hardware.

## Numerical verification and native Max boundary

Run the offline checks from the package root using Python with NumPy, SciPy and a C++17 compiler:

```sh
python source/build_core.py
python source/verify_dsp.py
python source/verify_core_cv.py
# Optional: compare against an available unmodified v0.2.1 package.
python source/verify_core_cv.py --baseline ../Dual_Oscillator_v0_2_1
```

The reference translator adds C++ types to the canonical function bodies, maps the small set of numerical built-ins to scalar equivalents, turns `Param`/`History` declarations into state fields, and executes the unchanged sample body. A SHA-256 comparison verifies that the loaded reference binary was built from the current `.genexpr` source. The cache is stored in the operating system's temporary directory. Inputs and outputs are at the internal sample rate; the runner does not silently apply a resampler.

The v0.3 runner accepts six-column inputs. Four-column inputs used by the earlier checks are zero-padded for the two gestures. CV checks cover both routing inputs, every target ID, additive and overlapping routes, positive/negative clamps, continuous signal ramps, route symmetry and the inactive destinations. The optional baseline comparison covers all seven outputs over twelve cases spanning all three modes, pitch sweeps, gates/retriggers, FM, PM, feedback, folding, sync and extreme LFO detune.

This validates the specified numerical algorithm, ranges, envelopes, coupling and generated container structure. It does **not** compile the file with the native Gen compiler, verify Max's parser or scheduler, test the actual poly~ interpolation/decimation filters, measure target-machine CPU, or confirm loading of the separately bundled third-party externals. Offline audio examples use their documented offline resampler and are demonstrations of the reference algorithm, not recordings made inside Max.

Fourfold oversampling, BLEP and BLAMP reduce some aliasing sources. Rapid FM/PM, feedback, folder corners, hard resets and reversal events can still generate audible aliasing. No claim of alias-free operation or measured agreement with a hardware module is made.

## Official implementation references

These are the Cycling '74 references used to check language and wrapper conventions; the DSP equations above are this project's implementation decisions.

- [GenExpr language, declarations, functions and scope](https://docs.cycling74.com/userguide/gen/gen_genexpr/)
- [Gen history: one-sample delay](https://docs.cycling74.com/reference/gen_dsp_history/)
- [Gen param: named parameters and range attributes](https://docs.cycling74.com/reference/gen_common_param/)
- [Gen samplerate](https://docs.cycling74.com/reference/gen_dsp_samplerate/)
- [poly~: `up`, `args`, resampling and port routing](https://docs.cycling74.com/reference/poly~/)
- [gen~: loading a Gen patch](https://docs.cycling74.com/reference/gen~/)
- [Cycling '74 codebox tutorial, including Param syntax](https://cycling74.com/tutorials/gen~-for-beginners-part-5-the-codebox-operator)
