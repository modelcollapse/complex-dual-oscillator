"""Build the main playing surface. Original host code: MIT, Bryan Abdul Collins 2026."""
import json
from pathlib import Path
from patch_build import Patch, BG, PANEL, FG, MUTED, ACCENT, EDGE
from global_motion_host import GlobalMotion, SOURCES as MOTION_SOURCES, SPEC as MOTION_SPEC
from global_motion_indicators import add_motion_indicator, build_indicator_script
from sequencer_host import SequencerHost

ROOT = Path(__file__).resolve().parents[1]
SPEC = json.loads((ROOT / 'instrument_spec.json').read_text())
MODELS = json.loads((ROOT / 'source/plaits_models.json').read_text())['models']
SPEECH = json.loads((ROOT / 'source/speech_catalog.json').read_text())
p = Patch()
controls = {}
pages = {0: [], 1: [], 2: [], 3: [], 4: []}

def dial(key, title, x, y, w=76, h=64):
    lo, hi, integer = SPEC['schema'][key]
    obj = p.dial(key, title, x, y, lo, hi, SPEC['defaults'][key], 1, w, h)
    controls[key] = obj
    add_motion_indicator(p,key,[x,y,w,h],'#0')
    return obj

def menu(key, labels, x, y, w):
    obj = p.menu(key, labels, x, y, w)
    controls[key] = obj
    return obj

def number(key, x, y, w=80):
    lo, hi, integer = SPEC['schema'][key]
    obj = p.box('number' if integer else 'flonum', [x, y, w, 28],
                ins=1, outs=2, types=['int' if integer else 'float', 'bang'],
                ui=True, varname=key, minimum=lo, maximum=hi,
                bgcolor=PANEL, textcolor=FG, fontsize=14, parameter_enable=0)
    controls[key] = obj
    return obj

def finish_page(start, page):
    for entry in p.boxes[start:]:
        box = entry['box']
        if not box.get('presentation'): continue
        name = box.setdefault('varname', f"page{page}_{box['id']}")
        box['hidden'] = 0 if page == 3 else 1
        pages[page].append(name)

def send_to(source, prefix, dest, outlet=0):
    obj = p.obj('prepend ' + prefix)
    p.wire(source, obj, so=outlet)
    p.wire(obj, dest)
    return obj

def hint(obj, text):
    box = next(entry['box'] for entry in p.boxes if entry['box']['id'] == obj)
    box.update(hint=text, annotation=text)
    return obj

def speech_button(title, x, y, width, name, toggle=False):
    """Native textbutton emits one mouse-up action; toggles reflect host state."""
    return p.box('textbutton', [x, y, width, 24], text=title, ins=1, outs=3,
                 types=['', '', 'int'], ui=True, varname=name,
                 mode=1 if toggle else 0, outputmode=1,
                 texton='STOP MIX' if toggle else title, rounded=5,
                 fontsize=10, parameter_enable=0, usegradient=0, usebgoncolor=1,
                 bgcolor=EDGE, bgoncolor=ACCENT, textcolor=FG, textoncolor=BG if toggle else FG)

def signal_out(source, outlet):
    obj = p.obj('*~ 1.', ins=2, types=['signal'])
    p.wire(source, obj, so=outlet)
    return obj

def xfade(a, b, weight):
    return p.binary('+~', p.binary('*~', a, p.unary('!-~ 1.', weight)),
                    p.binary('*~', b, weight))

# Common header and performance controls.
p.label('COMPLEX DUAL OSCILLATOR', 22, 14, 620, 36, 25)
p.label('A + B · sound shaping, articulation and measurement · v'+SPEC['version'], 24, 51, 610, 20, 12, MUTED)
flux_button = p.button('FLUX / ES-8', 668, 22, 132, 'flux_settings_button')
play = p.box('textbutton',[812,22,110,32],text='PLAY',ins=1,outs=3,
             types=['','','int'],ui=True,varname='play',mode=1,outputmode=1,
             texton='STOP',rounded=6,fontsize=12,parameter_enable=0,
             usegradient=0,usebgoncolor=1,bgcolor=EDGE,bgoncolor=ACCENT,
             textcolor=FG,textoncolor=BG)
hit = p.button('HIT', 934, 22, 80, 'hit_button')
settings = p.button('AUDIO SETTINGS', 1026, 22, 132, 'audio_settings')
panic = p.button('PANIC',1170,22,90,'panic_button')

# Give the sound browser its own high-contrast region and enough width for
# every current factory name. Keep its original outlet/recall behavior.
p.label('FACTORY PRESETS · 30 SOUNDS',28,76,350,16,11,ACCENT,varname='factory_browser_label')
for text,x,w in [('PLAY MODE',632,144),('NOTE',792,72),('PULSE HZ',988,80)]:
    p.label(text,x,75,w,14,10,MUTED)
factory = p.menu('factory', [f['name'] for f in SPEC['factories']],28,94,352)
factory_box=next(e['box'] for e in p.boxes if e['box']['id']==factory)
factory_box.update(fontsize=15,bgcolor=[0.13,0.18,0.10,1.0],bgfillcolor=[0.13,0.18,0.10,1.0])
factory_box['hint']='Choose one of 30 factory sounds. Drone sustains; Pulse repeats automatically. Your editable waveform banks stay available.'
factory_box['annotation']=factory_box['hint']
save = p.button('SAVE SOUND',400,92,100,'save_button')
load = p.button('LOAD SOUND',512,92,100,'load_button')
# Engine buttons are the sole visible selector; retain the numeric preset value.
controls['engine']=p.box('number',ins=1,outs=2,types=['int','bang'],varname='engine',minimum=0,maximum=2,parameter_enable=0)
hint(menu('mode',['Drone','Keys / MIDI','Pulse'],632,94,144),
     'Drone sustains continuously. Pulse repeats automatically at PULSE HZ. Keys / MIDI uses MIDI notes, HOLD or HIT.')
number('note',792,94,72)
gate_button = p.box('textbutton',[876,92,88,32],text='HOLD',ins=1,outs=3,
                    types=['','','int'],ui=True,varname='gate',mode=1,outputmode=1,
                    texton='RELEASE',rounded=6,fontsize=12,parameter_enable=0,
                    usegradient=0,usebgoncolor=1,bgcolor=EDGE,bgoncolor=ACCENT,
                    textcolor=FG,textoncolor=BG)
number('pulse_rate',988,94,80)
p.label('Pulse mode only',1116,132,144,14,9,MUTED,varname='pulse_rate_note')
p.label('Input: Manual / MIDI · last held note takes priority',1084,78,176,52,10,MUTED,varname='performance_source')
sound_undo=p.button('UNDO SOUND',24,126,114,'sound_undo')
sound_redo=p.button('REDO',148,126,78,'sound_redo')
auto_play=p.box('textbutton',[512,126,112,24],text='AUTO PLAY OFF',ins=1,outs=3,
                types=['','','int'],ui=True,varname='auto_play',mode=1,outputmode=1,
                texton='AUTO PLAY ON',rounded=6,fontsize=10,parameter_enable=0,
                usegradient=0,usebgoncolor=1,bgcolor=EDGE,bgoncolor=ACCENT,
                textcolor=FG,textoncolor=BG)
hint(auto_play,'Automatically plays a selected factory preset, engine or oscillator type. Keys triggers one HIT after playback starts. Off affects future selections; use STOP to stop playback. Startup and workspace recovery stay stopped.')
for item in [sound_undo,sound_redo]:
    b=next(e['box'] for e in p.boxes if e['box']['id']==item)
    b['patching_rect'][3]=24.;b['presentation_rect'][3]=24.;b['fontsize']=10
p.label('No sound changes to undo',240,128,262,18,10,MUTED,varname='sound_history_status')
p.label('Stopped',632,128,320,18,11,ACCENT,varname='transport_status')

tabs = [p.button('COUPLED',20,152,130,'tab_core',toggle=True),
        p.button('CORE MOTION…',430,186,164,'tab_motion',toggle=True),
        p.button('PLAITS / WARPS',162,152,148,'tab_plaits',toggle=True),
        p.button('EXPANDED',322,152,160,'tab_expanded',toggle=True)]
next(e['box'] for e in p.boxes if e['box']['id']==tabs[1])['hidden']=1
for field in ['patching_rect','presentation_rect']:
    next(e['box'] for e in p.boxes if e['box']['id']==tabs[1])[field][3]=24.
global_button=p.button('GLOBAL MOTION',494,152,152,'global_motion_button')
hint(global_button,'Four shared LFOs, two envelopes, sixteen routes, and a separate amount for every destination.')
panel_view_button=p.button('PANEL',20,160,106,'panel_view_button',toggle=True)
perform_view_button=p.button('PERFORM',138,160,106,'perform_view_button',toggle=True)
sequence_button=p.button('SEQUENCE',874,160,136,'sequence_button')
cap_a = p.button('STORE SCENE A',700,152,144,'capture_a')
cap_b = p.button('STORE SCENE B',856,152,144,'capture_b')
morph = p.dial('scene_morph','Scene A → B',1012,130,0,1,0,1,88,64)
p.label('Store two sounds.\nMorph between scenes.',1116,150,144,40,11,MUTED)
p.label('Expanded · editable wave, partial and audio banks',24,186,396,14,10,MUTED,varname='engine_context')

