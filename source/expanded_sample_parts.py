"""Original harmonic-analysis and recorded-grain GenExpr fragments for v0.4.

The host/core generator owns Params and Buffers. This module returns a stable
control specification and ordinary GenExpr bodies, used directly in the single
expanded_core codebox. No Max-level signal feedback loop is introduced.
"""

def spec():
    result = {'schema': {}, 'defaults': {}, 'labels': {}, 'log_parameters': [],
              'runtime_parameters': {}, 'groups': {}}
    definitions = [
        ('analysis_hz', 20, 2000, 110, False, 'Analysis Hz', 'spectral', True),
        ('spectral_mode', 0, 2, 0, True, 'Spectrum source', 'spectral', False),
        ('spectral_time', 5, 2000, 80, False, 'Response ms', 'spectral', True),
        ('spectral_scan', 0, 15, 0, False, 'Spectrum frame', 'spectral', False),
        ('spectral_store', 0, 15, 0, True, 'Store slot', 'spectral', False),
        ('spectral_tilt', -2, 2, 0, False, 'Spectral tilt', 'spectral', False),
        ('spectral_blur', 0, 1, 0, False, 'Spectral blur', 'spectral', False),
        ('spectral_shift', -16, 16, 0, True, 'Partial shift', 'spectral', False),
        ('grain_position', 0, 1, 0.5, False, 'Source position', 'granular', False),
        ('grain_ms', 5, 1000, 120, False, 'Grain ms', 'granular', True),
        ('grain_density', 0.25, 100, 12, False, 'Density / s', 'granular', True),
        ('grain_pitch', -36, 36, 0, False, 'Transpose st', 'granular', False),
        ('grain_root', 12, 108, 60, True, 'Source root MIDI', 'granular', False),
        ('grain_reverse', 0, 1, 0, True, 'Reverse', 'granular', False),
        ('grain_jitter', 0, 1, 0.1, False, 'Position scatter', 'granular', False),
        ('grain_pitchrand', 0, 24, 0, False, 'Pitch scatter st', 'granular', False),
        ('grain_width', 0, 1, 0.6, False, 'Grain stereo', 'granular', False),
    ]
    for side in ['a', 'b']:
        for suffix, lo, hi, default, integer, label, group, logarithmic in definitions:
            key = 'x_' + side + '_' + suffix
            if suffix == 'grain_root':
                default = 45 if side == 'a' else 57
            elif suffix == 'analysis_hz':
                default = 110 if side == 'a' else 220
            result['schema'][key] = [lo, hi, int(integer)]
            result['defaults'][key] = default
            result['labels'][key] = label
            result['groups'].setdefault(side + ('_7' if group == 'spectral' else '_8'), []).append(key)
            if logarithmic:
                result['log_parameters'].append(key)
        result['runtime_parameters']['source_frames_' + side] = [0, 28800000, 0]
        result['runtime_parameters']['source_sr_' + side] = [8000, 384000, 48000]
        result['runtime_parameters']['sp_capture_' + side] = [0, 1000000, 0]
    result['menus'] = {}
    for side in ['a', 'b']:
        result['menus']['x_' + side + '_spectral_mode'] = ['Live analysis', 'Hold analysis', 'Stored spectra']
        result['menus']['x_' + side + '_grain_reverse'] = ['Forward', 'Reverse']
    return result


def declarations():
    lines = []
    for side in ['A', 'B']:
        for name in ['spI', 'spQ', 'spI2', 'spQ2', 'spMag', 'spSmooth']:
            lines.append('Data %s%s(32);' % (name, side))
        for name in ['grPos', 'grAge', 'grLength', 'grRatio', 'grPan']:
            lines.append('Data %s%s(16);' % (name, side))
        for name, default in [('spPhase', 0), ('spCapture', 0), ('grClock', 1),
                              ('grSlot', 0), ('grSeed', 12345 if side == 'A' else 56789)]:
            lines.append('History h_%s%s(%s);' % (name, side, default))
    return '\n'.join(lines) + '\n'


