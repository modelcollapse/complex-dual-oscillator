# Third-party components

This instrument includes unmodified copies of two Max/MSP externals and their help patchers from **vb.mi-objects**, by **Volker Böhm**. The underlying Mutable Instruments synthesis and processing code is by **Émilie Gillet**.

## Included components

- `vb.mi.plts~`: a third-party Max port of Mutable Instruments Plaits.
- `vb.mi.wrps~`: a third-party Max port of Mutable Instruments Warps.
- Matching original author help patchers in `upstream_help/`.

These ports are not official releases of Mutable Instruments. The new instrument's interface and routing are separate from the original engines.

## Source and binary provenance

- Author: https://vboehm.net/
- Author downloads page: https://vboehm.net/downloads/
- Original binary archive: https://vboehm.net/maxobjects/vb.mi-objects.zip
- Port source repository: https://github.com/v7b1/vb.mi-dev
- Original Mutable Instruments source repository: https://github.com/pichenettes/eurorack
- Downloaded archive SHA-256: `3ebc02cfdfa0873fd95bb3b719f78013dc86819593095870f9c42dc5c38dc106`

The selected archive entries carry ZIP timestamps dated **2022-03-22**. The original package metadata labels the package version `0.0.1`; this does not identify a source commit. The selected binary and bundle contents are byte-for-byte copies from that archive.

Current port source at commit `cd3a5c99f054fbba98168a1f0f57736398be3c3f` was inspected separately to understand the API. **That commit is not asserted to be the exact source used to build these 2022 binaries.** In particular, the current source has additional Plaits engines that are absent from the bundled binary.

## Verified binary facts

- Each included macOS `.mxo` contains a universal Mach-O executable with **x86_64 and arm64** slices. Architecture was checked from the binary headers.
- Each Windows `.mxe64` is **AMD64 / x86-64**. The import tables reference `MaxAPI.dll`, `MaxAudio.dll`, and Windows `KERNEL32.dll`; no additional DLL dependency is present in those import tables, and the original archive contains no DLL files. Max supplies its own API/audio DLLs.
- The included Plaits binary's enumeration string and its matching help patcher contain the original **16 engines, indices 0–15**. They do not contain the eight additional engines in later source revisions.
- Bundled help documents Plaits main and auxiliary outputs as related but distinct signals, rather than a stereo pair.

Included Plaits model order:

0. Virtual analog
1. Waveshaping
2. Two-operator FM
3. Granular formant
4. Harmonic oscillator
5. Wavetable
6. Chord
7. Speech
8. Swarm
9. Filtered noise
10. Particle noise
11. Inharmonic string
12. Modal resonator
13. Bass drum
14. Snare drum
15. Hi-hat

## Licenses and attribution

The original distribution's `License.md` is preserved byte-for-byte as `licenses/vb.mi-objects-License.md`. It attributes the Mutable Instruments code to Émilie Gillet and the remaining code to Volker Böhm, and states that both are released under the MIT License. The original wrapper copyright and MIT notice are also preserved in `licenses/Volker_Boehm-wrapper-header.txt`.

Keep these notices with copies or substantial portions of the included software. The full MIT permission and warranty text is in the supplied license files.

## Integrity record

`dependency_manifest.json` records the original archive entries and SHA-256 values for the copied files. Original macOS bundle structure and contents, including existing signature resources, have been preserved. Only the two named externals and their matching help files were selected from the larger package.