# Page 0: oscillator cores and their relationships.
start = len(p.boxes)
for x in [20,400]: p.panel(x,218,360,256)
p.panel(780,218,360,330)
p.panel(20,486,740,62,varname='core_shared_panel')
for name,x,title in [('a',20,'OSCILLATOR A'),('b',400,'OSCILLATOR B')]:
    p.label(title,x+20,232,146,24,15,ACCENT)
    if name == 'a':
        p.label('Pitch follows selected input',x+180,237,164,18,10,MUTED)
    else:
        p.label('B CENTS',x+174,237,64,16,10,MUTED)
        hint(number('c_detune',x+246,230,94),'B detune in cents, added to the B/A ratio.')
    p.label('WAVEFORM',x+20,264,154,14,10,MUTED)
    p.label('OUTGOING MOD WAVE',x+190,264,150,14,10,MUTED)
    menu('c_wave_'+name,['Sine','Triangle','Saw','Pulse'],x+20,284,160)
    hint(menu('c_mod_'+name,['Sine','Raw waveform','Folded'],x+190,284,150),
         'Chooses the signal this core sends to the other core for FM and PM. Audio level does not reduce this signal.')
    for suffix,title,dx in [('pw','Pulse width',26),('fold','Fold',136),('bias','Bias',246)]:
        dial('c_'+suffix+'_'+name,title,x+dx,320,h=62)
    hint(dial('c_sub_'+name,'Sine sub mix',x+26,392,h=62),
         'Blends a half-frequency sine with this core: equal carrier/sub at 1. Increasing the blend also reduces the relative carrier level.')
    hint(dial('c_level_'+name,'Audio level',x+136,392,h=62),
         'Sets audible level only. This core continues modulating the other core at zero audio level.')
    if name=='b':
        hint(dial('c_ratio','B / A ratio',x+246,392,h=62),
             'B nominal frequency divided by A nominal frequency, before cents detuning.')
    p.label('Pulse width is inactive for this waveform.',x+20,456,320,18,10,MUTED,
            varname='core_'+name+'_pw_note')
p.label('PHASE ON TRIGGER · BOTH CORES',40,492,248,16,10,MUTED)
hint(menu('c_reset',['Free-running phases','Restart both phases'],40,516,248),
     'When enabled, notes, HIT and Pulse gate rises reset both oscillator phases.')
hint(dial('c_stereo','Stereo fold',308,490,w=96,h=54),
     'Changes opposing left/right fold offsets for both A and B. This changes stereo timbre rather than panning.')
p.label('Shared by A + B\nStereo fold shapes both; phase reset restarts both.',428,495,314,44,11,MUTED)
p.label('INTERACTION',800,232,300,24,15,ACCENT)
p.label('SYNCHRONIZATION',800,264,300,14,10,MUTED)
menu('c_sync',['Free-running','A resets B','A reverses B'],800,284,320)
for key,title,x,y in [('c_fm_ab','FM A → B',806,326),('c_fm_ba','FM B → A',916,326),
                      ('c_index','FM/PM index',1026,326),('c_pm_ab','PM A → B',806,400),
                      ('c_pm_ba','PM B → A',916,400),('c_feedback','Self-PM',1026,400)]:
    dial(key,title,x,y)
hint(controls['c_feedback'],'Self-phase modulation of both cores. Each uses its own previous folded sample; the shared FM/PM index scales the amount.')
hint(controls['c_index'],'Scales cross-FM, cross-PM and self-PM for both cores. Does not scale sync or folding. Positive envelope modulation needs room below 1.')
p.label('FM/PM index scales both directions and self-PM.\nPositive envelope movement needs room below 1.',800,476,320,60,11,MUTED,
        varname='core_scope_note')
finish_page(start,0)

# Page 1: Core-only timbre and motion. Shared amplitude stays visible below.
start=len(p.boxes)
for x in [20,400,780]: p.panel(x,218,360,330)
p.label('CORE TIMBRE ENVELOPE',40,232,320,24,15,ACCENT)
p.label('Core timbre and LFOs affect A + B',40,263,320,22,10,MUTED,varname='core_motion_note')
for i,(end,title) in enumerate([('attack','Attack ms'),('decay','Decay ms'),('sustain','Sustain'),('release','Release ms')]):
    dial('c_m'+end,title,30+86*i,302,w=82,h=68)
hint(dial('c_env_fm','Env → index',46,405,w=92),'Adds the timbre envelope to the shared FM/PM index. Positive modulation can clip when the base index is already 1.')
hint(dial('c_env_fold','Env → folds',156,405,w=92),'Adds the same signed envelope amount to the fold settings of both A and B.')
p.label('Signed amounts\nmove up or down.',266,414,98,48,11,MUTED)
p.label('The timbre envelope follows note triggers\nand the Pulse clock.',40,490,320,42,11,MUTED)
targets=['Off','FM/PM index · both','Fold · both','Pulse width · both','Stereo fold · both','B detune']
for n,x in [(1,400),(2,780)]:
    p.label('CORE LFO '+str(n),x+20,232,320,24,15,ACCENT)
    p.label('One destination, with a signed amount',x+20,269,320,20,11,MUTED)
    dial(f'c_lfo{n}_rate','Rate Hz',x+34,309,w=108,h=78)
    dial(f'c_lfo{n}_depth','Amount',x+204,309,w=108,h=78)
    p.label('DESTINATION',x+20,416,320,18,10,MUTED)
    menu(f'c_lfo{n}_target',targets,x+20,443,320)
    p.label('Expanded sources have their own A/B motion\ncontrols on the Expanded playing surface.',x+20,490,320,42,11,MUTED)
finish_page(start,1)

# Page 2: the complete existing macro-engine path, now using shared MIDI/envelope.
start=len(p.boxes)
models=['Virtual analog','Waveshaping','Two-operator FM','Granular formant','Harmonic oscillator',
        'Wavetable','Chord','Speech','Swarm','Filtered noise','Particle noise','Inharmonic string',
        'Modal resonator','Bass drum','Snare','Hi-hat']
for x in [20,400,780]: p.panel(x,218,360,230)
for x in [20,400]: p.panel(x,450,360,98)
p.panel(780,450,360,98,varname='plaits_shared_panel')
speech_actions = []
speech_menus = []
for name,x,title in [('a',20,'PLAITS A'),('b',400,'PLAITS B')]:
    p.label(title,x+20,230,82,22,15,ACCENT)
    phrase_button = speech_button('PHRASE',x+106,230,54,name+'_speech_phrase')
    hint(phrase_button,'Open the shared fixed-vocabulary phrase editor for source '+name.upper()+'. Opening it does not start playback.')
    speech_actions.append((phrase_button,'speech_phrase_open '+name))
    if name == 'a':
        p.label('Pitch follows selected input',x+166,236,178,16,10,MUTED)
    else:
        p.label('B SEMITONES',x+164,224,82,14,9,MUTED)
        p.label('B CENTS',x+254,224,82,14,9,MUTED)
        hint(number('interval',x+164,240,82),'B pitch offset from A, in semitones.')
        hint(number('detune',x+254,240,82),'Additional B pitch offset in cents.')
    menu(name+'_model',models,x+20,272,320)
    model=MODELS[int(SPEC['defaults'][name+'_model'])]
    for i,label in enumerate(['Harmonics','Timbre','Morph']):
        key=label.lower()
        p.label(model['labels'][key],x+14+110*i,304,108,28,11,FG,
                varname=name+'_'+key+'_label',textjustification=1)
        hint(dial(name+'_'+key,label,x+26+110*i,333,h=54),model['help'][key])
    hint(dial(name+'_aux','OUT / AUX',x+246,390,w=90,h=54),'Blends this model\'s main output with its alternate output. AUX is not a stereo channel.')
    p.label(model['aux_label'],x+20,396,202,42,11,MUTED,varname=name+'_aux_note')
p.label('WARPS',800,230,300,22,15,ACCENT)
shape_anchor=p.menu('shape_anchor',['Crossfade','Wavefold','Analog ring','Digital ring','XOR','Comparator','Vocoder','Continuous setting'],800,272,320)
p.label('A carrier · B modulator',800,305,320,20,10,MUTED,varname='warps_context_note')
dial('algorithm','Algorithm',806,333,h=54)
dial('shape_timbre','Shape',916,333,h=54)
dial('wet','Processed',1026,333,h=54)
dial('drive_a','Carrier',806,390,h=54)
dial('drive_b','Modulator',916,390,h=54)
p.label('6–8: release → freeze',1024,403,110,35,10,MUTED,varname='warps_algorithm_note')
for name,x in [('a',20),('b',400)]:
    p.label('PLAITS '+name.upper()+' MOTION',x+20,459,202,18,11,ACCENT)
    dial(name+'_rate','Rate Hz',x+26,482,h=58)
    dial(name+'_depth','Depth',x+136,482,h=58)
    p.label('LPG COLOUR',x+232,459,110,12,9,MUTED,varname=name+'_lpg_colour_label')
    hint(number(name+'_lpg_colour',x+232,474,110),
         'Plaits internal low-pass-gate colour, 0–1. Available only when this source uses its LPG; the value is retained while hidden.')
    p.label('DESTINATION',x+232,505,110,10,9,MUTED)
    menu(name+'_target',['Harmonics','Timbre','Morph'],x+232,518,110)
p.label('SHARED MIX',800,457,108,20,11,ACCENT)
p.label('LPG: follows voice articulation',910,455,210,30,10,MUTED,varname='plaits_decay_note')
dial('balance','Dry A / B',806,490,h=54)
dial('width','Dry width',916,490,h=54)
hint(dial('decay','LPG decay',1026,490,h=54),
     'Shared Plaits internal LPG duration. Used by continuous models in Pulse and triggered Speech vowels in Keys Word controls. Physical, drum and triggered word models use their own envelope.')