def spectral_body(side, hz_expr, phase_expr, trigger_expr, audio_expr):
    """Set spA/spB from 32 tracked harmonic amplitudes or 16 stored spectra.

    Live detector is coherent quadrature demodulation, with two cascaded
    one-pole filters per component. Analysis tuning is explicit and independent
    of the resynthesis pitch. This is harmonic analysis, not arbitrary FFT
    partial tracking. Stores contain nonnegative amplitude only, not phase.
    """
    S = side.upper()
    s = side.lower()
    code = r'''
sp@S = 0;
spNorm@S = 0;
spFund@S = clamp(x_@s_analysis_hz, 20, min(2000, samplerate * 0.1));
spAlpha@S = 1 - exp(-1 / (samplerate * max(x_@s_spectral_time * 0.001, 2 / spFund@S)));
spSmoothAlpha@S = 1 - exp(-1 / (samplerate * 0.01));
spPhase@S = ec_phase(h_spPhase@S + spFund@S / samplerate);
spMode@S = floor(clamp(x_@s_spectral_mode, 0, 2) + 0.5);
spStore@S = floor(clamp(x_@s_spectral_store, 0, 15) + 0.5);
spCaptureNow@S = sp_capture_@s != h_spCapture@S;
spFrame@S = clamp(x_@s_spectral_scan + positionMod@S * 15, 0, 15);
spFrameLow@S = floor(spFrame@S);
spFrameHigh@S = min(15, spFrameLow@S + 1);
spFrameFrac@S = spFrame@S - spFrameLow@S;
for (spk@S = 0; spk@S < 32; spk@S += 1) {
    spHarm@S = spk@S + 1;
    spMagnitude@S = peek(spMag@S, spk@S, 0);
    if (spMode@S == 0) {
        spAngle@S = 6.283185307179586 * ec_phase(spPhase@S * spHarm@S);
        spIi@S = peek(spI@S, spk@S, 0);
        spQi@S = peek(spQ@S, spk@S, 0);
        spIii@S = peek(spI2@S, spk@S, 0);
        spQii@S = peek(spQ2@S, spk@S, 0);
        spIi@S = spIi@S + spAlpha@S * (@AUDIO * cos(spAngle@S) - spIi@S);
        spQi@S = spQi@S + spAlpha@S * (@AUDIO * sin(spAngle@S) - spQi@S);
        spIii@S = spIii@S + spAlpha@S * (spIi@S - spIii@S);
        spQii@S = spQii@S + spAlpha@S * (spQi@S - spQii@S);
        spMagnitude@S = 2 * sqrt(spIii@S * spIii@S + spQii@S * spQii@S);
        if (spFund@S * spHarm@S >= samplerate * 0.45) { spMagnitude@S = 0; }
        spMagnitude@S = clamp(spMagnitude@S, 0, 8);
        poke(spI@S, spIi@S, spk@S, 0);
        poke(spQ@S, spQi@S, spk@S, 0);
        poke(spI2@S, spIii@S, spk@S, 0);
        poke(spQ2@S, spQii@S, spk@S, 0);
        poke(spMag@S, spMagnitude@S, spk@S, 0);
    }
    if (spCaptureNow@S) { poke(spectral@S, spMagnitude@S, spStore@S * 32 + spk@S, 0); }
}
for (spk@S = 0; spk@S < 32; spk@S += 1) {
    spSourceIndex@S = spk@S - floor(clamp(x_@s_spectral_shift, -16, 16) + 0.5);
    spAmplitude@S = 0;
    if (spSourceIndex@S >= 0 && spSourceIndex@S < 32) {
        spLoIndex@S = max(0, spSourceIndex@S - 1);
        spHiIndex@S = min(31, spSourceIndex@S + 1);
        // Shared by the stored/live branches and the following blur operation.
        spNeighbor@S = 0;
        if (spMode@S == 2) {
            spLow@S = peek(spectral@S, spFrameLow@S * 32 + spSourceIndex@S, 0);
            spHigh@S = peek(spectral@S, spFrameHigh@S * 32 + spSourceIndex@S, 0);
            spAmplitude@S = spLow@S + (spHigh@S - spLow@S) * spFrameFrac@S;
            spLeftLow@S = peek(spectral@S, spFrameLow@S * 32 + spLoIndex@S, 0);
            spLeftHigh@S = peek(spectral@S, spFrameHigh@S * 32 + spLoIndex@S, 0);
            spRightLow@S = peek(spectral@S, spFrameLow@S * 32 + spHiIndex@S, 0);
            spRightHigh@S = peek(spectral@S, spFrameHigh@S * 32 + spHiIndex@S, 0);
            spNeighbor@S = 0.5 * (spLeftLow@S + (spLeftHigh@S - spLeftLow@S) * spFrameFrac@S + spRightLow@S + (spRightHigh@S - spRightLow@S) * spFrameFrac@S);
        } else {
            spAmplitude@S = peek(spMag@S, spSourceIndex@S, 0);
            spNeighbor@S = 0.5 * (peek(spMag@S, spLoIndex@S, 0) + peek(spMag@S, spHiIndex@S, 0));
        }
        spAmplitude@S = spAmplitude@S + (spNeighbor@S - spAmplitude@S) * clamp(x_@s_spectral_blur + columnMod@S, 0, 1);
    }
    if (!(spAmplitude@S >= 0 && spAmplitude@S <= 1000000)) { spAmplitude@S = 0; }
    spAmplitude@S = clamp(spAmplitude@S, 0, 8) * pow(spk@S + 1, clamp(x_@s_spectral_tilt + shapeMod@S * 2, -2, 2));
    spOldAmp@S = peek(spSmooth@S, spk@S, 0);
    spSmoothAmp@S = spOldAmp@S + spSmoothAlpha@S * (spAmplitude@S - spOldAmp@S);
    poke(spSmooth@S, spSmoothAmp@S, spk@S, 0);
    spFrequency@S = abs(@HZ) * (spk@S + 1);
    spBand@S = clamp((samplerate * 0.48 - spFrequency@S) / (samplerate * 0.03), 0, 1);
    spWeight@S = spSmoothAmp@S * spBand@S;
    sp@S = sp@S + spWeight@S * sin(6.283185307179586 * ec_phase(@PHASE * (spk@S + 1)));
    spNorm@S = spNorm@S + spWeight@S;
}
sp@S = sp@S / max(1, spNorm@S);
h_spPhase@S = spPhase@S;
h_spCapture@S = sp_capture_@s;
'''
    return code.replace('@S', S).replace('@s', s).replace('@HZ', hz_expr).replace('@PHASE', phase_expr).replace('@AUDIO', audio_expr)


