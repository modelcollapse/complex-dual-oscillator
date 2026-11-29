# Speech words and phrases — 0.10.0

Choose Speech on Plaits A or B, pick a named bank and word, then use the nearby **HIT**. The five menus expose the 92 words already inside the bundled Plaits engine. They add names and reliable selection to the existing Voice/Morph controls; they do not load a new voice or an audio library.

## Hear a whole word

1. Select **PLAITS / WARPS** on the main instrument, then choose **Speech** on A or B.
2. Set **PLAY MODE → Keys / MIDI** and **Articulation → Words** (Word controls). Use Manual/MIDI input.
3. Pick **BASE BANK**, then **BASE WORD**. **Prev / Next** moves within that bank and wraps at its ends.
4. Press the nearby **HIT**. It starts the shared mix after the accepted selection and native control settling, holding the audition gate for the estimated word duration. **PLAY MIX / STOP MIX** controls the same main transport.

For a quick prepared setup, open **PHRASE** and press **PREPARE CLEAR WORDS**. This selects Speech on the chosen source, Keys and Word controls, sets a sustaining common amplitude envelope, and disables Voice/Word motion for that source. It is one undoable sound edit and preserves the current A+B/Warps mix.

If the word is masked, reduce **Processed** to 0, turn **Dry A/B** toward the selected source (0 for A, 1 for B), and reduce that source's **OUT/AUX** toward OUT. These are explicit mix changes; the word browser does not silently solo an oscillator. Factory **09 Speech + ring** is a creative Drone preset with motion and ring processing, so it is not a clear-word demonstration.

## Banks and controls

| Bank | Words |
|---|---|
| Colors | Red, Orange, Yellow, Green, Blue, Indigo, Violet |
| Numbers 0–10 | Zero through Ten |
| Letters A–Z | A through Z |
| Phonetic alphabet | Alpha through Zulu, including Juliet and X-ray |
| Synthesis terms | Analog, Circuit, Clock, Control, Digital, Electronic, Filter, Frequency, Generator, Instrument, Knob, Machine, Modular, Modulator, Operator, Oscillator, Patch, Sequencer, Synthesizer, VCA, Voltage, Waveform |

| Control | Meaning |
|---|---|
| Voice / word bank, 0–1 | Blends the synthesis families and selects the LPC bank. Named Bank chooses a stable bank centre. |
| Vocal character, 0–1 | Changes the vocal timbre; it can also affect word duration. |
| Phoneme / segment, 0–1 | Selects a word for triggering or a frame position when scanning. Named Word chooses the appropriate centre for the current articulation. |
| Speed, −1–1 | Negative slower; 0 normal; positive faster. |
| Prosody, −1–1 | 0 flat pitch; +1 natural recorded contour; −1 inverted contour. Native pitch bounds still apply. |
| OUT/AUX, 0–1 | OUT is the shaped voice. AUX is the excitation/unfiltered source, which can sound buzzy rather than like a finished spoken word. |
| LPG colour, 0–1 | Per-source LPG tone, default 0.5; appears only when that source uses the native internal LPG. Word envelopes bypass it. Shared LPG decay is separate from the common amplitude envelope. |

Speed and Prosody require **Word controls + Keys/Pulse + an actual word bank**. They are inactive for vowels/phonemes, Drone scanning and Legacy / scan. Their stored values remain available when you return to a suitable mode. At the pure naive voice with full AUX, Character/Phoneme affect OUT only and can become inactive; moving Voice or the output blend can restore their relevance.

The original 16-model port does not expose a separate universal accent/velocity setting in this instrument. NOTE, MIDI velocity, HOLD and the common amplitude envelope retain their existing shared roles. The browser does not add independently articulated voices.

## Drone, modulation and AUTO PLAY

In **Drone**, Speech continuously scans decoded frames. The menu reads **SCAN TARGET**: choosing a word moves to its frame region, rather than speaking the complete word. Legacy / scan in Keys keeps the older direct Morph route; Legacy Pulse retains the older word triggers.