# Dedicated vocal controls stay beside the oscillators and processor. Old
# sounds acquire the original routing; new Speech sounds opt into word controls.
for side,x in [('a',20),('b',400)]:
    p.panel(x,552,360,96)
    p.label('BASE BANK',x+12,556,128,12,9,MUTED,varname=side+'_speech_bank_label')
    p.label('BASE WORD',x+148,556,120,12,9,MUTED,varname=side+'_speech_word_label')
    bank=p.menu(side+'_speech_bank',[bank['label'] for bank in SPEECH['banks']],x+12,570,128)
    word=p.menu(side+'_speech_word',[word['label'] for word in SPEECH['banks'][0]['words']],x+148,570,120)
    for obj in (bank,word):
        next(entry['box'] for entry in p.boxes if entry['box']['id']==obj)['fontsize']=11
    hint(bank,'Choose the saved base LPC bank. The continuous Voice knob and modulation remain available; live motion does not move this menu.')
    hint(word,'Choose a saved base word in Keys/Pulse, or a frame-scan target in Drone. This does not solo the source or change the play mode.')
    speech_menus.extend([(bank,'speech_bank_select '+side),(word,'speech_word_select '+side)])
    previous=speech_button('‹',x+276,570,32,side+'_speech_prev')
    following=speech_button('›',x+316,570,32,side+'_speech_next')
    hint(previous,'Previous word or scan target in this bank; affects source '+side.upper()+'.')
    hint(following,'Next word or scan target in this bank; affects source '+side.upper()+'.')
    speech_actions.extend([(previous,'speech_word_step '+side+' -1'),(following,'speech_word_step '+side+' 1')])
    for label,at,width in [('ARTICULATION',12,92),('SPEED',112,52),('PROSODY',172,52)]:
        p.label(label,x+at,601,width,10,9,MUTED)
    articulation=menu(side+'_speech_words',['Legacy scan','Words'],x+12,611,92)
    next(entry['box'] for entry in p.boxes if entry['box']['id']==articulation)['fontsize']=11
    hint(articulation,
         'Word controls enables Keys/HIT utterances, speed and prosody. Morph modulation is sampled and smoothed; Legacy keeps direct CV.')
    for key,at,help_text in [
        ('speech_speed',112,'Signed LPC word playback speed; 0 is the original speed. Available for triggered word banks.'),
        ('speech_prosody',172,'Word prosody: 0 is flat, +1 follows the original natural intonation and −1 inverts it. Available for triggered word banks.')]:
        obj=number(side+'_'+key,x+at,611,52)
        next(entry['box'] for entry in p.boxes if entry['box']['id']==obj).update(fontsize=12,patching_rect=[float(x+at),611.,52.,24.],presentation_rect=[float(x+at),611.,52.,24.])
        hint(obj,help_text)
    # The shorter enum and number fields share one aligned row with audition.
    next(entry['box'] for entry in p.boxes if entry['box']['id']==articulation).update(patching_rect=[float(x+12),611.,92.,24.],presentation_rect=[float(x+12),611.,92.,24.])
    speech_hit=speech_button('HIT',x+232,611,44,side+'_speech_hit')
    speech_play=speech_button('PLAY MIX',x+284,611,64,side+'_speech_play',toggle=True)
    hint(speech_hit,'Audition this selection through the current A+B / Warps mix after its values settle. Uses the current Speech articulation; Drone keeps scanning. This does not solo the source.')
    hint(speech_play,'Play or stop the shared A+B / Warps mix. This is the same transport as the main PLAY/STOP control.')
    speech_actions.extend([(speech_hit,'speech_audition '+side),(speech_play,'expanded_command toggle_play')])
    p.label('Select Speech for word browsing',x+12,636,180,13,9,MUTED,varname=side+'_speech_browser_note')
    p.label('',x+196,636,152,13,9,MUTED,varname=side+'_speech_live_note')
p.panel(780,552,360,92)
hint(menu('warps_carrier',['Carrier A','Sine / Saw','Triangle / Pulse','Saw / Noise'],796,558,152),
     'Internal carrier 1–3: sine/triangle/saw in cross-modulation; saw/pulse/noise in the vocoder. Carrier A uses the external oscillator.')
menu('warps_mod_source',['Modulator B','Audio source A','Audio source B','Live input 1','Live input 2'],956,558,168)
hint(number('warps_carrier_hz',796,599,76),'Internal carrier frequency in Hz. With vocoder Noise, controls filter tone (cutoff approximately 4×Hz). Ignored with Carrier A.')
hint(number('warps_pre_gain',880,599,56),'Vocoder limiter pre-gain, integer 1–10. Initialized to 4 as in the bundled external help.')
p.label('Hz / gain',796,628,134,12,9,MUTED)
warps_freeze=p.button('FREEZE',946,598,80,'warps_freeze')
warps_audio=p.button('LOAD AUDIO',1034,598,94,'warps_audio')
finish_page(start,2)

# Expanded performance is directly visible. This bpatcher contains UI only;
# the existing Expanded_Oscillators instance remains the sole DSP/material owner.
start=len(p.boxes)
expanded_performance=p.box('bpatcher',[20,200,1240,440],ins=0,outs=0,ui=True,
    varname='expanded_performance',name='Expanded_Performance.maxpat',args=['#0'],
    embed=0,offset=[0.,0.],border=0,clickthrough=0,enablehscroll=0,enablevscroll=0)
finish_page(start,3)

start=len(p.boxes)
synth_perform=p.box('bpatcher',[20,208,1240,440],ins=0,outs=0,ui=True,
    varname='synth_perform',name='Synth_Perform.maxpat',args=['#0'],
    embed=0,offset=[0.,0.],border=0,clickthrough=0,enablehscroll=0,enablevscroll=0)
finish_page(start,4)

# Hidden host values are the authoritative preset state. The companion UI
# reflects these values without feeding its set messages back into the host.
for key in SPEC['expanded_parameters']+SPEC['global_parameters']+SPEC.get('phrase_parameters',[])+SPEC.get('sequencer_parameters',[]):
    lo,hi,integer=SPEC['schema'][key]
    controls[key]=p.box('number' if integer else 'flonum',ins=1,outs=2,
        types=['int' if integer else 'float','bang'],varname=key,
        minimum=lo,maximum=hi,parameter_enable=0)

# Common articulation and measured output: no navigation required.
p.panel(20,650,396,146,varname='amplitude_panel')
p.label('AMPLITUDE · ALL PLAY MODES',32,654,366,16,10,ACCENT)
for i,(end,title) in enumerate([('attack','Attack ms'),('decay','Decay ms'),('sustain','Sustain'),('release','Release ms')]):
    hint(dial('c_'+end,title,24+98*i,675,w=90,h=60),
         'Shared amplitude envelope for every engine. Drone uses Attack/Decay on entry and Sustain for level; Release follows a gate fall.')
master=p.dial('master','Master dB',434,665,-60,0,-18,4,84,68)
amp_curve=p.box('jsui',[32,740,372,48],ins=1,outs=1,types=[''],ui=True,
    varname='amplitude_curve',filename='synth_visual.js',jsarguments=['envelope','c_'],border=0)
hint(amp_curve,'Shared amplitude envelope. Drag A / D horizontally, Sustain vertically, or Release horizontally. Release is inactive while Drone holds the gate. Native knobs retain exact numeric access.')
for index in range(1,5):
    x=530+(index-1)*184
    p.label('LFO '+str(index),x,746,172,14,10,ACCENT,varname='panel_lfo_label_'+str(index))
    q=p.box('jsui',[x,763,172,31],ins=1,outs=0,ui=True,varname='panel_lfo_curve_'+str(index),filename='synth_visual.js',jsarguments=['lfo'],border=0,ignoreclick=1)
    hint(q,'Waveform and phase of Global LFO '+str(index)+'. The phase marker follows the actual audio engine. Open GLOBAL MOTION to edit all controls and assignments.')
monitor_strip=p.box('bpatcher',[530,650,730,90],ins=2,outs=0,ui=True,
    varname='monitor_strip',name='Monitor_Strip.maxpat',args=['#0'],
    embed=0,offset=[0.,0.],border=0,clickthrough=0,enablehscroll=0,enablevscroll=0)
p.label('WAVEFORM',24,750,112,18,10,ACCENT)
view=p.menu('view',['Mix','Source A','Source B','Warps','Amp + expression','Timbre envelope'],142,744,202)
p.label('SPECTRUM',824,750,200,18,10,ACCENT)
scope=p.box('scope~',[20,778,780,66],ins=2,outs=0,ui=True,varname='scope',
            bufsize=256,calccount=8,range=[-1.1,1.1],bgcolor=PANEL,fgcolor=ACCENT,gridcolor=EDGE)
spectrum=p.box('spectroscope~',[820,778,440,66],ins=2,outs=0,ui=True,varname='spectrum',
               bgcolor=PANEL,fgcolor=ACCENT,border=1,bordercolor=EDGE,logfreq=1)
status=p.label('Ready. Choose A/B sources, then press PLAY.',24,854,770,23,12,FG,varname='status')
p.label('Plaits / Warps: Émilie Gillet · ports: Volker Böhm',820,854,440,20,10,MUTED)
p.label('v'+SPEC['version']+' · 30 factory sounds · Speech browser and phrases · workspace recovery',24,880,1236,16,10,MUTED)

assert set(controls)==set(SPEC['schema']), (set(SPEC['schema'])-set(controls),set(controls)-set(SPEC['schema']))

