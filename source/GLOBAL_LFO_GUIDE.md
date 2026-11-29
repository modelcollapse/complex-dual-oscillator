# Global LFOs — 0.11.0

Open **GLOBAL MOTION** from the main instrument. Four independent LFOs and two envelopes share **16 routes** across the existing **138 destinations**. The local LFOs on the Coupled, Plaits and Expanded pages remain available and add their own movement.

## Find the controls

**LFO 1–2 / LFO 3–4** switches between two source cards at a time. **ROUTES 1–8 / ROUTES 9–16** switches between eight routing rows at a time. Hidden sources and routes keep their settings and modulation; changing a page does not start playback, change a sound parameter or add an Undo step.

The summaries show active routes for each LFO bank and active/assigned counts for each route page. A route can be assigned while inactive because it is bypassed, has zero amount or needs a different engine/method. Transport and DSP still determine whether movement is audible. Click a knob's assignment badge to reveal a matching route page and its LFO bank.

## Set up one LFO

Each LFO has its own settings:

| Control | Range or choices | Use |
|---|---|---|
| Waveform | Sine, Triangle, Ramp up, Ramp down, Square, Sample & hold, Smooth random | Choose continuous, stepped or changing motion. Sample & hold changes once per cycle; Smooth random interpolates between those values. |
| Clock | Free Hz / Tempo sync | Free Hz uses that LFO's Rate. Tempo sync uses the shared saved Tempo BPM and its own Division. The unused setting stays saved and is dimmed. |
| Rate Hz | 0.01–40 | Cycles per second in Free Hz. For example, 0.025 Hz completes a cycle in 40 seconds. |
| Division | 4 bars, 2 bars, 1 bar, 1/2, 1/4, 1/8, 1/16, 1/8 triplet, 1/16 triplet | One cycle at that division in Tempo sync. A bar is four beats. Tempo BPM ranges from 20 to 300. |
| Restart | Free running / On note / HIT / Pulse | Keep continuous phase or restart that source from the beginning on the shared trigger. |
| Slew ms | 0–2000 | Smooth changes in any shape. Zero preserves the original waveform. |

The output/phase bars come from audio-engine snapshots. They remain static while DSP is off. A hidden card receives the same source state as a visible card.

## Assign destinations

In any row, choose a **Source**, a **Destination**, and **Amount %**. Sources appear as **LFO 1, LFO 2, LFO 3, LFO 4, Envelope 1, Envelope 2**. Every row has a separate amount from **−100% to +100%** and its own **ON** switch. One source can occupy several rows; several sources can address the same destination.

LFOs are bipolar, ranging from −1 to +1. Envelopes are unipolar, ranging from 0 to 1. Negative amounts reverse the motion. **Off** or zero amount contributes nothing. The ON switch temporarily bypasses a row while retaining its source, destination and amount. **Bypass all motion** suspends all 16 global routes without deleting them.

The destination determines the amount's scale. Linear controls receive an offset over their documented range. Positive logarithmic controls scale around the saved base value. Effective values stay within bounds. **Shared Pitch uses 12 semitones at 100%**; stacked pitch offsets are bounded to ±48 semitones. Base knobs remain editable, and the moving effective values do not create Undo entries.

Use **Search destinations** and **Current engine + shared** to find a control. An assignment for another engine or unavailable method stays saved with an explanation. Filtering never changes its saved destination. **CLEAR** removes the search.

## Example: two slow movements on the second page

Start with factory **11 Editable wavetable + sine**. Use **PLAY/STOP** to audition as needed; AUTO PLAY may already audition a factory selection.

1. Set Expanded A **Position** to **0.5** and its local LFO amount to **0** for a clear shared sweep.
2. In **LFO 3–4**, set LFO 3 to **Triangle**, **Free Hz 0.025**, **Free running**, **Slew 0**.
3. In **ROUTES 9–16**, set route 9 to **LFO 3 → Expanded · A Position**, **+50%**. This sweeps the full normalized bank position from 0 to 1.
4. Set route 10 to **LFO 3 → Expanded · B Pan**, **+15%** for coordinated stereo movement at a separate depth.
5. Set LFO 4 to **Smooth random**, **Free Hz 0.05**, **Slew 500 ms**. Set route 11 to **LFO 4 → Expanded · A Level**, **+10%** for gentle independent level movement.

Return to **LFO 1–2** or **ROUTES 1–8**. The second-page assignments continue to work. Bypass route 10 to compare the pan movement, then restore it without re-entering its amount. SAVE SOUND stores the setup; sound Undo/Redo covers intentional source and routing edits.

## Envelopes and Speech

Both global envelopes retain Attack, Decay, Sustain and Release. They follow the shared note gate and note/HIT/Pulse events. Drone holds the gate, so the envelope settles at Sustain and Release is inactive. Choose Keys or Pulse for a closing gate, or HIT for another trigger.

Speech's Speed, Prosody and LPG colour destinations retain their context rules. A route remains saved when the selected voice or articulation makes it inactive. **PREPARE CLEAR WORDS** disables Voice/Word motion for the phrase's target across all 16 rows, including the hidden route page, as part of its single undoable preparation edit.

## Save and recover

Sound format **`dual-oscillator/8`** contains **326 numeric parameters**. It adds 12 settings for LFO 3/4 and 32 settings for routes 9–16 to the frozen 282-field format-7 contract. Current values, both scenes and workspace recovery use the same migration. Older sounds retain their valid values and existing routes; added routes start Off with zero amounts.

Saved source IDs remain **1/2 for LFO 1/2** and **3/4 for Envelope 1/2**. Added IDs **5/6 select LFO 3/4**. The natural menu order maps to those saved IDs explicitly. All 138 destination IDs are unchanged. LFO rates interpolate logarithmically during scene morphing; discrete source/shape settings use the existing midpoint policy.

Use **SAVE WORKSPACE** for the complete applied sound, scenes, audio, unfinished editor drafts and view/volume state. Recovery stays stopped. Tiny binary64 round-off in a continuous current control no longer aborts completion; discrete settings, scene snapshots and material still require exact agreement. Preserve a verified workspace/audio backup before upgrading or replacing an active instrument.

## Memory and verification

The shared LFOs use bounded numerical state rather than an added sample library. Added routes increase modulation work; RAM and CPU should be measured on the actual Max build, sample rate and vector size. Whole-process Max RAM includes other documents and retained caches, and a stopped snapshot does not measure active DSP deadlines or prove leak behavior.

Version 0.11.0 passed all 43 offline suites and a fresh complete 43-case/56-assertion native LFO run with 44 signal captures. Two separate original native screenshot observations show playback stopped with DSP off. Check [the execution reports and limits](../NATIVE_CHECKS.md) for actual status and current source bindings. The historical 0.10.0 Speech identity and earlier every-voice runs remain evidence for their own recorded versions.