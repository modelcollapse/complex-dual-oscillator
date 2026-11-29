# Voice controls — 0.9.1

Across the three engines there are **29 source choices per oscillator**: four Coupled waveforms, 16 Plaits models and nine Expanded methods. Choose an engine first; A and B independently choose its waveforms/models. Their controls share the scope described here unless stated otherwise. They form one played composite voice; partials, ensemble voices and grains are not separate MIDI voices.

Choose **Drone** for a held gate, **Keys / MIDI** for notes/HOLD/HIT, or **Pulse** for automatic retriggering at **0.1–8 Hz**. The shared amplitude envelope offers Attack **1–2000 ms**, Decay **5–5000 ms**, Sustain **0–1** and Release **5–8000 ms**. Release is inactive in settled Drone. A disabled setting keeps its saved value; changing methods does not erase it.

**AUTO PLAY** starts enabled for the session. Factory selections and changed engines/waveforms/models start after acceptance; Keys gets a short HIT while pitch/MIDI/HOLD are retained. Turn it off for silent selections. Startup and workspace recovery stay stopped. Loading a saved sound never starts stopped playback; offline Expanded edits stay offline. The preference is excluded from saved sounds.

## Coupled: four waveforms

| Choice | Waveform-specific control |
|---|---|
| Sine | No additional shape control; Pulse Width inactive. |
| Triangle | No additional shape control; Pulse Width inactive. |
| Saw | No additional shape control; Pulse Width inactive. |
| Pulse | Pulse Width **0.05–0.95**, the high portion of each cycle. |

Each source also has **Fold 0–4**, **Bias −0.8–0.8**, **Sine sub mix 0–1** and **Audio level 0–1**. Sub mix blends a half-frequency sine after folding; at 1, carrier and sub have equal weight. Audio level does not reduce outgoing modulation. **Outgoing mod wave** chooses Sine, Raw waveform or Folded; the sub is excluded.

A follows played pitch. **B/A ratio 0.125–8** and **B cents −50–50** tune B. Interaction provides FM A→B/B→A **0–4**, PM A→B/B→A **0–1**, Self-PM **0–1** and shared FM/PM index **0–1**. Index scales all three modulation types. Sync chooses Free-running, A resets B or A reverses B. Phase on trigger restarts both phases; **Stereo fold 0–1** changes opposing left/right fold offsets, not pan.

**Core Motion** has a separate timbre ADSR with the same time ranges above, Env→index **−1–1** and Env→folds **−4–4**. HIT can retrigger timbre in Drone; timbre Release needs a gate fall. Each Core LFO is a sine: Rate **0.01–20 Hz**, signed Amount **−1–1**, with one destination: Off, index, both folds, both pulse widths, stereo fold or B detune. Pulse-width amount is inactive when neither source is Pulse. Positive modulation can saturate a destination already at its upper bound.

## Plaits: 16 models

All three macros and OUT/AUX blends use **0–1**. The table gives the actual captions in Harmonics / Timbre / Morph order. These are normalized macros, not Hz, cents or milliseconds.

| Model | Harmonics caption | Timbre caption | Morph caption | AUX |
|---|---|---|---|---|
| Virtual analog | Internal detune | Pulse / sync shape | Saw / notch shape | Synced waveform pair |
| Waveshaping | Shaper curve | Fold amount | Asymmetry | Alternate folding |
| Two-operator FM | Operator ratio | FM depth | Feedback path | Sub-oscillator |
| Granular formant | Formant ratio | Formant frequency | Window shape | Filtered-wave variant |
| Harmonic oscillator | Spectrum ripples | Peak harmonic | Peak shape | Organ partials |
| Wavetable | Bank / interp. | Table row | Table column | Reduced-bit waveform |
| Chord | Chord type | Inversion / shift | Waveform family | Chord root |
| Speech | Voice / word bank | Vocal character | Phoneme / segment | Unfiltered voice source |
| Swarm | Pitch scatter | Grain density | Length / overlap | Sine-wave swarm |
| Filtered noise | Filter response | Noise clock | Resonance | Dual band-pass noise |
| Particle noise | Pitch scatter | Particle density | Filter / resonance | Unprocessed dust |
| Inharmonic string | Inharmonicity | Exciter / brightness | String decay | Excitation signal |
| Modal resonator | Material | Exciter / brightness | Resonance decay | Excitation signal |
| Bass drum | Attack / drive | Brightness | Drum decay | Alternate kick |
| Snare | Tone / noise | Shell tone | Drum decay | Alternate snare |
| Hi-hat | Metal / noise | High-pass cutoff | Hat decay | Alternate metallic noise |