# Controller and the coupled DSP voice.
ctrl=p.obj('js oscillator_presets.js #0',outs=7,types=['','','','bang','float','',''],varname='controller')
seq=SequencerHost(p,ctrl,controls)
panel_edits=p.obj('r #0-panel-command',ins=0,varname='panel_command_receive');p.wire(panel_edits,ctrl)
panel_state=p.obj('s #0-panel-state',outs=0,varname='panel_state_send')
for key in SPEC['schema']:send_to(controls[key],'context '+key,panel_state)
send_to(seq.mode,'context effective_mode',panel_state)
panel_ui=p.obj('js synth_panel_ui.js #0',outs=0,varname='synth_panel_ui')
panel_state_receive=p.obj('r #0-panel-state',ins=0,varname='panel_state_receive');p.wire(panel_state_receive,panel_ui)
panel_motion_receive=p.obj('r #0-global-motion-state',ins=0,varname='panel_motion_receive');p.wire(panel_motion_receive,panel_ui)
send_to(amp_curve,'panel_edit',ctrl)
for button,value in [(panel_view_button,0),(perform_view_button,1)]:
    message=p.msg('panel_view '+str(value));p.wire(button,message);p.wire(message,ctrl)
save_worker=p.obj('node.script save_bundle_node.js @autostart 1 @watch 0',outs=2,varname='save_bundle_node')
send_to(save_worker,'save_bundle_event',ctrl)
workspace=p.obj('js workspace_recovery.js #0',outs=0,varname='workspace_recovery')
for bus in ['workspace-command','workspace-result']:
    receive=p.obj('r #0-'+bus,ins=0);p.wire(receive,workspace)
audition=p.obj('js frame_audition.js #0',outs=0,varname='frame_audition')
audition_command=p.obj('r #0-frame-audition-command',ins=0);p.wire(audition_command,audition)
gm=GlobalMotion(p,controls)
for lane,source in enumerate(seq.lanes):p.wire(source,gm.sequencer_lanes[lane])
sequence_window=p.obj('Sequence_Editor #0',ins=1,outs=0,varname='sequencer_window')
sequence_open=p.msg('open');sequence_pcontrol=p.obj('pcontrol',varname='sequencer_pcontrol')
sequence_receive=p.obj('r #0-sequencer-open',ins=0,varname='sequencer_open_receive')
p.wire(sequence_button,sequence_open);p.wire(sequence_receive,sequence_open);p.wire(sequence_open,sequence_pcontrol);p.wire(sequence_pcontrol,sequence_window)
global_window=p.obj('Global_Motion #0',ins=1,outs=0,varname='global_motion_window')
global_open=p.msg('open');global_pcontrol=p.obj('pcontrol')
p.wire(global_button,global_open);p.wire(global_open,global_pcontrol);p.wire(global_pcontrol,global_window)
phrase_window=p.obj('Speech_Phrases #0',ins=1,outs=0,varname='speech_phrases')
phrase_open=p.msg('open');phrase_pcontrol=p.obj('pcontrol',varname='speech_phrase_pcontrol')
phrase_open_receive=p.obj('r #0-speech-phrase-open',ins=0,varname='speech_phrase_open_receive')
p.wire(phrase_open_receive,phrase_open);p.wire(phrase_open,phrase_pcontrol);p.wire(phrase_pcontrol,phrase_window)
global_state=p.obj('s #0-global-motion-state',outs=0,varname='global_motion_state_send')
send_to(seq.mode,'context effective_mode',global_state)
global_focus=p.obj('r #0-global-motion-open',ins=0,varname='global_motion_open_receive')
focus_order=p.obj('t b l',outs=2,types=['bang','list'])
p.wire(global_focus,focus_order);p.wire(focus_order,global_open)
send_to(focus_order,'focus_target',global_state,outlet=1)
for key in SPEC['schema']:
    send_to(controls[key],('reflect ' if key.startswith('gm_') else 'context ')+key,global_state)
gm.meters(global_state)
global_edits=p.obj('r #0-global-motion-edit',ins=0,varname='global_motion_edit_receive')
send_to(global_edits,'global_edit',ctrl)
send_to(play,'play_changed',ctrl)
send_to(auto_play,'auto_play_changed',ctrl)
accepted_play=p.obj('r #0-transport-output',ins=0,varname='accepted_playback')
for key in controls:
    send_to(controls[key],'sound_edit '+key,ctrl)
for source,command in [(sound_undo,'undo_sound'),(sound_redo,'redo_sound')]:
    q=p.msg(command);p.wire(source,q);p.wire(q,ctrl)
for key in SPEC['v2_parameters']:
    send_to(controls[key],'live_edit '+key,ctrl)
for key in SPEC.get('phrase_parameters',[])+['a_lpg_colour','b_lpg_colour']:
    if key not in SPEC['v2_parameters']:
        send_to(controls[key],'live_edit '+key,ctrl)
flux=p.obj('FLUX_ES8 #0',ins=1,outs=7,types=['signal']*7,varname='flux_bridge')
flux_out=[signal_out(flux,i) for i in range(7)]
flux_active=flux_out[6]
performed_flux_active=p.binary('*~',flux_active,p.unary('!-~ 1.',seq.active))
flux_open=p.msg('open')
flux_control=p.obj('pcontrol')
p.wire(flux_button,flux_open); p.wire(flux_open,flux_control); p.wire(flux_control,flux)
flux_source=p.obj('r #0-flux-source',ins=0)
send_to(flux_source,'external_input',ctrl)
flux_mute=p.obj('r #0-flux-mute',ins=0)
flux_stop=p.msg('0'); p.wire(flux_mute,flux_stop); p.wire(flux_stop,play)
flux_targets=p.obj('r #0-flux-targets',ins=0)
flux_target_route=p.obj('route cv_target1 cv_target2',outs=3,types=['','',''])
p.wire(flux_targets,flux_target_route)
core=p.obj('poly~ complex_voice 1 up 4 @resampling 1 @args #0',ins=8+len(MOTION_SOURCES),outs=7,types=['signal']*7,varname='coupled_engine')
core_out=[signal_out(core,i) for i in range(7)]
core_send=p.obj('s #0-core-params',outs=0)
for key in SPEC['core_parameters']+['pulse_rate']:
    send_to(controls[key],key,core_send)
send_to(seq.mode,'mode',core_send)
for key in ['seq_lane1_target','seq_lane1_amount','seq_lane2_target','seq_lane2_amount']:send_to(controls[key],key,core_send)
for key in SPEC['global_parameters']:
    if key.startswith('gm_route') or key=='gm_bypass':send_to(controls[key],key,core_send)
for i,source in enumerate(MOTION_SOURCES):p.wire(gm.outputs[source['value_output']],core,di=6+i)
for i,lane in enumerate(gm.sequencer_lanes):p.wire(lane,core,di=6+len(MOTION_SOURCES)+i)
freq=p.obj('mtof')
p.wire(controls['note'],freq)
freq_sig=p.smooth(freq,130.81278265,5)
cv_hz=p.unary('mtof~',flux_out[0])
selected_hz=xfade(freq_sig,cv_hz,performed_flux_active)
selected_hz=xfade(selected_hz,p.unary('mtof~',seq.note),seq.active)
base_selected_hz=selected_hz
global_pitch=p.unary('clip~ -48. 48.',gm.delta('pitch'))
pitch_factor=p.obj('pow~ 2.',ins=2,types=['signal'],varname='global_pitch_factor')
p.wire(p.unary('*~ 0.08333333333333333',global_pitch),pitch_factor)
selected_hz=p.binary('*~',selected_hz,pitch_factor)
p.wire(selected_hz,core)
manual_note=p.smooth(controls['note'],48.,5)
selected_note=xfade(manual_note,flux_out[0],performed_flux_active)
selected_note=xfade(selected_note,seq.note,seq.active)
selected_note=p.binary('+~',selected_note,global_pitch)
held_gate=p.obj('sig~ 0.',types=['signal'])
p.wire(ctrl,held_gate,so=2)
selected_gate=xfade(held_gate,flux_out[2],performed_flux_active)
selected_gate=xfade(selected_gate,seq.gate,seq.active)
p.wire(selected_gate,core,di=1)
click=p.obj('click~',types=['signal'])
p.wire(ctrl,click,so=3)
selected_trigger=xfade(click,flux_out[3],performed_flux_active)
selected_trigger=xfade(selected_trigger,seq.trigger,seq.active)
p.wire(selected_trigger,core,di=2)
velocity=p.obj('sig~ 1.',types=['signal'])
p.wire(ctrl,velocity,so=4)
unity=p.obj('sig~ 1.',types=['signal'])
selected_velocity=xfade(velocity,unity,performed_flux_active)
selected_velocity=xfade(selected_velocity,seq.velocity,seq.active)
p.wire(selected_velocity,core,di=3)
p.wire(flux_out[4],core,di=4)
p.wire(flux_out[5],core,di=5)
# VEL is a separate common gain, including Drone and Pulse. Under FLUX, the
# core receives velocity 1 so Keys does not apply the same expression twice.
expression=xfade(unity,flux_out[1],performed_flux_active)

notein=p.obj('notein',outs=3,types=['int']*3)
notes=p.obj('pack 0 0 1',ins=3)
for i in range(3): p.wire(notein,notes,so=i,di=i)
send_to(notes,'midi',ctrl)
send_to(gate_button,'manual_gate',ctrl)
for button,command in [(hit,'hit'),(panic,'panic'),(cap_a,'capture_scene 0'),(cap_b,'capture_scene 1')]:
    msg=p.msg(command)
    p.wire(button,msg)
    p.wire(msg,ctrl)
