# Native Max checks — 0.11.0

Version 0.11.0 passed **56 native assertions across 43 cases**, with **44 signal captures**, for the four-LFO/16-route expansion. The [canonical report](verification_native_lfo_expansion.json) records the completed cases and runtime/suite/fixture hashes; [verification_native_ux.json](verification_native_ux.json) must match it byte for byte. The complete **43-suite** [offline report](verification_release.json) passed with no blocked suites. [CI workflow](https://github.com/modelcollapse/complex-dual-oscillator/actions/workflows/verify.yml).

The native run retains its original 150-source map and the pinned, passing [native-time offline report](verification_release_before_packaging_policy_fix.json). After native execution, only the packaging validator was corrected to check inactive route 16's declared source default of 6 (LFO 4), rather than a guessed 1; runtime and native harness bytes stayed unchanged. The full 43-suite gate passed again against the current map, whose only difference is `source/package_release.py`. The report's `packaging_policy_lineage` binds both reports and the raw native result without relabeling the original provenance.

## Current focused scope

The isolated fixture captures the production global generator and engine signal paths with speaker routes muted. It observes native widget callbacks for LFO banks, route pages and source-menu IDs. These callbacks exercise actual Max controls; they do not establish a full-app physical mouse-click pass. Read each case's measured signals and acceptance details rather than inferring execution from a listed feature.

| Executed area | Cases | Assertions |
|---|---:|---:|
| Stopped startup | 1 | 1 |
| Independent Free Hz sources | 4 | 8 |
| Tempo-synchronized sources | 4 | 4 |
| Seven waveform shapes on all four LFOs | 7 | 7 |
| Shared-trigger restart/free phase and all-source slew | 2 | 2 |
| Retained envelope source IDs and release | 2 | 2 |
| All 16 isolated route-to-pitch comparisons | 16 | 16 |
| Bypass and stacked amounts | 1 | 2 |
| Three engine audio/effective-level paths | 3 | 6 |
| Actual save-worker/scene roundtrip and format-7 migration | 1 | 3 |
| Native paging and source menus | 1 | 3 |
| Cleanup and DSP-state restoration | 1 | 2 |
| **Complete executed plan** | **43** | **56** |

Two original native JPEGs were visually reviewed separately from the 56 automated assertions. Both show playback stopped with DSP on. [manifest_v011.json](media/images/screenshots/manifest_v011.json) binds the image bytes, observed state, runtime hashes and native report.

| Capture | Observed state |
|---|---|
| [20 LFO 1–2 / routes 1–8](media/images/screenshots/20-global-lfos-1-2.jpg) | Sine 0.11 Hz / Triangle 0.07 Hz; route 1 A Position 20%, route 5 B Pan 10%. |
| [21 LFO 3–4 / routes 9–16](media/images/screenshots/21-global-lfos-3-4.jpg) | Ramp up 0.043 Hz / Smooth random 0.019 Hz; route 9 A Level 10%, route 16 B Position 15%. |

Both captures show two active assignments in each bank/page summary and visible envelope cards. Free clocks leave Division controls inactive, and Drone leaves envelope Release inactive. Two physical CUA tab clicks selected the second LFO bank and route page; that observed switching is separate from the unattended assertions and does not establish a whole-app physical mouse test.

## Manual acceptance checks — 0.11.0

The checks below describe additional acceptance work. Listing them does not mean the current fixture executed every interaction or combination.

1. Open the complete `Complex_Dual_Oscillator.maxpat` package. Confirm version 0.11.0 and no fresh missing-object or compilation errors. A fresh session starts in Expanded/factory 11/Drone with PLAY off, AUTO PLAY on and master −18 dB.
2. Open GLOBAL MOTION and edit all four sources through **LFO 1–2 / LFO 3–4**. Check each shape, Free Hz, Tempo sync/division, trigger restart and slew. A hidden LFO must keep affecting its assigned routes; changing the bank must not change parameters, transport or sound history.
3. Use **ROUTES 1–8 / ROUTES 9–16**. Assign LFO 3/4 and both envelopes on the second page, with different signed amounts. Check activity summaries, independent ON switches, global bypass, search/filter retention and stacked modulation. Clicking an assigned dial's badge must reveal a matching route page and source bank.
4. Confirm LFO 1–4 meters are bipolar and envelope meters are unipolar. Meters reflect audio-engine snapshots and remain static while DSP is off. Saved base knobs remain editable; modulation does not create sound Undo entries.
5. Save/reload the current sound and both scenes with LFO 3/4 and routes 9–16 populated. Import a format-7 sound with LFO/envelope routes and scene material; confirm all old values and source meanings remain intact and new routes are Off. Save/recover an isolated workspace with audio and unfinished wave/partial/phrase drafts, retaining stopped playback.
6. Repeat engine/method changes and retained Speech, phrase, recording/material, Auto Play and MIDI/HOLD checks in [TESTING.md](TESTING.md). Clear-word phrase preparation must also disable target Voice/Word motion assigned on routes 9–16.
7. Check active DSP CPU/audio stability at the sample rate and vector size intended for use. A stopped Max process RAM snapshot is not an active DSP benchmark. Test optional FLUX/ES-8 calibration only with the actual hardware.

The numerical/mock gate does not execute Max or its externals. Native results establish only their recorded conditions, not every voice/range combination, speech intelligibility, physical inputs, Windows execution, perceptual quality, latency, underruns, real-time CPU deadlines or a user's concurrent production session. Report OS, Max version, sample rate/vector size and a repeatable sequence for failures.

## Historical native record — 0.10.0

Version 0.10.0 passed **214 native assertions across 114 cases**, including 96 Speech word captures: all 92 built-in identities distributed across A/B, plus four endpoint repeats. Its [retained native report](verification_native_speech_browser_v010.json), [0.10.0 CI](https://github.com/modelcollapse/complex-dual-oscillator/actions/runs/46215775246) and [42-suite offline report](https://github.com/modelcollapse/complex-dual-oscillator/blob/v0.10.0/verification_release.json) retain their original version and runtime hashes. These results do not cover the changed 0.11.0 runtime.

### Scope of the historical 0.10.0 fixture

The fixture drives the actual native Bank/Word widgets through their callbacks, waits for accepted selections and control settling, and auditions through the production Speech path. Each word capture compares signal features with a separate instance of the same bundled external configured for the expected word and another for the adjacent wrong word. The expected reference must win by the fixed margin, with finite nonzero actual/reference audio. This is signal-identity evidence at the recorded settings, not a human intelligibility or pronunciation review.

The plan also covers the six Drone/Keys/Pulse × Legacy/Word-controls mappings, four LPG activity cases, simultaneous Global Motion values and word/vowel availability, saved LPG values, format-6 migration, a two-bank phrase, Stop during a loop, Stop before the first settled phrase HIT, safe unsupported text, stopped startup, actual menu/LPG callback routes and restoration of the original global DSP state with a fresh reply. Read the report's per-case details for the executed conditions and results. The 96 captures are not all 92 words on both sides, nor every Speed/Character/Prosody/pitch setting.

The private fixture has an isolated bus namespace/workspace directory and two zero-gain speaker routes. It uses transformed runtime copies, not byte-identical fixture files; provenance binds those copies to the delivered originals. Two fixture-only reference externals are comparison instruments, not new production engines. The historical unattended suite observes native widget callbacks but does **not** establish a full-app physical mouse-click pass. Screenshot observations are separate from automated audio/control assertions.

The screenshot set is [17 Word browser](media/images/screenshots/17-speech-word-browser.jpg), [18 Speech phrases](media/images/screenshots/18-speech-phrases.jpg) and [19 Speech Global Motion](media/images/screenshots/19-speech-global-motion.jpg). [manifest_v010.json](media/images/screenshots/manifest_v010.json) binds original bytes, visible states, runtime hashes and the native report. Screenshots locate controls; they do not establish audibility, input behavior or CPU deadlines.

### Manual acceptance checks — historical 0.10.0

These requirements extend beyond the focused native assertions; listing them does not mean they were executed in the historical fixture.

1. Extract the full package and open `Complex_Dual_Oscillator.maxpat`. Confirm 0.10.0, no fresh missing-object/compilation errors, Expanded/factory 11/Drone, PLAY off, AUTO PLAY on and master −18 dB.
2. Select Plaits Speech on A and B. Exercise all five Bank/Word menus, Prev/Next wrap, nearby HIT and PLAY/STOP MIX. Confirm the source/mix context and actual button interaction. With AUTO PLAY off, menu changes must stay silent; an explicit HIT remains available.
3. Compare Drone scan targets with whole-word Keys/Word-controls and Pulse. Verify Speed/Prosody activity only in the appropriate word context. Prosody 0 is flat, +1 follows the recorded contour and −1 inverts it. Check live/base labels while Voice/Word modulation moves.
4. Check LPG colour/decay on a continuous model in Pulse, Speech vowels in Keys/Words, word banks and physical/drum models. Retain settings and routes while inactive. Compare the six new Global Motion destinations, independent amounts and bypasses.
5. Build and apply a phrase from different banks. Inspect PREPARE CLEAR WORDS' shared ADSR and target Voice/Word-route changes, Undo them, then test Loop, extra Gap, Stop before the first word and mid-loop, MIDI/HOLD/new HIT interruption and unsupported text retaining the applied phrase.
6. Save/reload sound and scenes, then explicitly save/recover a workspace with unfinished phrase text and A/B wave/partial drafts. Preserve newer work first; recovery must stay stopped. Test older sound formats with their documented defaults and keep portable WAV sidecars together.
7. Exercise the retained every-voice, material, transport, Warps and hardware acceptance points in [TESTING.md](TESTING.md) as needed.

The numerical/mock gate does not execute Max or the externals. Native captures do not establish every voice/range combination, speech intelligibility, perceptual quality, external microphone/CV behavior, Windows execution, latency, audio underruns, real-time CPU deadlines or a user's concurrent production session. ES-8/breakout behavior needs the actual hardware. Report OS, Max version, sample rate/vector size and a repeatable sequence for failures.

## Historical native record — 0.9.1

The 0.9.1 selection/Auto Play run passed **210 unattended assertions across 73 cases**. Its [native report](verification_native_autoplay_v091.json) and [compatibility copy](verification_native_ux_v091.json) retain that version and runtime hashes. Six independent mouse-state checks were derived separately from 17 recorded native callbacks. The raw capture's ordered protocol failed because of repeated cycles and a final PLAY-on state; the [raw report](verification_native_mouse_capture_v091.json), [provenance](verification_native_mouse_capture_provenance_v091.json) and [derived checks](verification_native_mouse_state_checks_v091.json) preserve that distinction. None of those artifacts is current 0.11.0 execution.

The [0.9.1 selection screenshot](media/images/screenshots/16-auto-play-selection.jpg), [manifest](media/images/screenshots/manifest_v091.json), [38-suite offline report](https://github.com/modelcollapse/complex-dual-oscillator/blob/v0.9.1/verification_release.json) and [CI run](https://github.com/modelcollapse/complex-dual-oscillator/actions/runs/46209490559) are historical. Its 28-group deterministic Auto Play suite remains part of current offline regression coverage.

---

## Historical native record — 0.9.0

Version 0.9.0 passed **847 automated native checks, including 258 A/B/play-mode voice cases and all 30 factory sounds**. Its [native report](verification_native_voices_v090.json), [CI run](https://github.com/modelcollapse/complex-dual-oscillator/actions/runs/46173947717) and [37-suite offline report](https://github.com/modelcollapse/complex-dual-oscillator/blob/v0.9.0/verification_release.json) cover that version. They are historical results, not current 0.11.0 execution.

### Scope of the historical 0.9.0 native fixture

The 0.9.0 fixture is generated by `source/native_voice_fixture.py` and driven by `source/native_voice_suite.js` plus its vocal cases. It copies the delivered runtime under private aliases, isolates its bus namespace and workspace root, disables JavaScript autowatch, and places two fixture-only zero multipliers between the captured output and speaker routes. Provenance records the original runtime/suite hashes and isolated namespace. Fixture files are transformed copies, not byte-identical runtime files.

The suite enumerates Coupled waveforms, all 16 Plaits models and Expanded method variants on A and B in Drone, Keys and Pulse. It checks selected engine/model/isolation state and selected native control dependencies, captures guarded stereo audio and compares sounding cases with stopped output. Separate cases exercise Warps algorithm positions and the 30 factory sounds. Deterministic source audio is generated for the fixture rather than using personal recordings or hardware input.

Radial ripples at X=Y=0,Y/X=1 traces a fixed radius and can produce only DC/silence. Its audible cases explicitly invoke the same **OFFSET ORBIT** handler as the visible button before audition; a separate assertion checks that only selected X becomes 0.25 and playback intent is retained. Spectral Hold/Stored cases first analyze/capture source audio. These documented preconditions belong to the case result; the fixture does not prove audibility of untouched centered Radial or empty spectral slots.

A finite, nonzero capture proves signal flow for that case. It does not prove perceptual quality, speech intelligibility, every control’s full range, every pair of methods, real-time CPU deadlines, latency, external hardware behavior or concurrent production sessions. Read the report’s case list and failures; an enumerated model is not evidence that all of its internal families or routing choices were exercised.

### Screenshot evidence — historical 0.9.0

Five original native JPEGs were visually reviewed separately from the 847 automated native assertions. All five show stopped transport. The [screenshot manifest](media/images/screenshots/manifest_v090.json) binds their image bytes, runtime sources and visible states.

| Capture | Observed state |
|---|---|
| [11 Coupled](media/images/screenshots/11-coupled-voice-controls.jpg) | Both Sine; A/B Pulse Width and Drone amplitude Release dimmed; prominent factory browser and shared controls visible. |
| [12 Speech / Warps](media/images/screenshots/12-speech-vocoder-controls.jpg) | Keys; Speech A in vowel/phoneme family with Word controls and inactive Speed/Prosody; Virtual analog B vocal controls inactive; Analog ring with Carrier A/Modulator B; internal Hz/pre-gain inactive. |
| [13 Expanded](media/images/screenshots/13-expanded-voice-controls.jpg) | A Linear Wavetable with 8 frames, inactive Row/Column and EDIT WAVES; B Classic Sine with inactive PW and unused local-LFO amount; Pair/B tuning scope visible. |
| [14 Source Editor](media/images/screenshots/14-source-editor-context.jpg) | A, Expanded engine, Tables/Banks; Starter bank with 8 thumbnails, selected Applied frame 0 and Applied partial row 0. Local Apply/Apply & Listen/Play/Undo controls and Save/Recover Workspace are visible; footer says “Workspace saved.” |
| [15 Global Motion](media/images/screenshots/15-global-motion-ranges.jpg) | Two sine Free-Hz LFOs at 0.11/0.07, inactive tempo/divisions, both ADSR cards, Coupled filter with 30 matches, eight Off destinations/zero amounts, search and bypass controls. |

The Source Editor image shows applied starter material and a saved-status footer; it does not demonstrate draft retention or workspace recovery. The Global Motion image shows available routing controls with no active destinations; it does not demonstrate assigned knob ranges. Scope/spectrum traces or LFO bars in stopped captures are not evidence of sounding output. Historical 0.8.0 and earlier images below retain their original labels. Screenshots do not establish compilation, audio quality or physical-input behavior.

### Retained voice-specific acceptance points

| Area | Required observation |
|---|---|
| Coupled | Sine/Triangle/Saw/Pulse on both sides; Pulse Width and its local LFO dependency; shared versus source controls; Drone Release state. |
| Plaits | All 16 model selections and OUT/AUX dependencies; model-aware captions; internal LPG activity by model and articulation. |
| Speech | Vowel/phoneme versus LPC word banks; Legacy/scan and Word controls; Keys/HIT/Pulse word triggering; measured Speed/Prosody effects and inactive states; retained Morph modulation. |
| Warps | Carrier A and each internal shape in cross-modulation/vocoder; explicit pre-gain; Freeze/Thaw; B and imported/recorded modulator playback after initialization and restore. Live inputs require separate hardware/audio-input verification. |
| Expanded | All methods and supported submodes on A/B; method visibility, conditional controls, Granular reverse sync, readiness, qualified base-setting limits and the explicit centered-Radial OFFSET ORBIT action. |
| Source Editor | Correct sound-engine banner on every page; Activate Expanded preserves drafts and follows AUTO PLAY; material navigation stays available offline. |
| Saving/recovery | Format 6’s 260 fields, old format 1–5 migration for sound and scenes, portable source sidecars, unapplied draft retention and explicit stopped recovery. |

These are acceptance requirements. Only completed assertions and observed interactions recorded against matching hashes count as executed evidence.

### Offline verification — historical 0.9.0

Version 0.9.0 requires 37 offline suites: the retained 35 plus every-Expanded-voice context and vocal/routing/compatibility regressions. The gate executes numerical Gen references, deterministic Max API mocks and serialized graph checks. It does not launch Max or execute the bundled externals. [TESTING.md](TESTING.md) lists the commands and limits. A blocked sanitizer load is an incomplete offline result.

### Installation checks — historical 0.9.0

1. Extract the complete 0.9.0 package and open `Complex_Dual_Oscillator.maxpat`. Confirm the version in the window and inspect fresh console errors.
2. Select your audio device. Startup is Expanded, factory 11, Drone, PLAY off and master −18 dB. Wait for material initialization before playing.
3. Exercise the engine/method and vocal controls listed above. Compare status notes, activity and actual sound, especially when a stored value is retained across a mode change.
4. Draw several A/B wave and partial drafts, change editing selection, test Apply/Apply & Listen and Audition Frame, then save and recover a workspace explicitly. Recovery must stay stopped and preserve newer work first.
5. Test all 30 factory articulations, Global Motion assignments/bypasses and portable saves with source sidecars. Use the fuller checklist in [TESTING.md](TESTING.md) for transition, failure and input checks.

Report the operating system, Max version, sample rate/vector size, selected methods and a short repeatable sequence for failures. The user’s active documents and normal recovery directory are outside the isolated test fixture.

---

## Historical native record — 0.8.0

Version 0.8.0 passed **99 automated native checks in Max 9.2.1 on macOS**: 89 checks in the full R5 host and ten additional Keys/HOLD-off preview checks on that same fixture. [verification_native_ux.json](https://github.com/modelcollapse/complex-dual-oscillator/blob/v0.8.0/verification_native_ux.json) records each check's origin, measurements, fixture transformations and matching delivered-runtime hashes. Ten observed visual checks and four native captures are documented separately below; they are not added to the 99-check automated count. The earlier [0.7.0 report](verification_native_ux_v070.json) retains its original version and evidence.

### 0.8.0 verification scope

The isolated Max fixture confirmed native material editing, transport cancellation, large portable sound saves and fresh source decoding; all 30 factory modes and nonzero guarded audio; all seven LFO waveforms and synchronized rates; simultaneous global routes in each engine; two independent envelope sustain/release outputs and route/master bypass; selected-draft frame preview; and explicit stopped workspace recovery. Recovery preserved the newer workspace first, restored all 250 numeric parameters and exact saved draft keys/values, removed a current-only partial draft, and restored editor selection with playback stopped. Draft revision counters are live identities and are deliberately excluded from content equality.

Ten additional assertions confirmed selected-wave preview from both Coupled and Expanded in Keys mode, with HOLD off and no held notes. Each produced centered nonzero guarded stereo without changing base parameters, applied material or drafts. Stop defeated the delayed preview callback and subsequent captured audio was exactly silent.

The fixture uses its own bus namespace, temporary workspace directory and two zero-gain speaker routes. Its eight captured DSP channels are guarded L/R, LFO1/2, their phases and Envelope1/2. Runtime references use private aliases and JS autowatch is disabled; the report binds both original source hashes and transformed private files. It does not claim byte-identical fixture files. Guarded captures establish signal flow and bounded values, not perceptual quality, every destination/model combination, sustained CPU deadlines, latency, hardware behavior or concurrent production sessions. Recovery creates another isolated session directory and restores through the actual sound loader; a full application crash/relaunch is a separate boundary.

### Interface evidence — historical 0.8.0

Four unmodified native 0.8.0 JPEGs record distinct visible states. [manifest_v080.json](media/images/screenshots/manifest_v080.json) records their hashes, dimensions, playback states, source bindings and observed interactions.

| Capture | Observed state |
|---|---|
| [Global Motion](media/images/screenshots/07-expressive-motion.jpg) | Factory 19 playing, two LFOs and both ADSR cards visible, A/B Position routes at 45% and 35%. |
| [Wave editor and workspace](media/images/screenshots/08-wave-recovery-preview.jpg) | A frame 3 draft marked unapplied, eight starter thumbnails, base scan 3.5 plus global motion, stopped playback and one unfinished edit saved for recovery. |
| [Main playing surface](media/images/screenshots/09-main-factory-motion.jpg) | Factory 19 in Expanded/Drone, assigned A/B Position range rings, active meters and the tuner showing No estimate. |
| [Frame audition](media/images/screenshots/10-frame-audition.jpg) | That same unapplied A frame 3 draft playing through preview, with STOP PREVIEW and its three-second status visible. |

Observed UI actions opened Global Motion from the main button, searched for `fold` and showed two matches while retaining the saved A/B Position destinations and 45%/35% amounts, then cleared the search and stopped playback. Selecting frame 3, drawing, navigating to frame 4 and returning retained the unfinished draft. Clicking AUDITION FRAME entered the captured preview state. These observations are separate from automated signal/control assertions and do not establish perceptual listening.

Earlier [0.7.0 captures](media/images/screenshots/manifest_v070.json) and the [oscillator-type gallery](media/images/screenshots/OSCILLATOR_TYPES.md) retain their original versions and hashes.

### What to check in the new workflows — historical 0.8.0

**Global Motion:** The panel offers two LFOs and two assignable ADSRs, with eight signed routing amounts. Search and engine filtering must preserve existing saved destinations; a row's ON switch and global bypass must retain its settings. Knob range rings and assignment badges are read-only views of accepted settings. New factories 19–30 demonstrate assignments; the original 18 retain global routes Off. Envelope gates follow note / HIT / Pulse, and Drone holds the gate at Sustain after its attack/decay.

**Frame audition:** AUDITION FRAME hears the selected unfinished drawing, or its applied frame when no draft exists, for three seconds. Its isolated path bypasses the normal bank scan and source/engine choice without applying a draft, changing the saved sound or adding history. Completion restores the prior transport state. Stop, PANIC and newer sound/material operations cancel preview work and prevent stale playback restarts.

**Workspace recovery:** SAVE WORKSPACE includes applied sound, scenes and source audio, all wave/partial draft maps, and editor/display selection. Changes also checkpoint automatically after edits settle. A fresh instance must leave the prior checkpoint available rather than save defaults over it. RECOVER WORKSPACE preserves current edits first, restores the earlier checkpoint explicitly and leaves playback stopped. Sound presets still contain applied material only; neither file type restores Undo/Redo history. Close journals and failure-injected disk transactions also have separate filesystem tests.

### Offline verification — historical 0.8.0

The final local 0.8.0 gate passed **35 of 35 suites**, including the instrumented DSP stress run. [verification_release.json](https://github.com/modelcollapse/complex-dual-oscillator/blob/v0.8.0/verification_release.json) records the executed commands, durations and matching source hashes; [verification_stress_dsp.json](https://github.com/modelcollapse/complex-dual-oscillator/blob/v0.8.0/verification_stress_dsp.json) records its 1,595 render calls and 10,277,392 samples per output channel. The local gate used a non-hardened Python environment. An earlier local attempt encountered the macOS UBSan loader block; it is not the final result and no environment-block exception is needed for this package.

The instrument runtime source at `d2eb349` passed [GitHub Actions run 46151264197](https://github.com/modelcollapse/complex-dual-oscillator/actions/runs/46151264197). CI is offline numerical/mock/graph verification, separate from native Max execution. [TESTING.md](TESTING.md) lists the suite commands and evidence boundaries.

### Check your installation — historical 0.8.0

1. Preserve work in an older copy before closing it. Extract the complete [0.8.0 ZIP](https://github.com/modelcollapse/complex-dual-oscillator/releases/download/v0.8.0/Complex_Dual_Oscillator_v0_8_0.zip), keep its companion files together and open `Complex_Dual_Oscillator.maxpat`. Confirm v0.8.0 in the main window and check the Max Console for fresh missing-object or compiler errors.
2. Wait for material initialization, select an audio device and press PLAY. Startup should be Expanded, factory 11, Drone and master −18 dB, with playback initially stopped.
3. Open GLOBAL MOTION and assign one source to several destinations with different amounts. Try Smooth random, slew, Tempo sync and both envelopes. Test search/filtering, row/global bypass and an assignment badge. Compare meters and audible movement without changing base knobs.
4. Recall all 30 factories: 21 Drone and nine Pulse. Check the [original modes/rates](README.md#starting-sounds) and [new examples](README.md#new-factory-examples). Select Keys/MIDI manually, test notes/HOLD/HIT, then save and reload that user sound; its mode must remain Keys.
5. In EDIT WAVES, draw different drafts on A/B and several frames. Navigate thumbnails without changing the audible scan. Audition a selected frame while the scan is elsewhere, then test automatic finish, Stop Preview and PANIC. Test Apply, Apply & Listen, Undo/Redo and selected Revert from stopped/playing states.
6. Save a workspace containing several unfinished waves/partials and scenes with different audio. Reopen a test instance, recover explicitly and check every draft, applied sound, editor selection and stopped playback. Confirm that opening defaults did not overwrite the earlier workspace. Keep important portable sound presets separately.
7. Save applied material and scenes, move the JSON together with its WAV sidecars, and reload in a fresh instance. Unfinished drafts belong to workspace recovery. Test CPU/audio stability at your intended sample rate/vector size and FLUX/ES-8 only with the actual hardware available.

For failures, report the operating system, Max version, sample rate/vector size, selected methods, first fresh console error and a short repeatable sequence. A screenshot locates a control; compiler and audio behavior need their corresponding evidence.

### Earlier native repair — historical 0.8.0

The historical [fix4 notes](FIX4_NOTES.md) explain the confirmed Gen `<p` comparison-token ambiguity behind `variable w is not defined`, branch-variable initialization and multislider `setlist`/float-display repairs. Those corrections remain included. Older [native fix4](verification_native_fix4.json), [Drone-default](verification_drone_defaults.json) and [0.7.0 UX](verification_native_ux_v070.json) reports retain evidence for their recorded versions and hashes.
