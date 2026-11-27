# v0.4 signal measurement

`Monitor #0` is an eight-signal-input abstraction. Inputs, left to right:

1. Final output L, after master, PLAY, preset duck, expression and clip guard.
2. Final output R.
3. L immediately before the final `clip~ -0.98 0.98` guard.
4. R immediately before that guard.
5. Selected-engine source A diagnostic.
6. Selected-engine source B diagnostic.
7. Expanded-engine carrier A sine diagnostic (zero in other engines).
8. Expanded-engine carrier B sine diagnostic (zero in other engines).

Open the window with a normal `pcontrol` open message. Send the played base Hz
to `s #0-monitor-expected`. That is explicitly a reference, never the measured
pitch. The window works independently of the hardware input source.

The tuner uses native `fzero~` at size 4096, analysis period 2048, threshold
0.001, and reporting range 20–6000 Hz. The frequency outlet is connected to
`pitch`, the peak-amplitude outlet to `amplitude`. Source choices are output L,
output R, source A, source B, carrier A sine and carrier B sine. It estimates
one fundamental; it does not identify chords. Five readings spanning less than
five cents provide a *stability indication*, not a calibrated confidence
score. Stable octave errors are still possible. A4 is adjustable 400–480 Hz;
note labels use MIDI C4=60. Estimates clear after 350 ms without fresh pitch or
300 ms without the advancing audio-sample clock. Source changes ignore the
first 180 ms of estimates so the previous analysis buffer can flush.

`monitor_core` observes audio without altering it. RMS is an exponentially
weighted measurement with 100 ms time constant, peaks are discrete sample
peaks, and output DC uses a one-second average. Pre-guard peaks and guard sample
counts hold until Reset Peaks; output peaks decay with a 300 ms time constant.
Guard activity counts samples with pre-guard absolute amplitude >0.98; it is
not a true-peak or clipping-event count. Non-finite input samples are counted.

Cycling '74 documentation:

- https://docs.cycling74.com/reference/fzero~/
- https://docs.cycling74.com/reference/meter~/
- https://docs.cycling74.com/reference/snapshot~/

Verification here is source/graph/controller and offline numerical testing.
The native pitch estimator and native Max UI must be checked in Max.