mute_msg=p.msg('0')
p.wire(panic,mute_msg)
p.wire(mute_msg,play)
send_to(morph,'morph',ctrl)
send_to(controls['engine'],'engine_changed',ctrl)
send_to(controls['mode'],'mode_changed',ctrl)
send_to(controls['algorithm'],'algorithm_changed',ctrl)
for key in ['a_model','b_model','a_aux','b_aux','a_timbre','b_timbre','a_harmonics','b_harmonics',
            'a_speech_words','b_speech_words','a_speech_speed','b_speech_speed','a_speech_prosody','b_speech_prosody',
            'a_lpg_colour','b_lpg_colour',
            'warps_carrier','warps_mod_source','wet','c_wave_a','c_wave_b','c_lfo1_target','c_lfo2_target']:
    send_to(controls[key],'ui_changed '+key,ctrl)
for key in SPEC.get('phrase_parameters',[]):
    send_to(controls[key],'ui_changed '+key,ctrl)
for source,command in speech_menus:
    send_to(source,command,ctrl)
for source,command in speech_actions:
    action=p.msg(command);p.wire(source,action);p.wire(action,ctrl)
for key in SPEC['global_parameters']:
    if key=='gm_bypass' or (key.startswith('gm_route') and key.endswith(('_target','_amount','_enabled'))):
        send_to(controls[key],'ui_changed',ctrl)
send_to(warps_freeze,'warps_freeze',ctrl)
send_to(warps_audio,'warps_audio',ctrl)
for i,tab in enumerate(tabs):
    msg=p.msg('page '+str(i))
    p.wire(tab,msg)
    p.wire(msg,ctrl)

# Plaits / Warps remain the author's unmodified external binaries.
engines={}
speech_enabled={}
speech_clocks={}
for name in ['a','b']:
    e=p.obj('vb.mi.plts~ @engine 0',ins=8,outs=3,types=['signal','signal',''],varname='engine_'+name)
    engines[name]=e
    for key,message in [('model','engine'),('harmonics','harmonics'),('timbre','timbre'),('morph','morph')]:
        send_to(controls[name+'_'+key],message,e)
    for text in ['note 0.','freq_mod 0.','timbre_mod 1.','morph_mod 1.','lpg_colour 0.5']:
        p.wire(p.obj('loadmess '+text),e)
    p.wire(p.obj('loadmess 1'),e,di=4)
    speech_state=p.obj('pak 0 0 0',ins=3)
    for index,key in enumerate([name+'_model',name+'_speech_words','mode']):p.wire(seq.mode if key=='mode' else controls[key],speech_state,di=index)
    speech_unpack=p.obj('unpack i i i',outs=3,types=['int','int','int'])
    p.wire(speech_state,speech_unpack)
    speech_on=p.obj('expr ($i1 == 7) && ($i2 != 0) && ($i3 > 0)',ins=3)
    for index in range(3):p.wire(speech_unpack,speech_on,so=index,di=index)
    speech_enabled[name]=speech_on
    selection=p.obj('pak 0 0',ins=2)
    p.wire(controls[name+'_model'],selection);p.wire(controls['engine'],selection,di=1)
    selected_values=p.obj('unpack i i',outs=2,types=['int','int']);p.wire(selection,selected_values)
    selected=p.obj('expr ($i1 == 7) && ($i2 == 1)',ins=2)
    p.wire(selected_values,selected);p.wire(selected_values,selected,so=1,di=1)
    h_clock=p.obj('qmetro 2',types=['bang'],varname='speech_h_clock_'+name);p.wire(selected,h_clock)
    morph_selection=p.obj('pak 0 0',ins=2)
    p.wire(speech_on,morph_selection);p.wire(selected,morph_selection,di=1)
    morph_values=p.obj('unpack i i',outs=2,types=['int','int']);p.wire(morph_selection,morph_values)
    morph_on=p.obj('expr $i1 && $i2',ins=2)
    p.wire(morph_values,morph_on);p.wire(morph_values,morph_on,so=1,di=1)
    morph_clock=p.obj('qmetro 2',types=['bang'],varname='speech_morph_clock_'+name);p.wire(morph_on,morph_clock)
    speech_clocks[name]={0:(h_clock,selected),2:(morph_clock,morph_on)}
    p.wire(p.unary('!- 1',speech_on),e,di=5)
    reset_morph=p.obj('sel 0');p.wire(speech_on,reset_morph);p.wire(reset_morph,controls[name+'_morph'])
    p.wire(p.obj('loadmess 0'),e,di=7)
    send_to(controls['decay'],'decay',e)
    # Continuous models sustain with the shared ADSR in Keys mode; physical/
    # percussion models keep their own excitation. Pulse excites all models.
    mode_model=p.obj('pak 0 0 0',ins=3)
    p.wire(seq.mode,mode_model)
    p.wire(controls[name+'_model'],mode_model,di=1)
    p.wire(controls[name+'_speech_words'],mode_model,di=2)
    unpack=p.obj('unpack i i i',outs=3,types=['int','int','int'])
    p.wire(mode_model,unpack)
    enabled=p.obj('expr ($i1 == 2) || (($i1 == 1) && (($i2 >= 11) || (($i2 == 7) && $i3)))',ins=3)
    p.wire(unpack,enabled)
    p.wire(unpack,enabled,so=1,di=1)
    p.wire(unpack,enabled,so=2,di=2)
    p.wire(enabled,e,di=6)

    # Native word speed/prosody and LPG colour are message parameters. Sample
    # their bounded global modulation only while this Plaits side has an
    # assigned live route; ordinary base edits are sent by the controller.
    target_ids={target['key']:target['id'] for target in gm.targets.values()}
    vocal_ids=[target_ids[name+'_'+suffix] for suffix in ['speech_speed','speech_prosody','lpg_colour']]
    route_flags=[]
    for route in range(1,MOTION_SPEC['route_count']+1):
        route_state=p.obj('pak 0 0. 0 0',ins=4)
        for inlet,key in enumerate([f'gm_route{route}_target',f'gm_route{route}_amount',f'gm_route{route}_enabled','gm_bypass']):
            p.wire(controls[key],route_state,di=inlet)
        route_values=p.obj('unpack i f i i',outs=4,types=['int','float','int','int']);p.wire(route_state,route_values)
        vocal_route_expression='expr ('+' || '.join('$i1 == '+str(ident) for ident in vocal_ids)+') && ($f2 != 0.) && ($i3 != 0) && ($i4 == 0)'
        flag=p.obj(vocal_route_expression,ins=4)
        for inlet in range(4):p.wire(route_values,flag,so=inlet,di=inlet)
        route_flags.append(flag)
    # Max expr accepts at most nine input variables. Reduce bounded groups
    # instead of creating an invalid sixteen-inlet expression.
    def any_flags(items):
        if len(items)>8:return any_flags([any_flags(items[start:start+8]) for start in range(0,len(items),8)])
        count=len(items)
        flags=p.obj('pak '+' '.join(['0']*count),ins=count)
        for inlet,flag in enumerate(items):p.wire(flag,flags,di=inlet)
        values=p.obj('unpack '+' '.join(['i']*count),outs=count,types=['int']*count);p.wire(flags,values)
        result=p.obj('expr '+' || '.join('$i'+str(index) for index in range(1,count+1)),ins=count)
        for inlet in range(count):p.wire(values,result,so=inlet,di=inlet)
        return result
    any_route=any_flags(route_flags)
    active_state=p.obj('pak 0 0',ins=2);p.wire(controls['engine'],active_state);p.wire(any_route,active_state,di=1)
    active_values=p.obj('unpack i i',outs=2,types=['int','int']);p.wire(active_state,active_values)
    mod_active=p.obj('expr ($i1 == 1) && $i2',ins=2)
    p.wire(active_values,mod_active);p.wire(active_values,mod_active,so=1,di=1)
    send_to(mod_active,'plaits_speech_mod_active '+name,ctrl)
    mod_clock=p.obj('qmetro 2',types=['bang'],varname='speech_mod_clock_'+name);p.wire(mod_active,mod_clock)
    tick=p.obj('t b b b',outs=3,types=['bang']*3);p.wire(mod_clock,tick)
    values=p.obj('pack 0. 0. 0.',ins=3)
    for inlet,(suffix,initial) in enumerate([('speech_speed',0.),('speech_prosody',0.),('lpg_colour',.5)]):
        effective=gm.control(name+'_'+suffix,initial)
        sample=p.obj('snapshot~',ins=2,types=['float'],varname='speech_mod_snapshot_'+name+'_'+suffix)
        p.wire(effective,sample);p.wire(tick,sample,so=inlet);p.wire(sample,values,di=inlet)
    send_to(values,'plaits_speech_mod '+name,ctrl)

# vb.mi.plts~ pitch SIGNAL is a semitone offset, not a voltage. With note 0
# the absolute MIDI-note signal is the played pitch. B's musical offsets stay.
p.wire(selected_note,engines['a'],di=1)
b_interval=gm.control('interval',SPEC['defaults']['interval'],5)
b_cents=p.unary('*~ 0.01',gm.control('detune',SPEC['defaults']['detune'],5))
b_pitch=p.binary('+~',selected_note,p.binary('+~',b_interval,b_cents))
p.wire(b_pitch,engines['b'],di=1)