In Drone, the last three Morph captions become **Sustained level**; triggered modes use decay. FM ratio/feedback needs nonzero FM depth; feedback is off at 0.5. Plaits Wavetable uses built-in banks, separate from Expanded’s editable waves.

At full AUX, **Chord type** affects OUT only. Particle noise and Inharmonic string AUX bypass Harmonics/Morph processing. Modal AUX bypasses Material; its Morph affects OUT decay in Drone and can affect the strike when triggered. Those OUT-only controls dim while AUX is fully selected, unless an active global assignment can move the blend. Values remain saved. Waveshaping AUX at zero Fold is a sine; raise Fold to hear shaping.

B adds **−24–24 semitones** and **−50–50 cents** to played pitch. Each Plaits motion LFO has Rate **0.01–10 Hz**, Depth **0–0.8**, and Harmonics/Timbre/Morph destination. Shared **LPG decay 0–1** is available only for models/articulations using the internal LPG; physical/drum and triggered word envelopes have their own behavior. The status identifies A, B or both.

### Speech articulation

New 0.9 defaults select **Word controls (1)**. Imported formats 1–5 select **Legacy / scan (0)** to preserve earlier mode-dependent triggering and Morph routing, including existing Pulse word triggers. Word controls adds Keys utterances. In Keys/Pulse with Word controls, move Voice into an LPC word bank: Morph selects the word, **Speed −1–1** changes playback and **Prosody −1–1** changes intonation. Zero retains the earlier setting. Speed/Prosody are inactive for vowel/phoneme families and Drone scanning.

Triggered Word controls preserve Morph modulation through a sampled control-rate bridge and the external’s smoothing. Fast changes can differ from Legacy’s direct signal CV. Drone uses direct CV in either setting. The bank/status text follows the family in use. There is no text input or custom dictionary editor.

## Expanded: common controls

Each source has tuning **−48–48 st**, fine tuning **−100–100 cents**, Level **0–1**, Pan **−1–1**, Fold **0–4** and Bias **−0.8–0.8**. A’s **Pair st / Pair cents** transpose both sources. B’s **B interval st / B cents** tune B relative to A×B/A ratio. Pan balances the existing channels of stereo methods. Level affects audio while modulation remains available.

