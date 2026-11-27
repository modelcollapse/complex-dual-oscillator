#!/usr/bin/env python3
"""Deterministic UI-layout illustration from serialized Max patch data.

This does not execute Max or its UI renderer. It evaluates the delivered ES5
control scripts under small UI-only mocks to obtain visibility, labels, and
accepted values, then draws native-type approximations at the saved rectangles.
Audio displays are deliberately empty; no measured signal is invented.
"""
import argparse
import copy
import html
import json
import math
from pathlib import Path
import subprocess

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parents[1]
FONT_PATH = Path('/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf')
BG = [0.055, 0.065, 0.080, 1.0]
PANEL = [0.095, 0.110, 0.130, 1.0]
FG = [0.93, 0.95, 0.95, 1.0]
MUTED = [0.61, 0.67, 0.70, 1.0]
ACCENT = [0.73, 0.90, 0.43, 1.0]
EDGE = [0.22, 0.26, 0.29, 1.0]

NODE_STATE = r'''
const fs=require('fs'),path=require('path'),vm=require('vm');
const root=process.argv[1],override=JSON.parse(process.argv[2]);
const read=f=>JSON.parse(fs.readFileSync(path.join(root,f),'utf8'));
const spec=read('instrument_spec.json');
function environment(file,script,seed){
  const patch=read(file).patcher,objects={},tasks=[];
  let clock=0,context;
  for(const e of patch.boxes){
    const b=e.box;if(!b.varname)continue;
    const o={...JSON.parse(JSON.stringify(b)),value:Object.prototype.hasOwnProperty.call(seed,b.varname)?seed[b.varname]:0};
    o.message=function(kind,...args){
      if(kind==='set'||kind==='int'||kind==='float')this.value=args[0];
      else if(kind==='sendbox')this[args[0]]=args.length===2?args[1]:args.slice(1);
      else this[kind]=args.length===1?args[0]:args;
    };
    o.getvalueof=function(){return this.value;};objects[b.varname]=o;
  }
  class Task{
    constructor(fn,scope){this.fn=fn;this.scope=scope;this.valid=true;this.cancelled=false;}
    schedule(ms){this.at=clock+ms;this.cancelled=false;tasks.push(this);}
    cancel(){this.cancelled=true;}
    freepeer(){this.valid=false;}
  }
  context={jsarguments:[script,123],Math,JSON,Number,String,Array,Object,isFinite,Date,Task,
    arrayfromargs:a=>Array.prototype.slice.call(a),post(){},messnamed(){},
    outlet(index,value){if(index===1&&objects.status)objects.status.value=String(value);},
    patcher:{getnamed:name=>objects[name]||null}};
  vm.createContext(context);vm.runInContext(fs.readFileSync(path.join(root,script),'utf8'),context);
  return {patch,objects,c:context,flush(){let n=0;while(tasks.length){tasks.sort((a,b)=>a.at-b.at);const t=tasks.shift();if(!t.valid||t.cancelled)continue;if(++n>1000)throw Error('Task loop');clock=t.at;t.fn.call(t.scope);}}};
}
const main=environment('Complex_Dual_Oscillator.maxpat','oscillator_presets.js',spec.defaults);
for(const [page,names] of Object.entries(read('parameter_schema.json').pages))main.c.register_page(Number(page),...names);
main.c.init(spec.startup_factory===undefined?10:spec.startup_factory);main.flush();
for(const [key,value] of Object.entries(override))if(main.objects[key])main.objects[key].value=value;
main.c.refreshControlContext();
const values={};for(const key of Object.keys(spec.schema))values[key]=main.objects[key].value;
const perf=environment('Expanded_Performance.maxpat','performance_ui.js',{});perf.c.init();
for(const [key,value] of Object.entries(values))if(key.startsWith('x_'))perf.c.reflect(key,value);
function plain(objects){const result={};for(const [name,o]of Object.entries(objects)){result[name]={};for(const [k,v]of Object.entries(o))if(typeof v!=='function')result[name][k]=v;}return result;}
process.stdout.write(JSON.stringify({main:plain(main.objects),performance:plain(perf.objects),values}));
'''