# Threshold the resampled gate BEFORE detecting its edge, preventing ringing
# and interpolation samples from creating repeated Plaits excitation pulses.
threshold=p.obj('>~ 0.5',ins=2,types=['signal'])
p.wire(core_out[6],threshold)
gate_delta=p.unary('delta~',threshold)
edge=p.obj('>~ 0.',ins=2,types=['signal'])
p.wire(gate_delta,edge)
pulse_on=p.obj('== 2',ins=2)
p.wire(seq.mode,pulse_on)
pulse_mul=p.obj('*~ 0.',ins=2,types=['signal'])
p.wire(edge,pulse_mul)
p.wire(pulse_on,pulse_mul,di=1)
# A manual hit also resets the core Pulse clock. Its returned gate edge arrives
# after resampling, so suppress that second clock event for 10 ms. Separate
# manual events retain priority and are not subject to the clock holdoff.
trigger=p.obj('gen~ legacy_trigger',ins=2,types=['signal'],varname='legacy_trigger')
p.wire(selected_trigger,trigger)
p.wire(pulse_mul,trigger,di=1)
# Core consumes these LFOs and supplies Pulse gates. Convert its conditioned
# reset event to a control bang so there is no circular MSP signal dependency.
global_trigger_edge=p.obj('edge~',outs=2,types=['bang','bang'],varname='global_trigger_edge')
global_trigger_click=p.obj('click~',types=['signal'],varname='global_trigger_click')
p.wire(trigger,global_trigger_edge);p.wire(global_trigger_edge,global_trigger_click);p.wire(global_trigger_click,gm.gen)
# Gate edges cross the scheduler boundary before returning to the global source
# generator. A direct signal return would form an MSP loop through Core routes.
global_gate_edge=p.obj('edge~',outs=2,types=['bang','bang'],varname='global_gate_edge')
global_gate=p.obj('sig~ 0.',types=['signal'],varname='global_envelope_gate')
p.wire(core_out[6],global_gate_edge)
for outlet_index,value in [(0,'1'),(1,'0')]:
    message=p.msg(value);p.wire(global_gate_edge,message,so=outlet_index);p.wire(message,global_gate)
p.wire(global_gate,gm.gen,di=1)
for e in engines.values(): p.wire(trigger,e,di=6)

warps=p.obj('vb.mi.wrps~',ins=6,outs=2,types=['signal','signal'],varname='warps')
for text in ['pre_gain 4','osc_shape 0','level1 0.6','level2 0.6','easteregg 0','bypass 0']:
    p.wire(p.obj('loadmess '+text),warps)
for key,message in [('algorithm','algo'),('shape_timbre','timbre'),('drive_a','level1'),('drive_b','level2')]:
    send_to(controls[key],message,warps)
for key,message in [('warps_pre_gain','pre_gain'),('warps_carrier','osc_shape'),('warps_carrier_hz','freq')]:
    send_to(controls[key],message,warps)
# Warps algorithm and shape CVs are additive normalized offsets. Its drive
# inputs use different patched/multiplicative semantics and stay on their pots.
p.wire(gm.normalized('algorithm'),warps,di=4)
p.wire(gm.normalized('shape_timbre'),warps,di=5)
anchor=p.obj('sel 7',outs=2,types=['bang',''])
p.wire(shape_anchor,anchor)
p.wire(anchor,controls['algorithm'],so=1)

for name in ['a','b']:
    rate=p.smooth(controls[name+'_rate'],0.1)
    lfo=p.obj('cycle~',ins=2,types=['signal'])
    p.wire(rate,lfo)
    motion=p.binary('*~',lfo,p.smooth(controls[name+'_depth'],0.))
    for target,inlet in [(0,3),(1,4),(2,5)]:
        eq=p.obj('== '+str(target),ins=2)
        p.wire(controls[name+'_target'],eq)
        routed=p.binary('*~',motion,p.smooth(eq,0.))
        # Each of the two hardware gestures is additive to this LFO. Target
        # IDs 8..13 address one Plaits instance; 14..16 address both.
        destination=8+(0 if name=='a' else 3)+target
        both=14+target
        contributions=[routed]
        for g in range(2):
            match=p.obj(f'expr ($i1 == {destination}) || ($i1 == {both})')
            p.wire(flux_target_route,match,so=g)
            contributions.append(p.binary('*~',flux_out[4+g],p.smooth(match,0.,10)))
        combined=p.binary('+~',p.binary('+~',contributions[0],contributions[1]),contributions[2])
        combined=p.binary('+~',combined,gm.delta(name+'_'+['harmonics','timbre','morph'][target]))
        p.wire(combined,engines[name],di=inlet)
        if target in [0,2]:
            effective=p.unary('clip~ 0. 1.',p.binary('+~',combined,p.smooth(controls[name+'_'+['harmonics','timbre','morph'][target]],0.,0)))
            # No self-running snapshot timer: inactive engines create no
            # high-frequency JS callbacks. Only the selected Speech voice
            # clocks H, and only advanced triggered Speech clocks Morph.
            sample=p.obj('snapshot~',ins=2,types=['float'],varname='speech_snapshot_'+name+'_'+str(target))
            p.wire(effective,sample)
            clock,active=speech_clocks[name][target]
            p.wire(clock,sample)
            changed=p.obj('t b',types=['bang'])
            for key in [name+'_'+['harmonics','timbre','morph'][target],name+'_model','engine','mode',name+'_speech_words']:
                p.wire(controls[key],changed)
            changed_gate=p.obj('gate 1',ins=2)
            p.wire(active,changed_gate);p.wire(changed,changed_gate,di=1);p.wire(changed_gate,sample)
            if target==0:send_to(sample,'plaits_harmonics '+name,ctrl)
            else:send_to(sample,'plaits_morph '+name,ctrl)

sources={}
for name in ['a','b']:
    main=signal_out(engines[name],0)
    aux=signal_out(engines[name],1)
    sources[name]=xfade(main,aux,gm.control(name+'_aux',0.))
p.wire(sources['a'],warps)
# Source A/B buffers are owned by the existing editor. These readers share the
# buffers without changing source imports, recording or the Expanded method.
mod_selector=p.obj('selector~ 5 1',ins=6,types=['signal'],varname='warps_mod_selector')
p.wire(p.unary('+ 1',controls['warps_mod_source']),mod_selector)
p.wire(sources['b'],mod_selector,di=1)
for index,side in enumerate(['A','B'],2):
    player=p.obj('groove~ #0-source'+side+' 1 @loop 1',ins=3,outs=2,types=['signal','signal'],varname='warps_audio_'+side.lower())
    p.wire(p.obj('sig~ 1.',types=['signal']),player)
    p.wire(p.obj('loadmess startloop'),player)
    p.wire(player,mod_selector,di=index)
live=p.obj('adc~ 1 2',outs=2,types=['signal','signal'],varname='warps_live_input')
p.wire(live,mod_selector,di=4);p.wire(live,mod_selector,so=1,di=5)
p.wire(mod_selector,warps,di=1)

balance=gm.control('balance',0.5)
dry_a=p.binary('*~',sources['a'],p.unary('!-~ 1.',balance))
dry_b=p.binary('*~',sources['b'],balance)
width=gm.control('width',0.55)
near=p.unary('sqrt~',p.unary('clip~ 0. 1.',p.unary('*~ 0.5',p.unary('+~ 1.',width))))
far=p.unary('sqrt~',p.unary('clip~ 0. 1.',p.unary('*~ 0.5',p.unary('!-~ 1.',width))))
dry_l=p.binary('+~',p.binary('*~',dry_a,near),p.binary('*~',dry_b,far))
dry_r=p.binary('+~',p.binary('*~',dry_a,far),p.binary('*~',dry_b,near))
dry_l=p.unary('delay~ 128 59',dry_l)
dry_r=p.unary('delay~ 128 59',dry_r)
wet=gm.control('wet',0.65)
warps_scaled=p.unary('*~ 0.70710678',warps)
legacy_l=xfade(dry_l,warps_scaled,wet)
legacy_r=xfade(dry_r,warps_scaled,wet)
legacy_l=p.binary('*~',legacy_l,core_out[4])
legacy_r=p.binary('*~',legacy_r,core_out[4])

legacy_selected=p.obj('== 1',ins=2); p.wire(controls['engine'],legacy_selected)
engine_mix=p.smooth(legacy_selected,0.,25)
mix_l=xfade(core_out[0],legacy_l,engine_mix)
mix_r=xfade(core_out[1],legacy_r,engine_mix)

audition_runtime=p.obj('r #0-frame-audition-runtime',ins=0,varname='frame_audition_runtime')
audition_signal=p.smooth(audition_runtime,0.,8)
expanded_hz=xfade(selected_hz,base_selected_hz,audition_signal)
expanded=p.obj('Expanded_Oscillators_v061 #0',ins=6+len(MOTION_SOURCES),outs=6,types=['signal']*6,varname='expanded_engine')
expanded_out=[signal_out(expanded,i) for i in range(6)]
for i,source in enumerate([expanded_hz,trigger,flux_out[4],flux_out[5]]): p.wire(source,expanded,di=i)
for i,source in enumerate(MOTION_SOURCES):p.wire(gm.outputs[source['value_output']],expanded,di=4+i)
for i,lane in enumerate(gm.sequencer_lanes):p.wire(lane,expanded,di=4+len(MOTION_SOURCES)+i)
expanded_send=p.obj('s #0-expanded-params',outs=0)
for key in SPEC['expanded_parameters']: send_to(controls[key],key,expanded_send)
for key in ['seq_lane1_target','seq_lane1_amount','seq_lane2_target','seq_lane2_amount']:send_to(controls[key],key,expanded_send)
for key in SPEC['global_parameters']:
    if key.startswith('gm_route') or key=='gm_bypass':send_to(controls[key],key,expanded_send)
