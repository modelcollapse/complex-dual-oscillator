# FLUX / BoB → ES-8 → Dual Oscillator

This guide covers one SOMA FLUX voice controlling the Max instrument through the SOMA Breakout Box and an Expert Sleepers ES-8. Pitch and expression arrive as control voltages; Max generates the sound. Two additional CV inputs provide assignable gestures.

**Build status:** the software can be checked structurally and numerically in the build environment. Native Max, the ES-8, and the user's FLUX/BoB have not been connected here. The verification section below describes checks to perform on the actual equipment; it does not report completed hardware tests.

`Offline_Reference_Demo.wav` is the earlier coupled-core baseline rendered offline. It is not a recording of FLUX, BoB, ES-8, or this hardware-control path.

## 1. What connects to what

| Connection | Purpose |
|---|---|
| FLUX USB → BoB USB-C | Carries the FLUX controller data and powers BoB. |
| BoB CV sockets → ES-8 analog inputs | Carries pitch, continuous expression, and selected gestures. |
| ES-8 USB-B → computer | Carries the sampled CV inputs to Max and the generated audio back to ES-8. |
| ES-8 audio outputs → modular mixer, effects, or audio output stage | Lets you hear or process the Max instrument. |

BoB connects to FLUX as a USB device. It has a separate computer-connected MIDI/CV-converter use, but that is not the configuration above. FLUX firmware must be at least version 2.0 for BoB operation. [SOMA BoB description](https://somasynths.com/bob/) · [Official BoB manual](https://drive.google.com/file/d/1M5SQsAimXSd8AmvJfSvcV-Bk3SJuSaKg/view)

The ES-8 receives its power from the Eurorack case, not USB. It has four physical analog inputs and eight physical analog outputs; both are DC-coupled. Its larger advertised channel count also includes digital I/O. On macOS it is class-compliant; Windows uses Expert Sleepers' driver. [ES-8 specifications](https://www.expert-sleepers.co.uk/es8.html) · [ES-8 manual](https://www.expert-sleepers.co.uk/es8usermanual.html) · [Current Windows driver downloads](https://www.expert-sleepers.co.uk/downloads.html)

For this setup, use the ES-8's four **input** sockets for BoB CV. BoB's CV sockets are outputs; they are not audio-return inputs. Route the generated audio through ES-8 outputs to your existing mixer or output stage. The ES-8's 3.5 mm outputs are not a headphone output.

## 2. Initial four-cable patch

| BoB output | ES-8 physical input | Function in Max |
|---|---|---|
| Voice I pitch, marked CV | 1 | Pitch of the oscillator pair |
| Voice I VEL | 2 | Continuous loudness/expression; optional gate detection |
| One selected timbral sensor or XYZ coordinate | 3 | Gesture 1 |
| Another selected timbral sensor, XYZ coordinate, or Tilt | 4 | Gesture 2 |

Start with two controls you can move separately and recognize on the input meters. For example, two timbral sensor outputs are a useful initial choice. X/Y coordinates are another option after deliberately enabling XYZ mode on BoB. The gesture assignments in Max can change without changing the pitch/expression patch.

The hardware window's four **Max input** fields default to logical Max input channels 1–4 and let you reassign them. Confirm that Max's I/O mapping sends the ES-8 physical sockets to those logical channels. An aggregate audio device or an existing customized mapping can change the correspondence. The four channels must be different; choosing a higher logical channel does not add another physical ES-8 analog input.

This setup uses **one FLUX pitch/expression pair to play one Max voice**. The instrument's A and B oscillators remain parts of that voice. Using both FLUX voices would occupy all four inputs with Pitch I, VEL I, Pitch II, and VEL II, and would also require independent voice handling in the patch. It is not the configuration described here.

## 3. Documented voltage ranges

| BoB signal | Manufacturer's stated range |
|---|---|
| Pitch I and II | 0–8 V, at 1 V per octave |
| VEL I and II | 0–8 V |
| Six timbral outputs in ordinary sensor mode | −5 to +5 V |
| Tilt | −5 to +5 V |

These are BoB's nominal ranges. [SOMA BoB specifications](https://somasynths.com/bob_specs/)

XYZ mode changes the timbral outputs: the upper X/Y/Z sockets span 0–5 V; lower X/Y are bipolar around the center; lower Z indicates bow orientation with 0 or +5 V. Do not treat that last output as a continuous Z coordinate. [Official BoB manual](https://drive.google.com/file/d/1M5SQsAimXSd8AmvJfSvcV-Bk3SJuSaKg/view)

Expert Sleepers specifies the ES-8's analog input range as **approximately ±10 V**. The BoB's documented ranges fit within that nominal span. The manufacturer does not describe the ES-8 as providing hardware-calibrated voltage conversion. [ES-8 specifications](https://www.expert-sleepers.co.uk/es8.html) · [Expert Sleepers module overview](https://www.expert-sleepers.co.uk/moduleoverview.html)

Accordingly, use the patch's measured input values and calibration controls. **Raw sample**, **Rest: raw sample**, and **Full: raw sample** display normalized audio-interface sample values, not measured volts. Do not assume that a displayed sample value corresponds to an exact number of volts. The BoB documents pitch scaling, but the sources above do not establish a particular musical note at 0 V; the pitch calibration uses notes you identify instead.

## 4. Open the hardware window and check the inputs

1. Connect and power FLUX, BoB, and the ES-8. BoB's power and connection indicators should establish its link to FLUX as described in its manual.
2. Open `Complex_Dual_Oscillator.maxpat` with the rest of the package adjacent. Press **FLUX / ES-8** in the main header to open the hardware window, `FLUX_ES8.maxpat`.
3. Press **AUDIO** and select the ES-8 in Max's audio settings. Use its internal clock for this direct USB setup unless you intentionally use an external ADAT clock. Use a signal vector size of **64 or 128 samples**, or another compatible multiple of 16, for the Plaits/Warps external processing.
4. Press **MONITOR INPUTS** to start Max audio processing while keeping instrument playback muted. Raw input meters need the audio engine running even when you are not listening. Input monitoring does not press the main **PLAY** control.
5. Confirm the channel assignments one at a time. Moving the playing bow should change the intended pitch/expression input, and moving the chosen timbral control should change its own gesture input.
6. Keep the source menu on **Manual / MIDI** until the input mapping and calibration are sensible. Opening the instrument, or loading hardware settings, starts with hardware control disabled. **FLUX / ES-8** selects the calibrated hardware source; changing source also mutes playback, so return to the main window and press **PLAY** deliberately. The activity readout reports whether the hardware path is active.

Source changes have a short muted transition: a **50 ms** hold lets the old sound fade before the physical routing changes, followed by another **10 ms** before FLUX can enable. Wait for the activity readout to show the intended state before resuming **PLAY**. The source menu shows your requested choice immediately; the activity readout reflects the actual signal path and can briefly differ during this transition. Neither source selection nor a settings load resumes playback automatically.

The ES-8 supports 44.1, 48, 88.2, and 96 kHz. A 48 kHz session is a reasonable initial configuration for checking this patch, rather than a requirement. Buffer size and actual round-trip latency depend on your computer and audio settings and have not been measured here. [ES-8 manual](https://www.expert-sleepers.co.uk/es8usermanual.html)

## 5. Calibrate pitch from two known notes

The pitch calibration connects two measured ES-8 values to two musical notes. It determines both offset and slope, so it does not require a guessed 0 V note or a nominal volts-to-sample conversion.

1. Play a known lower reference note on FLUX and hold it steadily. Enter its MIDI note number in **Known MIDI 1**, wait about half a second for stable readings, and press **CAPTURE 1**.
2. Play a second known note, preferably an octave or more above the first. Enter its number in **Known MIDI 2**, hold steadily, and press **CAPTURE 2**. The two captures must represent different pitches and different measured input values.
3. Press **APPLY CALIBRATION**. The **Calibrated MIDI** display shows `—` until calibration is applied; after application it shows the continuous note reading to three decimal places.
4. Select **FLUX / ES-8** as the source. With a simple oscillator sound, press **PLAY** in the main window and compare both captured notes against a tuner or another known pitch reference.
5. Check a third note between the references and at least one outside them. Correct endpoints alone do not establish tracking throughout the intended playing range.

The initial **Known MIDI 1** and **Known MIDI 2** values are **48 and 60**. They are starting reference labels, not a calibration or a claim about BoB's 0 V note. Enter the pitches you actually play. Octave naming varies between applications; the musical note and the MIDI number must refer to the same pitch.

A capture requires at least eight advancing input snapshots, recent DSP activity, and a steady pitch. A paused or frozen input, substantial movement, or a sample near clipping is rejected. The two notes must be at least six semitones apart; an octave is a useful first choice. If a capture fails, keep monitoring active, check the raw input, hold the note steady, and capture again.

For engineering reference, the intended mapping is:

```text
note = low_note + (input − low_input)
                 × (high_note − low_note) / (high_input − low_input)
```

The pitch remains continuous between the references, preserving slides and vibrato. **Transpose st** adds semitones; **Pitch slew ms** smooths pitch movement. Recheck calibration after changing the physical input channel, interface, or input mapping. Changing **Max input** for pitch clears the calibration and both captures. Editing one **Known MIDI** reference clears that pending capture but can retain an older applied calibration until you apply a replacement.

The CV pitch path uses a common MIDI-note range of **0–120**; a calibrated pitch plus transpose beyond that span reaches the range limit. Plaits B adds its interval and detune, and its resulting pitch also clamps at MIDI 120. An interval may therefore narrow at the upper limit even when the calibrated input still moves. Check musical tracking inside the intended playing range rather than interpreting a range limit as a new calibration offset.

## 6. Set continuous expression and gate detection

BoB's VEL connection supplies expression over time. In this setup it is used as a continuously varying gain, not only as a value captured at note onset.

In **LOUDNESS / ARTICULATION**, hold the quiet/rest position and use its **CAPTURE** button to set **Rest: raw sample**. Hold the strongest playing level you intend to use and capture **Full: raw sample**. Full must be above Rest. Move between them and confirm that **Live level 0–1** covers the intended range without a sudden jump. **Curve** changes the loudness response, and **Slew ms** smooths it. Use measured readings from your own setup rather than inferred voltage values.

The note gate is derived from the normalized linear expression signal, before the loudness curve. Give **Gate on** a higher value than **Gate off**, both within 0–1. This hysteresis prevents a slightly noisy reading near silence from producing repeated on/off events. Adjust the thresholds while watching **Gate 0 / 1**: lifting the bow should close the gate reliably, and a deliberate attack should open it once. Changing **Curve** changes loudness response without redefining those linear thresholds.

| Play mode | FLUX expression behavior |
|---|---|
| Drone | VEL continuously scales the voice, so lifting the bow can silence it even though the internal amplitude gate remains open. |
| Keys | The VEL-derived gate articulates the envelope, and continuous VEL also scales the audio. |
| Pulse | The internal pulse clock continues to articulate the sound; VEL scales its loudness. |

In Keys mode, a release envelope may still be running after the bow is lifted, but multiplying it by expression near zero can make that tail inaudible. This follows from continuous gain control; it is not evidence that the ADSR release control failed. Test expression and envelope behavior separately before judging the release time.

The **Manual / MIDI** source remains available. Select the intended source explicitly rather than having keyboard events and CV fight over the same pitch or gate.

## 7. Calibrate and assign the two gestures

Each gesture has its own **Max input**, destination menu, **Minimum**, **Center**, **Maximum**, **Range**, signed **Amount**, **Slew ms**, and **Live** reading. Use the **CAPTURE** buttons beneath Minimum, Center, and Maximum to take measurements from its selected raw input.

1. Choose the physical BoB output and the corresponding Max input.
2. Establish the smallest, neutral, and largest readings that you intend to use. **Range: −1 to +1** uses Center as the no-modulation position; it need not be the numerical midpoint. **Range: 0 to 1** ignores Center and maps Minimum to zero. Minimum must be below Maximum; in bipolar mode Center must lie strictly between them. If an endpoint edit is rejected, first adjust the other values so the complete range remains valid.
3. Assign one destination and start with a small amount. Move only that gesture and verify the direction.
4. Reverse the signed amount if moving in the positive direction should reduce the destination instead of increasing it.
5. Repeat for the second gesture. Test both together after each works alone.

The initial assignments are **Gesture 1 → Core: Fold A+B** (destination 2) and **Gesture 2 → Core: FM/PM index** (destination 1). These are useful for the coupled-core engine. The destination mapping stays fixed when changing sounds or switching engines. When using Plaits, choose **Plaits A+B: Harmonics, Timbre, or Morph** (destinations 14–16), or one of the individual **Plaits A** / **Plaits B** destinations (8–13). Core destinations do not become Plaits destinations automatically.

Gesture amounts add to the saved sound's base controls. If a destination is already at its upper or lower bound, additional movement toward that bound may be clipped. Put the base control somewhere with room to move while checking the mapping.

Switching BoB between individual-sensor and XYZ modes changes what some sockets mean and how their ranges behave. Revisit the gesture calibration and its description after that change. Likewise, a bow-flip flag is a two-state source, so it should not be expected to behave like a smooth position control.

## 8. Save the hardware setup separately

Use **SAVE SETUP** and **LOAD SETUP** in the hardware window for input mapping and calibration. This is separate from the main instrument's sound presets.

Sound presets describe synthesis parameters. Hardware settings describe the interface channels, measured calibration, thresholds, and gesture mapping. Keeping them separate lets you change sounds without replacing a working interface calibration. Hardware control stays disabled after a settings load until you explicitly enable it.

Use a descriptive filename such as `FLUX_ES8_voice1_sensors.json` or `FLUX_ES8_voice1_XY.json` so different physical patches are not confused. If your cables or BoB mode change, verify the loaded setup against the meters before enabling it.

Editing input channels, calibration reference values or endpoints, gesture range mode, gate thresholds, or destinations mutes **PLAY** immediately, then disables hardware control and applies the physical changes after the 50 ms hold. Pitch captures and **APPLY CALIBRATION** use the same sequence. After making those changes, select **FLUX / ES-8** again, allow its transition to complete, and deliberately resume **PLAY**. **Curve**, **Slew ms**, signed gesture **Amount**, and **Transpose st** can update while the source remains enabled; if a source or routing transition is already pending, those edits wait for it too. Invalid edits restore the previous setting and leave a valid pending transition intact.

## 9. First hardware verification

Record the Max version, OS, ES-8 sample rate, buffer size, FLUX firmware, BoB mode, and physical socket assignments alongside your results. These checks are intended to establish that the complete path works on your equipment.

| Check | Action | Expected observation |
|---|---|---|
| Native loading | Open the main patch and hardware window; inspect Max Console. | No missing objects, script errors, or Gen compilation errors. |
| Channel identity | Move one connected control at a time. | The selected input meter responds to the corresponding BoB output. |
| Rest behavior | Lift the playing bow while monitoring expression and gate. | Expression returns to the calibrated quiet range; the gate closes without repeated toggling. |
| Pitch tracking | Play both calibration notes, an intermediate note, and another octave. | The measured pitches follow the intended notes within the tolerance you choose. |
| Continuous pitch | Slide or bend a held note. | The pitch moves continuously, without unexpected semitone stepping. |
| Continuous level | Hold pitch and vary VEL deliberately. | Loudness follows the movement in Drone, Keys, and Pulse as documented above. |
| Gate articulation | Use Keys mode and make several clear attacks/releases. | Each attack produces one onset; no gate remains stuck after release. |
| Gesture isolation | Set one gesture amount at a time, then combine them. | Only the selected destinations change, with the expected signs and neutral positions. |
| Source selection | Switch between manual/MIDI and FLUX/ES-8 control. | The selected source controls pitch/articulation; the inactive source does not unexpectedly take over. |
| Preset changes | Change a factory sound or load a sound preset. | Hardware input mapping and calibration remain the intended ones; the sound's synthesis settings change. |
| Hardware file round trip | Save settings, reopen, and load that file. | Channel/calibration values return; hardware control begins disabled. |
| Silence and recovery | Use MUTE/PANIC, then resume deliberately. | The output silences and can be resumed without an unintended held note. |
| Performance | Play normally through the intended output route. | No dropouts at the selected buffer; the latency is acceptable for the player's gestures. |

Do not mark pitch calibration, electrical tracking, latency, or audible behavior as verified merely because the software tests passed. Those results require the actual hardware path above.

## 10. If something is wrong

| Symptom | Check first |
|---|---|
| All raw meters are motionless | FLUX/BoB connection status, Eurorack power for ES-8, Max audio processing, selected audio device, and input mapping. |
| A meter responds to the wrong gesture | Physical cable and logical input assignment. |
| Pitch is consistently offset | Correct reference-note values and the captured lower/upper readings. |
| An octave is the wrong size | Both calibration captures, their actual note interval, and whether the intended pitch output is connected. |
| Loudness stays fixed | Input source, VEL channel assignment, expression calibration, and the selected play mode. |
| Repeated attacks near silence | Rest-level calibration and the gap between gate-on and gate-off thresholds. |
| A gesture does nothing | Correct source socket, BoB sensor/XYZ mode, destination, amount, and whether the destination is already at a limit. |
| Long release is inaudible after lifting | Continuous VEL may be reaching zero while the envelope is still releasing. |
| Correct meters but no audio | Main PLAY/MUTE state, master level, selected engine, output routing, and the downstream mixer/output stage. |

For a reported issue, provide the first relevant Max Console error, a screenshot of the hardware window, the four cable assignments, and whether the raw input meters move. That makes it possible to distinguish a channel/configuration issue from a synthesis or native Max issue.

## Source references

- SOMA: [BoB description](https://somasynths.com/bob/), [BoB specifications](https://somasynths.com/bob_specs/), [official BoB manual](https://drive.google.com/file/d/1M5SQsAimXSd8AmvJfSvcV-Bk3SJuSaKg/view), [FLUX firmware page](https://somasynths.com/flux_firmware/).
- Expert Sleepers: [ES-8 specifications](https://www.expert-sleepers.co.uk/es8.html), [ES-8 user manual](https://www.expert-sleepers.co.uk/es8usermanual.html), [module comparison](https://www.expert-sleepers.co.uk/moduleoverview.html), [driver downloads](https://www.expert-sleepers.co.uk/downloads.html).

Hardware facts above come from these manufacturer sources. The calibration workflow, four-input assignment, control behavior, and verification sequence describe this Max integration.
