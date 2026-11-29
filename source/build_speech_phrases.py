"""Build the fixed-vocabulary phrase editor; the parent owns playback/state."""
from pathlib import Path
import json
from patch_build import Patch, BG, PANEL, FG, MUTED, ACCENT, EDGE

ROOT=Path(__file__).resolve().parents[1]
catalog=json.loads((ROOT/'source/speech_catalog.json').read_text())
p=Patch()
ui=p.obj('js speech_phrase_ui.js #1',outs=0,varname='speech_phrase_ui')

def send(obj,command):
    q=p.obj('prepend '+command);p.wire(obj,q);p.wire(q,ui)

def button(label,command,x,y,w,name):
    b=p.box('textbutton',[x,y,w,30],text=label,ins=1,outs=3,types=['','','int'],ui=True,
        varname=name,mode=0,outputmode=1,parameter_enable=0,usegradient=0,usetextovercolor=0,
        bgcolor=EDGE,bgoncolor=ACCENT,textcolor=FG,textoncolor=FG,rounded=6,fontsize=11)
    q=p.msg(command);p.wire(b,q);p.wire(q,ui);return b

p.label('SPEECH PHRASES',24,16,690,34,24,ACCENT)
p.label('Build phrases from the 92 Plaits words · up to 16 words · v0.10.0',24,54,720,20,11,MUTED)
p.panel(20,88,740,92)
p.label('TARGET',36,100,120,16,10,MUTED)
side=p.menu('phrase_side',['Plaits A','Plaits B'],36,123,120);send(side,'target')
p.label('EXTRA GAP ms',174,100,110,16,10,MUTED)
gap=p.box('flonum',[174,123,110,28],ins=1,outs=2,types=['float','bang'],ui=True,
    varname='phrase_gap',minimum=0,maximum=2000,parameter_enable=0,fontsize=13,bgcolor=PANEL,textcolor=FG)
send(gap,'gap')
loop=p.box('textbutton',[302,123,110,28],text='LOOP OFF',texton='LOOP ON',ins=1,outs=3,
    types=['','','int'],ui=True,varname='phrase_loop',mode=1,outputmode=1,parameter_enable=0,
    usegradient=0,usebgoncolor=1,usetextovercolor=0,bgcolor=EDGE,bgoncolor=ACCENT,textcolor=FG,textoncolor=BG,fontsize=11)
send(loop,'loop')
p.label('Playback uses the A+B mix and current Warps settings.',432,113,310,40,11,MUTED)
p.label('WRITE A PHRASE',24,198,220,18,11,ACCENT)
text=p.box('textedit',[24,224,732,64],ins=1,outs=3,types=['','int',''],ui=True,varname='phrase_text',
    text='Analog Filter',keymode=1,outputmode=1,lines=2,wordwrap=1,tabmode=1,parameter_enable=0,
    fontsize=15,bgcolor=PANEL,textcolor=FG,border=1,bordercolor=EDGE)
send(text,'draft')
key=p.msg('draft_key');p.wire(text,key,so=1);p.wire(key,ui)
p.label('Example: Analog Filter. A hyphen inserts a half-second pause. Other words are flagged.',24,296,732,22,10,MUTED)
bank=p.menu('phrase_insert_bank',[b['label'] for b in catalog['banks']],24,332,204);send(bank,'bank')
word=p.menu('phrase_insert_word',[w['label'] for w in catalog['banks'][0]['words']],242,332,208);send(word,'word')
button('ADD WORD','insert',466,332,130,'phrase_insert')
button('APPLY PHRASE','apply',610,332,146,'phrase_apply')
p.label('Applied: Analog Filter',24,376,732,26,12,FG,varname='phrase_applied')
button('PREPARE CLEAR WORDS','prepare',24,420,220,'phrase_prepare')
button('PLAY PHRASE','play',260,420,220,'phrase_play')
button('STOP MIX','stop',496,420,126,'phrase_stop')
button('HIT MIX','hit',638,420,118,'phrase_hit')
p.label('Prepare sets Keys / Word controls, a sustaining amp, and disables target Voice/Word motion.',24,462,732,32,10,MUTED)
p.label('Ready. Build a phrase from the 92 built-in words.',24,510,732,54,12,ACCENT,varname='phrase_status')
p.label('Your own spoken words can use recorded/imported audio in the Source Editor.',24,578,732,30,11,MUTED)
receive=p.obj('r #1-speech-phrase-state',ins=0);p.wire(receive,ui)
host_commands=p.box('inlet',ins=0,outs=1,varname='host_commands');p.wire(host_commands,ui)
query=p.obj('loadbang',ins=0,types=['bang']);q=p.msg('query');p.wire(query,q);p.wire(q,ui)
patcher=dict(fileversion=1,appversion=dict(major=8,minor=6,revision=5,architecture='x64',modernui=1),
    classnamespace='box',rect=[110,80,784,662],openinpresentation=1,default_fontsize=12,
    default_fontname='Arial',bgcolor=BG,editing_bgcolor=BG,boxes=p.boxes,lines=p.lines,
    dependency_cache=[{'name':'speech_phrase_ui.js','type':'TEXT','implicit':1}])
(ROOT/'Speech_Phrases.maxpat').write_text(json.dumps({'patcher':patcher},indent=2)+'\n')
metadata=[{'label':b['label'],'words':[w['label'] for w in b['words']]} for b in catalog['banks']]
header='/* Phrase-editor UI. Parent controller owns sound state and playback. */\nautowatch=1;inlets=1;outlets=0;\nvar phraseBanks='+json.dumps(metadata,separators=(',',':'))+';\n'
(ROOT/'speech_phrase_ui.js').write_text(header+(ROOT/'source/speech_phrase_ui_body.js').read_text())
print(json.dumps({'speech_phrase_controls':len(p.boxes),'audio_objects':0,'catalog_words':sum(len(b['words']) for b in metadata)}))
