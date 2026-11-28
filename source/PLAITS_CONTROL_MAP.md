# Plaits control captions

`plaits_models.json` maps all 16 model indices in the order recorded by the bundled `vb.mi.plts~` help patcher. The same table is used independently for Plaits A and B. The original Harmonics, Timbre and Morph parameter names and normalized values remain unchanged; the extra captions and hints describe their current functions.

Captions are at most 18 characters and AUX descriptions at most 29 characters. These are compact UI summaries. Hover hints include the relevant OUT/AUX distinctions: in the formant and filtered-noise models, Harmonics has a different interpretation on AUX. No caption converts a normalized parameter into an unsupported physical frequency or time unit.

## Decay distinction

The shared `decay` parameter addresses Plaits' internal envelope/LPG behavior. It is separate from the model-owned decay exposed through Morph for the string, modal and drum engines. Those models bypass the internal LPG. Morph controls sustained level for all three drum models in Drone mode. This follows the upstream engine wrappers and drum implementations: an unpatched trigger selects sustain mode, and the Morph-derived decay value controls sustain gain. The synthetic kick squares that value before applying it; the UI therefore promises level control, not a linear amplitude scale.

## Sources and boundary

- [Original model manual](https://pichenettes.github.io/mutable-instruments-documentation/modules/plaits/manual/)
- [Original printed guide](https://pichenettes.github.io/mutable-instruments-documentation/modules/plaits/downloads/plaits_quickstart.pdf)
- [Original model overview](https://pichenettes.github.io/mutable-instruments-documentation/modules/plaits/)
- [Upstream drum engine wrappers](https://github.com/pichenettes/eurorack/tree/master/plaits/dsp/engine) and [drum implementations](https://github.com/pichenettes/eurorack/tree/master/plaits/dsp/drums) establish the Drone-mode mapping. Exact inspected blob hashes are recorded in `plaits_models.json`.
- `upstream_help/vb.mi.plts~.maxhelp` establishes the bundled port's model order.

This is a documentation and interface mapping. It adds no engines and changes no synthesis parameters. As recorded in `THIRD_PARTY.md`, the exact source commit of the bundled external binaries is not established. [Native evidence](../NATIVE_CHECKS.md) identifies executed cases and their versions; the comprehensive 0.9.0 voice audit is historical, separate from the focused 0.9.1 Auto Play checks.
