# Native step sequencer

The sequencer supplies notes and two independent modulation lanes inside Max.
No DAW or external keyboard is required. It plays the existing composite A/B
voice; it does not add a second voice or keyboard polyphony.

Open **SEQUENCE** from the persistent strip or Perform view. The 16 columns
show pitch, velocity, gate fraction and Rest / Note / Tie. Length chooses the
active steps; the rest remain stored. Pitch is MIDI note 12–108, velocity is
1–127, and gate is 1–100% of the current step. Transpose is −48 to +48 semitones;
the played result is bounded to MIDI 12–108.

**Tempo** is 30–300 BPM with one step per sixteenth note. Swing lengthens the
first step of each pair and shortens the second, preserving the pair's total
duration. Forward and Reverse wrap within Length. Random chooses only active
steps. A Tie holds an already active note without retriggering; a leading Tie
or one following a Rest does not invent a note. A Note before a Tie stays held
into that Tie. Tie steps ignore their stored pitch, velocity and gate fraction;
they hold through the full step until the next Note or Rest. Rest and Tie keep
those values for reuse when changed back to Note.

**Drone** retains sustained articulation while the sequence changes pitch and
modulation. A Rest leaves the drone's last pitch held. **Keys** follows the
programmed gates. During sequencing, **Pulse** uses the sequencer's step gates
instead of running two competing gate clocks. The saved articulation and
manual note remain intact. The interface identifies the effective behavior.

A native Gen audio clock schedules every step, gate, trigger, velocity and
modulation-lane value. JavaScript validates edits and polls the display; it never
schedules musical deadlines. Step settings and tempo changes take effect at
the next step boundary, with fractional samples carried across intervals. Sequencer tempo is separate from the existing Global Motion tempo and
the saved standalone Pulse rate; this release preserves those existing values.

## Modulation lanes

Each lane stores 16 signed values from −1 to +1, its own destination and its
own signed Amount. Choose from the existing 138 continuous destinations.
These two lanes have dedicated capacity; all 16 Global Motion routing rows
remain available. Values add to effective DSP controls, with the same bounded
linear or logarithmic scaling used by global modulation. Playback never
rewrites a saved base knob or adds sound Undo entries.

A destination can be inactive in the selected engine or model. Its selection
and lane values remain stored for when that context becomes active. Lane
values advance even on a Rest, so a rhythmic pattern can also animate a drone.
Stopping sequencing zeros the two lane signals. **Global Motion bypass**
continues to bypass its own routes; it does not bypass these dedicated lanes.
Use the sequencer's own disable/stop control to remove them.

## Playing and preserving work

Start sequencing only after releasing MIDI notes, HOLD and HIT and completing
material auditions or sound transitions. A new keyboard/HOLD/HIT or hardware
performance can take over safely. Main Stop and Panic cancel sequence clocks
and pending releases. Panic also clears held notes. The Speech phrase reader
remains a separate feature; two note-generating performances do not run over
one another.

Pattern settings belong to the sound, both stored scenes and complete
workspace recovery. Running state, current step and pending callbacks are
performance state and are never resumed from a saved file. Old sounds retain
all original parameter meanings; sequencing starts disabled and both new
lane destinations start Off. Formats 1–8 migrate to format9 without removing
their fields or material. Factory sound identities and indices stay unchanged.

Use **SAVE WORKSPACE** for unfinished material and phrase drafts as well as
the applied sound. Save Sound continues to save applied sound/material, not
unfinished drafts or an active run. Panel/Perform navigation is separate from
the existing six waveform-display selections and never changes the sound.