expanded_edits=p.obj('r #0-expanded-edit',ins=0); send_to(expanded_edits,'expanded_edit',ctrl)
expanded_commands=p.obj('r #0-expanded-host-command',ins=0); send_to(expanded_commands,'expanded_command',ctrl)
material_edits=p.obj('r #0-expanded-ui',ins=0); send_to(material_edits,'material_param',ctrl)
material_ready=p.obj('r #0-material-ready',ins=0); send_to(material_ready,'materials_changed',ctrl)
material_transport=p.obj('r #0-material-transport',ins=0,varname='material_transport_receive'); p.wire(material_transport,ctrl)
expanded_mute=p.obj('r #0-expanded-mute',ins=0)
send_to(expanded_mute,'material_mute',ctrl)
# Select the requested editor and source before bringing its existing window forward.
editor_request=p.obj('r #0-expanded-editor',ins=0,varname='editor_request')
editor_order=p.obj('t b l',outs=2,types=['bang','list'],varname='editor_open_order')
p.wire(editor_request,editor_order)
editor_send=p.obj('s #0-expanded-editor-command',outs=0)
send_to(editor_order,'open_editor',editor_send,outlet=1)
expanded_open=p.msg('open'); expanded_pcontrol=p.obj('pcontrol')
p.wire(editor_order,expanded_open); p.wire(expanded_open,expanded_pcontrol); p.wire(expanded_pcontrol,expanded)
expanded_on=p.obj('== 2',ins=2); p.wire(controls['engine'],expanded_on)
expanded_selection=p.obj('pak 0 0',ins=2)
p.wire(expanded_on,expanded_selection);p.wire(audition_runtime,expanded_selection,di=1)
expanded_selected=p.obj('maximum 0',ins=2);p.wire(expanded_selection,expanded_selected)
expanded_weight=p.smooth(expanded_selected,0.,25)
expanded_amp=xfade(core_out[4],unity,audition_signal)
expanded_l=p.binary('*~',expanded_out[0],expanded_amp)
expanded_r=p.binary('*~',expanded_out[1],expanded_amp)
mix_l=xfade(mix_l,expanded_l,expanded_weight)
mix_r=xfade(mix_r,expanded_r,expanded_weight)
listening_expression=xfade(expression,unity,audition_signal)
mix_l=p.binary('*~',mix_l,listening_expression)
mix_r=p.binary('*~',mix_r,listening_expression)

# Global master, sound-change duck, and explicit output guard.
db=p.obj('dbtoa')
p.wire(master,db)
gain=p.smooth(db,0.12589254,30)
run=p.smooth(accepted_play,0.,35)
duck=p.smooth(ctrl,1.,15)
total=p.binary('*~',p.binary('*~',gain,run),duck)
preclip_l=p.binary('*~',mix_l,total)
preclip_r=p.binary('*~',mix_r,total)
out_l=p.unary('clip~ -0.98 0.98',preclip_l)
out_r=p.unary('clip~ -0.98 0.98',preclip_r)
dac=p.obj('dac~ 1 2',ins=2,outs=0,varname='audio_out')
p.wire(out_l,dac)
p.wire(out_r,dac,di=1)
on=p.obj('sel 1',outs=2,types=['bang',''])
p.wire(accepted_play,on)
start_dsp=p.msg('start')
p.wire(on,start_dsp)
p.wire(start_dsp,dac)
open_audio=p.msg('open')
p.wire(settings,open_audio)
p.wire(open_audio,dac)

mono=p.unary('*~ 0.5',p.binary('+~',mix_l,mix_r))
diag_a=xfade(core_out[2],sources['a'],engine_mix)
diag_b=xfade(core_out[3],sources['b'],engine_mix)
diag_a=xfade(diag_a,expanded_out[2],expanded_weight)
diag_b=xfade(diag_b,expanded_out[3],expanded_weight)
monitor=p.obj('Monitor #0',ins=8,outs=0,varname='monitor')
for i,source in enumerate([out_l,out_r,preclip_l,preclip_r,diag_a,diag_b,
                           p.binary('*~',expanded_out[4],expanded_weight),
                           p.binary('*~',expanded_out[5],expanded_weight)]): p.wire(source,monitor,di=i)
monitor_request=p.obj('r #0-monitor-open',ins=0)
monitor_open=p.msg('open'); monitor_control=p.obj('pcontrol')
p.wire(monitor_request,monitor_open); p.wire(monitor_open,monitor_control); p.wire(monitor_control,monitor)
p.wire(out_l,monitor_strip);p.wire(out_r,monitor_strip,di=1)
expected=p.obj('snapshot~ 50',types=['float']); p.wire(selected_hz,expected)
expected_send=p.obj('s #0-monitor-expected',outs=0); p.wire(expected,expected_send)
selector=p.obj('selector~ 6 1',ins=7,types=['signal'])
view_plus=p.obj('+ 1',ins=2)
p.wire(view,view_plus)
p.wire(view_plus,selector)
amp_with_expression=p.binary('*~',core_out[4],expression)
for i,src in enumerate([mono,diag_a,diag_b,warps,amp_with_expression,core_out[5]],1): p.wire(src,selector,di=i)
p.wire(selector,scope)
p.wire(selector,spectrum)

# File dialogs and explicit initialization order.
send_to(factory,'factory_select',ctrl)
save_dialog=p.obj('savedialog',outs=2,types=['','bang'])
load_dialog=p.obj('opendialog',outs=2,types=['','bang'])
p.wire(save,save_dialog)
p.wire(load,load_dialog)
send_to(save_dialog,'save_to',ctrl)
send_to(load_dialog,'load_from',ctrl)
status_set=p.obj('prepend set')
p.wire(ctrl,status_set,so=1)
p.wire(status_set,status)
loadbang=p.obj('loadbang')
defer=p.obj('deferlow')
wait=p.obj('delay 80',ins=2)
order=p.obj('t b b b b b b',outs=6,types=['bang']*6)
p.wire(loadbang,defer)
p.wire(defer,wait)
p.wire(wait,order)
for i in range(5):
    reg=p.msg('register_page '+str(i)+' '+' '.join(pages[i]))
    p.wire(order,reg,so=5-i)
    p.wire(reg,ctrl)
initialize=p.msg('init '+str(SPEC['startup_factory']))
p.wire(order,initialize)
p.wire(initialize,ctrl)

# Add the browser backdrop after existing objects so stable control IDs stay
# unchanged. The background flag keeps it behind its label and menu.
p.panel(20,72,368,54,varname='factory_browser_panel')
factory_panel=p.boxes[-1]['box']
factory_panel.update(bordercolor=ACCENT,bgcolor=[0.13,0.18,0.10,1.0])

# Keep canonical objects and patch cords, while placing all engine families in
# the same left-source / centre-interaction / right-source geography.
def place(name, x=None, y=None, w=None, h=None):
    box=next((entry['box'] for entry in p.boxes if entry['box'].get('varname')==name),None)
    if not box:return
    for field in ['patching_rect','presentation_rect']:
        if field not in box:continue
        for index,value in enumerate([x,y,w,h]):
            if value is not None:box[field][index]=float(value)
for page in [0,2]:
    for name in pages[page]:
        box=next(entry['box'] for entry in p.boxes if entry['box'].get('varname')==name)
        x,y,w,h=box['presentation_rect']
        if x>=780:place(name,x=x-320)
        elif x>=400:place(name,x=x+500)
        if page==0 and y>=486 and x<780:place(name,y=y+74)
place('core_shared_panel',x=20,y=560,w=1240,h=62)
# The shared core strip's explanation follows its controls, not source B.
for name in pages[0]:
    box=next(entry['box'] for entry in p.boxes if entry['box'].get('varname')==name)
    if box.get('maxclass')=='comment' and box.get('text','').startswith('Shared by A + B'):
        place(name,x=440,y=568,w=780,h=42)
for name,x,w in [('tab_core',268,130),('tab_plaits',410,148),('tab_expanded',570,124),('global_motion_button',706,156)]:place(name,x=x,y=160,w=w)
place('engine_context',y=194,w=1236)
place('tab_motion',x=1022,y=160,w=238,h=32)
place('expanded_performance',y=208)
place('capture_a',x=648,y=126,w=116,h=24)
place('capture_b',x=776,y=126,w=116,h=24)
place('scene_morph',x=434,y=738,w=84,h=58)
place('transport_status',x=928,y=56,w=332,h=18)
place('pulse_rate_note',x=1084,y=132,w=176,h=14)
for entry in p.boxes:
    box=entry['box']
    if box.get('maxclass')=='comment' and box.get('text','').startswith('Store two sounds.'):
        box['text']='Scene A/B · morph below'
        for field in ['patching_rect','presentation_rect']:box[field]=[918.,128.,156.,22.]
    if box.get('presentation') and box.get('presentation_rect',[0,0])[1]>=744 and box.get('varname') not in ['amplitude_curve'] and not box.get('varname','').startswith('panel_lfo_'):
        # Leave room for the envelope shape and global source overview.
        for field in ['patching_rect','presentation_rect']:box[field][1]+=62
factory_box.update(bgcolor=[.20,.15,.09,1.],bgfillcolor=[.20,.15,.09,1.])
factory_panel.update(bgcolor=[.20,.15,.09,1.])

