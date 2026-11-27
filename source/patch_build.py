import json
from pathlib import Path


BG = [0.055, 0.065, 0.080, 1.0]
PANEL = [0.095, 0.110, 0.130, 1.0]
FG = [0.93, 0.95, 0.95, 1.0]
MUTED = [0.61, 0.67, 0.70, 1.0]
ACCENT = [0.73, 0.90, 0.43, 1.0]
EDGE = [0.22, 0.26, 0.29, 1.0]


class Patch:
    def __init__(self):
        self.boxes = []
        self.lines = []
        self.serial = 0
        self.backend = 0

    def box(self, cls, rect=None, text=None, ins=1, outs=1, types=None, ui=False, **attrs):
        self.serial += 1
        name = attrs.pop('id', f'obj-{self.serial}')
        if rect is None:
            self.backend += 1
            rect = [20 + ((self.backend - 1) % 7) * 180,
                    870 + ((self.backend - 1) // 7) * 55, 165, 22]
        b = dict(id=name, maxclass=cls, numinlets=ins, numoutlets=outs,
                 patching_rect=list(map(float, rect)))
        if text is not None:
            b['text'] = text
        if types is not None:
            b['outlettype'] = types
        if ui:
            b.update(presentation=1, presentation_rect=list(map(float, rect)))
        b.update(attrs)
        self.boxes.append({'box': b})
        return name

    def obj(self, text, ins=1, outs=1, types=None, **kw):
        return self.box('newobj', text=text, ins=ins, outs=outs, types=types, **kw)

    def msg(self, text):
        return self.box('message', text=text, ins=2, outs=1, types=[''])

    def wire(self, src, dst, so=0, di=0, **extra):
        self.lines.append({'patchline': dict(source=[src, so], destination=[dst, di], **extra)})

    def label(self, text, x, y, w, h=22, size=12, color=None, **kw):
        return self.box('comment', [x, y, w, h], text=text, ins=1, outs=0,
                        ui=True, fontsize=size, fontname='Arial', textcolor=color or FG, **kw)

    def panel(self, x, y, w, h, **kw):
        return self.box('panel', [x, y, w, h], outs=0, ui=True,
                        bgcolor=PANEL, border=1, bordercolor=EDGE, rounded=8,
                        background=1, ignoreclick=1, **kw)

    def menu(self, name, items, x, y, w, default=0):
        mixed = []
        for i, v in enumerate(items):
            if i:
                mixed.append(',')
            mixed.append(v)
        return self.box('umenu', [x, y, w, 28], ins=1, outs=3,
                        types=['int', '', ''], ui=True, varname=name,
                        items=mixed, fontsize=12, textcolor=FG, bgcolor=PANEL,
                        bgfillcolor=PANEL, color=EDGE, arrowcolor=ACCENT,
                        parameter_enable=0, allowdrag=0)

    def dial(self, name, title, x, y, lo=0.0, hi=1.0, default=0.5, unit=1, w=76, h=68):
        return self.box('live.dial', [x, y, w, h], ins=1, outs=2,
                        types=['', 'float'], ui=True, varname=name,
                        parameter_enable=1, appearance=0, showname=1,
                        shownumber=1, fontsize=11, textcolor=FG,
                        activedialcolor=EDGE, activefgdialcolor=ACCENT,
                        activeneedlecolor=FG,
                        dialcolor=[0.15,0.17,0.19,1.0],
                        fgdialcolor=[0.35,0.39,0.41,1.0],
                        needlecolor=[0.49,0.53,0.55,1.0],
                        saved_attribute_attributes={'valueof': {
                            'parameter_longname': name,
                            'parameter_shortname': title,
                            'parameter_type': 0,
                            'parameter_mmin': float(lo),
                            'parameter_mmax': float(hi),
                            'parameter_initial_enable': 1,
                            'parameter_initial': [float(default)],
                            'parameter_unitstyle': unit,
                            'parameter_modmode': 0}})

    def button(self, title, x, y, w, name=None, toggle=False, on=None):
        attrs = dict(mode=1 if toggle else 0, text=title, texton=on or title,
                     rounded=6, fontsize=12, activebgcolor=EDGE,
                     activebgoncolor=ACCENT, activetextcolor=FG,
                     activetextoncolor=BG, bordercolor=EDGE, parameter_enable=0)
        if name:
            attrs['varname'] = name
        return self.box('live.text', [x, y, w, 32], ins=1, outs=2,
                        types=['', ''], ui=True, **attrs)

    def smooth(self, control, initial=0.0, ms=20):
        pak = self.obj(f'pack 0. {ms}', ins=2)
        ln = self.obj(f'line~ {initial}', ins=2, outs=2, types=['signal', 'bang'])
        self.wire(control, pak)
        self.wire(pak, ln)
        return ln

    def unary(self, text, source):
        token = text.split()[0]
        n = 3 if token == 'clip~' else 2 if token in ('*~', '!-~', 'delay~') else 1
        o = self.obj(text, ins=n, types=['signal'])
        self.wire(source, o)
        return o

    def binary(self, text, a, b):
        o = self.obj(text, ins=2, types=['signal'])
        self.wire(a, o)
        self.wire(b, o, di=1)
        return o


