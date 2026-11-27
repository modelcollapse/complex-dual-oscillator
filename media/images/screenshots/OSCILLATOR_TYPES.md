# Oscillator type gallery

Native Max screenshots of **Complex Dual Oscillator 0.6.3**. Each Expanded view selects the same method on A and B so its controls are visible together. The captures use factory/demo material in an isolated instrument instance.

These images show interface states. Audio behavior and verification scope are documented in [Native checks](../../../NATIVE_CHECKS.md).

| Expanded methods | Other engines |
|---|---|
| [Classic](#classic) · [Wavetable](#wavetable) · [Additive](#additive) | [Coupled](#coupled) |
| [Ensemble](#ensemble) · [Phase distortion](#phase-distortion) · [Wave terrain](#wave-terrain) | [Plaits / Warps](#plaits--warps) |
| [Scanned](#scanned) · [Spectral](#spectral) · [Granular](#granular) | |

## Classic

Periodic sine, triangle, saw and pulse waves. Pulse width applies to the Pulse waveform; this is separate from the global Pulse play mode.

![Classic oscillator controls in native Max](types/01-classic.jpg)

## Wavetable

Editable frame banks with Position or grid navigation and frame interpolation.

![Wavetable oscillator controls in native Max](types/02-wavetable.jpg)

## Additive

An editable bank of up to 32 sine partials, with spectral shaping and per-partial controls.

![Additive oscillator controls in native Max](types/03-additive.jpg)

## Ensemble

Up to eight oscillator voices using the first eight bank rows, with detune and stereo spread.

![Ensemble oscillator controls in native Max](types/04-ensemble.jpg)

## Phase distortion

Breakpoint, sinusoidal and resonant-window phase mappings.

![Phase distortion oscillator controls in native Max](types/05-phase-distortion.jpg)

## Wave terrain

A moving orbit reads a mathematical surface, with surface selection and orbit controls.

![Wave terrain oscillator controls in native Max](types/06-wave-terrain.jpg)

## Scanned

A 32-point spring system supplies a waveform. HIT strikes it; audio can excite its motion. Factory preset 16 recalls Pulse at 0.8 Hz.

![Scanned oscillator controls in native Max](types/07-scanned.jpg)

## Spectral

Live harmonic analysis, hold and stored spectral frames, with spectral transformation controls.

![Spectral oscillator controls in native Max](types/08-spectral.jpg)

## Granular

Loaded or recorded audio supplies the grain pool, with position, duration, density, tuning and scatter controls.

![Granular oscillator controls in native Max](types/09-granular.jpg)

## Coupled

The coupled core provides two periodic oscillators with FM, PM, synchronization, folding and shared shaping controls.

![Coupled oscillator engine in native Max](types/10-coupled.jpg)

## Plaits / Warps

Two 16-model Plaits sources feed Warps processing, with model-aware macro labels and OUT/AUX blends.

![Plaits and Warps engine in native Max](types/11-plaits-warps.jpg)

Plaits and Warps are by Émilie Gillet; the Max ports are by Volker Böhm. See [third-party notices](../../../THIRD_PARTY.md).

[Return to the instrument README](../../../README.md)