**BASE BANK / BASE WORD** name the saved setting. Local or global Voice/Word motion can move the live target away from it. The live note reports the moving target only in the triggered Word-controls context; scanning modes explicitly say the named menu is the base target. A target label does not identify a word already sounding after a previous trigger.

AUTO PLAY starts enabled for the session. A bank or word change can audition when Plaits is the selected engine; turning AUTO PLAY off keeps selections silent. Press HIT to repeat a word or audition explicitly. Selecting the same word again does not promise a retrigger. Editing an inactive engine does not start another engine.

Global Motion has eight independent rows and **138 destinations**. The six Speech additions are A/B Speed, Prosody and LPG colour. Availability follows actual word-bank/LPG context; assignments stay saved when inactive. Ordinary word browsing preserves motion routes. Clear phrase playback requires Voice/Word motion disabled because those routes change word identity.

## Build a phrase

1. Click **PHRASE** on the desired Speech source. Choose **TARGET → Plaits A/B** if needed.
2. Type built-in words, or select an insertion Bank and Word and click **ADD WORD**. The default example is **Analog Filter**.
3. Click **APPLY PHRASE**. A phrase contains 1–16 slots, including pauses, with at least one spoken word. A standalone hyphen `-` inserts a half-second pause.
4. Click **PREPARE CLEAR WORDS** if the target is not already Speech, Keys, Word controls with Voice/Word motion disabled. Preparation sustains the common amp (5 ms Attack, 100 ms Decay, Sustain 1, 100 ms Release); review the shared mix separately.
5. Press **PLAY PHRASE**. **LOOP** repeats it. **STOP MIX** stops the phrase and shared playback; HIT MIX performs the ordinary shared audition.

**EXTRA GAP ms** ranges from 0–2000 and defaults to 150. It adds space after a word or pause. Word duration depends on Speed and Character, and each selection waits for native control settling; this is a word sequencer, not a metronomic onset grid. The full-word gate is estimated from the built-in frames and native rate, with a bounded margin.

Text is case-insensitive. Basic punctuation is ignored; digits 0–10, X-ray and Juliett are accepted aliases for the stored names. Other text is flagged as outside the built-in vocabulary. No partial phrase is applied on that error: the existing applied phrase stays intact and the typed draft remains available. Apply any unfinished text before starting playback.

Stop, Panic, newer sound/material work, loads, scenes, Undo, incoming MIDI/HOLD actions or another HIT cancel queued phrase words and pending auditions. Ordinary phrase cancellation and STOP release only the audition gate they own and preserve MIDI/HOLD ownership. PANIC also clears held MIDI notes and HOLD. Playback uses one composite A+B/Warps voice and does not create independent per-word polyphony.

## Save and recover

**SAVE SOUND** stores applied phrase slots, target, gap and loop alongside the rest of format `dual-oscillator/7`'s **282 parameters**. The derived Bank/Word menus use existing Voice/Morph values. Formats 1–6 keep their earlier meanings and acquire LPG colour 0.5 plus phrase defaults; old target IDs remain stable.

**SAVE WORKSPACE** also retains unfinished phrase text, wave/partial drafts, applied sound, scenes, source audio and editor selection. Recovery first preserves current work, then restores explicitly with playback stopped. Sound presets exclude unfinished drafts; neither format restores Undo history. Keep recorded/imported source WAV sidecars beside portable sound JSON.

Custom arbitrary-text speech and dictionary replacement are outside this release. Use existing Source Editor recording/import for your own spoken audio and the sample-based methods when appropriate. Named selection, duration estimates and finite audio captures do not establish intelligibility at every pitch, modulation setting or Warps mix.

See [all voice controls](../VOICE_CONTROLS.md), [testing](../TESTING.md) and [native scope](../NATIVE_CHECKS.md) for the wider instrument and verification limits.
