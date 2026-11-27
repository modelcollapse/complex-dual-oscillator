# Historical fix4 notes — native Max diagnosis and repair

These notes describe the 0.6.1 fix4 repair, now included in 0.6.2. Follow the current [README](README.md), [release download](https://github.com/modelcollapse/complex-dual-oscillator/releases/download/v0.6.2/Complex_Dual_Oscillator_v0_6_2.zip) and [native checks](NATIVE_CHECKS.md) for installation and current verification. The results below retain their original version and scope; they are not the 0.6.2 release summary.

Save applied sounds and their WAV sidecars before closing an older instance. Use one active instrument copy at a time and keep its complete package folder together.

## What caused `variable w is not defined`

The exact failing expression was `(p<pw ? 1 : -1)` in `ec_classic`, originally line 35 of `expanded_core_v061.genexpr`. Gen recognizes `<p` as a pass-comparison operator. It tokenized this as `p <p w`, leaving an undefined variable named `w`. The fix is `(p < pw ? 1 : -1)`.

The same ambiguity occurred in `readA<pdBreakA` and `readB<pdBreakB`; both now use spaced comparisons. Native reduction tests showed the compact comparison failing while the spaced expression compiled and returned the expected value. This was a real compiler error, not harmless console noise or an internally invented variable.

After fixing that expression, native Max exposed `wtF00A is not defined`. The six shared wavetable navigation variables per side are now initialized before their branches. The equivalent spectral-neighbor scope issue is fixed too. These initializations preserve the intended arithmetic.

## Materials waveform

The script sent a 128-value waveform with `set`; Max's multislider expects `setlist` for that operation. The helper now uses `setlist` and retains finite-value sanitation. The waveform object now explicitly uses `settype 1` for floats; Max's default integer mode quantized its display. Both generator source and delivered files are updated.

## Validation

- Native Max 9.2.1 compiled the complete corrected Expanded Gen engine.
- All nine methods on both A and B produced finite, nonzero captured audio: 18/18 cases passed. Tests used valid initialized buffers and a muted speaker route. DSP was returned to off, all test windows were closed, and the user's original instrument session was left open.
- Native Materials refresh displayed the sine wave correctly and returned all 128 float values with zero comparison error.
- 22 of 23 offline suites passed, including the two new regressions, host graphs, numerical reference checks, and controller/material stress checks. One instrumented DSP stress suite was blocked before running because macOS refused to load Apple's UBSan runtime (`Sanitizer load violates platform policy`). The overall offline gate remains marked incomplete/failed; no claim is made that all offline checks passed.
- Build and test paths now target the actual delivered `_v061` files.
- Both bundled macOS plugins retain their original bytes and pass code-signature verification. Third-party manifest hashes and ZIP contents are checked.

These native checks cover the isolated engine and waveform display. They do not establish full-instrument interaction, external plugin execution, listening quality, real-time CPU stability, or ES-8 hardware behavior.

## Plugins and quarantine

At the time of the fix4 repair, the existing Downloads copy of both plugin binaries had `com.apple.quarantine` attributes. Their bundles are intact and their signatures validate. This remains separate from the Gen fix. No quarantine attributes, global security settings, or existing Downloads files were changed by this repair. macOS may quarantine any newly downloaded archive or extracted copy again.

`verification_native_fix4.json` records the native results and exact checked hashes. `verification_release.json` records the incomplete offline gate. `verification_stress_dsp.json` records the current blocked stress check instead of retaining an obsolete success report. `fix4_changes.json` lists files changed from the supplied fix3 archive.
