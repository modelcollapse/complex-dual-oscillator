# Native Max startup check — 0.6.1

## What the native report established

Version 0.6.0 produced `expr~: No such object`, `codebox: variable w is not defined`, failed Gen compilation, `multislider: Arguments are wrong type`, and unknown `cv_target1` / `cv_target2` messages. The numerical reference and control mocks did not catch these native integration failures.

## Corrections

The stereo-width expressions now use stock MSP arithmetic and `sqrt~`. The waveform editor sends `setlist` with 128 separate numeric values instead of using multislider's individual-slider `set` message. Expanded Gen variables shared across conditional branches are declared in their enclosing scope. Its BLEP/BLAMP helpers use descriptive branchless locals, removing the identifier reported by the native compiler.

The previous `w` was already assigned in each helper before use; the exact cause of that helper's native compiler error remains unconfirmed here. The corrected branch scopes are an independently verified defect that the prior translator masked by hoisting locals. The new scope gate rejects those original patterns.

`cv_target1` and `cv_target2` are declared runtime parameters of the delivered coupled core. They must be recognized by that Gen instance. A failed compile or an older abstraction resolved from another package can prevent that, but neither explanation is established solely by the console log. A fresh folder/session check is required before attributing any remaining error.

## Check this package

1. Quit Max to release previously loaded abstractions. Extract the complete **Complex_Dual_Oscillator_v0_6_1.zip** into its own folder. Keep existing sounds and their audio sidecars; do not replace them with factory material.
2. Start Max, open the Max Console and clear the old messages. Open **Complex_Dual_Oscillator.maxpat** from the new folder. Confirm the main window says **v0.6.1**.
3. Let initialization finish. Check for the exact errors listed above before turning on audio. If Gen still fails, record the first compiler error; subsequent unknown-parameter messages may be consequences of that failure.
4. Choose the intended audio device and press PLAY at the initial −18 dB master level. Check Expanded Classic/Classic, then Wavetable, then the Coupled engine. Confirm measured output and no new console errors.
5. Open EDIT WAVES and change A/B or the selected frame. The 128-point display should refresh without multislider argument errors. Draw and APPLY DRAW, then restart PLAY after material replacement.
6. For pitch, choose Clean coupled pair, set NOTE to 69 and measure Source A with A4 reference 440 Hz.

If an error remains, report the Max version, operating system, the version shown in the main window, and the first fresh console lines after opening this folder. Native compilation, audible output and device behavior cannot be certified by the offline tests alone.

## Primary API references

- [Max multislider reference — set and setlist](https://docs.cycling74.com/reference/multislider/)
- [GenExpr — variables are local to scope](https://docs.cycling74.com/userguide/gen/gen_genexpr/)
- [Max sqrt~ reference](https://docs.cycling74.com/reference/sqrt~/)
