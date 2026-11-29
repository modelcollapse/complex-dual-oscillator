"""Native UI-only performance surface; all sound state belongs to the host."""
from pathlib import Path
import json
from patch_build import Patch, BG, PANEL, FG, MUTED, ACCENT, EDGE
ROOT=Path(__file__).resolve().parents[1]
SPEC=json.loads((ROOT/'instrument_spec.json').read_text())
EXP=json.loads((ROOT/'source/expanded_schema.json').read_text())
MODELS=json.loads((ROOT/'source/plaits_models.json').read_text())['models']
MOTION=json.loads((ROOT/'source/global_motion_spec.json').read_text())
p=Patch()
ui=p.obj('js synth_perform_ui.js #1',outs=0,varname='synth_perform_ui')
def send(source,command):
    q=p.obj('prepend '+command);p.wire(source,q);p.wire(q,ui)
def button(text,command,x,y,w,name):
    q=p.button(text,x,y,w,name);m=p.msg(command);p.wire(q,m);p.wire(m,ui);return q
def knob(group,index,x,y,width=112):
    name='perform_'+group+'_'+str(index)
    q=p.dial(name,'',x,y,0,1,.5,1,width,76)
    p.boxes[-1]['box'].update(showname=0,shownumber=0)
    send(q,'knob '+group+' '+str(index))
    p.label('',x-3,y-22,width+6,20,11,FG,varname=name+'_label',textjustification=1)
    n=p.box('flonum',[x+8,y+78,width-16,24],ins=1,outs=2,types=['float','bang'],ui=True,varname=name+'_value',format=6,parameter_enable=0,fontsize=12,bgcolor=BG,textcolor=ACCENT)
    send(n,'value '+group+' '+str(index))
    return q
for side,x in [('a',0),('b',842)]:
    p.panel(x,0,398,440,varname='perform_source_'+side)
    p.label('SOURCE '+side.upper(),x+16,12,366,27,18,ACCENT)
    model=p.menu('perform_model_'+side,EXP['modes'],x+16,46,366);send(model,'model '+side)
    p.label('Accepted host values · direct entry below each dial',x+16,82,366,18,10,MUTED,varname='perform_material_'+side)
    for i in range(6):knob(side,i,x+18+(i%3)*122,130+(i//3)*130,112)
    p.label('',x+16,372,366,18,10,MUTED,varname='perform_motion_'+side)
    button('FULL CONTROLS','command panel',x+16,395,170,'perform_panel_'+side)
    button('SOURCE EDITOR','edit '+side,x+202,395,180,'perform_editor_'+side)
p.panel(410,0,420,440,varname='perform_interaction_panel')
p.label('INTERACTION',426,12,388,27,18,ACCENT)
p.label('A → interaction ← B → amplitude → output',426,50,388,22,11,MUTED)
p.label('The engine family belongs to the A/B pair.',426,76,388,20,11,MUTED,varname='perform_pair_note')
for i in range(4):knob('mix',i,454+(i%2)*178,136+(i//2)*130,132)
p.label('',426,372,388,18,10,MUTED,varname='perform_motion_mix')
button('SEQUENCE','command sequence',426,395,180,'perform_sequence')
button('GLOBAL MOTION','command motion',618,395,196,'perform_motion')
receive=p.obj('r #1-panel-state',ins=0,varname='perform_accepted_state');p.wire(receive,ui)
material_receive=p.obj('r #1-expanded-performance-context',ins=0,varname='perform_material_context');p.wire(material_receive,ui)
sequence_receive=p.obj('r #1-sequencer-ui',ins=0,varname='perform_sequence_context')
sequence_route=p.obj('route state',outs=2);p.wire(sequence_receive,sequence_route);send(sequence_route,'sequence_state')
ready=p.obj('loadmess init');p.wire(ready,ui)
doc=dict(fileversion=1,appversion=dict(major=8,minor=6,revision=5,architecture='x64',modernui=1),classnamespace='box',rect=[0.,0.,1240.,440.],openinpresentation=1,bgcolor=BG,default_fontname='Arial',default_fontsize=11.,enablehscroll=0,enablevscroll=0,boxes=p.boxes,lines=p.lines,autosave=0,dependency_cache=[dict(name='synth_perform_ui.js',type='TEXT',implicit=1)])
(ROOT/'Synth_Perform.maxpat').write_text(json.dumps({'patcher':doc},indent=2)+'\n')
header='autowatch=1;inlets=1;outlets=0;\nvar panelSpec='+json.dumps(SPEC,separators=(',',':'))+';\nvar expandedSpec='+json.dumps(EXP,separators=(',',':'))+';\nvar panelModels='+json.dumps(MODELS,separators=(',',':'))+';\nvar panelMotionSpec='+json.dumps(MOTION,separators=(',',':'))+';\n'
header+='function performTargetState(target){var contexts=state,motionSpec=panelMotionSpec;\n'+(ROOT/'source/global_motion_context.js').read_text()+'\nreturn motionTargetState(target);}\n'
(ROOT/'synth_perform_ui.js').write_text(header+(ROOT/'source/expanded_context_helpers.js').read_text()+'\n'+(ROOT/'source/synth_perform_ui_body.js').read_text())
(ROOT/'synth_visual.js').write_text((ROOT/'source/synth_visual.js').read_text())
print('Built native Perform: 16 accepted-state rotary proxies; no DSP.')