def rgba(values):
    values = values if isinstance(values, (list, tuple)) else FG
    return tuple(max(0, min(255, round(float(v) * 255))) for v in values[:3])


def css(values):
    return '#%02x%02x%02x' % rgba(values)


class Renderer:
    def __init__(self, width, height):
        self.width, self.height = int(width), int(height)
        self.scale = 2
        self.image = Image.new('RGB', (self.width*self.scale, self.height*self.scale), rgba(BG))
        self.draw = ImageDraw.Draw(self.image)
        self.svg = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{width}" height="{height}" viewBox="0 0 {width} {height}">',
                    '<title>Complex Dual Oscillator v0.6.1 layout preview</title>',
                    '<desc>Illustration from serialized patch rectangles and controller state. Native Max rendering is not verified. Audio is stopped and displays contain no invented measurements.</desc>']
        self.fonts = {}
        self.clipped = []
        self.visible_counts = {}
        self.rectangle(0, 0, width, height, BG)

    def font(self, size):
        key = round(size*self.scale)
        if key not in self.fonts:
            self.fonts[key] = ImageFont.truetype(str(FONT_PATH), key)
        return self.fonts[key]

    def measure(self, text, size):
        return self.draw.textlength(str(text), font=self.font(size))/self.scale

    def rectangle(self, x, y, w, h, fill, stroke=None, radius=0):
        fill_color = css(fill)
        stroke_svg = f' stroke="{css(stroke)}" stroke-width="1"' if stroke else ''
        self.svg.append(f'<rect x="{x:g}" y="{y:g}" width="{w:g}" height="{h:g}" rx="{radius:g}" fill="{fill_color}"{stroke_svg}/>')
        coords = [round(v*self.scale) for v in (x, y, x+w, y+h)]
        self.draw.rounded_rectangle(coords, radius=round(radius*self.scale), fill=rgba(fill),
                                    outline=rgba(stroke) if stroke else None, width=self.scale)

    def line(self, points, color, width=1):
        xy = ' '.join(f'{x:g},{y:g}' for x,y in points)
        self.svg.append(f'<polyline points="{xy}" fill="none" stroke="{css(color)}" stroke-width="{width:g}"/>')
        self.draw.line([(round(x*self.scale), round(y*self.scale)) for x,y in points], fill=rgba(color), width=max(1,round(width*self.scale)))

    def circle(self, x, y, radius, fill, stroke=None):
        stroke_svg = f' stroke="{css(stroke)}" stroke-width="1"' if stroke else ''
        self.svg.append(f'<circle cx="{x:g}" cy="{y:g}" r="{radius:g}" fill="{css(fill)}"{stroke_svg}/>')
        self.draw.ellipse([round(v*self.scale) for v in (x-radius,y-radius,x+radius,y+radius)],
                          fill=rgba(fill),outline=rgba(stroke) if stroke else None,width=self.scale)

    def text_line(self, text, x, y, size, color=FG, anchor='start'):
        text = str(text)
        width = self.measure(text,size)
        px=x if anchor=='start' else x-width/2 if anchor=='middle' else x-width
        self.svg.append(f'<text x="{x:g}" y="{y:g}" font-family="DejaVu Sans, sans-serif" font-size="{size:g}" text-anchor="{anchor}" dominant-baseline="hanging" fill="{css(color)}">{html.escape(text)}</text>')
        self.draw.text((round(px*self.scale),round(y*self.scale)),text,font=self.font(size),fill=rgba(color),anchor='lt')

    def fit_line(self, text, width, size, name):
        if self.measure(text,size)<=width:return str(text)
        original=str(text);text=original
        while text and self.measure(text+'…',size)>width:text=text[:-1]
        self.clipped.append({'object':name,'text':original,'reason':'single-line text exceeds rectangle'})
        return text+'…'

    def text_box(self, text, x, y, w, h, size, color=FG, align=0, name=''):
        if text is None or str(text)=='':return
        lines=[]
        for paragraph in str(text).split('\n'):
            words=paragraph.split(' ');line=''
            for word in words:
                candidate=(line+' '+word).strip()
                if line and self.measure(candidate,size)>w:
                    lines.append(line);line=word
                else:line=candidate
            lines.append(line)
        line_height=size*1.19
        available=max(1,int((h+1)/line_height))
        if len(lines)>available:
            self.clipped.append({'object':name,'text':str(text),'reason':f'{len(lines)} lines need more than {h:g}px'})
            lines=lines[:available]
            lines[-1]=self.fit_line(lines[-1]+'…',w,size,name)
        for i,line in enumerate(lines):
            line=self.fit_line(line,w,size,name)
            self.text_line(line,x+w/2 if align==1 else x+w if align==2 else x,y+i*line_height,
                           size,color,'middle' if align==1 else 'end' if align==2 else 'start')

    def dial(self, b, x, y, w, h):
        attr=b.get('saved_attribute_attributes',{}).get('valueof',{})
        value=b.get('value',attr.get('parameter_initial',[0])[0]);value=float(value)
        name=b.get('varname',b['id']);size=float(b.get('fontsize',11))
        title=attr.get('parameter_shortname',name)
        on=b.get('active',1)!=0 and b.get('ignoreclick',0)!=1
        color=b.get('textcolor',FG) if on else [0.45,0.50,0.53,1]
        self.text_box(title,x,y,w,14,size,color,1,name)
        radius=12 if h<=56 else 15
        cy=y+15+radius;cx=x+w/2
        self.circle(cx,cy,radius,PANEL,b.get('activedialcolor',EDGE))
        lo=float(attr.get('parameter_mmin',0));hi=float(attr.get('parameter_mmax',1))
        fraction=max(0,min(1,(value-lo)/(hi-lo))) if hi>lo else 0
        angle=math.radians(135+270*fraction)
        self.line([(cx,cy),(cx+math.cos(angle)*(radius-2),cy+math.sin(angle)*(radius-2))],ACCENT if on else MUTED,2)
        number=str(int(value)) if value==int(value) else f'{value:.3f}'.rstrip('0').rstrip('.')
        self.text_box(number,x,y+h-14,w,14,size,color,1,name)

    def patch(self, filename, state, x0=0, y0=0):
        patch=json.loads((ROOT/filename).read_text())['patcher']
        boxes=[copy.deepcopy(e['box']) for e in patch['boxes'] if e['box'].get('presentation')]
        states=state.get('main',{}) if filename=='Complex_Dual_Oscillator.maxpat' else state.get('performance',{}) if filename=='Expanded_Performance.maxpat' else {}
        for b in boxes:
            if b.get('varname') in states:b.update(states[b['varname']])
        boxes=[b for b in boxes if not b.get('hidden')]
        self.visible_counts[filename]=len(boxes)
        # Max background panels render behind foreground controls.
        boxes.sort(key=lambda b:0 if b['maxclass']=='panel' else 1)
        for b in boxes:
            x,y,w,h=b['presentation_rect'];x+=x0;y+=y0
            cls=b['maxclass'];name=b.get('varname',b['id']);size=float(b.get('fontsize',patch.get('default_fontsize',12)))
            color=b.get('textcolor',FG)
            if cls=='panel':self.rectangle(x,y,w,h,b.get('bgcolor',PANEL),b.get('bordercolor',EDGE),float(b.get('rounded',0)))
            elif cls=='bpatcher':self.patch(b['name'],state,x,y)
            elif cls=='comment':
                text=b.get('value') if isinstance(b.get('value'),str) else b.get('text','')
                self.text_box(text,x+1,y+2,w-2,h-3,size,color,b.get('textjustification',0),name)
            elif cls=='live.text':
                selected=bool(b.get('value',0)) and bool(b.get('mode',0))
                self.rectangle(x,y,w,h,b.get('activebgoncolor',ACCENT) if selected else b.get('activebgcolor',EDGE),b.get('bordercolor',EDGE),b.get('rounded',6))
                title=b.get('texton',b.get('text','')) if selected else b.get('text','')
                self.text_box(title,x+4,y+(h-size*1.19)/2,w-8,size*1.3,size,b.get('activetextoncolor',BG) if selected else b.get('activetextcolor',FG),1,name)
            elif cls=='umenu':
                self.rectangle(x,y,w,h,b.get('bgcolor',PANEL),EDGE,3)
                items=[item for item in b.get('items',[]) if item!=',']
                index=max(0,min(len(items)-1,round(float(b.get('value',0))))) if items else 0
                title=str(items[index]) if items else ''
                title=self.fit_line(title,w-28,size,name)
                self.text_line(title,x+7,y+(h-size)/2-1,size,color)
                self.line([(x+w-16,y+11),(x+w-11,y+16),(x+w-6,y+11)],b.get('arrowcolor',ACCENT),1)
            elif cls in ('number','flonum'):
                self.rectangle(x,y,w,h,b.get('bgcolor',PANEL),EDGE,2)
                value=b.get('value',0);title=str(int(value)) if cls=='number' or float(value)==int(value) else f'{value:g}'
                self.text_line(title,x+8,y+(h-size)/2-1,size,color)
            elif cls=='live.dial':self.dial(b,x,y,w,h)
            elif cls=='meter~':
                self.rectangle(x,y,w,h,PANEL,EDGE,1)
                for i in range(1,15):self.line([(x+w*i/15,y+1),(x+w*i/15,y+h-1)],BG,1)
            elif cls in ('scope~','spectroscope~'):
                self.rectangle(x,y,w,h,b.get('bgcolor',PANEL),EDGE,1)
                for i in range(1,8):self.line([(x+w*i/8,y),(x+w*i/8,y+h)],[0.14,0.16,0.18,1],.5)
                for i in range(1,4):self.line([(x,y+h*i/4),(x+w,y+h*i/4)],[0.14,0.16,0.18,1],.5)
            else:raise ValueError('Unsupported presentation class: '+cls)

    def save(self, prefix):
        self.svg.append('</svg>')
        prefix=Path(prefix);prefix.parent.mkdir(parents=True,exist_ok=True)
        prefix.with_suffix('.svg').write_text('\n'.join(self.svg)+'\n')
        self.image.resize((self.width,self.height),Image.Resampling.LANCZOS).save(prefix.with_suffix('.png'))


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--a-model',type=int,choices=range(9))
    parser.add_argument('--b-model',type=int,choices=range(9))
    parser.add_argument('--output-prefix',type=Path,default=ROOT/'UX_Overview')
    args=parser.parse_args()
    overrides={}
    if args.a_model is not None:overrides['x_a_model']=args.a_model
    if args.b_model is not None:overrides['x_b_model']=args.b_model
    raw=subprocess.run(['node','-e',NODE_STATE,str(ROOT),json.dumps(overrides)],check=True,text=True,capture_output=True)
    state=json.loads(raw.stdout)
    patch=json.loads((ROOT/'Complex_Dual_Oscillator.maxpat').read_text())['patcher']
    width,height=map(int,patch['rect'][2:]);r=Renderer(width,height+34)
    r.patch('Complex_Dual_Oscillator.maxpat',state)
    r.line([(0,height),(width,height)],EDGE)
    r.text_line('Layout preview from patch data; native Max rendering not verified.',20,height+10,12,MUTED)
    r.save(args.output_prefix)
    print(json.dumps({'svg':str(args.output_prefix.with_suffix('.svg')),'png':str(args.output_prefix.with_suffix('.png')),
        'models':[state['values']['x_a_model'],state['values']['x_b_model']],
        'visible_boxes':r.visible_counts,'text_fit_findings':r.clipped,'native_max_rendered':False},indent=2))


if __name__=='__main__':main()