# One compact sound/transport strip and one navigation strip. Source controls
# keep their native sizes; the recovered height comes from repeated headers.
for entry in p.boxes:
    box=entry['box']
    if not box.get('presentation'):continue
    if box['presentation_rect'][1]>=194:
        for field in ['patching_rect','presentation_rect']:box[field][1]-=56
    text=box.get('text','')
    if box.get('maxclass')=='comment' and text=='COMPLEX DUAL OSCILLATOR':
        for field in ['patching_rect','presentation_rect']:box[field]=[20.,6.,368.,32.]
        box['fontsize']=22
    elif box.get('maxclass')=='comment' and text.startswith('A + B · sound shaping'):
        box['text']='A/B pair · v'+SPEC['version']
        for field in ['patching_rect','presentation_rect']:box[field]=[20.,128.,220.,18.]
        box['fontsize']=10
    elif box.get('maxclass')=='comment' and text in ['PLAY MODE','NOTE','PULSE HZ']:
        x={'PLAY MODE':576,'NOTE':728,'PULSE HZ':910}[text]
        for field in ['patching_rect','presentation_rect']:box[field]=[float(x),44.,130. if text=='PLAY MODE' else 78.,12.]
    elif box.get('maxclass')=='comment' and text=='Scene A/B · morph below':
        # Scene captures and the labelled morph dial already state this scope.
        box['presentation']=0
place('factory_browser_panel',x=394,y=1,w=412,h=43)
place('factory_browser_label',x=400,y=1,w=400,h=12)
next(e['box'] for e in p.boxes if e['box'].get('varname')=='factory_browser_label')['fontsize']=9
place('factory',x=400,y=15,w=400,h=26)
for name,x,w in [('play',812,110),('hit_button',934,80),('audio_settings',1026,132),('panic_button',1170,90)]:place(name,x=x,y=10,w=w,h=30)
for name,x,w in [('save_button',20,100),('load_button',132,100),('sound_undo',244,100),('sound_redo',356,68),('auto_play',436,118),('gate',810,88),('flux_settings_button',1002,124)]:place(name,x=x,y=58,w=w,h=28)
place('mode',x=576,y=60,w=140,h=26)
place('note',x=728,y=60,w=70,h=26)
place('pulse_rate',x=910,y=60,w=80,h=26)
place('performance_source',x=1002,y=44,w=258,h=12)
place('transport_status',x=1138,y=60,w=122,h=26)
for name,x,w in [('panel_view_button',20,88),('perform_view_button',120,96),('tab_core',244,112),('tab_plaits',368,132),('tab_expanded',512,112),('global_motion_button',636,144),('sequence_button',792,120),('tab_motion',924,146),('capture_a',1082,80),('capture_b',1174,86)]:place(name,x=x,y=94,w=w,h=28)
for name,text in [('capture_a','STORE A'),('capture_b','STORE B'),('tab_motion','CORE MOTION')]:
    box=next(e['box'] for e in p.boxes if e['box'].get('varname')==name);box.update(text=text,texton=text)
for name in ['panel_view_button','perform_view_button']:
    box=next(e['box'] for e in p.boxes if e['box'].get('varname')==name)
    box.update(active=1,fontface=1,fontsize=12,activebgoncolor=ACCENT,activetextoncolor=BG,bordercolor=ACCENT)
place('engine_context',x=252,y=128,w=540,h=18)
place('pulse_rate_note',x=806,y=128,w=126,h=18)
place('sound_history_status',x=944,y=128,w=316,h=18)
for entry in p.boxes:
    box=entry['box']
    if not box.get('presentation'):continue
    name=box.get('varname','');text=box.get('text','')
    if name=='view' or box.get('maxclass')=='comment' and text in ['WAVEFORM','SPECTRUM'] and box['presentation_rect'][1]>=700:
        for field in ['patching_rect','presentation_rect']:box[field][1]-=6
    if name in ['scope','spectrum']:
        for field in ['patching_rect','presentation_rect']:box[field][1]-=8
    if name=='status' or box.get('maxclass')=='comment' and text.startswith('Plaits / Warps:'):
        for field in ['patching_rect','presentation_rect']:box[field][1]-=12
    if box.get('maxclass')=='comment' and text.startswith('v'+SPEC['version']+' ·'):
        box['text']='v'+SPEC['version']+' · 30 sounds · Panel + Perform · 16 steps / 2 mod lanes · all material editors and workspace recovery retained'
        for field in ['patching_rect','presentation_rect']:box[field][1]-=10

panel_ready=p.obj('loadmess init');p.wire(panel_ready,panel_ui)

for entry in p.boxes:
    if entry['box']['maxclass']=='textbutton':
        entry['box']['usetextovercolor']=0

patcher=dict(fileversion=1,appversion=dict(major=8,minor=6,revision=5,architecture='x64',modernui=1),
             classnamespace='box',rect=[40.,40.,1280.,900.],openinpresentation=1,
             default_fontsize=12.,default_fontface=0,default_fontname='Arial',
             gridonopen=0,gridsize=[15.,15.],gridsnaponopen=0,
             bgcolor=BG,editing_bgcolor=BG,locked_bgcolor=BG,
             enablehscroll=0,enablevscroll=1,boxes=p.boxes,lines=p.lines,
             dependency_cache=[{'name':'oscillator_presets.js','bootpath':'.','type':'TEXT','implicit':1},
                               {'name':'complex_voice.maxpat','bootpath':'.','type':'JSON','implicit':1},
                               {'name':'coupled_core.gendsp','bootpath':'.','type':'gDSP','implicit':1},
                               {'name':'legacy_trigger.gendsp','bootpath':'.','type':'gDSP','implicit':1},
                               {'name':'sequencer_core.gendsp','bootpath':'.','type':'gDSP','implicit':1},
                               {'name':'FLUX_ES8.maxpat','bootpath':'.','type':'JSON','implicit':1},
                               {'name':'Expanded_Oscillators_v061.maxpat','bootpath':'.','type':'JSON','implicit':1},
                               {'name':'Expanded_Performance.maxpat','bootpath':'.','type':'JSON','implicit':1},
                               {'name':'Monitor.maxpat','bootpath':'.','type':'JSON','implicit':1},
                               {'name':'Monitor_Strip.maxpat','bootpath':'.','type':'JSON','implicit':1},
                               {'name':'vb.mi.plts~.mxo','type':'iLaX'},
                               {'name':'vb.mi.wrps~.mxo','type':'iLaX'}],autosave=0)
patcher['dependency_cache'] += [{'name':name,'bootpath':'.','type':'TEXT' if name.endswith(('.js','.cjs')) else 'JSON','implicit':1}
    for name in ['save_bundle_node.js','save_bundle_store.cjs','workspace_paths.cjs',
                 'workspace_recovery.js','frame_audition.js','global_motion_indicators.js',
                 'global_motion_range.js','global_motion_badge.js','Global_Motion.maxpat',
                 'speech_catalog.js','Speech_Phrases.maxpat','speech_phrase_ui.js',
                 'Synth_Perform.maxpat','synth_perform_ui.js','synth_panel_ui.js',
                 'synth_visual.js','Sequence_Editor.maxpat','sequence_ui.js']]
build_indicator_script()
(ROOT/'Complex_Dual_Oscillator.maxpat').write_text(json.dumps({'patcher':patcher},indent=2)+'\n')
(ROOT/'synth_panel_ui.js').write_text('var panelMotionSpec='+json.dumps(MOTION_SPEC,separators=(',',':'))+';\n'+(ROOT/'source/synth_panel_ui.js').read_text())
(ROOT/'parameter_schema.json').write_text(json.dumps(dict(schema=SPEC['format'],model_count=16,
    controls=list(controls),excluded_from_presets=SPEC['excluded_from_presets'],
    hardware_settings='dual-oscillator-flux/1',
    external_inputs={'vb.mi.plts~':8,'vb.mi.wrps~':6,'poly~ complex_voice':8+len(MOTION_SOURCES),'FLUX_ES8':1,'Global_Motion':1,'Sequence_Editor':1},
    external_outputs={'vb.mi.plts~':3,'vb.mi.wrps~':2,'poly~ complex_voice':7},
    pages=pages,initial_page=3,startup_factory=SPEC['startup_factory'],
    common_amplitude_controls=['c_attack','c_decay','c_sustain','c_release']),indent=2)+'\n')
print(f'Built {len(p.boxes)} boxes, {len(p.lines)} patch cords, {len(controls)} sound parameters.')

# Base-rate event conditioner, kept as both editable text and a Gen patch.
trigger_code = '''// Input 1: manual/MIDI click. Input 2: returned Pulse gate edge.
// Manual events take priority; only clock edges have a 10 ms holdoff after one.
History h_manual(0);
History h_clock(0);
History h_clock_holdoff(0);
manual_high = in1 > 0.5;
clock_high = in2 > 0.5;
manual_event = manual_high && !h_manual;
clock_event = clock_high && !h_clock;
clock_holdoff = max(0, h_clock_holdoff - 1);
event = manual_event || (clock_event && clock_holdoff <= 0);
if (manual_event) {
    clock_holdoff = ceil(0.010 * samplerate);
}
out1 = event;
h_manual = manual_high;
h_clock = clock_high;
h_clock_holdoff = clock_holdoff;
'''
g = Patch()
gin_a = g.obj('in 1',ins=0,types=[''],rect=[30,30,60,22])
gin_b = g.obj('in 2',ins=0,types=[''],rect=[210,30,60,22])
gcode = g.box('codebox',[30,90,680,330],ins=2,outs=1,types=[''],code=trigger_code,
              fontname='Menlo',fontsize=11)
gout = g.obj('out 1',outs=0,rect=[30,450,60,22])
g.wire(gin_a,gcode)
g.wire(gin_b,gcode,di=1)
g.wire(gcode,gout)
(ROOT/'legacy_trigger.genexpr').write_text(trigger_code)
(ROOT/'legacy_trigger.gendsp').write_text(json.dumps({'patcher':dict(
    fileversion=1,appversion=patcher['appversion'],classnamespace='dsp.gen',
    rect=[0,0,760,510],boxes=g.boxes,lines=g.lines)},indent=2)+'\n')
