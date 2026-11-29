{
  "patcher": {
    "fileversion": 1,
    "appversion": {
      "major": 8,
      "minor": 6,
      "revision": 5,
      "architecture": "x64",
      "modernui": 1
    },
    "classnamespace": "box",
    "rect": [
      110,
      80,
      784,
      662
    ],
    "openinpresentation": 1,
    "default_fontsize": 12,
    "default_fontname": "Arial",
    "bgcolor": [
      0.055,
      0.065,
      0.08,
      1.0
    ],
    "editing_bgcolor": [
      0.055,
      0.065,
      0.08,
      1.0
    ],
    "boxes": [
      {
        "box": {
          "id": "obj-1",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            20.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "js speech_phrase_ui.js #1",
          "varname": "speech_phrase_ui"
        }
      },
      {
        "box": {
          "id": "obj-2",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            16.0,
            690.0,
            34.0
          ],
          "text": "SPEECH PHRASES",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            16.0,
            690.0,
            34.0
          ],
          "fontsize": 24,
          "fontname": "Arial",
          "textcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-3",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            54.0,
            720.0,
            20.0
          ],
          "text": "Build phrases from the 92 Plaits words \u00b7 up to 16 words \u00b7 v0.10.0",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            54.0,
            720.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-4",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            20.0,
            88.0,
            740.0,
            92.0
          ],
          "presentation": 1,
          "presentation_rect": [
            20.0,
            88.0,
            740.0,
            92.0
          ],
          "bgcolor": [
            0.095,
            0.11,
            0.13,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "rounded": 8,
          "background": 1,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-5",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            36.0,
            100.0,
            120.0,
            16.0
          ],
          "text": "TARGET",
          "presentation": 1,
          "presentation_rect": [
            36.0,
            100.0,
            120.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-6",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            36.0,
            123.0,
            120.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            36.0,
            123.0,
            120.0,
            28.0
          ],
          "varname": "phrase_side",
          "items": [
            "Plaits A",
            ",",
            "Plaits B"
          ],
          "fontsize": 12,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "bgcolor": [
            0.095,
            0.11,
            0.13,
            1.0
          ],
          "bgfillcolor": [
            0.095,
            0.11,
            0.13,
            1.0
          ],
          "color": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "arrowcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "parameter_enable": 0,
          "allowdrag": 0
        }
      },
      {
        "box": {
          "id": "obj-7",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "prepend target"
        }
      },
      {
        "box": {
          "id": "obj-8",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            174.0,
            100.0,
            110.0,
            16.0
          ],
          "text": "EXTRA GAP ms",
          "presentation": 1,
          "presentation_rect": [
            174.0,
            100.0,
            110.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-9",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            174.0,
            123.0,
            110.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            174.0,
            123.0,
            110.0,
            28.0
          ],
          "varname": "phrase_gap",
          "minimum": 0,
          "maximum": 2000,
          "parameter_enable": 0,
          "fontsize": 13,
          "bgcolor": [
            0.095,
            0.11,
            0.13,
            1.0
          ],
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-10",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "prepend gap"
        }
      },
      {
        "box": {
          "id": "obj-11",
          "maxclass": "textbutton",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            302.0,
            123.0,
            110.0,
            28.0
          ],
          "text": "LOOP OFF",
          "outlettype": [
            "",
            "",
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            302.0,
            123.0,
            110.0,
            28.0
          ],
          "texton": "LOOP ON",
          "varname": "phrase_loop",
          "mode": 1,
          "outputmode": 1,
          "parameter_enable": 0,
          "usegradient": 0,
          "usebgoncolor": 1,
          "usetextovercolor": 0,
          "bgcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "bgoncolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "textoncolor": [
            0.055,
            0.065,
            0.08,
            1.0
          ],
          "fontsize": 11
        }
      },
      {
        "box": {
          "id": "obj-12",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "prepend loop"
        }
      },
      {
        "box": {
          "id": "obj-13",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            432.0,
            113.0,
            310.0,
            40.0
          ],
          "text": "Playback uses the A+B mix and current Warps settings.",
          "presentation": 1,
          "presentation_rect": [
            432.0,
            113.0,
            310.0,
            40.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-14",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            198.0,
            220.0,
            18.0
          ],
          "text": "WRITE A PHRASE",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            198.0,
            220.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-15",
          "maxclass": "textedit",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            24.0,
            224.0,
            732.0,
            64.0
          ],
          "text": "Analog Filter",
          "outlettype": [
            "",
            "int",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            24.0,
            224.0,
            732.0,
            64.0
          ],
          "varname": "phrase_text",
          "keymode": 1,
          "outputmode": 1,
          "lines": 2,
          "wordwrap": 1,
          "tabmode": 1,
          "parameter_enable": 0,
          "fontsize": 15,
          "bgcolor": [
            0.095,
            0.11,
            0.13,
            1.0
          ],
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-16",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "prepend draft"
        }
      },
      {
        "box": {
          "id": "obj-17",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "draft_key",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-18",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            296.0,
            732.0,
            22.0
          ],
          "text": "Example: Analog Filter. A hyphen inserts a half-second pause. Other words are flagged.",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            296.0,
            732.0,
            22.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-19",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            24.0,
            332.0,
            204.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            24.0,
            332.0,
            204.0,
            28.0
          ],
          "varname": "phrase_insert_bank",
          "items": [
            "Colors",
            ",",
            "Numbers 0\u201310",
            ",",
            "Letters A\u2013Z",
            ",",
            "Phonetic alphabet",
            ",",
            "Synthesis terms"
          ],
          "fontsize": 12,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "bgcolor": [
            0.095,
            0.11,
            0.13,
            1.0
          ],
          "bgfillcolor": [
            0.095,
            0.11,
            0.13,
            1.0
          ],
          "color": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "arrowcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "parameter_enable": 0,
          "allowdrag": 0
        }
      },
      {
        "box": {
          "id": "obj-20",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "prepend bank"
        }
      },
      {
        "box": {
          "id": "obj-21",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            242.0,
            332.0,
            208.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            242.0,
            332.0,
            208.0,
            28.0
          ],
          "varname": "phrase_insert_word",
          "items": [
            "Red",
            ",",
            "Orange",
            ",",
            "Yellow",
            ",",
            "Green",
            ",",
            "Blue",
            ",",
            "Indigo",
            ",",
            "Violet"
          ],
          "fontsize": 12,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "bgcolor": [
            0.095,
            0.11,
            0.13,
            1.0
          ],
          "bgfillcolor": [
            0.095,
            0.11,
            0.13,
            1.0
          ],
          "color": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "arrowcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "parameter_enable": 0,
          "allowdrag": 0
        }
      },
      {
        "box": {
          "id": "obj-22",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend word"
        }
      },
      {
        "box": {
          "id": "obj-23",
          "maxclass": "textbutton",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            466.0,
            332.0,
            130.0,
            30.0
          ],
          "text": "ADD WORD",
          "outlettype": [
            "",
            "",
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            466.0,
            332.0,
            130.0,
            30.0
          ],
          "varname": "phrase_insert",
          "mode": 0,
          "outputmode": 1,
          "parameter_enable": 0,
          "usegradient": 0,
          "usetextovercolor": 0,
          "bgcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "bgoncolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "textoncolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "rounded": 6,
          "fontsize": 11
        }
      },
      {
        "box": {
          "id": "obj-24",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "insert",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-25",
          "maxclass": "textbutton",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            610.0,
            332.0,
            146.0,
            30.0
          ],
          "text": "APPLY PHRASE",
          "outlettype": [
            "",
            "",
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            610.0,
            332.0,
            146.0,
            30.0
          ],
          "varname": "phrase_apply",
          "mode": 0,
          "outputmode": 1,
          "parameter_enable": 0,
          "usegradient": 0,
          "usetextovercolor": 0,
          "bgcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "bgoncolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "textoncolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "rounded": 6,
          "fontsize": 11
        }
      },
      {
        "box": {
          "id": "obj-26",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "apply",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-27",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            376.0,
            732.0,
            26.0
          ],
          "text": "Applied: Analog Filter",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            376.0,
            732.0,
            26.0
          ],
          "fontsize": 12,
          "fontname": "Arial",
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "varname": "phrase_applied"
        }
      },
      {
        "box": {
          "id": "obj-28",
          "maxclass": "textbutton",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            24.0,
            420.0,
            220.0,
            30.0
          ],
          "text": "PREPARE CLEAR WORDS",
          "outlettype": [
            "",
            "",
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            24.0,
            420.0,
            220.0,
            30.0
          ],
          "varname": "phrase_prepare",
          "mode": 0,
          "outputmode": 1,
          "parameter_enable": 0,
          "usegradient": 0,
          "usetextovercolor": 0,
          "bgcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "bgoncolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "textoncolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "rounded": 6,
          "fontsize": 11
        }
      },
      {
        "box": {
          "id": "obj-29",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepare",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-30",
          "maxclass": "textbutton",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            260.0,
            420.0,
            220.0,
            30.0
          ],
          "text": "PLAY PHRASE",
          "outlettype": [
            "",
            "",
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            260.0,
            420.0,
            220.0,
            30.0
          ],
          "varname": "phrase_play",
          "mode": 0,
          "outputmode": 1,
          "parameter_enable": 0,
          "usegradient": 0,
          "usetextovercolor": 0,
          "bgcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "bgoncolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "textoncolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "rounded": 6,
          "fontsize": 11
        }
      },
      {
        "box": {
          "id": "obj-31",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "play",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-32",
          "maxclass": "textbutton",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            496.0,
            420.0,
            126.0,
            30.0
          ],
          "text": "STOP MIX",
          "outlettype": [
            "",
            "",
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            496.0,
            420.0,
            126.0,
            30.0
          ],
          "varname": "phrase_stop",
          "mode": 0,
          "outputmode": 1,
          "parameter_enable": 0,
          "usegradient": 0,
          "usetextovercolor": 0,
          "bgcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "bgoncolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "textoncolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "rounded": 6,
          "fontsize": 11
        }
      },
      {
        "box": {
          "id": "obj-33",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "stop",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-34",
          "maxclass": "textbutton",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            638.0,
            420.0,
            118.0,
            30.0
          ],
          "text": "HIT MIX",
          "outlettype": [
            "",
            "",
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            638.0,
            420.0,
            118.0,
            30.0
          ],
          "varname": "phrase_hit",
          "mode": 0,
          "outputmode": 1,
          "parameter_enable": 0,
          "usegradient": 0,
          "usetextovercolor": 0,
          "bgcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "bgoncolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "textoncolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "rounded": 6,
          "fontsize": 11
        }
      },
      {
        "box": {
          "id": "obj-35",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "hit",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-36",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            462.0,
            732.0,
            32.0
          ],
          "text": "Prepare sets Keys / Word controls, a sustaining amp, and disables target Voice/Word motion.",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            462.0,
            732.0,
            32.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-37",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            510.0,
            732.0,
            54.0
          ],
          "text": "Ready. Build a phrase from the 92 built-in words.",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            510.0,
            732.0,
            54.0
          ],
          "fontsize": 12,
          "fontname": "Arial",
          "textcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "varname": "phrase_status"
        }
      },
      {
        "box": {
          "id": "obj-38",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            578.0,
            732.0,
            30.0
          ],
          "text": "Your own spoken words can use recorded/imported audio in the Source Editor.",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            578.0,
            732.0,
            30.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-39",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "r #1-speech-phrase-state"
        }
      },
      {
        "box": {
          "id": "obj-40",
          "maxclass": "inlet",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            980.0,
            165.0,
            22.0
          ],
          "varname": "host_commands"
        }
      },
      {
        "box": {
          "id": "obj-41",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "loadbang",
          "outlettype": [
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-42",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "query",
          "outlettype": [
            ""
          ]
        }
      }
    ],
    "lines": [
      {
        "patchline": {
          "source": [
            "obj-6",
            0
          ],
          "destination": [
            "obj-7",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-7",
            0
          ],
          "destination": [
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-9",
            0
          ],
          "destination": [
            "obj-10",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-10",
            0
          ],
          "destination": [
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-11",
            0
          ],
          "destination": [
            "obj-12",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-12",
            0
          ],
          "destination": [
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-15",
            0
          ],
          "destination": [
            "obj-16",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-16",
            0
          ],
          "destination": [
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-15",
            1
          ],
          "destination": [
            "obj-17",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-17",
            0
          ],
          "destination": [
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-19",
            0
          ],
          "destination": [
            "obj-20",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-20",
            0
          ],
          "destination": [
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-21",
            0
          ],
          "destination": [
            "obj-22",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-22",
            0
          ],
          "destination": [
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-23",
            0
          ],
          "destination": [
            "obj-24",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-24",
            0
          ],
          "destination": [
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-25",
            0
          ],
          "destination": [
            "obj-26",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-26",
            0
          ],
          "destination": [
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-28",
            0
          ],
          "destination": [
            "obj-29",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-29",
            0
          ],
          "destination": [
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-30",
            0
          ],
          "destination": [
            "obj-31",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-31",
            0
          ],
          "destination": [
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-32",
            0
          ],
          "destination": [
            "obj-33",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-33",
            0
          ],
          "destination": [
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-34",
            0
          ],
          "destination": [
            "obj-35",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-35",
            0
          ],
          "destination": [
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-39",
            0
          ],
          "destination": [
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-40",
            0
          ],
          "destination": [
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-41",
            0
          ],
          "destination": [
            "obj-42",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-42",
            0
          ],
          "destination": [
            "obj-1",
            0
          ]
        }
      }
    ],
    "dependency_cache": [
      {
        "name": "speech_phrase_ui.js",
        "type": "TEXT",
        "implicit": 1
      }
    ]
  }
}