Only the selected method’s controls are shown. Its local sine LFO has Rate **0.01–40 Hz**, signed Amount **−1–1**, the three contextual destinations below, plus Fold, Pan, **Pair pitch** on A/**B pitch** on B, and Level. Off or an unavailable destination disables Amount. Global Motion adds two shared LFOs, two envelopes and eight separately scaled routes.

| Method | Specific controls and ranges | Dependencies / editor |
|---|---|---|
| **Classic** | Waveform: Sine/Triangle/Saw/Pulse; Pulse Width **0.02–0.98**. | Width active only for Pulse. |
| **Wavetable** | Position **0–1**; Navigation: Linear/8×4 grid; Row/Column **0–1**; Frame blend: Stepped/Smooth. | Linear uses Position; Grid uses Row/Column. **EDIT WAVES** manages 1–32 frames. Later grid cells repeat the bank’s final frame. |
| **Additive** | Partial count **1–32**; Ratio stretch **0.25–3**; Spectral tilt **−2–2**; Odd / even rows **−1–1**. | **EDIT PARTIALS** sets each row. Odd/even follows row parity even with edited frequency ratios. |
| **Ensemble** | Voice count **1–8**; Detune cents **0–100**; Stereo spread **0–1**; Voice waveform: Sine/Triangle/Saw. | **EDIT VOICES** uses the first eight bank rows. One voice has no detune/spread offset; higher or modulated counts restore it. |
| **Phase distortion** | Phase bend **−0.95–0.95**; Phase mapping: Breakpoint/Sinusoidal/Resonant window; Resonance ratio **1–16**. | Resonance only in Resonant window; pitch-dependent antialias ceiling can reduce it. |
| **Wave terrain** | Surface: Crossed sines/Radial ripples/Saddle/Sine product; X/Y offset **−1–1**; Orbit radius **0.01–2**; Y/X ratio **0.125–8**; Surface detail **0–1**. | Radial ripples at X=Y=0,Y/X=1 has fixed radius and can be silent. **OFFSET ORBIT** appears for that base condition and sets only this side’s X to 0.25. It does not start PLAY or activate an engine. |
| **Scanned** | Motion speed **0.1–8**; Spring tension, Damping, Strike position, Strike energy and Audio excitation each **0–1**. | HIT/Strike energy or audio must excite the springs. **EXCITATION AUDIO** chooses a loop/live input. Motion speed differs from played scan pitch. |
| **Spectral** | Analysis Hz **20–2000**; Spectrum source: Live/Hold/Stored; Response ms **5–2000**; Spectrum frame **0–15**; Store slot **0–15 integer**; Spectral tilt **−2–2**; Blur **0–1**; Partial shift **−16–16 integer**. | Live enables Analysis Hz/Response; Stored enables Frame. **AUDIO / CAPTURE** stores the last Live/Held analysis. Empty slots are silent. |
| **Granular** | Source position **0–1**; Grain ms **5–1000**; Density/s **0.25–100**; Transpose **−36–36 st**; Source root **MIDI 12–108 integer**; Forward/Reverse; Position scatter **0–1**; Pitch scatter **0–24 st**; Grain stereo **0–1**. | **LOAD / RECORD** supplies the buffer. Density is pool-limited. Position, length, scatter and stereo changes affect new grains. |

Local LFO’s first three destinations follow the selected method:

| Method | Position / row | Column / spread | Shape |
|---|---|---|---|
| Classic | Unused | Unused | Pulse width, Pulse only |
| Wavetable | Position or Grid row | Grid column, Grid only | Unused |
| Additive | Partial count | Ratio stretch | Spectral tilt |
| Ensemble | Voice count | Stereo spread | Detune |
| Phase distortion | Unused | Unused | Phase bend |
| Wave terrain | X offset | Orbit radius | Surface detail |
| Scanned | Strike position | Motion speed | Spring tension |
| Spectral | Stored frame, Stored only | Blur | Tilt |
| Granular | Source position | Grain stereo | Density |

Interaction offers B/A ratio **0.125–8**, FM directions **0–4**, PM directions **0–1**, Self PM **0–1**, index **0–1**, sync and phase-on-trigger choices. PM into Granular is inactive. Reverse sync reverses Granular B’s read speed; reset sync resets only its unused carrier phase. When both are Granular, Self PM/phase restart are inactive; note triggers emit grains separately.

Density is capped at `min(100,15.5/duration_seconds)` by the 16-grain pool. Spectral response is at least two analysis cycles: 20 Hz needs 100 ms. Resonance feedback uses base pitch and the observed rate; FM/global motion can change the live ceiling. Readouts qualify these limits rather than altering saved requests.

Wave banks offer 1–32 frames; partial rows offer Ratio **0.0625–64**, Amplitude **0–1**, Phase **0–1 cycle**, Pan **−1–1**. Thumbnail selection edits without moving the audible scan. Apply retains playback state; Apply & Listen starts the mix. Audition Frame previews one cycle. Workspace saving keeps unfinished drafts; sound presets keep applied material. The engine banner identifies offline editing. **ACTIVATE EXPANDED** retains drafts and follows AUTO PLAY.

## Warps: processor roles

Algorithm **0–8** traverses Crossfade, Wavefold, Analog ring, Digital ring, XOR, Comparator and Vocoder. Shape **0–1** controls character, becoming formant shift in Vocoder. The upper region controls vocoder release; 8 freezes analysis. **Freeze/Thaw** restores the preceding Algorithm value; assigned modulation may move away from freeze.

Choose Carrier A or internal **Sine/Saw**, **Triangle/Pulse**, **Saw/Noise**. First names apply to cross-modulation, second to vocoding. Internal Hz **20–2000** stays active for Noise as filter tone, approximately 4×Hz cutoff with gain compensation; it is inactive with Carrier A. Vocoder pre-gain is **1–10 integer**, default 4.

Modulator choices are B, Audio source A/B, or Live input 1/2. **LOAD AUDIO** opens the matching source workspace while Plaits remains selected. Drive A/B span **0–1**: A scales the external carrier, including its modulation of an internal oscillator; B drives the modulator. Processed **0–1** blends wet; Dry A/B and Dry width **0–1** affect only dry audio. At fully wet they are retained but inaudible unless modulation restores dry signal. Warps processing is mono before the common output stage.

For editing, routing and portable-saving details, see [README](README.md). This guide describes controls; executed verification is documented separately in [NATIVE_CHECKS](NATIVE_CHECKS.md).

Exact numeric bounds, enum values and all 564 serialized-control checks are listed in [VOICE_CONTROL_RANGES.csv](VOICE_CONTROL_RANGES.csv).
