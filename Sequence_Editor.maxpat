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
      80.0,
      60.0,
      1200.0,
      840.0
    ],
    "openinpresentation": 1,
    "bgcolor": [
      0.055,
      0.06,
      0.066,
      1.0
    ],
    "default_fontname": "Arial",
    "default_fontsize": 11.0,
    "enablehscroll": 0,
    "enablevscroll": 0,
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
          "text": "js sequence_ui.js #1",
          "varname": "sequence_ui"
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
            370.0,
            32.0
          ],
          "text": "SEQUENCE",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            16.0,
            370.0,
            32.0
          ],
          "fontsize": 24,
          "fontname": "Arial",
          "textcolor": [
            1.0,
            0.69,
            0.3,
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
            52.0,
            780.0,
            20.0
          ],
          "text": "16 pitched steps \u00b7 two modulation lanes \u00b7 shared A/B voice",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            52.0,
            780.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-4",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            718.0,
            20.0,
            176.0,
            32.0
          ],
          "text": "START SEQUENCE",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            718.0,
            20.0,
            176.0,
            32.0
          ],
          "mode": 0,
          "texton": "START SEQUENCE",
          "rounded": 6,
          "fontsize": 12,
          "activebgcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activebgoncolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activetextcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activetextoncolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
          "bordercolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "parameter_enable": 0,
          "varname": "sequence_start"
        }
      },
      {
        "box": {
          "id": "obj-5",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "command sequencer_start",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-6",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            906.0,
            20.0,
            104.0,
            32.0
          ],
          "text": "STOP",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            906.0,
            20.0,
            104.0,
            32.0
          ],
          "mode": 0,
          "texton": "STOP",
          "rounded": 6,
          "fontsize": 12,
          "activebgcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activebgoncolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activetextcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activetextoncolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
          "bordercolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "parameter_enable": 0,
          "varname": "sequence_stop"
        }
      },
      {
        "box": {
          "id": "obj-7",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "command sequencer_stop",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-8",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1022.0,
            20.0,
            154.0,
            32.0
          ],
          "text": "PANIC",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            1022.0,
            20.0,
            154.0,
            32.0
          ],
          "mode": 0,
          "texton": "PANIC",
          "rounded": 6,
          "fontsize": 12,
          "activebgcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activebgoncolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activetextcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activetextoncolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
          "bordercolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "parameter_enable": 0,
          "varname": "sequence_panic"
        }
      },
      {
        "box": {
          "id": "obj-9",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "command sequencer_panic",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-10",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            78.0,
            1152.0,
            22.0
          ],
          "text": "Stopped \u00b7 current sound and base note are retained",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            78.0,
            1152.0,
            22.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "varname": "sequence_status"
        }
      },
      {
        "box": {
          "id": "obj-11",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            112.0,
            140.0,
            16.0
          ],
          "text": "SEQUENCER",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            112.0,
            140.0,
            16.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-12",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            24.0,
            131.0,
            140.0,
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
            131.0,
            140.0,
            28.0
          ],
          "varname": "ui_seq_enabled",
          "items": [
            "Disabled",
            ",",
            "Enabled"
          ],
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "bgfillcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "color": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "arrowcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "parameter_enable": 0,
          "allowdrag": 0
        }
      },
      {
        "box": {
          "id": "obj-13",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_enabled"
        }
      },
      {
        "box": {
          "id": "obj-14",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            180.0,
            112.0,
            116.0,
            16.0
          ],
          "text": "TEMPO BPM",
          "presentation": 1,
          "presentation_rect": [
            180.0,
            112.0,
            116.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_tempo"
        }
      },
      {
        "box": {
          "id": "obj-15",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            180.0,
            131.0,
            116.0,
            26.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            180.0,
            131.0,
            116.0,
            26.0
          ],
          "varname": "ui_seq_tempo",
          "minimum": 30,
          "maximum": 300,
          "format": 6,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-16",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_tempo"
        }
      },
      {
        "box": {
          "id": "obj-17",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            312.0,
            112.0,
            88.0,
            16.0
          ],
          "text": "STEPS",
          "presentation": 1,
          "presentation_rect": [
            312.0,
            112.0,
            88.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_length"
        }
      },
      {
        "box": {
          "id": "obj-18",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            312.0,
            131.0,
            88.0,
            26.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            312.0,
            131.0,
            88.0,
            26.0
          ],
          "varname": "ui_seq_length",
          "minimum": 1,
          "maximum": 16,
          "format": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-19",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_length"
        }
      },
      {
        "box": {
          "id": "obj-20",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            416.0,
            112.0,
            130.0,
            16.0
          ],
          "text": "SWING 0\u20130.75",
          "presentation": 1,
          "presentation_rect": [
            416.0,
            112.0,
            130.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_swing"
        }
      },
      {
        "box": {
          "id": "obj-21",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            416.0,
            131.0,
            130.0,
            26.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            416.0,
            131.0,
            130.0,
            26.0
          ],
          "varname": "ui_seq_swing",
          "minimum": 0,
          "maximum": 0.75,
          "format": 6,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0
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
          "text": "prepend param seq_swing"
        }
      },
      {
        "box": {
          "id": "obj-23",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            562.0,
            112.0,
            128.0,
            16.0
          ],
          "text": "TRANSPOSE st",
          "presentation": 1,
          "presentation_rect": [
            562.0,
            112.0,
            128.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_transpose"
        }
      },
      {
        "box": {
          "id": "obj-24",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            562.0,
            131.0,
            128.0,
            26.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            562.0,
            131.0,
            128.0,
            26.0
          ],
          "varname": "ui_seq_transpose",
          "minimum": -48,
          "maximum": 48,
          "format": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-25",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_transpose"
        }
      },
      {
        "box": {
          "id": "obj-26",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            706.0,
            112.0,
            180.0,
            16.0
          ],
          "text": "DIRECTION",
          "presentation": 1,
          "presentation_rect": [
            706.0,
            112.0,
            180.0,
            16.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-27",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            706.0,
            131.0,
            180.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            706.0,
            131.0,
            180.0,
            28.0
          ],
          "varname": "ui_seq_direction",
          "items": [
            "Forward",
            ",",
            "Reverse",
            ",",
            "Random"
          ],
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "bgfillcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "color": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "arrowcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "parameter_enable": 0,
          "allowdrag": 0
        }
      },
      {
        "box": {
          "id": "obj-28",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_direction"
        }
      },
      {
        "box": {
          "id": "obj-29",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            902.0,
            110.0,
            274.0,
            54.0
          ],
          "text": "Drone holds through rests.\nKeys / Pulse use Note gates.\nStop releases the sequence.\nSaved mode and base note stay unchanged.",
          "presentation": 1,
          "presentation_rect": [
            902.0,
            110.0,
            274.0,
            54.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-30",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            182.0,
            66.0,
            258.0
          ],
          "presentation": 1,
          "presentation_rect": [
            24.0,
            182.0,
            66.0,
            258.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "rounded": 8,
          "background": 1,
          "ignoreclick": 1,
          "varname": "sequence_step_panel_1"
        }
      },
      {
        "box": {
          "id": "obj-31",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            28.0,
            190.0,
            58.0,
            22.0
          ],
          "text": "01",
          "presentation": 1,
          "presentation_rect": [
            28.0,
            190.0,
            58.0,
            22.0
          ],
          "fontsize": 14,
          "fontname": "Arial",
          "textcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "varname": "sequence_step_label_1",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-32",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            29.0,
            223.0,
            56.0,
            16.0
          ],
          "text": "PITCH",
          "presentation": 1,
          "presentation_rect": [
            29.0,
            223.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step1_pitch"
        }
      },
      {
        "box": {
          "id": "obj-33",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            29.0,
            242.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            29.0,
            242.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step1_pitch",
          "minimum": 12,
          "maximum": 108,
          "format": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-34",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step1_pitch"
        }
      },
      {
        "box": {
          "id": "obj-35",
          "maxclass": "slider",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            46.0,
            280.0,
            22.0,
            60.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            46.0,
            280.0,
            22.0,
            60.0
          ],
          "varname": "ui_seq_step1_velocity",
          "size": 128,
          "min": 0,
          "floatoutput": 0,
          "parameter_enable": 0,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
          "knobcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-36",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step1_velocity"
        }
      },
      {
        "box": {
          "id": "obj-37",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            26.0,
            344.0,
            62.0,
            15.0
          ],
          "text": "VEL",
          "presentation": 1,
          "presentation_rect": [
            26.0,
            344.0,
            62.0,
            15.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "textjustification": 1,
          "varname": "label_seq_step1_velocity"
        }
      },
      {
        "box": {
          "id": "obj-38",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            29.0,
            360.0,
            56.0,
            16.0
          ],
          "text": "GATE",
          "presentation": 1,
          "presentation_rect": [
            29.0,
            360.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step1_gate"
        }
      },
      {
        "box": {
          "id": "obj-39",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            29.0,
            379.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            29.0,
            379.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step1_gate",
          "minimum": 0.01,
          "maximum": 1,
          "format": 6,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0,
          "numdecimalplaces": 3
        }
      },
      {
        "box": {
          "id": "obj-40",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step1_gate"
        }
      },
      {
        "box": {
          "id": "obj-41",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            27.0,
            410.0,
            60.0,
            24.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            27.0,
            410.0,
            60.0,
            24.0
          ],
          "varname": "ui_seq_step1_state",
          "items": [
            "Rest",
            ",",
            "Note",
            ",",
            "Tie"
          ],
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "bgfillcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "color": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "arrowcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "parameter_enable": 0,
          "allowdrag": 0,
          "hint": "Note uses its saved pitch, velocity and Gate fraction. Tie holds the prior pitch/velocity for the complete step and ignores its own three values. Rest releases in Keys/Pulse; Drone holds."
        }
      },
      {
        "box": {
          "id": "obj-42",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step1_state"
        }
      },
      {
        "box": {
          "id": "obj-43",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            96.0,
            182.0,
            66.0,
            258.0
          ],
          "presentation": 1,
          "presentation_rect": [
            96.0,
            182.0,
            66.0,
            258.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "rounded": 8,
          "background": 1,
          "ignoreclick": 1,
          "varname": "sequence_step_panel_2"
        }
      },
      {
        "box": {
          "id": "obj-44",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            100.0,
            190.0,
            58.0,
            22.0
          ],
          "text": "02",
          "presentation": 1,
          "presentation_rect": [
            100.0,
            190.0,
            58.0,
            22.0
          ],
          "fontsize": 14,
          "fontname": "Arial",
          "textcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "varname": "sequence_step_label_2",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-45",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            101.0,
            223.0,
            56.0,
            16.0
          ],
          "text": "PITCH",
          "presentation": 1,
          "presentation_rect": [
            101.0,
            223.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step2_pitch"
        }
      },
      {
        "box": {
          "id": "obj-46",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            101.0,
            242.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            101.0,
            242.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step2_pitch",
          "minimum": 12,
          "maximum": 108,
          "format": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-47",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step2_pitch"
        }
      },
      {
        "box": {
          "id": "obj-48",
          "maxclass": "slider",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            118.0,
            280.0,
            22.0,
            60.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            118.0,
            280.0,
            22.0,
            60.0
          ],
          "varname": "ui_seq_step2_velocity",
          "size": 128,
          "min": 0,
          "floatoutput": 0,
          "parameter_enable": 0,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
          "knobcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-49",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step2_velocity"
        }
      },
      {
        "box": {
          "id": "obj-50",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            98.0,
            344.0,
            62.0,
            15.0
          ],
          "text": "VEL",
          "presentation": 1,
          "presentation_rect": [
            98.0,
            344.0,
            62.0,
            15.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "textjustification": 1,
          "varname": "label_seq_step2_velocity"
        }
      },
      {
        "box": {
          "id": "obj-51",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            101.0,
            360.0,
            56.0,
            16.0
          ],
          "text": "GATE",
          "presentation": 1,
          "presentation_rect": [
            101.0,
            360.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step2_gate"
        }
      },
      {
        "box": {
          "id": "obj-52",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            101.0,
            379.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            101.0,
            379.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step2_gate",
          "minimum": 0.01,
          "maximum": 1,
          "format": 6,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0,
          "numdecimalplaces": 3
        }
      },
      {
        "box": {
          "id": "obj-53",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step2_gate"
        }
      },
      {
        "box": {
          "id": "obj-54",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            99.0,
            410.0,
            60.0,
            24.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            99.0,
            410.0,
            60.0,
            24.0
          ],
          "varname": "ui_seq_step2_state",
          "items": [
            "Rest",
            ",",
            "Note",
            ",",
            "Tie"
          ],
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "bgfillcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "color": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "arrowcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "parameter_enable": 0,
          "allowdrag": 0,
          "hint": "Note uses its saved pitch, velocity and Gate fraction. Tie holds the prior pitch/velocity for the complete step and ignores its own three values. Rest releases in Keys/Pulse; Drone holds."
        }
      },
      {
        "box": {
          "id": "obj-55",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step2_state"
        }
      },
      {
        "box": {
          "id": "obj-56",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            168.0,
            182.0,
            66.0,
            258.0
          ],
          "presentation": 1,
          "presentation_rect": [
            168.0,
            182.0,
            66.0,
            258.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "rounded": 8,
          "background": 1,
          "ignoreclick": 1,
          "varname": "sequence_step_panel_3"
        }
      },
      {
        "box": {
          "id": "obj-57",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            172.0,
            190.0,
            58.0,
            22.0
          ],
          "text": "03",
          "presentation": 1,
          "presentation_rect": [
            172.0,
            190.0,
            58.0,
            22.0
          ],
          "fontsize": 14,
          "fontname": "Arial",
          "textcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "varname": "sequence_step_label_3",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-58",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            173.0,
            223.0,
            56.0,
            16.0
          ],
          "text": "PITCH",
          "presentation": 1,
          "presentation_rect": [
            173.0,
            223.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step3_pitch"
        }
      },
      {
        "box": {
          "id": "obj-59",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            173.0,
            242.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            173.0,
            242.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step3_pitch",
          "minimum": 12,
          "maximum": 108,
          "format": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-60",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step3_pitch"
        }
      },
      {
        "box": {
          "id": "obj-61",
          "maxclass": "slider",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            190.0,
            280.0,
            22.0,
            60.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            190.0,
            280.0,
            22.0,
            60.0
          ],
          "varname": "ui_seq_step3_velocity",
          "size": 128,
          "min": 0,
          "floatoutput": 0,
          "parameter_enable": 0,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
          "knobcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-62",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step3_velocity"
        }
      },
      {
        "box": {
          "id": "obj-63",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            170.0,
            344.0,
            62.0,
            15.0
          ],
          "text": "VEL",
          "presentation": 1,
          "presentation_rect": [
            170.0,
            344.0,
            62.0,
            15.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "textjustification": 1,
          "varname": "label_seq_step3_velocity"
        }
      },
      {
        "box": {
          "id": "obj-64",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            173.0,
            360.0,
            56.0,
            16.0
          ],
          "text": "GATE",
          "presentation": 1,
          "presentation_rect": [
            173.0,
            360.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step3_gate"
        }
      },
      {
        "box": {
          "id": "obj-65",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            173.0,
            379.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            173.0,
            379.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step3_gate",
          "minimum": 0.01,
          "maximum": 1,
          "format": 6,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0,
          "numdecimalplaces": 3
        }
      },
      {
        "box": {
          "id": "obj-66",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step3_gate"
        }
      },
      {
        "box": {
          "id": "obj-67",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            171.0,
            410.0,
            60.0,
            24.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            171.0,
            410.0,
            60.0,
            24.0
          ],
          "varname": "ui_seq_step3_state",
          "items": [
            "Rest",
            ",",
            "Note",
            ",",
            "Tie"
          ],
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "bgfillcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "color": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "arrowcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "parameter_enable": 0,
          "allowdrag": 0,
          "hint": "Note uses its saved pitch, velocity and Gate fraction. Tie holds the prior pitch/velocity for the complete step and ignores its own three values. Rest releases in Keys/Pulse; Drone holds."
        }
      },
      {
        "box": {
          "id": "obj-68",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step3_state"
        }
      },
      {
        "box": {
          "id": "obj-69",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            240.0,
            182.0,
            66.0,
            258.0
          ],
          "presentation": 1,
          "presentation_rect": [
            240.0,
            182.0,
            66.0,
            258.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "rounded": 8,
          "background": 1,
          "ignoreclick": 1,
          "varname": "sequence_step_panel_4"
        }
      },
      {
        "box": {
          "id": "obj-70",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            244.0,
            190.0,
            58.0,
            22.0
          ],
          "text": "04",
          "presentation": 1,
          "presentation_rect": [
            244.0,
            190.0,
            58.0,
            22.0
          ],
          "fontsize": 14,
          "fontname": "Arial",
          "textcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "varname": "sequence_step_label_4",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-71",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            245.0,
            223.0,
            56.0,
            16.0
          ],
          "text": "PITCH",
          "presentation": 1,
          "presentation_rect": [
            245.0,
            223.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step4_pitch"
        }
      },
      {
        "box": {
          "id": "obj-72",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            245.0,
            242.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            245.0,
            242.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step4_pitch",
          "minimum": 12,
          "maximum": 108,
          "format": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-73",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step4_pitch"
        }
      },
      {
        "box": {
          "id": "obj-74",
          "maxclass": "slider",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            262.0,
            280.0,
            22.0,
            60.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            262.0,
            280.0,
            22.0,
            60.0
          ],
          "varname": "ui_seq_step4_velocity",
          "size": 128,
          "min": 0,
          "floatoutput": 0,
          "parameter_enable": 0,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
          "knobcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-75",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step4_velocity"
        }
      },
      {
        "box": {
          "id": "obj-76",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            242.0,
            344.0,
            62.0,
            15.0
          ],
          "text": "VEL",
          "presentation": 1,
          "presentation_rect": [
            242.0,
            344.0,
            62.0,
            15.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "textjustification": 1,
          "varname": "label_seq_step4_velocity"
        }
      },
      {
        "box": {
          "id": "obj-77",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            245.0,
            360.0,
            56.0,
            16.0
          ],
          "text": "GATE",
          "presentation": 1,
          "presentation_rect": [
            245.0,
            360.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step4_gate"
        }
      },
      {
        "box": {
          "id": "obj-78",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            245.0,
            379.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            245.0,
            379.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step4_gate",
          "minimum": 0.01,
          "maximum": 1,
          "format": 6,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0,
          "numdecimalplaces": 3
        }
      },
      {
        "box": {
          "id": "obj-79",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step4_gate"
        }
      },
      {
        "box": {
          "id": "obj-80",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            243.0,
            410.0,
            60.0,
            24.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            243.0,
            410.0,
            60.0,
            24.0
          ],
          "varname": "ui_seq_step4_state",
          "items": [
            "Rest",
            ",",
            "Note",
            ",",
            "Tie"
          ],
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "bgfillcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "color": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "arrowcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "parameter_enable": 0,
          "allowdrag": 0,
          "hint": "Note uses its saved pitch, velocity and Gate fraction. Tie holds the prior pitch/velocity for the complete step and ignores its own three values. Rest releases in Keys/Pulse; Drone holds."
        }
      },
      {
        "box": {
          "id": "obj-81",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step4_state"
        }
      },
      {
        "box": {
          "id": "obj-82",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            312.0,
            182.0,
            66.0,
            258.0
          ],
          "presentation": 1,
          "presentation_rect": [
            312.0,
            182.0,
            66.0,
            258.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "rounded": 8,
          "background": 1,
          "ignoreclick": 1,
          "varname": "sequence_step_panel_5"
        }
      },
      {
        "box": {
          "id": "obj-83",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            316.0,
            190.0,
            58.0,
            22.0
          ],
          "text": "05",
          "presentation": 1,
          "presentation_rect": [
            316.0,
            190.0,
            58.0,
            22.0
          ],
          "fontsize": 14,
          "fontname": "Arial",
          "textcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "varname": "sequence_step_label_5",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-84",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            317.0,
            223.0,
            56.0,
            16.0
          ],
          "text": "PITCH",
          "presentation": 1,
          "presentation_rect": [
            317.0,
            223.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step5_pitch"
        }
      },
      {
        "box": {
          "id": "obj-85",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            317.0,
            242.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            317.0,
            242.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step5_pitch",
          "minimum": 12,
          "maximum": 108,
          "format": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-86",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step5_pitch"
        }
      },
      {
        "box": {
          "id": "obj-87",
          "maxclass": "slider",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            334.0,
            280.0,
            22.0,
            60.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            334.0,
            280.0,
            22.0,
            60.0
          ],
          "varname": "ui_seq_step5_velocity",
          "size": 128,
          "min": 0,
          "floatoutput": 0,
          "parameter_enable": 0,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
          "knobcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-88",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step5_velocity"
        }
      },
      {
        "box": {
          "id": "obj-89",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            314.0,
            344.0,
            62.0,
            15.0
          ],
          "text": "VEL",
          "presentation": 1,
          "presentation_rect": [
            314.0,
            344.0,
            62.0,
            15.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "textjustification": 1,
          "varname": "label_seq_step5_velocity"
        }
      },
      {
        "box": {
          "id": "obj-90",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            317.0,
            360.0,
            56.0,
            16.0
          ],
          "text": "GATE",
          "presentation": 1,
          "presentation_rect": [
            317.0,
            360.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step5_gate"
        }
      },
      {
        "box": {
          "id": "obj-91",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            317.0,
            379.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            317.0,
            379.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step5_gate",
          "minimum": 0.01,
          "maximum": 1,
          "format": 6,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0,
          "numdecimalplaces": 3
        }
      },
      {
        "box": {
          "id": "obj-92",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step5_gate"
        }
      },
      {
        "box": {
          "id": "obj-93",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            315.0,
            410.0,
            60.0,
            24.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            315.0,
            410.0,
            60.0,
            24.0
          ],
          "varname": "ui_seq_step5_state",
          "items": [
            "Rest",
            ",",
            "Note",
            ",",
            "Tie"
          ],
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "bgfillcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "color": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "arrowcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "parameter_enable": 0,
          "allowdrag": 0,
          "hint": "Note uses its saved pitch, velocity and Gate fraction. Tie holds the prior pitch/velocity for the complete step and ignores its own three values. Rest releases in Keys/Pulse; Drone holds."
        }
      },
      {
        "box": {
          "id": "obj-94",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step5_state"
        }
      },
      {
        "box": {
          "id": "obj-95",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            384.0,
            182.0,
            66.0,
            258.0
          ],
          "presentation": 1,
          "presentation_rect": [
            384.0,
            182.0,
            66.0,
            258.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "rounded": 8,
          "background": 1,
          "ignoreclick": 1,
          "varname": "sequence_step_panel_6"
        }
      },
      {
        "box": {
          "id": "obj-96",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            388.0,
            190.0,
            58.0,
            22.0
          ],
          "text": "06",
          "presentation": 1,
          "presentation_rect": [
            388.0,
            190.0,
            58.0,
            22.0
          ],
          "fontsize": 14,
          "fontname": "Arial",
          "textcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "varname": "sequence_step_label_6",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-97",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            389.0,
            223.0,
            56.0,
            16.0
          ],
          "text": "PITCH",
          "presentation": 1,
          "presentation_rect": [
            389.0,
            223.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step6_pitch"
        }
      },
      {
        "box": {
          "id": "obj-98",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            389.0,
            242.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            389.0,
            242.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step6_pitch",
          "minimum": 12,
          "maximum": 108,
          "format": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-99",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step6_pitch"
        }
      },
      {
        "box": {
          "id": "obj-100",
          "maxclass": "slider",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            406.0,
            280.0,
            22.0,
            60.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            406.0,
            280.0,
            22.0,
            60.0
          ],
          "varname": "ui_seq_step6_velocity",
          "size": 128,
          "min": 0,
          "floatoutput": 0,
          "parameter_enable": 0,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
          "knobcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-101",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step6_velocity"
        }
      },
      {
        "box": {
          "id": "obj-102",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            386.0,
            344.0,
            62.0,
            15.0
          ],
          "text": "VEL",
          "presentation": 1,
          "presentation_rect": [
            386.0,
            344.0,
            62.0,
            15.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "textjustification": 1,
          "varname": "label_seq_step6_velocity"
        }
      },
      {
        "box": {
          "id": "obj-103",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            389.0,
            360.0,
            56.0,
            16.0
          ],
          "text": "GATE",
          "presentation": 1,
          "presentation_rect": [
            389.0,
            360.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step6_gate"
        }
      },
      {
        "box": {
          "id": "obj-104",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            389.0,
            379.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            389.0,
            379.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step6_gate",
          "minimum": 0.01,
          "maximum": 1,
          "format": 6,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0,
          "numdecimalplaces": 3
        }
      },
      {
        "box": {
          "id": "obj-105",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step6_gate"
        }
      },
      {
        "box": {
          "id": "obj-106",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            387.0,
            410.0,
            60.0,
            24.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            387.0,
            410.0,
            60.0,
            24.0
          ],
          "varname": "ui_seq_step6_state",
          "items": [
            "Rest",
            ",",
            "Note",
            ",",
            "Tie"
          ],
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "bgfillcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "color": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "arrowcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "parameter_enable": 0,
          "allowdrag": 0,
          "hint": "Note uses its saved pitch, velocity and Gate fraction. Tie holds the prior pitch/velocity for the complete step and ignores its own three values. Rest releases in Keys/Pulse; Drone holds."
        }
      },
      {
        "box": {
          "id": "obj-107",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step6_state"
        }
      },
      {
        "box": {
          "id": "obj-108",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            456.0,
            182.0,
            66.0,
            258.0
          ],
          "presentation": 1,
          "presentation_rect": [
            456.0,
            182.0,
            66.0,
            258.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "rounded": 8,
          "background": 1,
          "ignoreclick": 1,
          "varname": "sequence_step_panel_7"
        }
      },
      {
        "box": {
          "id": "obj-109",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            460.0,
            190.0,
            58.0,
            22.0
          ],
          "text": "07",
          "presentation": 1,
          "presentation_rect": [
            460.0,
            190.0,
            58.0,
            22.0
          ],
          "fontsize": 14,
          "fontname": "Arial",
          "textcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "varname": "sequence_step_label_7",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-110",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            461.0,
            223.0,
            56.0,
            16.0
          ],
          "text": "PITCH",
          "presentation": 1,
          "presentation_rect": [
            461.0,
            223.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step7_pitch"
        }
      },
      {
        "box": {
          "id": "obj-111",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            461.0,
            242.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            461.0,
            242.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step7_pitch",
          "minimum": 12,
          "maximum": 108,
          "format": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-112",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step7_pitch"
        }
      },
      {
        "box": {
          "id": "obj-113",
          "maxclass": "slider",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            478.0,
            280.0,
            22.0,
            60.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            478.0,
            280.0,
            22.0,
            60.0
          ],
          "varname": "ui_seq_step7_velocity",
          "size": 128,
          "min": 0,
          "floatoutput": 0,
          "parameter_enable": 0,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
          "knobcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-114",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step7_velocity"
        }
      },
      {
        "box": {
          "id": "obj-115",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            458.0,
            344.0,
            62.0,
            15.0
          ],
          "text": "VEL",
          "presentation": 1,
          "presentation_rect": [
            458.0,
            344.0,
            62.0,
            15.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "textjustification": 1,
          "varname": "label_seq_step7_velocity"
        }
      },
      {
        "box": {
          "id": "obj-116",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            461.0,
            360.0,
            56.0,
            16.0
          ],
          "text": "GATE",
          "presentation": 1,
          "presentation_rect": [
            461.0,
            360.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step7_gate"
        }
      },
      {
        "box": {
          "id": "obj-117",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            461.0,
            379.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            461.0,
            379.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step7_gate",
          "minimum": 0.01,
          "maximum": 1,
          "format": 6,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0,
          "numdecimalplaces": 3
        }
      },
      {
        "box": {
          "id": "obj-118",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step7_gate"
        }
      },
      {
        "box": {
          "id": "obj-119",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            459.0,
            410.0,
            60.0,
            24.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            459.0,
            410.0,
            60.0,
            24.0
          ],
          "varname": "ui_seq_step7_state",
          "items": [
            "Rest",
            ",",
            "Note",
            ",",
            "Tie"
          ],
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "bgfillcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "color": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "arrowcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "parameter_enable": 0,
          "allowdrag": 0,
          "hint": "Note uses its saved pitch, velocity and Gate fraction. Tie holds the prior pitch/velocity for the complete step and ignores its own three values. Rest releases in Keys/Pulse; Drone holds."
        }
      },
      {
        "box": {
          "id": "obj-120",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step7_state"
        }
      },
      {
        "box": {
          "id": "obj-121",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            528.0,
            182.0,
            66.0,
            258.0
          ],
          "presentation": 1,
          "presentation_rect": [
            528.0,
            182.0,
            66.0,
            258.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "rounded": 8,
          "background": 1,
          "ignoreclick": 1,
          "varname": "sequence_step_panel_8"
        }
      },
      {
        "box": {
          "id": "obj-122",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            532.0,
            190.0,
            58.0,
            22.0
          ],
          "text": "08",
          "presentation": 1,
          "presentation_rect": [
            532.0,
            190.0,
            58.0,
            22.0
          ],
          "fontsize": 14,
          "fontname": "Arial",
          "textcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "varname": "sequence_step_label_8",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-123",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            533.0,
            223.0,
            56.0,
            16.0
          ],
          "text": "PITCH",
          "presentation": 1,
          "presentation_rect": [
            533.0,
            223.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step8_pitch"
        }
      },
      {
        "box": {
          "id": "obj-124",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            533.0,
            242.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            533.0,
            242.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step8_pitch",
          "minimum": 12,
          "maximum": 108,
          "format": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-125",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step8_pitch"
        }
      },
      {
        "box": {
          "id": "obj-126",
          "maxclass": "slider",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            550.0,
            280.0,
            22.0,
            60.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            550.0,
            280.0,
            22.0,
            60.0
          ],
          "varname": "ui_seq_step8_velocity",
          "size": 128,
          "min": 0,
          "floatoutput": 0,
          "parameter_enable": 0,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
          "knobcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-127",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step8_velocity"
        }
      },
      {
        "box": {
          "id": "obj-128",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            530.0,
            344.0,
            62.0,
            15.0
          ],
          "text": "VEL",
          "presentation": 1,
          "presentation_rect": [
            530.0,
            344.0,
            62.0,
            15.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "textjustification": 1,
          "varname": "label_seq_step8_velocity"
        }
      },
      {
        "box": {
          "id": "obj-129",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            533.0,
            360.0,
            56.0,
            16.0
          ],
          "text": "GATE",
          "presentation": 1,
          "presentation_rect": [
            533.0,
            360.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step8_gate"
        }
      },
      {
        "box": {
          "id": "obj-130",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            533.0,
            379.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            533.0,
            379.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step8_gate",
          "minimum": 0.01,
          "maximum": 1,
          "format": 6,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0,
          "numdecimalplaces": 3
        }
      },
      {
        "box": {
          "id": "obj-131",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step8_gate"
        }
      },
      {
        "box": {
          "id": "obj-132",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            531.0,
            410.0,
            60.0,
            24.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            531.0,
            410.0,
            60.0,
            24.0
          ],
          "varname": "ui_seq_step8_state",
          "items": [
            "Rest",
            ",",
            "Note",
            ",",
            "Tie"
          ],
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "bgfillcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "color": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "arrowcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "parameter_enable": 0,
          "allowdrag": 0,
          "hint": "Note uses its saved pitch, velocity and Gate fraction. Tie holds the prior pitch/velocity for the complete step and ignores its own three values. Rest releases in Keys/Pulse; Drone holds."
        }
      },
      {
        "box": {
          "id": "obj-133",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step8_state"
        }
      },
      {
        "box": {
          "id": "obj-134",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            600.0,
            182.0,
            66.0,
            258.0
          ],
          "presentation": 1,
          "presentation_rect": [
            600.0,
            182.0,
            66.0,
            258.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "rounded": 8,
          "background": 1,
          "ignoreclick": 1,
          "varname": "sequence_step_panel_9"
        }
      },
      {
        "box": {
          "id": "obj-135",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            604.0,
            190.0,
            58.0,
            22.0
          ],
          "text": "09",
          "presentation": 1,
          "presentation_rect": [
            604.0,
            190.0,
            58.0,
            22.0
          ],
          "fontsize": 14,
          "fontname": "Arial",
          "textcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "varname": "sequence_step_label_9",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-136",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            605.0,
            223.0,
            56.0,
            16.0
          ],
          "text": "PITCH",
          "presentation": 1,
          "presentation_rect": [
            605.0,
            223.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step9_pitch"
        }
      },
      {
        "box": {
          "id": "obj-137",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            605.0,
            242.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            605.0,
            242.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step9_pitch",
          "minimum": 12,
          "maximum": 108,
          "format": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-138",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step9_pitch"
        }
      },
      {
        "box": {
          "id": "obj-139",
          "maxclass": "slider",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            622.0,
            280.0,
            22.0,
            60.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            622.0,
            280.0,
            22.0,
            60.0
          ],
          "varname": "ui_seq_step9_velocity",
          "size": 128,
          "min": 0,
          "floatoutput": 0,
          "parameter_enable": 0,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
          "knobcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-140",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step9_velocity"
        }
      },
      {
        "box": {
          "id": "obj-141",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            602.0,
            344.0,
            62.0,
            15.0
          ],
          "text": "VEL",
          "presentation": 1,
          "presentation_rect": [
            602.0,
            344.0,
            62.0,
            15.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "textjustification": 1,
          "varname": "label_seq_step9_velocity"
        }
      },
      {
        "box": {
          "id": "obj-142",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            605.0,
            360.0,
            56.0,
            16.0
          ],
          "text": "GATE",
          "presentation": 1,
          "presentation_rect": [
            605.0,
            360.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step9_gate"
        }
      },
      {
        "box": {
          "id": "obj-143",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            605.0,
            379.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            605.0,
            379.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step9_gate",
          "minimum": 0.01,
          "maximum": 1,
          "format": 6,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0,
          "numdecimalplaces": 3
        }
      },
      {
        "box": {
          "id": "obj-144",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step9_gate"
        }
      },
      {
        "box": {
          "id": "obj-145",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            603.0,
            410.0,
            60.0,
            24.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            603.0,
            410.0,
            60.0,
            24.0
          ],
          "varname": "ui_seq_step9_state",
          "items": [
            "Rest",
            ",",
            "Note",
            ",",
            "Tie"
          ],
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "bgfillcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "color": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "arrowcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "parameter_enable": 0,
          "allowdrag": 0,
          "hint": "Note uses its saved pitch, velocity and Gate fraction. Tie holds the prior pitch/velocity for the complete step and ignores its own three values. Rest releases in Keys/Pulse; Drone holds."
        }
      },
      {
        "box": {
          "id": "obj-146",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step9_state"
        }
      },
      {
        "box": {
          "id": "obj-147",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            672.0,
            182.0,
            66.0,
            258.0
          ],
          "presentation": 1,
          "presentation_rect": [
            672.0,
            182.0,
            66.0,
            258.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "rounded": 8,
          "background": 1,
          "ignoreclick": 1,
          "varname": "sequence_step_panel_10"
        }
      },
      {
        "box": {
          "id": "obj-148",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            676.0,
            190.0,
            58.0,
            22.0
          ],
          "text": "10",
          "presentation": 1,
          "presentation_rect": [
            676.0,
            190.0,
            58.0,
            22.0
          ],
          "fontsize": 14,
          "fontname": "Arial",
          "textcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "varname": "sequence_step_label_10",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-149",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            677.0,
            223.0,
            56.0,
            16.0
          ],
          "text": "PITCH",
          "presentation": 1,
          "presentation_rect": [
            677.0,
            223.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step10_pitch"
        }
      },
      {
        "box": {
          "id": "obj-150",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            677.0,
            242.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            677.0,
            242.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step10_pitch",
          "minimum": 12,
          "maximum": 108,
          "format": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-151",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step10_pitch"
        }
      },
      {
        "box": {
          "id": "obj-152",
          "maxclass": "slider",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            694.0,
            280.0,
            22.0,
            60.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            694.0,
            280.0,
            22.0,
            60.0
          ],
          "varname": "ui_seq_step10_velocity",
          "size": 128,
          "min": 0,
          "floatoutput": 0,
          "parameter_enable": 0,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
          "knobcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-153",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step10_velocity"
        }
      },
      {
        "box": {
          "id": "obj-154",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            674.0,
            344.0,
            62.0,
            15.0
          ],
          "text": "VEL",
          "presentation": 1,
          "presentation_rect": [
            674.0,
            344.0,
            62.0,
            15.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "textjustification": 1,
          "varname": "label_seq_step10_velocity"
        }
      },
      {
        "box": {
          "id": "obj-155",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            677.0,
            360.0,
            56.0,
            16.0
          ],
          "text": "GATE",
          "presentation": 1,
          "presentation_rect": [
            677.0,
            360.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step10_gate"
        }
      },
      {
        "box": {
          "id": "obj-156",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            677.0,
            379.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            677.0,
            379.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step10_gate",
          "minimum": 0.01,
          "maximum": 1,
          "format": 6,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0,
          "numdecimalplaces": 3
        }
      },
      {
        "box": {
          "id": "obj-157",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step10_gate"
        }
      },
      {
        "box": {
          "id": "obj-158",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            675.0,
            410.0,
            60.0,
            24.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            675.0,
            410.0,
            60.0,
            24.0
          ],
          "varname": "ui_seq_step10_state",
          "items": [
            "Rest",
            ",",
            "Note",
            ",",
            "Tie"
          ],
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "bgfillcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "color": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "arrowcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "parameter_enable": 0,
          "allowdrag": 0,
          "hint": "Note uses its saved pitch, velocity and Gate fraction. Tie holds the prior pitch/velocity for the complete step and ignores its own three values. Rest releases in Keys/Pulse; Drone holds."
        }
      },
      {
        "box": {
          "id": "obj-159",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step10_state"
        }
      },
      {
        "box": {
          "id": "obj-160",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            744.0,
            182.0,
            66.0,
            258.0
          ],
          "presentation": 1,
          "presentation_rect": [
            744.0,
            182.0,
            66.0,
            258.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "rounded": 8,
          "background": 1,
          "ignoreclick": 1,
          "varname": "sequence_step_panel_11"
        }
      },
      {
        "box": {
          "id": "obj-161",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            748.0,
            190.0,
            58.0,
            22.0
          ],
          "text": "11",
          "presentation": 1,
          "presentation_rect": [
            748.0,
            190.0,
            58.0,
            22.0
          ],
          "fontsize": 14,
          "fontname": "Arial",
          "textcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "varname": "sequence_step_label_11",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-162",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            749.0,
            223.0,
            56.0,
            16.0
          ],
          "text": "PITCH",
          "presentation": 1,
          "presentation_rect": [
            749.0,
            223.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step11_pitch"
        }
      },
      {
        "box": {
          "id": "obj-163",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            749.0,
            242.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            749.0,
            242.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step11_pitch",
          "minimum": 12,
          "maximum": 108,
          "format": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-164",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step11_pitch"
        }
      },
      {
        "box": {
          "id": "obj-165",
          "maxclass": "slider",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            766.0,
            280.0,
            22.0,
            60.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            766.0,
            280.0,
            22.0,
            60.0
          ],
          "varname": "ui_seq_step11_velocity",
          "size": 128,
          "min": 0,
          "floatoutput": 0,
          "parameter_enable": 0,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
          "knobcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-166",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step11_velocity"
        }
      },
      {
        "box": {
          "id": "obj-167",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            746.0,
            344.0,
            62.0,
            15.0
          ],
          "text": "VEL",
          "presentation": 1,
          "presentation_rect": [
            746.0,
            344.0,
            62.0,
            15.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "textjustification": 1,
          "varname": "label_seq_step11_velocity"
        }
      },
      {
        "box": {
          "id": "obj-168",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            749.0,
            360.0,
            56.0,
            16.0
          ],
          "text": "GATE",
          "presentation": 1,
          "presentation_rect": [
            749.0,
            360.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step11_gate"
        }
      },
      {
        "box": {
          "id": "obj-169",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            749.0,
            379.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            749.0,
            379.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step11_gate",
          "minimum": 0.01,
          "maximum": 1,
          "format": 6,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0,
          "numdecimalplaces": 3
        }
      },
      {
        "box": {
          "id": "obj-170",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step11_gate"
        }
      },
      {
        "box": {
          "id": "obj-171",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            747.0,
            410.0,
            60.0,
            24.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            747.0,
            410.0,
            60.0,
            24.0
          ],
          "varname": "ui_seq_step11_state",
          "items": [
            "Rest",
            ",",
            "Note",
            ",",
            "Tie"
          ],
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "bgfillcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "color": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "arrowcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "parameter_enable": 0,
          "allowdrag": 0,
          "hint": "Note uses its saved pitch, velocity and Gate fraction. Tie holds the prior pitch/velocity for the complete step and ignores its own three values. Rest releases in Keys/Pulse; Drone holds."
        }
      },
      {
        "box": {
          "id": "obj-172",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step11_state"
        }
      },
      {
        "box": {
          "id": "obj-173",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            816.0,
            182.0,
            66.0,
            258.0
          ],
          "presentation": 1,
          "presentation_rect": [
            816.0,
            182.0,
            66.0,
            258.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "rounded": 8,
          "background": 1,
          "ignoreclick": 1,
          "varname": "sequence_step_panel_12"
        }
      },
      {
        "box": {
          "id": "obj-174",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            820.0,
            190.0,
            58.0,
            22.0
          ],
          "text": "12",
          "presentation": 1,
          "presentation_rect": [
            820.0,
            190.0,
            58.0,
            22.0
          ],
          "fontsize": 14,
          "fontname": "Arial",
          "textcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "varname": "sequence_step_label_12",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-175",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            821.0,
            223.0,
            56.0,
            16.0
          ],
          "text": "PITCH",
          "presentation": 1,
          "presentation_rect": [
            821.0,
            223.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step12_pitch"
        }
      },
      {
        "box": {
          "id": "obj-176",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            821.0,
            242.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            821.0,
            242.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step12_pitch",
          "minimum": 12,
          "maximum": 108,
          "format": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-177",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step12_pitch"
        }
      },
      {
        "box": {
          "id": "obj-178",
          "maxclass": "slider",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            838.0,
            280.0,
            22.0,
            60.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            838.0,
            280.0,
            22.0,
            60.0
          ],
          "varname": "ui_seq_step12_velocity",
          "size": 128,
          "min": 0,
          "floatoutput": 0,
          "parameter_enable": 0,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
          "knobcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-179",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step12_velocity"
        }
      },
      {
        "box": {
          "id": "obj-180",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            818.0,
            344.0,
            62.0,
            15.0
          ],
          "text": "VEL",
          "presentation": 1,
          "presentation_rect": [
            818.0,
            344.0,
            62.0,
            15.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "textjustification": 1,
          "varname": "label_seq_step12_velocity"
        }
      },
      {
        "box": {
          "id": "obj-181",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            821.0,
            360.0,
            56.0,
            16.0
          ],
          "text": "GATE",
          "presentation": 1,
          "presentation_rect": [
            821.0,
            360.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step12_gate"
        }
      },
      {
        "box": {
          "id": "obj-182",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            821.0,
            379.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            821.0,
            379.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step12_gate",
          "minimum": 0.01,
          "maximum": 1,
          "format": 6,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0,
          "numdecimalplaces": 3
        }
      },
      {
        "box": {
          "id": "obj-183",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step12_gate"
        }
      },
      {
        "box": {
          "id": "obj-184",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            819.0,
            410.0,
            60.0,
            24.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            819.0,
            410.0,
            60.0,
            24.0
          ],
          "varname": "ui_seq_step12_state",
          "items": [
            "Rest",
            ",",
            "Note",
            ",",
            "Tie"
          ],
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "bgfillcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "color": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "arrowcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "parameter_enable": 0,
          "allowdrag": 0,
          "hint": "Note uses its saved pitch, velocity and Gate fraction. Tie holds the prior pitch/velocity for the complete step and ignores its own three values. Rest releases in Keys/Pulse; Drone holds."
        }
      },
      {
        "box": {
          "id": "obj-185",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step12_state"
        }
      },
      {
        "box": {
          "id": "obj-186",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            888.0,
            182.0,
            66.0,
            258.0
          ],
          "presentation": 1,
          "presentation_rect": [
            888.0,
            182.0,
            66.0,
            258.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "rounded": 8,
          "background": 1,
          "ignoreclick": 1,
          "varname": "sequence_step_panel_13"
        }
      },
      {
        "box": {
          "id": "obj-187",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            892.0,
            190.0,
            58.0,
            22.0
          ],
          "text": "13",
          "presentation": 1,
          "presentation_rect": [
            892.0,
            190.0,
            58.0,
            22.0
          ],
          "fontsize": 14,
          "fontname": "Arial",
          "textcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "varname": "sequence_step_label_13",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-188",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            893.0,
            223.0,
            56.0,
            16.0
          ],
          "text": "PITCH",
          "presentation": 1,
          "presentation_rect": [
            893.0,
            223.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step13_pitch"
        }
      },
      {
        "box": {
          "id": "obj-189",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            893.0,
            242.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            893.0,
            242.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step13_pitch",
          "minimum": 12,
          "maximum": 108,
          "format": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-190",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step13_pitch"
        }
      },
      {
        "box": {
          "id": "obj-191",
          "maxclass": "slider",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            910.0,
            280.0,
            22.0,
            60.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            910.0,
            280.0,
            22.0,
            60.0
          ],
          "varname": "ui_seq_step13_velocity",
          "size": 128,
          "min": 0,
          "floatoutput": 0,
          "parameter_enable": 0,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
          "knobcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-192",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step13_velocity"
        }
      },
      {
        "box": {
          "id": "obj-193",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            890.0,
            344.0,
            62.0,
            15.0
          ],
          "text": "VEL",
          "presentation": 1,
          "presentation_rect": [
            890.0,
            344.0,
            62.0,
            15.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "textjustification": 1,
          "varname": "label_seq_step13_velocity"
        }
      },
      {
        "box": {
          "id": "obj-194",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            893.0,
            360.0,
            56.0,
            16.0
          ],
          "text": "GATE",
          "presentation": 1,
          "presentation_rect": [
            893.0,
            360.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step13_gate"
        }
      },
      {
        "box": {
          "id": "obj-195",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            893.0,
            379.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            893.0,
            379.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step13_gate",
          "minimum": 0.01,
          "maximum": 1,
          "format": 6,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0,
          "numdecimalplaces": 3
        }
      },
      {
        "box": {
          "id": "obj-196",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step13_gate"
        }
      },
      {
        "box": {
          "id": "obj-197",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            891.0,
            410.0,
            60.0,
            24.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            891.0,
            410.0,
            60.0,
            24.0
          ],
          "varname": "ui_seq_step13_state",
          "items": [
            "Rest",
            ",",
            "Note",
            ",",
            "Tie"
          ],
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "bgfillcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "color": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "arrowcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "parameter_enable": 0,
          "allowdrag": 0,
          "hint": "Note uses its saved pitch, velocity and Gate fraction. Tie holds the prior pitch/velocity for the complete step and ignores its own three values. Rest releases in Keys/Pulse; Drone holds."
        }
      },
      {
        "box": {
          "id": "obj-198",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step13_state"
        }
      },
      {
        "box": {
          "id": "obj-199",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            960.0,
            182.0,
            66.0,
            258.0
          ],
          "presentation": 1,
          "presentation_rect": [
            960.0,
            182.0,
            66.0,
            258.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "rounded": 8,
          "background": 1,
          "ignoreclick": 1,
          "varname": "sequence_step_panel_14"
        }
      },
      {
        "box": {
          "id": "obj-200",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            964.0,
            190.0,
            58.0,
            22.0
          ],
          "text": "14",
          "presentation": 1,
          "presentation_rect": [
            964.0,
            190.0,
            58.0,
            22.0
          ],
          "fontsize": 14,
          "fontname": "Arial",
          "textcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "varname": "sequence_step_label_14",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-201",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            965.0,
            223.0,
            56.0,
            16.0
          ],
          "text": "PITCH",
          "presentation": 1,
          "presentation_rect": [
            965.0,
            223.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step14_pitch"
        }
      },
      {
        "box": {
          "id": "obj-202",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            965.0,
            242.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            965.0,
            242.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step14_pitch",
          "minimum": 12,
          "maximum": 108,
          "format": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-203",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step14_pitch"
        }
      },
      {
        "box": {
          "id": "obj-204",
          "maxclass": "slider",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            982.0,
            280.0,
            22.0,
            60.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            982.0,
            280.0,
            22.0,
            60.0
          ],
          "varname": "ui_seq_step14_velocity",
          "size": 128,
          "min": 0,
          "floatoutput": 0,
          "parameter_enable": 0,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
          "knobcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-205",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step14_velocity"
        }
      },
      {
        "box": {
          "id": "obj-206",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            962.0,
            344.0,
            62.0,
            15.0
          ],
          "text": "VEL",
          "presentation": 1,
          "presentation_rect": [
            962.0,
            344.0,
            62.0,
            15.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "textjustification": 1,
          "varname": "label_seq_step14_velocity"
        }
      },
      {
        "box": {
          "id": "obj-207",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            965.0,
            360.0,
            56.0,
            16.0
          ],
          "text": "GATE",
          "presentation": 1,
          "presentation_rect": [
            965.0,
            360.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step14_gate"
        }
      },
      {
        "box": {
          "id": "obj-208",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            965.0,
            379.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            965.0,
            379.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step14_gate",
          "minimum": 0.01,
          "maximum": 1,
          "format": 6,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0,
          "numdecimalplaces": 3
        }
      },
      {
        "box": {
          "id": "obj-209",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step14_gate"
        }
      },
      {
        "box": {
          "id": "obj-210",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            963.0,
            410.0,
            60.0,
            24.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            963.0,
            410.0,
            60.0,
            24.0
          ],
          "varname": "ui_seq_step14_state",
          "items": [
            "Rest",
            ",",
            "Note",
            ",",
            "Tie"
          ],
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "bgfillcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "color": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "arrowcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "parameter_enable": 0,
          "allowdrag": 0,
          "hint": "Note uses its saved pitch, velocity and Gate fraction. Tie holds the prior pitch/velocity for the complete step and ignores its own three values. Rest releases in Keys/Pulse; Drone holds."
        }
      },
      {
        "box": {
          "id": "obj-211",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step14_state"
        }
      },
      {
        "box": {
          "id": "obj-212",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1032.0,
            182.0,
            66.0,
            258.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1032.0,
            182.0,
            66.0,
            258.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "rounded": 8,
          "background": 1,
          "ignoreclick": 1,
          "varname": "sequence_step_panel_15"
        }
      },
      {
        "box": {
          "id": "obj-213",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1036.0,
            190.0,
            58.0,
            22.0
          ],
          "text": "15",
          "presentation": 1,
          "presentation_rect": [
            1036.0,
            190.0,
            58.0,
            22.0
          ],
          "fontsize": 14,
          "fontname": "Arial",
          "textcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "varname": "sequence_step_label_15",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-214",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1037.0,
            223.0,
            56.0,
            16.0
          ],
          "text": "PITCH",
          "presentation": 1,
          "presentation_rect": [
            1037.0,
            223.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step15_pitch"
        }
      },
      {
        "box": {
          "id": "obj-215",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1037.0,
            242.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            1037.0,
            242.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step15_pitch",
          "minimum": 12,
          "maximum": 108,
          "format": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-216",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step15_pitch"
        }
      },
      {
        "box": {
          "id": "obj-217",
          "maxclass": "slider",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1054.0,
            280.0,
            22.0,
            60.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            1054.0,
            280.0,
            22.0,
            60.0
          ],
          "varname": "ui_seq_step15_velocity",
          "size": 128,
          "min": 0,
          "floatoutput": 0,
          "parameter_enable": 0,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
          "knobcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-218",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step15_velocity"
        }
      },
      {
        "box": {
          "id": "obj-219",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1034.0,
            344.0,
            62.0,
            15.0
          ],
          "text": "VEL",
          "presentation": 1,
          "presentation_rect": [
            1034.0,
            344.0,
            62.0,
            15.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "textjustification": 1,
          "varname": "label_seq_step15_velocity"
        }
      },
      {
        "box": {
          "id": "obj-220",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1037.0,
            360.0,
            56.0,
            16.0
          ],
          "text": "GATE",
          "presentation": 1,
          "presentation_rect": [
            1037.0,
            360.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step15_gate"
        }
      },
      {
        "box": {
          "id": "obj-221",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1037.0,
            379.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            1037.0,
            379.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step15_gate",
          "minimum": 0.01,
          "maximum": 1,
          "format": 6,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0,
          "numdecimalplaces": 3
        }
      },
      {
        "box": {
          "id": "obj-222",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step15_gate"
        }
      },
      {
        "box": {
          "id": "obj-223",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            1035.0,
            410.0,
            60.0,
            24.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            1035.0,
            410.0,
            60.0,
            24.0
          ],
          "varname": "ui_seq_step15_state",
          "items": [
            "Rest",
            ",",
            "Note",
            ",",
            "Tie"
          ],
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "bgfillcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "color": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "arrowcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "parameter_enable": 0,
          "allowdrag": 0,
          "hint": "Note uses its saved pitch, velocity and Gate fraction. Tie holds the prior pitch/velocity for the complete step and ignores its own three values. Rest releases in Keys/Pulse; Drone holds."
        }
      },
      {
        "box": {
          "id": "obj-224",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step15_state"
        }
      },
      {
        "box": {
          "id": "obj-225",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1104.0,
            182.0,
            66.0,
            258.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1104.0,
            182.0,
            66.0,
            258.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "rounded": 8,
          "background": 1,
          "ignoreclick": 1,
          "varname": "sequence_step_panel_16"
        }
      },
      {
        "box": {
          "id": "obj-226",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1108.0,
            190.0,
            58.0,
            22.0
          ],
          "text": "16",
          "presentation": 1,
          "presentation_rect": [
            1108.0,
            190.0,
            58.0,
            22.0
          ],
          "fontsize": 14,
          "fontname": "Arial",
          "textcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "varname": "sequence_step_label_16",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-227",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1109.0,
            223.0,
            56.0,
            16.0
          ],
          "text": "PITCH",
          "presentation": 1,
          "presentation_rect": [
            1109.0,
            223.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step16_pitch"
        }
      },
      {
        "box": {
          "id": "obj-228",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1109.0,
            242.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            1109.0,
            242.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step16_pitch",
          "minimum": 12,
          "maximum": 108,
          "format": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-229",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step16_pitch"
        }
      },
      {
        "box": {
          "id": "obj-230",
          "maxclass": "slider",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1126.0,
            280.0,
            22.0,
            60.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            1126.0,
            280.0,
            22.0,
            60.0
          ],
          "varname": "ui_seq_step16_velocity",
          "size": 128,
          "min": 0,
          "floatoutput": 0,
          "parameter_enable": 0,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
          "knobcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-231",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step16_velocity"
        }
      },
      {
        "box": {
          "id": "obj-232",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1106.0,
            344.0,
            62.0,
            15.0
          ],
          "text": "VEL",
          "presentation": 1,
          "presentation_rect": [
            1106.0,
            344.0,
            62.0,
            15.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "textjustification": 1,
          "varname": "label_seq_step16_velocity"
        }
      },
      {
        "box": {
          "id": "obj-233",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1109.0,
            360.0,
            56.0,
            16.0
          ],
          "text": "GATE",
          "presentation": 1,
          "presentation_rect": [
            1109.0,
            360.0,
            56.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_step16_gate"
        }
      },
      {
        "box": {
          "id": "obj-234",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1109.0,
            379.0,
            56.0,
            26.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            1109.0,
            379.0,
            56.0,
            26.0
          ],
          "varname": "ui_seq_step16_gate",
          "minimum": 0.01,
          "maximum": 1,
          "format": 6,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0,
          "numdecimalplaces": 3
        }
      },
      {
        "box": {
          "id": "obj-235",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step16_gate"
        }
      },
      {
        "box": {
          "id": "obj-236",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            1107.0,
            410.0,
            60.0,
            24.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            1107.0,
            410.0,
            60.0,
            24.0
          ],
          "varname": "ui_seq_step16_state",
          "items": [
            "Rest",
            ",",
            "Note",
            ",",
            "Tie"
          ],
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "bgfillcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "color": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "arrowcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "parameter_enable": 0,
          "allowdrag": 0,
          "hint": "Note uses its saved pitch, velocity and Gate fraction. Tie holds the prior pitch/velocity for the complete step and ignores its own three values. Rest releases in Keys/Pulse; Drone holds."
        }
      },
      {
        "box": {
          "id": "obj-237",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_step16_state"
        }
      },
      {
        "box": {
          "id": "obj-238",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            462.0,
            1152.0,
            140.0
          ],
          "presentation": 1,
          "presentation_rect": [
            24.0,
            462.0,
            1152.0,
            140.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "rounded": 8,
          "background": 1,
          "ignoreclick": 1,
          "varname": "sequence_lane_panel_1"
        }
      },
      {
        "box": {
          "id": "obj-239",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            36.0,
            474.0,
            100.0,
            24.0
          ],
          "text": "MOD 1",
          "presentation": 1,
          "presentation_rect": [
            36.0,
            474.0,
            100.0,
            24.0
          ],
          "fontsize": 16,
          "fontname": "Arial",
          "textcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-240",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            144.0,
            472.0,
            470.0,
            16.0
          ],
          "text": "DESTINATION",
          "presentation": 1,
          "presentation_rect": [
            144.0,
            472.0,
            470.0,
            16.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-241",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            144.0,
            491.0,
            470.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            144.0,
            491.0,
            470.0,
            28.0
          ],
          "varname": "ui_seq_lane1_target",
          "items": [
            "Off",
            ",",
            "Shared \u00b7 Pitch (100% = 12 st)",
            ",",
            "Coupled \u00b7 A pulse width",
            ",",
            "Coupled \u00b7 B pulse width",
            ",",
            "Coupled \u00b7 A fold",
            ",",
            "Coupled \u00b7 B fold",
            ",",
            "Coupled \u00b7 A bias",
            ",",
            "Coupled \u00b7 B bias",
            ",",
            "Coupled \u00b7 A sub mix",
            ",",
            "Coupled \u00b7 B sub mix",
            ",",
            "Coupled \u00b7 A level",
            ",",
            "Coupled \u00b7 B level",
            ",",
            "Coupled \u00b7 B/A ratio",
            ",",
            "Coupled \u00b7 B detune",
            ",",
            "Coupled \u00b7 FM A \u2192 B",
            ",",
            "Coupled \u00b7 FM B \u2192 A",
            ",",
            "Coupled \u00b7 PM A \u2192 B",
            ",",
            "Coupled \u00b7 PM B \u2192 A",
            ",",
            "Coupled \u00b7 self PM",
            ",",
            "Coupled \u00b7 FM/PM index",
            ",",
            "Coupled \u00b7 stereo fold",
            ",",
            "Shared amp \u00b7 attack",
            ",",
            "Shared amp \u00b7 decay",
            ",",
            "Shared amp \u00b7 sustain",
            ",",
            "Shared amp \u00b7 release",
            ",",
            "Coupled \u00b7 timbre attack",
            ",",
            "Coupled \u00b7 timbre decay",
            ",",
            "Coupled \u00b7 timbre sustain",
            ",",
            "Coupled \u00b7 timbre release",
            ",",
            "Coupled \u00b7 envelope \u2192 index",
            ",",
            "Coupled \u00b7 envelope \u2192 fold",
            ",",
            "Plaits / Warps \u00b7 A Harmonics",
            ",",
            "Plaits / Warps \u00b7 A Timbre",
            ",",
            "Plaits / Warps \u00b7 A Morph",
            ",",
            "Plaits / Warps \u00b7 B Harmonics",
            ",",
            "Plaits / Warps \u00b7 B Timbre",
            ",",
            "Plaits / Warps \u00b7 B Morph",
            ",",
            "Plaits / Warps \u00b7 A OUT/AUX",
            ",",
            "Plaits / Warps \u00b7 B OUT/AUX",
            ",",
            "Plaits / Warps \u00b7 B interval",
            ",",
            "Plaits / Warps \u00b7 B cents",
            ",",
            "Plaits / Warps \u00b7 Warps algorithm",
            ",",
            "Plaits / Warps \u00b7 Warps shape",
            ",",
            "Plaits / Warps \u00b7 Dry A/B balance",
            ",",
            "Plaits / Warps \u00b7 Dry width",
            ",",
            "Plaits / Warps \u00b7 Processed mix",
            ",",
            "Expanded \u00b7 A Semitones",
            ",",
            "Expanded \u00b7 A Cents",
            ",",
            "Expanded \u00b7 A Level",
            ",",
            "Expanded \u00b7 A Pan",
            ",",
            "Expanded \u00b7 A Fold",
            ",",
            "Expanded \u00b7 A Bias",
            ",",
            "Expanded \u00b7 A Pulse width",
            ",",
            "Expanded \u00b7 A Position",
            ",",
            "Expanded \u00b7 A Row",
            ",",
            "Expanded \u00b7 A Column",
            ",",
            "Expanded \u00b7 A Ratio stretch",
            ",",
            "Expanded \u00b7 A Spectral tilt",
            ",",
            "Expanded \u00b7 A Odd / even",
            ",",
            "Expanded \u00b7 A Detune cents",
            ",",
            "Expanded \u00b7 A Stereo spread",
            ",",
            "Expanded \u00b7 A Phase bend",
            ",",
            "Expanded \u00b7 A Resonance ratio",
            ",",
            "Expanded \u00b7 A X offset",
            ",",
            "Expanded \u00b7 A Y offset",
            ",",
            "Expanded \u00b7 A Orbit radius",
            ",",
            "Expanded \u00b7 A Y / X ratio",
            ",",
            "Expanded \u00b7 A Surface detail",
            ",",
            "Expanded \u00b7 A Motion speed",
            ",",
            "Expanded \u00b7 A Spring tension",
            ",",
            "Expanded \u00b7 A Damping",
            ",",
            "Expanded \u00b7 A Strike position",
            ",",
            "Expanded \u00b7 A Strike energy",
            ",",
            "Expanded \u00b7 A Audio excitation",
            ",",
            "Expanded \u00b7 B Semitones",
            ",",
            "Expanded \u00b7 B Cents",
            ",",
            "Expanded \u00b7 B Level",
            ",",
            "Expanded \u00b7 B Pan",
            ",",
            "Expanded \u00b7 B Fold",
            ",",
            "Expanded \u00b7 B Bias",
            ",",
            "Expanded \u00b7 B Pulse width",
            ",",
            "Expanded \u00b7 B Position",
            ",",
            "Expanded \u00b7 B Row",
            ",",
            "Expanded \u00b7 B Column",
            ",",
            "Expanded \u00b7 B Ratio stretch",
            ",",
            "Expanded \u00b7 B Spectral tilt",
            ",",
            "Expanded \u00b7 B Odd / even",
            ",",
            "Expanded \u00b7 B Detune cents",
            ",",
            "Expanded \u00b7 B Stereo spread",
            ",",
            "Expanded \u00b7 B Phase bend",
            ",",
            "Expanded \u00b7 B Resonance ratio",
            ",",
            "Expanded \u00b7 B X offset",
            ",",
            "Expanded \u00b7 B Y offset",
            ",",
            "Expanded \u00b7 B Orbit radius",
            ",",
            "Expanded \u00b7 B Y / X ratio",
            ",",
            "Expanded \u00b7 B Surface detail",
            ",",
            "Expanded \u00b7 B Motion speed",
            ",",
            "Expanded \u00b7 B Spring tension",
            ",",
            "Expanded \u00b7 B Damping",
            ",",
            "Expanded \u00b7 B Strike position",
            ",",
            "Expanded \u00b7 B Strike energy",
            ",",
            "Expanded \u00b7 B Audio excitation",
            ",",
            "Expanded \u00b7 B / A ratio",
            ",",
            "Expanded \u00b7 FM A \u2192 B",
            ",",
            "Expanded \u00b7 FM B \u2192 A",
            ",",
            "Expanded \u00b7 PM A \u2192 B",
            ",",
            "Expanded \u00b7 PM B \u2192 A",
            ",",
            "Expanded \u00b7 Self PM",
            ",",
            "Expanded \u00b7 FM / PM index",
            ",",
            "Expanded \u00b7 A Analysis Hz",
            ",",
            "Expanded \u00b7 A Response ms",
            ",",
            "Expanded \u00b7 A Spectrum frame",
            ",",
            "Expanded \u00b7 A Spectral tilt",
            ",",
            "Expanded \u00b7 A Spectral blur",
            ",",
            "Expanded \u00b7 A Source position",
            ",",
            "Expanded \u00b7 A Grain ms",
            ",",
            "Expanded \u00b7 A Density / s",
            ",",
            "Expanded \u00b7 A Transpose st",
            ",",
            "Expanded \u00b7 A Position scatter",
            ",",
            "Expanded \u00b7 A Pitch scatter st",
            ",",
            "Expanded \u00b7 A Grain stereo",
            ",",
            "Expanded \u00b7 B Analysis Hz",
            ",",
            "Expanded \u00b7 B Response ms",
            ",",
            "Expanded \u00b7 B Spectrum frame",
            ",",
            "Expanded \u00b7 B Spectral tilt",
            ",",
            "Expanded \u00b7 B Spectral blur",
            ",",
            "Expanded \u00b7 B Source position",
            ",",
            "Expanded \u00b7 B Grain ms",
            ",",
            "Expanded \u00b7 B Density / s",
            ",",
            "Expanded \u00b7 B Transpose st",
            ",",
            "Expanded \u00b7 B Position scatter",
            ",",
            "Expanded \u00b7 B Pitch scatter st",
            ",",
            "Expanded \u00b7 B Grain stereo",
            ",",
            "Plaits / Warps \u00b7 A Speech speed",
            ",",
            "Plaits / Warps \u00b7 A Speech prosody",
            ",",
            "Plaits / Warps \u00b7 B Speech speed",
            ",",
            "Plaits / Warps \u00b7 B Speech prosody",
            ",",
            "Plaits / Warps \u00b7 A LPG colour",
            ",",
            "Plaits / Warps \u00b7 B LPG colour"
          ],
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "bgfillcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "color": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "arrowcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "parameter_enable": 0,
          "allowdrag": 0
        }
      },
      {
        "box": {
          "id": "obj-242",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_lane1_target"
        }
      },
      {
        "box": {
          "id": "obj-243",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            632.0,
            472.0,
            140.0,
            16.0
          ],
          "text": "SIGNED AMOUNT",
          "presentation": 1,
          "presentation_rect": [
            632.0,
            472.0,
            140.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_lane1_amount"
        }
      },
      {
        "box": {
          "id": "obj-244",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            632.0,
            491.0,
            140.0,
            26.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            632.0,
            491.0,
            140.0,
            26.0
          ],
          "varname": "ui_seq_lane1_amount",
          "minimum": -1,
          "maximum": 1,
          "format": 6,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-245",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_lane1_amount"
        }
      },
      {
        "box": {
          "id": "obj-246",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            790.0,
            478.0,
            370.0,
            42.0
          ],
          "text": "Off \u00b7 values kept",
          "presentation": 1,
          "presentation_rect": [
            790.0,
            478.0,
            370.0,
            42.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "sequence_lane_status_1"
        }
      },
      {
        "box": {
          "id": "obj-247",
          "maxclass": "multislider",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            36.0,
            532.0,
            1128.0,
            55.0
          ],
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            36.0,
            532.0,
            1128.0,
            55.0
          ],
          "varname": "sequence_lane_values_1",
          "size": 16,
          "setminmax": [
            -1.0,
            1.0
          ],
          "setstyle": 1,
          "settype": 1,
          "signed": 1,
          "contdata": 1,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
          "slidercolor": [
            0.3,
            0.78,
            0.95,
            1.0
          ],
          "candycane": 0,
          "spacing": 3,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-248",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "prepend lane 1"
        }
      },
      {
        "box": {
          "id": "obj-249",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            618.0,
            1152.0,
            140.0
          ],
          "presentation": 1,
          "presentation_rect": [
            24.0,
            618.0,
            1152.0,
            140.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "rounded": 8,
          "background": 1,
          "ignoreclick": 1,
          "varname": "sequence_lane_panel_2"
        }
      },
      {
        "box": {
          "id": "obj-250",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            36.0,
            630.0,
            100.0,
            24.0
          ],
          "text": "MOD 2",
          "presentation": 1,
          "presentation_rect": [
            36.0,
            630.0,
            100.0,
            24.0
          ],
          "fontsize": 16,
          "fontname": "Arial",
          "textcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-251",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            144.0,
            628.0,
            470.0,
            16.0
          ],
          "text": "DESTINATION",
          "presentation": 1,
          "presentation_rect": [
            144.0,
            628.0,
            470.0,
            16.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-252",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            144.0,
            647.0,
            470.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            144.0,
            647.0,
            470.0,
            28.0
          ],
          "varname": "ui_seq_lane2_target",
          "items": [
            "Off",
            ",",
            "Shared \u00b7 Pitch (100% = 12 st)",
            ",",
            "Coupled \u00b7 A pulse width",
            ",",
            "Coupled \u00b7 B pulse width",
            ",",
            "Coupled \u00b7 A fold",
            ",",
            "Coupled \u00b7 B fold",
            ",",
            "Coupled \u00b7 A bias",
            ",",
            "Coupled \u00b7 B bias",
            ",",
            "Coupled \u00b7 A sub mix",
            ",",
            "Coupled \u00b7 B sub mix",
            ",",
            "Coupled \u00b7 A level",
            ",",
            "Coupled \u00b7 B level",
            ",",
            "Coupled \u00b7 B/A ratio",
            ",",
            "Coupled \u00b7 B detune",
            ",",
            "Coupled \u00b7 FM A \u2192 B",
            ",",
            "Coupled \u00b7 FM B \u2192 A",
            ",",
            "Coupled \u00b7 PM A \u2192 B",
            ",",
            "Coupled \u00b7 PM B \u2192 A",
            ",",
            "Coupled \u00b7 self PM",
            ",",
            "Coupled \u00b7 FM/PM index",
            ",",
            "Coupled \u00b7 stereo fold",
            ",",
            "Shared amp \u00b7 attack",
            ",",
            "Shared amp \u00b7 decay",
            ",",
            "Shared amp \u00b7 sustain",
            ",",
            "Shared amp \u00b7 release",
            ",",
            "Coupled \u00b7 timbre attack",
            ",",
            "Coupled \u00b7 timbre decay",
            ",",
            "Coupled \u00b7 timbre sustain",
            ",",
            "Coupled \u00b7 timbre release",
            ",",
            "Coupled \u00b7 envelope \u2192 index",
            ",",
            "Coupled \u00b7 envelope \u2192 fold",
            ",",
            "Plaits / Warps \u00b7 A Harmonics",
            ",",
            "Plaits / Warps \u00b7 A Timbre",
            ",",
            "Plaits / Warps \u00b7 A Morph",
            ",",
            "Plaits / Warps \u00b7 B Harmonics",
            ",",
            "Plaits / Warps \u00b7 B Timbre",
            ",",
            "Plaits / Warps \u00b7 B Morph",
            ",",
            "Plaits / Warps \u00b7 A OUT/AUX",
            ",",
            "Plaits / Warps \u00b7 B OUT/AUX",
            ",",
            "Plaits / Warps \u00b7 B interval",
            ",",
            "Plaits / Warps \u00b7 B cents",
            ",",
            "Plaits / Warps \u00b7 Warps algorithm",
            ",",
            "Plaits / Warps \u00b7 Warps shape",
            ",",
            "Plaits / Warps \u00b7 Dry A/B balance",
            ",",
            "Plaits / Warps \u00b7 Dry width",
            ",",
            "Plaits / Warps \u00b7 Processed mix",
            ",",
            "Expanded \u00b7 A Semitones",
            ",",
            "Expanded \u00b7 A Cents",
            ",",
            "Expanded \u00b7 A Level",
            ",",
            "Expanded \u00b7 A Pan",
            ",",
            "Expanded \u00b7 A Fold",
            ",",
            "Expanded \u00b7 A Bias",
            ",",
            "Expanded \u00b7 A Pulse width",
            ",",
            "Expanded \u00b7 A Position",
            ",",
            "Expanded \u00b7 A Row",
            ",",
            "Expanded \u00b7 A Column",
            ",",
            "Expanded \u00b7 A Ratio stretch",
            ",",
            "Expanded \u00b7 A Spectral tilt",
            ",",
            "Expanded \u00b7 A Odd / even",
            ",",
            "Expanded \u00b7 A Detune cents",
            ",",
            "Expanded \u00b7 A Stereo spread",
            ",",
            "Expanded \u00b7 A Phase bend",
            ",",
            "Expanded \u00b7 A Resonance ratio",
            ",",
            "Expanded \u00b7 A X offset",
            ",",
            "Expanded \u00b7 A Y offset",
            ",",
            "Expanded \u00b7 A Orbit radius",
            ",",
            "Expanded \u00b7 A Y / X ratio",
            ",",
            "Expanded \u00b7 A Surface detail",
            ",",
            "Expanded \u00b7 A Motion speed",
            ",",
            "Expanded \u00b7 A Spring tension",
            ",",
            "Expanded \u00b7 A Damping",
            ",",
            "Expanded \u00b7 A Strike position",
            ",",
            "Expanded \u00b7 A Strike energy",
            ",",
            "Expanded \u00b7 A Audio excitation",
            ",",
            "Expanded \u00b7 B Semitones",
            ",",
            "Expanded \u00b7 B Cents",
            ",",
            "Expanded \u00b7 B Level",
            ",",
            "Expanded \u00b7 B Pan",
            ",",
            "Expanded \u00b7 B Fold",
            ",",
            "Expanded \u00b7 B Bias",
            ",",
            "Expanded \u00b7 B Pulse width",
            ",",
            "Expanded \u00b7 B Position",
            ",",
            "Expanded \u00b7 B Row",
            ",",
            "Expanded \u00b7 B Column",
            ",",
            "Expanded \u00b7 B Ratio stretch",
            ",",
            "Expanded \u00b7 B Spectral tilt",
            ",",
            "Expanded \u00b7 B Odd / even",
            ",",
            "Expanded \u00b7 B Detune cents",
            ",",
            "Expanded \u00b7 B Stereo spread",
            ",",
            "Expanded \u00b7 B Phase bend",
            ",",
            "Expanded \u00b7 B Resonance ratio",
            ",",
            "Expanded \u00b7 B X offset",
            ",",
            "Expanded \u00b7 B Y offset",
            ",",
            "Expanded \u00b7 B Orbit radius",
            ",",
            "Expanded \u00b7 B Y / X ratio",
            ",",
            "Expanded \u00b7 B Surface detail",
            ",",
            "Expanded \u00b7 B Motion speed",
            ",",
            "Expanded \u00b7 B Spring tension",
            ",",
            "Expanded \u00b7 B Damping",
            ",",
            "Expanded \u00b7 B Strike position",
            ",",
            "Expanded \u00b7 B Strike energy",
            ",",
            "Expanded \u00b7 B Audio excitation",
            ",",
            "Expanded \u00b7 B / A ratio",
            ",",
            "Expanded \u00b7 FM A \u2192 B",
            ",",
            "Expanded \u00b7 FM B \u2192 A",
            ",",
            "Expanded \u00b7 PM A \u2192 B",
            ",",
            "Expanded \u00b7 PM B \u2192 A",
            ",",
            "Expanded \u00b7 Self PM",
            ",",
            "Expanded \u00b7 FM / PM index",
            ",",
            "Expanded \u00b7 A Analysis Hz",
            ",",
            "Expanded \u00b7 A Response ms",
            ",",
            "Expanded \u00b7 A Spectrum frame",
            ",",
            "Expanded \u00b7 A Spectral tilt",
            ",",
            "Expanded \u00b7 A Spectral blur",
            ",",
            "Expanded \u00b7 A Source position",
            ",",
            "Expanded \u00b7 A Grain ms",
            ",",
            "Expanded \u00b7 A Density / s",
            ",",
            "Expanded \u00b7 A Transpose st",
            ",",
            "Expanded \u00b7 A Position scatter",
            ",",
            "Expanded \u00b7 A Pitch scatter st",
            ",",
            "Expanded \u00b7 A Grain stereo",
            ",",
            "Expanded \u00b7 B Analysis Hz",
            ",",
            "Expanded \u00b7 B Response ms",
            ",",
            "Expanded \u00b7 B Spectrum frame",
            ",",
            "Expanded \u00b7 B Spectral tilt",
            ",",
            "Expanded \u00b7 B Spectral blur",
            ",",
            "Expanded \u00b7 B Source position",
            ",",
            "Expanded \u00b7 B Grain ms",
            ",",
            "Expanded \u00b7 B Density / s",
            ",",
            "Expanded \u00b7 B Transpose st",
            ",",
            "Expanded \u00b7 B Position scatter",
            ",",
            "Expanded \u00b7 B Pitch scatter st",
            ",",
            "Expanded \u00b7 B Grain stereo",
            ",",
            "Plaits / Warps \u00b7 A Speech speed",
            ",",
            "Plaits / Warps \u00b7 A Speech prosody",
            ",",
            "Plaits / Warps \u00b7 B Speech speed",
            ",",
            "Plaits / Warps \u00b7 B Speech prosody",
            ",",
            "Plaits / Warps \u00b7 A LPG colour",
            ",",
            "Plaits / Warps \u00b7 B LPG colour"
          ],
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "bgfillcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "color": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "arrowcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "parameter_enable": 0,
          "allowdrag": 0
        }
      },
      {
        "box": {
          "id": "obj-253",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1475.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_lane2_target"
        }
      },
      {
        "box": {
          "id": "obj-254",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            632.0,
            628.0,
            140.0,
            16.0
          ],
          "text": "SIGNED AMOUNT",
          "presentation": 1,
          "presentation_rect": [
            632.0,
            628.0,
            140.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_seq_lane2_amount"
        }
      },
      {
        "box": {
          "id": "obj-255",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            632.0,
            647.0,
            140.0,
            26.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            632.0,
            647.0,
            140.0,
            26.0
          ],
          "varname": "ui_seq_lane2_amount",
          "minimum": -1,
          "maximum": 1,
          "format": 6,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "fontsize": 12,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-256",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1475.0,
            165.0,
            22.0
          ],
          "text": "prepend param seq_lane2_amount"
        }
      },
      {
        "box": {
          "id": "obj-257",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            790.0,
            634.0,
            370.0,
            42.0
          ],
          "text": "Off \u00b7 values kept",
          "presentation": 1,
          "presentation_rect": [
            790.0,
            634.0,
            370.0,
            42.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "sequence_lane_status_2"
        }
      },
      {
        "box": {
          "id": "obj-258",
          "maxclass": "multislider",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            36.0,
            688.0,
            1128.0,
            55.0
          ],
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            36.0,
            688.0,
            1128.0,
            55.0
          ],
          "varname": "sequence_lane_values_2",
          "size": 16,
          "setminmax": [
            -1.0,
            1.0
          ],
          "setstyle": 1,
          "settype": 1,
          "signed": 1,
          "contdata": 1,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
          "slidercolor": [
            0.3,
            0.78,
            0.95,
            1.0
          ],
          "candycane": 0,
          "spacing": 3,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-259",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1475.0,
            165.0,
            22.0
          ],
          "text": "prepend lane 2"
        }
      },
      {
        "box": {
          "id": "obj-260",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            780.0,
            1152.0,
            20.0
          ],
          "text": "Gate applies to Note only. Tie holds the prior pitch/velocity for the full step; its own pitch, velocity and Gate are kept but unused.",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            780.0,
            1152.0,
            20.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-261",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            804.0,
            1152.0,
            20.0
          ],
          "text": "These lanes have their own destinations and amounts. All16 Global Motion routes remain available. Stop returns both lane signals to zero.",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            804.0,
            1152.0,
            20.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-262",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1475.0,
            165.0,
            22.0
          ],
          "text": "r #1-sequencer-ui",
          "varname": "sequence_accepted_state"
        }
      },
      {
        "box": {
          "id": "obj-263",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1475.0,
            165.0,
            22.0
          ],
          "text": "r #1-panel-state",
          "varname": "sequence_host_context"
        }
      },
      {
        "box": {
          "id": "obj-264",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1475.0,
            165.0,
            22.0
          ],
          "text": "loadmess init"
        }
      },
      {
        "box": {
          "id": "obj-265",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            850.0,
            30.0,
            22.0
          ],
          "text": "inlet"
        }
      }
    ],
    "lines": [
      {
        "patchline": {
          "source": [
            "obj-4",
            0
          ],
          "destination": [
            "obj-5",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-5",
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
            "obj-8",
            0
          ],
          "destination": [
            "obj-9",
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
            "obj-1",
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
            "obj-13",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-13",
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
            "obj-18",
            0
          ],
          "destination": [
            "obj-19",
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
            "obj-24",
            0
          ],
          "destination": [
            "obj-25",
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
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-27",
            0
          ],
          "destination": [
            "obj-28",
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
            "obj-1",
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
            "obj-34",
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
            "obj-1",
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
            "obj-36",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-36",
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
            "obj-40",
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
      },
      {
        "patchline": {
          "source": [
            "obj-46",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-47",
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
            "obj-48",
            0
          ],
          "destination": [
            "obj-49",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-49",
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
            "obj-52",
            0
          ],
          "destination": [
            "obj-53",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-53",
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
            "obj-54",
            0
          ],
          "destination": [
            "obj-55",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-55",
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
            "obj-59",
            0
          ],
          "destination": [
            "obj-60",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-60",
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
            "obj-61",
            0
          ],
          "destination": [
            "obj-62",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-62",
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
            "obj-65",
            0
          ],
          "destination": [
            "obj-66",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-66",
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
            "obj-67",
            0
          ],
          "destination": [
            "obj-68",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-68",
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
            "obj-72",
            0
          ],
          "destination": [
            "obj-73",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-73",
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
            "obj-74",
            0
          ],
          "destination": [
            "obj-75",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-75",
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
            "obj-78",
            0
          ],
          "destination": [
            "obj-79",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-79",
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
            "obj-80",
            0
          ],
          "destination": [
            "obj-81",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-81",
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
            "obj-85",
            0
          ],
          "destination": [
            "obj-86",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-86",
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
            "obj-87",
            0
          ],
          "destination": [
            "obj-88",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-88",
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
            "obj-91",
            0
          ],
          "destination": [
            "obj-92",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-92",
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
            "obj-93",
            0
          ],
          "destination": [
            "obj-94",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-94",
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
            "obj-98",
            0
          ],
          "destination": [
            "obj-99",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-99",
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
            "obj-100",
            0
          ],
          "destination": [
            "obj-101",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-101",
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
            "obj-104",
            0
          ],
          "destination": [
            "obj-105",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-105",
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
            "obj-106",
            0
          ],
          "destination": [
            "obj-107",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-107",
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
            "obj-111",
            0
          ],
          "destination": [
            "obj-112",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-112",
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
            "obj-113",
            0
          ],
          "destination": [
            "obj-114",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-114",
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
            "obj-117",
            0
          ],
          "destination": [
            "obj-118",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-118",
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
            "obj-119",
            0
          ],
          "destination": [
            "obj-120",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-120",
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
            "obj-124",
            0
          ],
          "destination": [
            "obj-125",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-125",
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
            "obj-126",
            0
          ],
          "destination": [
            "obj-127",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-127",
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
            "obj-130",
            0
          ],
          "destination": [
            "obj-131",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-131",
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
            "obj-132",
            0
          ],
          "destination": [
            "obj-133",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-133",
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
            "obj-137",
            0
          ],
          "destination": [
            "obj-138",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-138",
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
            "obj-139",
            0
          ],
          "destination": [
            "obj-140",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-140",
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
            "obj-143",
            0
          ],
          "destination": [
            "obj-144",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-144",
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
            "obj-145",
            0
          ],
          "destination": [
            "obj-146",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-146",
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
            "obj-150",
            0
          ],
          "destination": [
            "obj-151",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-151",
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
            "obj-152",
            0
          ],
          "destination": [
            "obj-153",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-153",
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
            "obj-156",
            0
          ],
          "destination": [
            "obj-157",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-157",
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
            "obj-158",
            0
          ],
          "destination": [
            "obj-159",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-159",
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
            "obj-163",
            0
          ],
          "destination": [
            "obj-164",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-164",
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
            "obj-165",
            0
          ],
          "destination": [
            "obj-166",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-166",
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
            "obj-169",
            0
          ],
          "destination": [
            "obj-170",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-170",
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
            "obj-171",
            0
          ],
          "destination": [
            "obj-172",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-172",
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
            "obj-176",
            0
          ],
          "destination": [
            "obj-177",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-177",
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
            "obj-178",
            0
          ],
          "destination": [
            "obj-179",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-179",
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
            "obj-182",
            0
          ],
          "destination": [
            "obj-183",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-183",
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
            "obj-184",
            0
          ],
          "destination": [
            "obj-185",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-185",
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
            "obj-189",
            0
          ],
          "destination": [
            "obj-190",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-190",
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
            "obj-191",
            0
          ],
          "destination": [
            "obj-192",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-192",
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
            "obj-195",
            0
          ],
          "destination": [
            "obj-196",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-196",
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
            "obj-197",
            0
          ],
          "destination": [
            "obj-198",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-198",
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
            "obj-202",
            0
          ],
          "destination": [
            "obj-203",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-203",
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
            "obj-204",
            0
          ],
          "destination": [
            "obj-205",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-205",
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
            "obj-208",
            0
          ],
          "destination": [
            "obj-209",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-209",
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
            "obj-210",
            0
          ],
          "destination": [
            "obj-211",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-211",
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
            "obj-215",
            0
          ],
          "destination": [
            "obj-216",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-216",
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
            "obj-217",
            0
          ],
          "destination": [
            "obj-218",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-218",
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
            "obj-221",
            0
          ],
          "destination": [
            "obj-222",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-222",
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
            "obj-223",
            0
          ],
          "destination": [
            "obj-224",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-224",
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
            "obj-228",
            0
          ],
          "destination": [
            "obj-229",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-229",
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
            "obj-230",
            0
          ],
          "destination": [
            "obj-231",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-231",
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
            "obj-234",
            0
          ],
          "destination": [
            "obj-235",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-235",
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
            "obj-236",
            0
          ],
          "destination": [
            "obj-237",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-237",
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
            "obj-241",
            0
          ],
          "destination": [
            "obj-242",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-242",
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
            "obj-244",
            0
          ],
          "destination": [
            "obj-245",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-245",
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
            "obj-247",
            0
          ],
          "destination": [
            "obj-248",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-248",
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
            "obj-252",
            0
          ],
          "destination": [
            "obj-253",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-253",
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
            "obj-255",
            0
          ],
          "destination": [
            "obj-256",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-256",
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
            "obj-258",
            0
          ],
          "destination": [
            "obj-259",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-259",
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
            "obj-262",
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
            "obj-263",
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
            "obj-264",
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
            "obj-265",
            0
          ],
          "destination": [
            "obj-1",
            0
          ]
        }
      }
    ],
    "autosave": 0,
    "dependency_cache": [
      {
        "name": "sequence_ui.js",
        "type": "TEXT",
        "implicit": 1
      }
    ]
  }
}