def granular_body(side, hz_expr, phase_expr, trigger_expr, audio_expr):
    """16 Hann-windowed grains with sample-rate-correct interpolated reads.

    Source wraps at its boundaries. A grain retains start, duration, random
    pitch factor and pan, while signed FM continuously changes its read speed.
    Phase modulation and oscillator sync do not remap sample time; a note
    trigger starts a grain and resets the emission clock. Pool density is
    limited to 15.5 / duration. When fast triggers or duration changes fill all
    16 slots, the new emission is dropped rather than stealing an active grain.
    """
    S = side.upper()
    s = side.lower()
    code = r'''
gr@SL = 0;
gr@SR = 0;
gr@S = 0;
grWindowSum@S = 0;
grFrames@S = min(dim(source@S), max(0, floor(source_frames_@s)));
grDuration@S = max(2, samplerate * clamp(x_@s_grain_ms, 5, 1000) * 0.001);
grDensity@S = min(clamp(x_@s_grain_density * pow(2, shapeMod@S * 4), 0.25, 100), 15.5 * samplerate / grDuration@S);
grClock@S = h_grClock@S + grDensity@S / samplerate;
grSlot@S = h_grSlot@S;
grSeed@S = h_grSeed@S;
grFire@S = grClock@S >= 1 || @TRIGGER;
if (grFire@S) {
    grClock@S = @TRIGGER ? 0 : ec_phase(grClock@S);
    grFree@S = -1;
    for (grFind@S = 0; grFind@S < 16; grFind@S += 1) {
        grCandidate@S = h_grSlot@S + grFind@S;
        if (grCandidate@S >= 16) { grCandidate@S = grCandidate@S - 16; }
        if (grFree@S < 0 && (peek(grLength@S, grCandidate@S, 0) <= 1 || peek(grAge@S, grCandidate@S, 0) >= peek(grLength@S, grCandidate@S, 0))) { grFree@S = grCandidate@S; }
    }
    if (grFrames@S >= 4 && grFree@S >= 0) {
        grSlot@S = grFree@S;
        grSeed@S = grSeed@S * 25173 + 13849;
        grSeed@S = grSeed@S - 16777216 * floor(grSeed@S / 16777216);
        grR1@S = 2 * grSeed@S / 16777216 - 1;
        grSeed@S = grSeed@S * 25173 + 13849;
        grSeed@S = grSeed@S - 16777216 * floor(grSeed@S / 16777216);
        grR2@S = 2 * grSeed@S / 16777216 - 1;
        grSeed@S = grSeed@S * 25173 + 13849;
        grSeed@S = grSeed@S - 16777216 * floor(grSeed@S / 16777216);
        grR3@S = 2 * grSeed@S / 16777216 - 1;
        grStart@S = ec_phase(clamp(x_@s_grain_position + positionMod@S, 0, 1) + grR1@S * clamp(x_@s_grain_jitter, 0, 1) * 0.5) * grFrames@S;
        grPitchFactor@S = pow(2, (clamp(x_@s_grain_pitch, -36, 36) + grR2@S * clamp(x_@s_grain_pitchrand, 0, 24)) / 12);
        poke(grPos@S, grStart@S, grSlot@S, 0);
        poke(grAge@S, 0, grSlot@S, 0);
        poke(grLength@S, grDuration@S, grSlot@S, 0);
        poke(grRatio@S, grPitchFactor@S, grSlot@S, 0);
        poke(grPan@S, grR3@S * clamp(x_@s_grain_width + columnMod@S, 0, 1), grSlot@S, 0);
        grSlot@S = grSlot@S + 1;
        if (grSlot@S >= 16) { grSlot@S = 0; }
    }
}
grRoot@S = 440 * pow(2, (clamp(x_@s_grain_root, 12, 108) - 69) / 12);
grBaseStep@S = (@HZ / grRoot@S) * clamp(source_sr_@s, 8000, 384000) / samplerate;
if (x_@s_grain_reverse >= 0.5) { grBaseStep@S = -grBaseStep@S; }
for (grk@S = 0; grk@S < 16; grk@S += 1) {
    grLen@S = peek(grLength@S, grk@S, 0);
    grAgeNow@S = peek(grAge@S, grk@S, 0);
    if (grLen@S > 1 && grAgeNow@S < grLen@S && grFrames@S >= 4) {
        grPosNow@S = peek(grPos@S, grk@S, 0);
        grPosNow@S = grPosNow@S - grFrames@S * floor(grPosNow@S / grFrames@S);
        grIndex@S = floor(grPosNow@S);
        grNext@S = grIndex@S + 1;
        if (grNext@S >= grFrames@S) { grNext@S = 0; }
        grFrac@S = grPosNow@S - grIndex@S;
        grSample0@S = peek(source@S, grIndex@S, 0);
        grSample1@S = peek(source@S, grNext@S, 0);
        grSample@S = grSample0@S + (grSample1@S - grSample0@S) * grFrac@S;
        if (!(grSample@S >= -1000000 && grSample@S <= 1000000)) { grSample@S = 0; }
        grWindow@S = 0.5 - 0.5 * cos(6.283185307179586 * grAgeNow@S / (grLen@S - 1));
        grWindowSum@S = grWindowSum@S + grWindow@S;
        grPanNow@S = clamp(peek(grPan@S, grk@S, 0), -1, 1);
        grValue@S = clamp(grSample@S, -8, 8) * grWindow@S;
        gr@SL = gr@SL + grValue@S * sqrt(0.5 * (1 - grPanNow@S));
        gr@SR = gr@SR + grValue@S * sqrt(0.5 * (1 + grPanNow@S));
        grPosNow@S = grPosNow@S + grBaseStep@S * peek(grRatio@S, grk@S, 0);
        poke(grPos@S, grPosNow@S, grk@S, 0);
        poke(grAge@S, grAgeNow@S + 1, grk@S, 0);
    }
}
grGain@S = 1 / max(1, grWindowSum@S);
gr@SL = gr@SL * grGain@S;
gr@SR = gr@SR * grGain@S;
gr@S = (gr@SL + gr@SR) * 0.707106781186548;
h_grClock@S = grClock@S;
h_grSlot@S = grSlot@S;
h_grSeed@S = grSeed@S;
'''
    return code.replace('@S', S).replace('@s', s).replace('@HZ', hz_expr).replace('@PHASE', phase_expr).replace('@TRIGGER', trigger_expr).replace('@AUDIO', audio_expr)


def body(side, hz_expr, phase_expr, trigger_expr, audio_expr):
    S = side.upper()
    return '\n'.join([
        'sp%s = 0; gr%sL = 0; gr%sR = 0; gr%s = 0;' % (S, S, S, S),
        'if (mode%s == 7) {' % S,
        spectral_body(S, hz_expr, phase_expr, trigger_expr, audio_expr),
        '} else if (mode%s == 8) {' % S,
        granular_body(S, hz_expr, phase_expr, trigger_expr, audio_expr),
        '}',
    ])


if __name__ == '__main__':
    import json
    from pathlib import Path
    print(json.dumps(spec(), indent=2))
