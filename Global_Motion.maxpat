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
      0.0,
      0.0,
      1120.0,
      900.0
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
          "text": "js global_motion_ui.js #1",
          "varname": "global_motion_ui"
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
            390.0,
            32.0
          ],
          "text": "GLOBAL MOTION",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            16.0,
            390.0,
            32.0
          ],
          "fontsize": 23,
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
            650.0,
            20.0
          ],
          "text": "4 LFOs + two envelopes \u00b7 16 independent routes \u00b7 v0.11.0",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            52.0,
            650.0,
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
            710.0,
            20.0,
            120.0,
            32.0
          ],
          "text": "PLAY",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            710.0,
            20.0,
            120.0,
            32.0
          ],
          "mode": 0,
          "texton": "PLAY",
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
          "varname": "motion_play"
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
          "text": "command toggle_play",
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
            842.0,
            20.0,
            88.0,
            32.0
          ],
          "text": "HIT",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            842.0,
            20.0,
            88.0,
            32.0
          ],
          "mode": 0,
          "texton": "HIT",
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
          "varname": "motion_hit"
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
          "text": "command hit",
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
            942.0,
            20.0,
            150.0,
            32.0
          ],
          "text": "PANIC",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            942.0,
            20.0,
            150.0,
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
          "varname": "motion_panic"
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
          "text": "command panic",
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
            710.0,
            57.0,
            382.0,
            18.0
          ],
          "text": "Stopped",
          "presentation": 1,
          "presentation_rect": [
            710.0,
            57.0,
            382.0,
            18.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "varname": "motion_transport_status"
        }
      },
      {
        "box": {
          "id": "obj-11",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            24.0,
            80.0,
            138.0,
            28.0
          ],
          "text": "LFO 1\u20132",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            24.0,
            80.0,
            138.0,
            28.0
          ],
          "mode": 0,
          "texton": "LFO 1\u20132",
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
          "varname": "motion_lfo_bank_0"
        }
      },
      {
        "box": {
          "id": "obj-12",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "lfo_bank 0",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-13",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            174.0,
            80.0,
            138.0,
            28.0
          ],
          "text": "LFO 3\u20134",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            174.0,
            80.0,
            138.0,
            28.0
          ],
          "mode": 0,
          "texton": "LFO 3\u20134",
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
          "varname": "motion_lfo_bank_1"
        }
      },
      {
        "box": {
          "id": "obj-14",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "lfo_bank 1",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-15",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            330.0,
            85.0,
            762.0,
            20.0
          ],
          "text": "",
          "presentation": 1,
          "presentation_rect": [
            330.0,
            85.0,
            762.0,
            20.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "motion_lfo_bank_status"
        }
      },
      {
        "box": {
          "id": "obj-16",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            120.0,
            522.0,
            190.0
          ],
          "presentation": 1,
          "presentation_rect": [
            24.0,
            120.0,
            522.0,
            190.0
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
          "varname": "motion_lfos_obj-16",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-17",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            130.0,
            80.0,
            24.0
          ],
          "text": "LFO 1",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            130.0,
            80.0,
            24.0
          ],
          "fontsize": 16,
          "fontname": "Arial",
          "textcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "varname": "motion_lfos_obj-17",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-18",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            134.0,
            132.0,
            100.0,
            24.0
          ],
          "presentation": 1,
          "presentation_rect": [
            134.0,
            132.0,
            100.0,
            24.0
          ],
          "varname": "motion_meter_1",
          "filename": "global_motion_meter.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Actual source output from the audio engine. Static while DSP is off.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-19",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            246.0,
            130.0,
            174.0,
            26.0
          ],
          "presentation": 1,
          "presentation_rect": [
            246.0,
            130.0,
            174.0,
            26.0
          ],
          "varname": "lfo_curve_1",
          "filename": "synth_visual.js",
          "jsarguments": [
            "lfo"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-20",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            158.0,
            174.0,
            16.0
          ],
          "text": "Waveform",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            158.0,
            174.0,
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
          "varname": "label_gm_lfo1_wave",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-21",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            40.0,
            178.0,
            174.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            40.0,
            178.0,
            174.0,
            28.0
          ],
          "varname": "ui_gm_lfo1_wave",
          "items": [
            "Sine",
            ",",
            "Triangle",
            ",",
            "Ramp up",
            ",",
            "Ramp down",
            ",",
            "Square",
            ",",
            "Sample & hold",
            ",",
            "Smooth random"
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-22",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo1_wave"
        }
      },
      {
        "box": {
          "id": "obj-23",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            226.0,
            158.0,
            128.0,
            16.0
          ],
          "text": "Clock",
          "presentation": 1,
          "presentation_rect": [
            226.0,
            158.0,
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
          "varname": "label_gm_lfo1_sync",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-24",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            226.0,
            178.0,
            128.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            226.0,
            178.0,
            128.0,
            28.0
          ],
          "varname": "ui_gm_lfo1_sync",
          "items": [
            "Free Hz",
            ",",
            "Tempo sync"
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-25",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo1_sync"
        }
      },
      {
        "box": {
          "id": "obj-26",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            366.0,
            158.0,
            164.0,
            16.0
          ],
          "text": "Rate Hz",
          "presentation": 1,
          "presentation_rect": [
            366.0,
            158.0,
            164.0,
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
          "varname": "label_gm_lfo1_rate",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-27",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            366.0,
            178.0,
            164.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            366.0,
            178.0,
            164.0,
            28.0
          ],
          "varname": "ui_gm_lfo1_rate",
          "minimum": 0.01,
          "maximum": 40,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-28",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo1_rate"
        }
      },
      {
        "box": {
          "id": "obj-29",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            214.0,
            174.0,
            16.0
          ],
          "text": "Division",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            214.0,
            174.0,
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
          "varname": "label_gm_lfo1_division",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-30",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            40.0,
            234.0,
            174.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            40.0,
            234.0,
            174.0,
            28.0
          ],
          "varname": "ui_gm_lfo1_division",
          "items": [
            "4 bars",
            ",",
            "2 bars",
            ",",
            "1 bar",
            ",",
            "1/2",
            ",",
            "1/4",
            ",",
            "1/8",
            ",",
            "1/16",
            ",",
            "1/8 triplet",
            ",",
            "1/16 triplet"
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-31",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo1_division"
        }
      },
      {
        "box": {
          "id": "obj-32",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            226.0,
            214.0,
            174.0,
            16.0
          ],
          "text": "Restart",
          "presentation": 1,
          "presentation_rect": [
            226.0,
            214.0,
            174.0,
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
          "varname": "label_gm_lfo1_retrigger",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-33",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            226.0,
            234.0,
            174.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            226.0,
            234.0,
            174.0,
            28.0
          ],
          "varname": "ui_gm_lfo1_retrigger",
          "items": [
            "Free running",
            ",",
            "On note / HIT / Pulse"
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
          "hidden": 0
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
          "text": "prepend param gm_lfo1_retrigger"
        }
      },
      {
        "box": {
          "id": "obj-35",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            412.0,
            214.0,
            118.0,
            16.0
          ],
          "text": "Slew ms",
          "presentation": 1,
          "presentation_rect": [
            412.0,
            214.0,
            118.0,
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
          "varname": "label_gm_lfo1_slew",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-36",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            412.0,
            234.0,
            118.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            412.0,
            234.0,
            118.0,
            28.0
          ],
          "varname": "ui_gm_lfo1_slew",
          "minimum": 0,
          "maximum": 2000,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hint": "Smooth changes in any LFO waveform. Zero preserves the original waveform.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-37",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo1_slew"
        }
      },
      {
        "box": {
          "id": "obj-38",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            270.0,
            490.0,
            32.0
          ],
          "text": "Waiting for audio engine",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            270.0,
            490.0,
            32.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "lfo_status_1",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-39",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            570.0,
            120.0,
            522.0,
            190.0
          ],
          "presentation": 1,
          "presentation_rect": [
            570.0,
            120.0,
            522.0,
            190.0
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
          "varname": "motion_lfos_obj-39",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-40",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            586.0,
            130.0,
            80.0,
            24.0
          ],
          "text": "LFO 2",
          "presentation": 1,
          "presentation_rect": [
            586.0,
            130.0,
            80.0,
            24.0
          ],
          "fontsize": 16,
          "fontname": "Arial",
          "textcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "varname": "motion_lfos_obj-40",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-41",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            680.0,
            132.0,
            100.0,
            24.0
          ],
          "presentation": 1,
          "presentation_rect": [
            680.0,
            132.0,
            100.0,
            24.0
          ],
          "varname": "motion_meter_2",
          "filename": "global_motion_meter.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Actual source output from the audio engine. Static while DSP is off.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-42",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            792.0,
            130.0,
            174.0,
            26.0
          ],
          "presentation": 1,
          "presentation_rect": [
            792.0,
            130.0,
            174.0,
            26.0
          ],
          "varname": "lfo_curve_2",
          "filename": "synth_visual.js",
          "jsarguments": [
            "lfo"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-43",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            586.0,
            158.0,
            174.0,
            16.0
          ],
          "text": "Waveform",
          "presentation": 1,
          "presentation_rect": [
            586.0,
            158.0,
            174.0,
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
          "varname": "label_gm_lfo2_wave",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-44",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            586.0,
            178.0,
            174.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            586.0,
            178.0,
            174.0,
            28.0
          ],
          "varname": "ui_gm_lfo2_wave",
          "items": [
            "Sine",
            ",",
            "Triangle",
            ",",
            "Ramp up",
            ",",
            "Ramp down",
            ",",
            "Square",
            ",",
            "Sample & hold",
            ",",
            "Smooth random"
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-45",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo2_wave"
        }
      },
      {
        "box": {
          "id": "obj-46",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            772.0,
            158.0,
            128.0,
            16.0
          ],
          "text": "Clock",
          "presentation": 1,
          "presentation_rect": [
            772.0,
            158.0,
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
          "varname": "label_gm_lfo2_sync",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-47",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            772.0,
            178.0,
            128.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            772.0,
            178.0,
            128.0,
            28.0
          ],
          "varname": "ui_gm_lfo2_sync",
          "items": [
            "Free Hz",
            ",",
            "Tempo sync"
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-48",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo2_sync"
        }
      },
      {
        "box": {
          "id": "obj-49",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            912.0,
            158.0,
            164.0,
            16.0
          ],
          "text": "Rate Hz",
          "presentation": 1,
          "presentation_rect": [
            912.0,
            158.0,
            164.0,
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
          "varname": "label_gm_lfo2_rate",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-50",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            912.0,
            178.0,
            164.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            912.0,
            178.0,
            164.0,
            28.0
          ],
          "varname": "ui_gm_lfo2_rate",
          "minimum": 0.01,
          "maximum": 40,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-51",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo2_rate"
        }
      },
      {
        "box": {
          "id": "obj-52",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            586.0,
            214.0,
            174.0,
            16.0
          ],
          "text": "Division",
          "presentation": 1,
          "presentation_rect": [
            586.0,
            214.0,
            174.0,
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
          "varname": "label_gm_lfo2_division",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-53",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            586.0,
            234.0,
            174.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            586.0,
            234.0,
            174.0,
            28.0
          ],
          "varname": "ui_gm_lfo2_division",
          "items": [
            "4 bars",
            ",",
            "2 bars",
            ",",
            "1 bar",
            ",",
            "1/2",
            ",",
            "1/4",
            ",",
            "1/8",
            ",",
            "1/16",
            ",",
            "1/8 triplet",
            ",",
            "1/16 triplet"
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-54",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo2_division"
        }
      },
      {
        "box": {
          "id": "obj-55",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            772.0,
            214.0,
            174.0,
            16.0
          ],
          "text": "Restart",
          "presentation": 1,
          "presentation_rect": [
            772.0,
            214.0,
            174.0,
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
          "varname": "label_gm_lfo2_retrigger",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-56",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            772.0,
            234.0,
            174.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            772.0,
            234.0,
            174.0,
            28.0
          ],
          "varname": "ui_gm_lfo2_retrigger",
          "items": [
            "Free running",
            ",",
            "On note / HIT / Pulse"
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-57",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo2_retrigger"
        }
      },
      {
        "box": {
          "id": "obj-58",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            958.0,
            214.0,
            118.0,
            16.0
          ],
          "text": "Slew ms",
          "presentation": 1,
          "presentation_rect": [
            958.0,
            214.0,
            118.0,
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
          "varname": "label_gm_lfo2_slew",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-59",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            958.0,
            234.0,
            118.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            958.0,
            234.0,
            118.0,
            28.0
          ],
          "varname": "ui_gm_lfo2_slew",
          "minimum": 0,
          "maximum": 2000,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hint": "Smooth changes in any LFO waveform. Zero preserves the original waveform.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-60",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo2_slew"
        }
      },
      {
        "box": {
          "id": "obj-61",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            586.0,
            270.0,
            490.0,
            32.0
          ],
          "text": "Waiting for audio engine",
          "presentation": 1,
          "presentation_rect": [
            586.0,
            270.0,
            490.0,
            32.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "lfo_status_2",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-62",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            120.0,
            522.0,
            190.0
          ],
          "presentation": 1,
          "presentation_rect": [
            24.0,
            120.0,
            522.0,
            190.0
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
          "varname": "motion_lfos_obj-62",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-63",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            130.0,
            80.0,
            24.0
          ],
          "text": "LFO 3",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            130.0,
            80.0,
            24.0
          ],
          "fontsize": 16,
          "fontname": "Arial",
          "textcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "varname": "motion_lfos_obj-63",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-64",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            134.0,
            132.0,
            100.0,
            24.0
          ],
          "presentation": 1,
          "presentation_rect": [
            134.0,
            132.0,
            100.0,
            24.0
          ],
          "varname": "motion_meter_5",
          "filename": "global_motion_meter.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Actual source output from the audio engine. Static while DSP is off.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-65",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            246.0,
            130.0,
            174.0,
            26.0
          ],
          "presentation": 1,
          "presentation_rect": [
            246.0,
            130.0,
            174.0,
            26.0
          ],
          "varname": "lfo_curve_3",
          "filename": "synth_visual.js",
          "jsarguments": [
            "lfo"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-66",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            158.0,
            174.0,
            16.0
          ],
          "text": "Waveform",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            158.0,
            174.0,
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
          "varname": "label_gm_lfo3_wave",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-67",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            40.0,
            178.0,
            174.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            40.0,
            178.0,
            174.0,
            28.0
          ],
          "varname": "ui_gm_lfo3_wave",
          "items": [
            "Sine",
            ",",
            "Triangle",
            ",",
            "Ramp up",
            ",",
            "Ramp down",
            ",",
            "Square",
            ",",
            "Sample & hold",
            ",",
            "Smooth random"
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
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-68",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo3_wave"
        }
      },
      {
        "box": {
          "id": "obj-69",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            226.0,
            158.0,
            128.0,
            16.0
          ],
          "text": "Clock",
          "presentation": 1,
          "presentation_rect": [
            226.0,
            158.0,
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
          "varname": "label_gm_lfo3_sync",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-70",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            226.0,
            178.0,
            128.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            226.0,
            178.0,
            128.0,
            28.0
          ],
          "varname": "ui_gm_lfo3_sync",
          "items": [
            "Free Hz",
            ",",
            "Tempo sync"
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
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-71",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo3_sync"
        }
      },
      {
        "box": {
          "id": "obj-72",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            366.0,
            158.0,
            164.0,
            16.0
          ],
          "text": "Rate Hz",
          "presentation": 1,
          "presentation_rect": [
            366.0,
            158.0,
            164.0,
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
          "varname": "label_gm_lfo3_rate",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-73",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            366.0,
            178.0,
            164.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            366.0,
            178.0,
            164.0,
            28.0
          ],
          "varname": "ui_gm_lfo3_rate",
          "minimum": 0.01,
          "maximum": 40,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-74",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo3_rate"
        }
      },
      {
        "box": {
          "id": "obj-75",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            214.0,
            174.0,
            16.0
          ],
          "text": "Division",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            214.0,
            174.0,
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
          "varname": "label_gm_lfo3_division",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-76",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            40.0,
            234.0,
            174.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            40.0,
            234.0,
            174.0,
            28.0
          ],
          "varname": "ui_gm_lfo3_division",
          "items": [
            "4 bars",
            ",",
            "2 bars",
            ",",
            "1 bar",
            ",",
            "1/2",
            ",",
            "1/4",
            ",",
            "1/8",
            ",",
            "1/16",
            ",",
            "1/8 triplet",
            ",",
            "1/16 triplet"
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
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-77",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo3_division"
        }
      },
      {
        "box": {
          "id": "obj-78",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            226.0,
            214.0,
            174.0,
            16.0
          ],
          "text": "Restart",
          "presentation": 1,
          "presentation_rect": [
            226.0,
            214.0,
            174.0,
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
          "varname": "label_gm_lfo3_retrigger",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-79",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            226.0,
            234.0,
            174.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            226.0,
            234.0,
            174.0,
            28.0
          ],
          "varname": "ui_gm_lfo3_retrigger",
          "items": [
            "Free running",
            ",",
            "On note / HIT / Pulse"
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
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-80",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo3_retrigger"
        }
      },
      {
        "box": {
          "id": "obj-81",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            412.0,
            214.0,
            118.0,
            16.0
          ],
          "text": "Slew ms",
          "presentation": 1,
          "presentation_rect": [
            412.0,
            214.0,
            118.0,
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
          "varname": "label_gm_lfo3_slew",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-82",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            412.0,
            234.0,
            118.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            412.0,
            234.0,
            118.0,
            28.0
          ],
          "varname": "ui_gm_lfo3_slew",
          "minimum": 0,
          "maximum": 2000,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hint": "Smooth changes in any LFO waveform. Zero preserves the original waveform.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-83",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo3_slew"
        }
      },
      {
        "box": {
          "id": "obj-84",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            270.0,
            490.0,
            32.0
          ],
          "text": "Waiting for audio engine",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            270.0,
            490.0,
            32.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "lfo_status_3",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-85",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            570.0,
            120.0,
            522.0,
            190.0
          ],
          "presentation": 1,
          "presentation_rect": [
            570.0,
            120.0,
            522.0,
            190.0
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
          "varname": "motion_lfos_obj-85",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-86",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            586.0,
            130.0,
            80.0,
            24.0
          ],
          "text": "LFO 4",
          "presentation": 1,
          "presentation_rect": [
            586.0,
            130.0,
            80.0,
            24.0
          ],
          "fontsize": 16,
          "fontname": "Arial",
          "textcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "varname": "motion_lfos_obj-86",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-87",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            680.0,
            132.0,
            100.0,
            24.0
          ],
          "presentation": 1,
          "presentation_rect": [
            680.0,
            132.0,
            100.0,
            24.0
          ],
          "varname": "motion_meter_6",
          "filename": "global_motion_meter.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Actual source output from the audio engine. Static while DSP is off.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-88",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            792.0,
            130.0,
            174.0,
            26.0
          ],
          "presentation": 1,
          "presentation_rect": [
            792.0,
            130.0,
            174.0,
            26.0
          ],
          "varname": "lfo_curve_4",
          "filename": "synth_visual.js",
          "jsarguments": [
            "lfo"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-89",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            586.0,
            158.0,
            174.0,
            16.0
          ],
          "text": "Waveform",
          "presentation": 1,
          "presentation_rect": [
            586.0,
            158.0,
            174.0,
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
          "varname": "label_gm_lfo4_wave",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-90",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            586.0,
            178.0,
            174.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            586.0,
            178.0,
            174.0,
            28.0
          ],
          "varname": "ui_gm_lfo4_wave",
          "items": [
            "Sine",
            ",",
            "Triangle",
            ",",
            "Ramp up",
            ",",
            "Ramp down",
            ",",
            "Square",
            ",",
            "Sample & hold",
            ",",
            "Smooth random"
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
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-91",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo4_wave"
        }
      },
      {
        "box": {
          "id": "obj-92",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            772.0,
            158.0,
            128.0,
            16.0
          ],
          "text": "Clock",
          "presentation": 1,
          "presentation_rect": [
            772.0,
            158.0,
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
          "varname": "label_gm_lfo4_sync",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-93",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            772.0,
            178.0,
            128.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            772.0,
            178.0,
            128.0,
            28.0
          ],
          "varname": "ui_gm_lfo4_sync",
          "items": [
            "Free Hz",
            ",",
            "Tempo sync"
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
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-94",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo4_sync"
        }
      },
      {
        "box": {
          "id": "obj-95",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            912.0,
            158.0,
            164.0,
            16.0
          ],
          "text": "Rate Hz",
          "presentation": 1,
          "presentation_rect": [
            912.0,
            158.0,
            164.0,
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
          "varname": "label_gm_lfo4_rate",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-96",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            912.0,
            178.0,
            164.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            912.0,
            178.0,
            164.0,
            28.0
          ],
          "varname": "ui_gm_lfo4_rate",
          "minimum": 0.01,
          "maximum": 40,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-97",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo4_rate"
        }
      },
      {
        "box": {
          "id": "obj-98",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            586.0,
            214.0,
            174.0,
            16.0
          ],
          "text": "Division",
          "presentation": 1,
          "presentation_rect": [
            586.0,
            214.0,
            174.0,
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
          "varname": "label_gm_lfo4_division",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-99",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            586.0,
            234.0,
            174.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            586.0,
            234.0,
            174.0,
            28.0
          ],
          "varname": "ui_gm_lfo4_division",
          "items": [
            "4 bars",
            ",",
            "2 bars",
            ",",
            "1 bar",
            ",",
            "1/2",
            ",",
            "1/4",
            ",",
            "1/8",
            ",",
            "1/16",
            ",",
            "1/8 triplet",
            ",",
            "1/16 triplet"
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
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-100",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo4_division"
        }
      },
      {
        "box": {
          "id": "obj-101",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            772.0,
            214.0,
            174.0,
            16.0
          ],
          "text": "Restart",
          "presentation": 1,
          "presentation_rect": [
            772.0,
            214.0,
            174.0,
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
          "varname": "label_gm_lfo4_retrigger",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-102",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            772.0,
            234.0,
            174.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            772.0,
            234.0,
            174.0,
            28.0
          ],
          "varname": "ui_gm_lfo4_retrigger",
          "items": [
            "Free running",
            ",",
            "On note / HIT / Pulse"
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
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-103",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo4_retrigger"
        }
      },
      {
        "box": {
          "id": "obj-104",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            958.0,
            214.0,
            118.0,
            16.0
          ],
          "text": "Slew ms",
          "presentation": 1,
          "presentation_rect": [
            958.0,
            214.0,
            118.0,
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
          "varname": "label_gm_lfo4_slew",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-105",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            958.0,
            234.0,
            118.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            958.0,
            234.0,
            118.0,
            28.0
          ],
          "varname": "ui_gm_lfo4_slew",
          "minimum": 0,
          "maximum": 2000,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hint": "Smooth changes in any LFO waveform. Zero preserves the original waveform.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-106",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo4_slew"
        }
      },
      {
        "box": {
          "id": "obj-107",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            586.0,
            270.0,
            490.0,
            32.0
          ],
          "text": "Waiting for audio engine",
          "presentation": 1,
          "presentation_rect": [
            586.0,
            270.0,
            490.0,
            32.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "lfo_status_4",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-108",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            318.0,
            522.0,
            108.0
          ],
          "presentation": 1,
          "presentation_rect": [
            24.0,
            318.0,
            522.0,
            108.0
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
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-109",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            328.0,
            152.0,
            24.0
          ],
          "text": "ENVELOPE 1",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            328.0,
            152.0,
            24.0
          ],
          "fontsize": 15,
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
          "id": "obj-110",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            202.0,
            330.0,
            160.0,
            24.0
          ],
          "presentation": 1,
          "presentation_rect": [
            202.0,
            330.0,
            160.0,
            24.0
          ],
          "varname": "motion_meter_3",
          "filename": "global_motion_meter.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Actual source output from the audio engine. Static while DSP is off."
        }
      },
      {
        "box": {
          "id": "obj-111",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            374.0,
            326.0,
            156.0,
            32.0
          ],
          "presentation": 1,
          "presentation_rect": [
            374.0,
            326.0,
            156.0,
            32.0
          ],
          "varname": "env_curve_1",
          "filename": "synth_visual.js",
          "jsarguments": [
            "envelope",
            "gm_env1_"
          ],
          "border": 0,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-112",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            364.0,
            112.0,
            16.0
          ],
          "text": "Attack ms",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            364.0,
            112.0,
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
          "varname": "label_gm_env1_attack"
        }
      },
      {
        "box": {
          "id": "obj-113",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            40.0,
            384.0,
            112.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            40.0,
            384.0,
            112.0,
            28.0
          ],
          "varname": "ui_gm_env1_attack",
          "minimum": 1,
          "maximum": 20000,
          "parameter_enable": 0,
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
          "fontsize": 13
        }
      },
      {
        "box": {
          "id": "obj-114",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_env1_attack"
        }
      },
      {
        "box": {
          "id": "obj-115",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            166.0,
            364.0,
            112.0,
            16.0
          ],
          "text": "Decay ms",
          "presentation": 1,
          "presentation_rect": [
            166.0,
            364.0,
            112.0,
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
          "varname": "label_gm_env1_decay"
        }
      },
      {
        "box": {
          "id": "obj-116",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            166.0,
            384.0,
            112.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            166.0,
            384.0,
            112.0,
            28.0
          ],
          "varname": "ui_gm_env1_decay",
          "minimum": 1,
          "maximum": 20000,
          "parameter_enable": 0,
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
          "fontsize": 13
        }
      },
      {
        "box": {
          "id": "obj-117",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_env1_decay"
        }
      },
      {
        "box": {
          "id": "obj-118",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            292.0,
            364.0,
            112.0,
            16.0
          ],
          "text": "Sustain 0\u20131",
          "presentation": 1,
          "presentation_rect": [
            292.0,
            364.0,
            112.0,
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
          "varname": "label_gm_env1_sustain"
        }
      },
      {
        "box": {
          "id": "obj-119",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            292.0,
            384.0,
            112.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            292.0,
            384.0,
            112.0,
            28.0
          ],
          "varname": "ui_gm_env1_sustain",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0,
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
          "fontsize": 13
        }
      },
      {
        "box": {
          "id": "obj-120",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_env1_sustain"
        }
      },
      {
        "box": {
          "id": "obj-121",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            418.0,
            364.0,
            112.0,
            16.0
          ],
          "text": "Release ms",
          "presentation": 1,
          "presentation_rect": [
            418.0,
            364.0,
            112.0,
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
          "varname": "label_gm_env1_release"
        }
      },
      {
        "box": {
          "id": "obj-122",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            418.0,
            384.0,
            112.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            418.0,
            384.0,
            112.0,
            28.0
          ],
          "varname": "ui_gm_env1_release",
          "minimum": 1,
          "maximum": 30000,
          "parameter_enable": 0,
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
          "fontsize": 13
        }
      },
      {
        "box": {
          "id": "obj-123",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_env1_release"
        }
      },
      {
        "box": {
          "id": "obj-124",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            570.0,
            318.0,
            522.0,
            108.0
          ],
          "presentation": 1,
          "presentation_rect": [
            570.0,
            318.0,
            522.0,
            108.0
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
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-125",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            586.0,
            328.0,
            152.0,
            24.0
          ],
          "text": "ENVELOPE 2",
          "presentation": 1,
          "presentation_rect": [
            586.0,
            328.0,
            152.0,
            24.0
          ],
          "fontsize": 15,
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
          "id": "obj-126",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            748.0,
            330.0,
            160.0,
            24.0
          ],
          "presentation": 1,
          "presentation_rect": [
            748.0,
            330.0,
            160.0,
            24.0
          ],
          "varname": "motion_meter_4",
          "filename": "global_motion_meter.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Actual source output from the audio engine. Static while DSP is off."
        }
      },
      {
        "box": {
          "id": "obj-127",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            920.0,
            326.0,
            156.0,
            32.0
          ],
          "presentation": 1,
          "presentation_rect": [
            920.0,
            326.0,
            156.0,
            32.0
          ],
          "varname": "env_curve_2",
          "filename": "synth_visual.js",
          "jsarguments": [
            "envelope",
            "gm_env2_"
          ],
          "border": 0,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-128",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            586.0,
            364.0,
            112.0,
            16.0
          ],
          "text": "Attack ms",
          "presentation": 1,
          "presentation_rect": [
            586.0,
            364.0,
            112.0,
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
          "varname": "label_gm_env2_attack"
        }
      },
      {
        "box": {
          "id": "obj-129",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            586.0,
            384.0,
            112.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            586.0,
            384.0,
            112.0,
            28.0
          ],
          "varname": "ui_gm_env2_attack",
          "minimum": 1,
          "maximum": 20000,
          "parameter_enable": 0,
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
          "fontsize": 13
        }
      },
      {
        "box": {
          "id": "obj-130",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_env2_attack"
        }
      },
      {
        "box": {
          "id": "obj-131",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            712.0,
            364.0,
            112.0,
            16.0
          ],
          "text": "Decay ms",
          "presentation": 1,
          "presentation_rect": [
            712.0,
            364.0,
            112.0,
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
          "varname": "label_gm_env2_decay"
        }
      },
      {
        "box": {
          "id": "obj-132",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            712.0,
            384.0,
            112.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            712.0,
            384.0,
            112.0,
            28.0
          ],
          "varname": "ui_gm_env2_decay",
          "minimum": 1,
          "maximum": 20000,
          "parameter_enable": 0,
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
          "fontsize": 13
        }
      },
      {
        "box": {
          "id": "obj-133",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_env2_decay"
        }
      },
      {
        "box": {
          "id": "obj-134",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            838.0,
            364.0,
            112.0,
            16.0
          ],
          "text": "Sustain 0\u20131",
          "presentation": 1,
          "presentation_rect": [
            838.0,
            364.0,
            112.0,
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
          "varname": "label_gm_env2_sustain"
        }
      },
      {
        "box": {
          "id": "obj-135",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            838.0,
            384.0,
            112.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            838.0,
            384.0,
            112.0,
            28.0
          ],
          "varname": "ui_gm_env2_sustain",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0,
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
          "fontsize": 13
        }
      },
      {
        "box": {
          "id": "obj-136",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_env2_sustain"
        }
      },
      {
        "box": {
          "id": "obj-137",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            964.0,
            364.0,
            112.0,
            16.0
          ],
          "text": "Release ms",
          "presentation": 1,
          "presentation_rect": [
            964.0,
            364.0,
            112.0,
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
          "varname": "label_gm_env2_release"
        }
      },
      {
        "box": {
          "id": "obj-138",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            964.0,
            384.0,
            112.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            964.0,
            384.0,
            112.0,
            28.0
          ],
          "varname": "ui_gm_env2_release",
          "minimum": 1,
          "maximum": 30000,
          "parameter_enable": 0,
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
          "fontsize": 13
        }
      },
      {
        "box": {
          "id": "obj-139",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_env2_release"
        }
      },
      {
        "box": {
          "id": "obj-140",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            434.0,
            120.0,
            16.0
          ],
          "text": "Tempo BPM",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            434.0,
            120.0,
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
          "varname": "label_gm_tempo"
        }
      },
      {
        "box": {
          "id": "obj-141",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            24.0,
            454.0,
            120.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            24.0,
            454.0,
            120.0,
            28.0
          ],
          "varname": "ui_gm_tempo",
          "minimum": 20,
          "maximum": 300,
          "parameter_enable": 0,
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
          "fontsize": 13
        }
      },
      {
        "box": {
          "id": "obj-142",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_tempo"
        }
      },
      {
        "box": {
          "id": "obj-143",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            158.0,
            434.0,
            176.0,
            16.0
          ],
          "text": "Global bypass",
          "presentation": 1,
          "presentation_rect": [
            158.0,
            434.0,
            176.0,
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
          "varname": "label_gm_bypass"
        }
      },
      {
        "box": {
          "id": "obj-144",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            158.0,
            454.0,
            176.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            158.0,
            454.0,
            176.0,
            28.0
          ],
          "varname": "ui_gm_bypass",
          "items": [
            "Motion active",
            ",",
            "Bypass all motion"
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
          "id": "obj-145",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_bypass"
        }
      },
      {
        "box": {
          "id": "obj-146",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            350.0,
            434.0,
            398.0,
            16.0
          ],
          "text": "Search destinations",
          "presentation": 1,
          "presentation_rect": [
            350.0,
            434.0,
            398.0,
            16.0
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
          "id": "obj-147",
          "maxclass": "textedit",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            350.0,
            454.0,
            398.0,
            28.0
          ],
          "text": "",
          "outlettype": [
            "",
            "int",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            350.0,
            454.0,
            398.0,
            28.0
          ],
          "varname": "motion_search",
          "keymode": 1,
          "outputmode": 1,
          "lines": 1,
          "wordwrap": 0,
          "tabmode": 1,
          "parameter_enable": 0,
          "fontsize": 12,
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
          "border": 1,
          "bordercolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-148",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend search"
        }
      },
      {
        "box": {
          "id": "obj-149",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "t b"
        }
      },
      {
        "box": {
          "id": "obj-150",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "deferlow"
        }
      },
      {
        "box": {
          "id": "obj-151",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            758.0,
            454.0,
            66.0,
            28.0
          ],
          "text": "CLEAR",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            758.0,
            454.0,
            66.0,
            28.0
          ],
          "mode": 0,
          "texton": "CLEAR",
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
          "varname": "motion_clear_search"
        }
      },
      {
        "box": {
          "id": "obj-152",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "clear_search",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-153",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            838.0,
            454.0,
            254.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            838.0,
            454.0,
            254.0,
            28.0
          ],
          "varname": "motion_filter",
          "items": [
            "All engines",
            ",",
            "Current engine + shared"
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
          "id": "obj-154",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "prepend filter_engine"
        }
      },
      {
        "box": {
          "id": "obj-155",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            488.0,
            310.0,
            18.0
          ],
          "text": "Current engine: Expanded",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            488.0,
            310.0,
            18.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "varname": "motion_engine_status"
        }
      },
      {
        "box": {
          "id": "obj-156",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            350.0,
            488.0,
            742.0,
            18.0
          ],
          "text": "",
          "presentation": 1,
          "presentation_rect": [
            350.0,
            488.0,
            742.0,
            18.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "motion_filter_status"
        }
      },
      {
        "box": {
          "id": "obj-157",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            24.0,
            514.0,
            160.0,
            28.0
          ],
          "text": "ROUTES 1\u20138",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            24.0,
            514.0,
            160.0,
            28.0
          ],
          "mode": 0,
          "texton": "ROUTES 1\u20138",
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
          "varname": "motion_route_page_0"
        }
      },
      {
        "box": {
          "id": "obj-158",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "route_page 0",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-159",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            196.0,
            514.0,
            160.0,
            28.0
          ],
          "text": "ROUTES 9\u201316",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            196.0,
            514.0,
            160.0,
            28.0
          ],
          "mode": 0,
          "texton": "ROUTES 9\u201316",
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
          "varname": "motion_route_page_1"
        }
      },
      {
        "box": {
          "id": "obj-160",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "route_page 1",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-161",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            372.0,
            519.0,
            720.0,
            20.0
          ],
          "text": "",
          "presentation": 1,
          "presentation_rect": [
            372.0,
            519.0,
            720.0,
            20.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "motion_route_page_status"
        }
      },
      {
        "box": {
          "id": "obj-162",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            550.0,
            42.0,
            16.0
          ],
          "text": "ROUTE",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            550.0,
            42.0,
            16.0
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
          "id": "obj-163",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            66.0,
            550.0,
            24.0,
            16.0
          ],
          "text": "ON",
          "presentation": 1,
          "presentation_rect": [
            66.0,
            550.0,
            24.0,
            16.0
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
          "id": "obj-164",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            102.0,
            550.0,
            126.0,
            16.0
          ],
          "text": "SOURCE",
          "presentation": 1,
          "presentation_rect": [
            102.0,
            550.0,
            126.0,
            16.0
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
          "id": "obj-165",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            242.0,
            550.0,
            420.0,
            16.0
          ],
          "text": "DESTINATION",
          "presentation": 1,
          "presentation_rect": [
            242.0,
            550.0,
            420.0,
            16.0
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
          "id": "obj-166",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            676.0,
            550.0,
            98.0,
            16.0
          ],
          "text": "AMOUNT %",
          "presentation": 1,
          "presentation_rect": [
            676.0,
            550.0,
            98.0,
            16.0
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
          "id": "obj-167",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            788.0,
            550.0,
            304.0,
            16.0
          ],
          "text": "ROUTE STATUS",
          "presentation": 1,
          "presentation_rect": [
            788.0,
            550.0,
            304.0,
            16.0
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
          "id": "obj-168",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            578.0,
            30.0,
            20.0
          ],
          "text": "01",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            578.0,
            30.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "motion_routes_obj-168",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-169",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            66.0,
            578.0,
            22.0,
            22.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            66.0,
            578.0,
            22.0,
            22.0
          ],
          "varname": "ui_gm_route1_enabled",
          "parameter_enable": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "checkedcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "uncheckedcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "fontsize": 11,
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-170",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            102.0,
            574.0,
            126.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            102.0,
            574.0,
            126.0,
            28.0
          ],
          "varname": "ui_gm_route1_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2",
            ",",
            "LFO 3",
            ",",
            "LFO 4",
            ",",
            "Envelope 1",
            ",",
            "Envelope 2"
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-171",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            242.0,
            574.0,
            420.0,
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
            574.0,
            420.0,
            28.0
          ],
          "varname": "ui_gm_route1_target",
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
          "allowdrag": 0,
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-172",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            676.0,
            574.0,
            98.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            676.0,
            574.0,
            98.0,
            28.0
          ],
          "varname": "ui_gm_route1_amount",
          "minimum": -100,
          "maximum": 100,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hint": "Signed percentage of the destination range. Negative reverses motion. Bypass retains this amount.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-173",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route1_enabled"
        }
      },
      {
        "box": {
          "id": "obj-174",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route1_source"
        }
      },
      {
        "box": {
          "id": "obj-175",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route1_target"
        }
      },
      {
        "box": {
          "id": "obj-176",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route1_amount"
        }
      },
      {
        "box": {
          "id": "obj-177",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            788.0,
            578.0,
            304.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            788.0,
            578.0,
            304.0,
            20.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "route_status_1",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-178",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            612.0,
            30.0,
            20.0
          ],
          "text": "02",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            612.0,
            30.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "motion_routes_obj-178",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-179",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            66.0,
            612.0,
            22.0,
            22.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            66.0,
            612.0,
            22.0,
            22.0
          ],
          "varname": "ui_gm_route2_enabled",
          "parameter_enable": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "checkedcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "uncheckedcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "fontsize": 11,
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-180",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            102.0,
            608.0,
            126.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            102.0,
            608.0,
            126.0,
            28.0
          ],
          "varname": "ui_gm_route2_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2",
            ",",
            "LFO 3",
            ",",
            "LFO 4",
            ",",
            "Envelope 1",
            ",",
            "Envelope 2"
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-181",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            242.0,
            608.0,
            420.0,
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
            608.0,
            420.0,
            28.0
          ],
          "varname": "ui_gm_route2_target",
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
          "allowdrag": 0,
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-182",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            676.0,
            608.0,
            98.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            676.0,
            608.0,
            98.0,
            28.0
          ],
          "varname": "ui_gm_route2_amount",
          "minimum": -100,
          "maximum": 100,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hint": "Signed percentage of the destination range. Negative reverses motion. Bypass retains this amount.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-183",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route2_enabled"
        }
      },
      {
        "box": {
          "id": "obj-184",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route2_source"
        }
      },
      {
        "box": {
          "id": "obj-185",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route2_target"
        }
      },
      {
        "box": {
          "id": "obj-186",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route2_amount"
        }
      },
      {
        "box": {
          "id": "obj-187",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            788.0,
            612.0,
            304.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            788.0,
            612.0,
            304.0,
            20.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "route_status_2",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-188",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            646.0,
            30.0,
            20.0
          ],
          "text": "03",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            646.0,
            30.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "motion_routes_obj-188",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-189",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            66.0,
            646.0,
            22.0,
            22.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            66.0,
            646.0,
            22.0,
            22.0
          ],
          "varname": "ui_gm_route3_enabled",
          "parameter_enable": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "checkedcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "uncheckedcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "fontsize": 11,
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-190",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            102.0,
            642.0,
            126.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            102.0,
            642.0,
            126.0,
            28.0
          ],
          "varname": "ui_gm_route3_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2",
            ",",
            "LFO 3",
            ",",
            "LFO 4",
            ",",
            "Envelope 1",
            ",",
            "Envelope 2"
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-191",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            242.0,
            642.0,
            420.0,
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
            642.0,
            420.0,
            28.0
          ],
          "varname": "ui_gm_route3_target",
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
          "allowdrag": 0,
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-192",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            676.0,
            642.0,
            98.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            676.0,
            642.0,
            98.0,
            28.0
          ],
          "varname": "ui_gm_route3_amount",
          "minimum": -100,
          "maximum": 100,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hint": "Signed percentage of the destination range. Negative reverses motion. Bypass retains this amount.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-193",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route3_enabled"
        }
      },
      {
        "box": {
          "id": "obj-194",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route3_source"
        }
      },
      {
        "box": {
          "id": "obj-195",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route3_target"
        }
      },
      {
        "box": {
          "id": "obj-196",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route3_amount"
        }
      },
      {
        "box": {
          "id": "obj-197",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            788.0,
            646.0,
            304.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            788.0,
            646.0,
            304.0,
            20.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "route_status_3",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-198",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            680.0,
            30.0,
            20.0
          ],
          "text": "04",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            680.0,
            30.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "motion_routes_obj-198",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-199",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            66.0,
            680.0,
            22.0,
            22.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            66.0,
            680.0,
            22.0,
            22.0
          ],
          "varname": "ui_gm_route4_enabled",
          "parameter_enable": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "checkedcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "uncheckedcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "fontsize": 11,
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-200",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            102.0,
            676.0,
            126.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            102.0,
            676.0,
            126.0,
            28.0
          ],
          "varname": "ui_gm_route4_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2",
            ",",
            "LFO 3",
            ",",
            "LFO 4",
            ",",
            "Envelope 1",
            ",",
            "Envelope 2"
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-201",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            242.0,
            676.0,
            420.0,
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
            676.0,
            420.0,
            28.0
          ],
          "varname": "ui_gm_route4_target",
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
          "allowdrag": 0,
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-202",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            676.0,
            676.0,
            98.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            676.0,
            676.0,
            98.0,
            28.0
          ],
          "varname": "ui_gm_route4_amount",
          "minimum": -100,
          "maximum": 100,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hint": "Signed percentage of the destination range. Negative reverses motion. Bypass retains this amount.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-203",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route4_enabled"
        }
      },
      {
        "box": {
          "id": "obj-204",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route4_source"
        }
      },
      {
        "box": {
          "id": "obj-205",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route4_target"
        }
      },
      {
        "box": {
          "id": "obj-206",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route4_amount"
        }
      },
      {
        "box": {
          "id": "obj-207",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            788.0,
            680.0,
            304.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            788.0,
            680.0,
            304.0,
            20.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "route_status_4",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-208",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            714.0,
            30.0,
            20.0
          ],
          "text": "05",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            714.0,
            30.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "motion_routes_obj-208",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-209",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            66.0,
            714.0,
            22.0,
            22.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            66.0,
            714.0,
            22.0,
            22.0
          ],
          "varname": "ui_gm_route5_enabled",
          "parameter_enable": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "checkedcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "uncheckedcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "fontsize": 11,
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-210",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            102.0,
            710.0,
            126.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            102.0,
            710.0,
            126.0,
            28.0
          ],
          "varname": "ui_gm_route5_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2",
            ",",
            "LFO 3",
            ",",
            "LFO 4",
            ",",
            "Envelope 1",
            ",",
            "Envelope 2"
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-211",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            242.0,
            710.0,
            420.0,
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
            710.0,
            420.0,
            28.0
          ],
          "varname": "ui_gm_route5_target",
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
          "allowdrag": 0,
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-212",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            676.0,
            710.0,
            98.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            676.0,
            710.0,
            98.0,
            28.0
          ],
          "varname": "ui_gm_route5_amount",
          "minimum": -100,
          "maximum": 100,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hint": "Signed percentage of the destination range. Negative reverses motion. Bypass retains this amount.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-213",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route5_enabled"
        }
      },
      {
        "box": {
          "id": "obj-214",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route5_source"
        }
      },
      {
        "box": {
          "id": "obj-215",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route5_target"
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
          "text": "prepend param gm_route5_amount"
        }
      },
      {
        "box": {
          "id": "obj-217",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            788.0,
            714.0,
            304.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            788.0,
            714.0,
            304.0,
            20.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "route_status_5",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-218",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            748.0,
            30.0,
            20.0
          ],
          "text": "06",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            748.0,
            30.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "motion_routes_obj-218",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-219",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            66.0,
            748.0,
            22.0,
            22.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            66.0,
            748.0,
            22.0,
            22.0
          ],
          "varname": "ui_gm_route6_enabled",
          "parameter_enable": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "checkedcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "uncheckedcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "fontsize": 11,
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-220",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            102.0,
            744.0,
            126.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            102.0,
            744.0,
            126.0,
            28.0
          ],
          "varname": "ui_gm_route6_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2",
            ",",
            "LFO 3",
            ",",
            "LFO 4",
            ",",
            "Envelope 1",
            ",",
            "Envelope 2"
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-221",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            242.0,
            744.0,
            420.0,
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
            744.0,
            420.0,
            28.0
          ],
          "varname": "ui_gm_route6_target",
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
          "allowdrag": 0,
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-222",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            676.0,
            744.0,
            98.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            676.0,
            744.0,
            98.0,
            28.0
          ],
          "varname": "ui_gm_route6_amount",
          "minimum": -100,
          "maximum": 100,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hint": "Signed percentage of the destination range. Negative reverses motion. Bypass retains this amount.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-223",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route6_enabled"
        }
      },
      {
        "box": {
          "id": "obj-224",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route6_source"
        }
      },
      {
        "box": {
          "id": "obj-225",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route6_target"
        }
      },
      {
        "box": {
          "id": "obj-226",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route6_amount"
        }
      },
      {
        "box": {
          "id": "obj-227",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            788.0,
            748.0,
            304.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            788.0,
            748.0,
            304.0,
            20.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "route_status_6",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-228",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            782.0,
            30.0,
            20.0
          ],
          "text": "07",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            782.0,
            30.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "motion_routes_obj-228",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-229",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            66.0,
            782.0,
            22.0,
            22.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            66.0,
            782.0,
            22.0,
            22.0
          ],
          "varname": "ui_gm_route7_enabled",
          "parameter_enable": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "checkedcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "uncheckedcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "fontsize": 11,
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-230",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            102.0,
            778.0,
            126.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            102.0,
            778.0,
            126.0,
            28.0
          ],
          "varname": "ui_gm_route7_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2",
            ",",
            "LFO 3",
            ",",
            "LFO 4",
            ",",
            "Envelope 1",
            ",",
            "Envelope 2"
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-231",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            242.0,
            778.0,
            420.0,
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
            778.0,
            420.0,
            28.0
          ],
          "varname": "ui_gm_route7_target",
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
          "allowdrag": 0,
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-232",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            676.0,
            778.0,
            98.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            676.0,
            778.0,
            98.0,
            28.0
          ],
          "varname": "ui_gm_route7_amount",
          "minimum": -100,
          "maximum": 100,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hint": "Signed percentage of the destination range. Negative reverses motion. Bypass retains this amount.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-233",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route7_enabled"
        }
      },
      {
        "box": {
          "id": "obj-234",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route7_source"
        }
      },
      {
        "box": {
          "id": "obj-235",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route7_target"
        }
      },
      {
        "box": {
          "id": "obj-236",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route7_amount"
        }
      },
      {
        "box": {
          "id": "obj-237",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            788.0,
            782.0,
            304.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            788.0,
            782.0,
            304.0,
            20.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "route_status_7",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-238",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            816.0,
            30.0,
            20.0
          ],
          "text": "08",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            816.0,
            30.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "motion_routes_obj-238",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-239",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            66.0,
            816.0,
            22.0,
            22.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            66.0,
            816.0,
            22.0,
            22.0
          ],
          "varname": "ui_gm_route8_enabled",
          "parameter_enable": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "checkedcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "uncheckedcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "fontsize": 11,
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-240",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            102.0,
            812.0,
            126.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            102.0,
            812.0,
            126.0,
            28.0
          ],
          "varname": "ui_gm_route8_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2",
            ",",
            "LFO 3",
            ",",
            "LFO 4",
            ",",
            "Envelope 1",
            ",",
            "Envelope 2"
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-241",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            242.0,
            812.0,
            420.0,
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
            812.0,
            420.0,
            28.0
          ],
          "varname": "ui_gm_route8_target",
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
          "allowdrag": 0,
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-242",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            676.0,
            812.0,
            98.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            676.0,
            812.0,
            98.0,
            28.0
          ],
          "varname": "ui_gm_route8_amount",
          "minimum": -100,
          "maximum": 100,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hint": "Signed percentage of the destination range. Negative reverses motion. Bypass retains this amount.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-243",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route8_enabled"
        }
      },
      {
        "box": {
          "id": "obj-244",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route8_source"
        }
      },
      {
        "box": {
          "id": "obj-245",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1475.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route8_target"
        }
      },
      {
        "box": {
          "id": "obj-246",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1475.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route8_amount"
        }
      },
      {
        "box": {
          "id": "obj-247",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            788.0,
            816.0,
            304.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            788.0,
            816.0,
            304.0,
            20.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "route_status_8",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-248",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            578.0,
            30.0,
            20.0
          ],
          "text": "09",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            578.0,
            30.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "motion_routes_obj-248",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-249",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            66.0,
            578.0,
            22.0,
            22.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            66.0,
            578.0,
            22.0,
            22.0
          ],
          "varname": "ui_gm_route9_enabled",
          "parameter_enable": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "checkedcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "uncheckedcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "fontsize": 11,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-250",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            102.0,
            574.0,
            126.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            102.0,
            574.0,
            126.0,
            28.0
          ],
          "varname": "ui_gm_route9_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2",
            ",",
            "LFO 3",
            ",",
            "LFO 4",
            ",",
            "Envelope 1",
            ",",
            "Envelope 2"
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
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-251",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            242.0,
            574.0,
            420.0,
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
            574.0,
            420.0,
            28.0
          ],
          "varname": "ui_gm_route9_target",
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
          "allowdrag": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-252",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            676.0,
            574.0,
            98.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            676.0,
            574.0,
            98.0,
            28.0
          ],
          "varname": "ui_gm_route9_amount",
          "minimum": -100,
          "maximum": 100,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hint": "Signed percentage of the destination range. Negative reverses motion. Bypass retains this amount.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-253",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1475.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route9_enabled"
        }
      },
      {
        "box": {
          "id": "obj-254",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1475.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route9_source"
        }
      },
      {
        "box": {
          "id": "obj-255",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1475.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route9_target"
        }
      },
      {
        "box": {
          "id": "obj-256",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1475.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route9_amount"
        }
      },
      {
        "box": {
          "id": "obj-257",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            788.0,
            578.0,
            304.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            788.0,
            578.0,
            304.0,
            20.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "route_status_9",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-258",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            612.0,
            30.0,
            20.0
          ],
          "text": "10",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            612.0,
            30.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "motion_routes_obj-258",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-259",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            66.0,
            612.0,
            22.0,
            22.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            66.0,
            612.0,
            22.0,
            22.0
          ],
          "varname": "ui_gm_route10_enabled",
          "parameter_enable": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "checkedcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "uncheckedcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "fontsize": 11,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-260",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            102.0,
            608.0,
            126.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            102.0,
            608.0,
            126.0,
            28.0
          ],
          "varname": "ui_gm_route10_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2",
            ",",
            "LFO 3",
            ",",
            "LFO 4",
            ",",
            "Envelope 1",
            ",",
            "Envelope 2"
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
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-261",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            242.0,
            608.0,
            420.0,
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
            608.0,
            420.0,
            28.0
          ],
          "varname": "ui_gm_route10_target",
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
          "allowdrag": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-262",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            676.0,
            608.0,
            98.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            676.0,
            608.0,
            98.0,
            28.0
          ],
          "varname": "ui_gm_route10_amount",
          "minimum": -100,
          "maximum": 100,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hint": "Signed percentage of the destination range. Negative reverses motion. Bypass retains this amount.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-263",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1475.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route10_enabled"
        }
      },
      {
        "box": {
          "id": "obj-264",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1530.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route10_source"
        }
      },
      {
        "box": {
          "id": "obj-265",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1530.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route10_target"
        }
      },
      {
        "box": {
          "id": "obj-266",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1530.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route10_amount"
        }
      },
      {
        "box": {
          "id": "obj-267",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            788.0,
            612.0,
            304.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            788.0,
            612.0,
            304.0,
            20.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "route_status_10",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-268",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            646.0,
            30.0,
            20.0
          ],
          "text": "11",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            646.0,
            30.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "motion_routes_obj-268",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-269",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            66.0,
            646.0,
            22.0,
            22.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            66.0,
            646.0,
            22.0,
            22.0
          ],
          "varname": "ui_gm_route11_enabled",
          "parameter_enable": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "checkedcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "uncheckedcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "fontsize": 11,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-270",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            102.0,
            642.0,
            126.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            102.0,
            642.0,
            126.0,
            28.0
          ],
          "varname": "ui_gm_route11_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2",
            ",",
            "LFO 3",
            ",",
            "LFO 4",
            ",",
            "Envelope 1",
            ",",
            "Envelope 2"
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
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-271",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            242.0,
            642.0,
            420.0,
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
            642.0,
            420.0,
            28.0
          ],
          "varname": "ui_gm_route11_target",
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
          "allowdrag": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-272",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            676.0,
            642.0,
            98.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            676.0,
            642.0,
            98.0,
            28.0
          ],
          "varname": "ui_gm_route11_amount",
          "minimum": -100,
          "maximum": 100,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hint": "Signed percentage of the destination range. Negative reverses motion. Bypass retains this amount.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-273",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1530.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route11_enabled"
        }
      },
      {
        "box": {
          "id": "obj-274",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1530.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route11_source"
        }
      },
      {
        "box": {
          "id": "obj-275",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1530.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route11_target"
        }
      },
      {
        "box": {
          "id": "obj-276",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1530.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route11_amount"
        }
      },
      {
        "box": {
          "id": "obj-277",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            788.0,
            646.0,
            304.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            788.0,
            646.0,
            304.0,
            20.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "route_status_11",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-278",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            680.0,
            30.0,
            20.0
          ],
          "text": "12",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            680.0,
            30.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "motion_routes_obj-278",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-279",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            66.0,
            680.0,
            22.0,
            22.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            66.0,
            680.0,
            22.0,
            22.0
          ],
          "varname": "ui_gm_route12_enabled",
          "parameter_enable": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "checkedcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "uncheckedcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "fontsize": 11,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-280",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            102.0,
            676.0,
            126.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            102.0,
            676.0,
            126.0,
            28.0
          ],
          "varname": "ui_gm_route12_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2",
            ",",
            "LFO 3",
            ",",
            "LFO 4",
            ",",
            "Envelope 1",
            ",",
            "Envelope 2"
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
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-281",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            242.0,
            676.0,
            420.0,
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
            676.0,
            420.0,
            28.0
          ],
          "varname": "ui_gm_route12_target",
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
          "allowdrag": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-282",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            676.0,
            676.0,
            98.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            676.0,
            676.0,
            98.0,
            28.0
          ],
          "varname": "ui_gm_route12_amount",
          "minimum": -100,
          "maximum": 100,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hint": "Signed percentage of the destination range. Negative reverses motion. Bypass retains this amount.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-283",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1585.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route12_enabled"
        }
      },
      {
        "box": {
          "id": "obj-284",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1585.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route12_source"
        }
      },
      {
        "box": {
          "id": "obj-285",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1585.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route12_target"
        }
      },
      {
        "box": {
          "id": "obj-286",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1585.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route12_amount"
        }
      },
      {
        "box": {
          "id": "obj-287",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            788.0,
            680.0,
            304.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            788.0,
            680.0,
            304.0,
            20.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "route_status_12",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-288",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            714.0,
            30.0,
            20.0
          ],
          "text": "13",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            714.0,
            30.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "motion_routes_obj-288",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-289",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            66.0,
            714.0,
            22.0,
            22.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            66.0,
            714.0,
            22.0,
            22.0
          ],
          "varname": "ui_gm_route13_enabled",
          "parameter_enable": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "checkedcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "uncheckedcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "fontsize": 11,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-290",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            102.0,
            710.0,
            126.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            102.0,
            710.0,
            126.0,
            28.0
          ],
          "varname": "ui_gm_route13_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2",
            ",",
            "LFO 3",
            ",",
            "LFO 4",
            ",",
            "Envelope 1",
            ",",
            "Envelope 2"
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
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-291",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            242.0,
            710.0,
            420.0,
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
            710.0,
            420.0,
            28.0
          ],
          "varname": "ui_gm_route13_target",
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
          "allowdrag": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-292",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            676.0,
            710.0,
            98.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            676.0,
            710.0,
            98.0,
            28.0
          ],
          "varname": "ui_gm_route13_amount",
          "minimum": -100,
          "maximum": 100,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hint": "Signed percentage of the destination range. Negative reverses motion. Bypass retains this amount.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-293",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1585.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route13_enabled"
        }
      },
      {
        "box": {
          "id": "obj-294",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1585.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route13_source"
        }
      },
      {
        "box": {
          "id": "obj-295",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1585.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route13_target"
        }
      },
      {
        "box": {
          "id": "obj-296",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1640.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route13_amount"
        }
      },
      {
        "box": {
          "id": "obj-297",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            788.0,
            714.0,
            304.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            788.0,
            714.0,
            304.0,
            20.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "route_status_13",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-298",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            748.0,
            30.0,
            20.0
          ],
          "text": "14",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            748.0,
            30.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "motion_routes_obj-298",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-299",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            66.0,
            748.0,
            22.0,
            22.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            66.0,
            748.0,
            22.0,
            22.0
          ],
          "varname": "ui_gm_route14_enabled",
          "parameter_enable": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "checkedcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "uncheckedcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "fontsize": 11,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-300",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            102.0,
            744.0,
            126.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            102.0,
            744.0,
            126.0,
            28.0
          ],
          "varname": "ui_gm_route14_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2",
            ",",
            "LFO 3",
            ",",
            "LFO 4",
            ",",
            "Envelope 1",
            ",",
            "Envelope 2"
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
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-301",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            242.0,
            744.0,
            420.0,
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
            744.0,
            420.0,
            28.0
          ],
          "varname": "ui_gm_route14_target",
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
          "allowdrag": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-302",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            676.0,
            744.0,
            98.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            676.0,
            744.0,
            98.0,
            28.0
          ],
          "varname": "ui_gm_route14_amount",
          "minimum": -100,
          "maximum": 100,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hint": "Signed percentage of the destination range. Negative reverses motion. Bypass retains this amount.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-303",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1640.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route14_enabled"
        }
      },
      {
        "box": {
          "id": "obj-304",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1640.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route14_source"
        }
      },
      {
        "box": {
          "id": "obj-305",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1640.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route14_target"
        }
      },
      {
        "box": {
          "id": "obj-306",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1640.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route14_amount"
        }
      },
      {
        "box": {
          "id": "obj-307",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            788.0,
            748.0,
            304.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            788.0,
            748.0,
            304.0,
            20.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "route_status_14",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-308",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            782.0,
            30.0,
            20.0
          ],
          "text": "15",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            782.0,
            30.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "motion_routes_obj-308",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-309",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            66.0,
            782.0,
            22.0,
            22.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            66.0,
            782.0,
            22.0,
            22.0
          ],
          "varname": "ui_gm_route15_enabled",
          "parameter_enable": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "checkedcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "uncheckedcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "fontsize": 11,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-310",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            102.0,
            778.0,
            126.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            102.0,
            778.0,
            126.0,
            28.0
          ],
          "varname": "ui_gm_route15_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2",
            ",",
            "LFO 3",
            ",",
            "LFO 4",
            ",",
            "Envelope 1",
            ",",
            "Envelope 2"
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
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-311",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            242.0,
            778.0,
            420.0,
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
            778.0,
            420.0,
            28.0
          ],
          "varname": "ui_gm_route15_target",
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
          "allowdrag": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-312",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            676.0,
            778.0,
            98.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            676.0,
            778.0,
            98.0,
            28.0
          ],
          "varname": "ui_gm_route15_amount",
          "minimum": -100,
          "maximum": 100,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hint": "Signed percentage of the destination range. Negative reverses motion. Bypass retains this amount.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-313",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1640.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route15_enabled"
        }
      },
      {
        "box": {
          "id": "obj-314",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1640.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route15_source"
        }
      },
      {
        "box": {
          "id": "obj-315",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1695.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route15_target"
        }
      },
      {
        "box": {
          "id": "obj-316",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1695.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route15_amount"
        }
      },
      {
        "box": {
          "id": "obj-317",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            788.0,
            782.0,
            304.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            788.0,
            782.0,
            304.0,
            20.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "route_status_15",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-318",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            816.0,
            30.0,
            20.0
          ],
          "text": "16",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            816.0,
            30.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "motion_routes_obj-318",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-319",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            66.0,
            816.0,
            22.0,
            22.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            66.0,
            816.0,
            22.0,
            22.0
          ],
          "varname": "ui_gm_route16_enabled",
          "parameter_enable": 0,
          "bgcolor": [
            0.1,
            0.108,
            0.116,
            1.0
          ],
          "checkedcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "uncheckedcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "fontsize": 11,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-320",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            102.0,
            812.0,
            126.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            102.0,
            812.0,
            126.0,
            28.0
          ],
          "varname": "ui_gm_route16_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2",
            ",",
            "LFO 3",
            ",",
            "LFO 4",
            ",",
            "Envelope 1",
            ",",
            "Envelope 2"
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
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-321",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            242.0,
            812.0,
            420.0,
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
            812.0,
            420.0,
            28.0
          ],
          "varname": "ui_gm_route16_target",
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
          "allowdrag": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-322",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            676.0,
            812.0,
            98.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            676.0,
            812.0,
            98.0,
            28.0
          ],
          "varname": "ui_gm_route16_amount",
          "minimum": -100,
          "maximum": 100,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hint": "Signed percentage of the destination range. Negative reverses motion. Bypass retains this amount.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-323",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1695.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route16_enabled"
        }
      },
      {
        "box": {
          "id": "obj-324",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1695.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route16_source"
        }
      },
      {
        "box": {
          "id": "obj-325",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1695.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route16_target"
        }
      },
      {
        "box": {
          "id": "obj-326",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1695.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route16_amount"
        }
      },
      {
        "box": {
          "id": "obj-327",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            788.0,
            816.0,
            304.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            788.0,
            816.0,
            304.0,
            20.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "route_status_16",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-328",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            850.0,
            1068.0,
            18.0
          ],
          "text": "Amount is a signed percentage of the destination range. Pitch: 100% = 12 semitones. Base controls stay editable.",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            850.0,
            1068.0,
            18.0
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
          "id": "obj-329",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            872.0,
            1068.0,
            18.0
          ],
          "text": "LFOs are bipolar; envelopes are unipolar. Bypass keeps assignments. Save Sound stores these sources and routes.",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            872.0,
            1068.0,
            18.0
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
          "id": "obj-330",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1695.0,
            165.0,
            22.0
          ],
          "text": "r #1-global-motion-state",
          "varname": "accepted_motion_state"
        }
      },
      {
        "box": {
          "id": "obj-331",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1750.0,
            165.0,
            22.0
          ],
          "text": "r #1-expanded-editor-command",
          "varname": "accepted_transport_state"
        }
      },
      {
        "box": {
          "id": "obj-332",
          "maxclass": "inlet",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1750.0,
            165.0,
            22.0
          ],
          "varname": "host_commands"
        }
      },
      {
        "box": {
          "id": "obj-333",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1750.0,
            165.0,
            22.0
          ],
          "text": "loadmess init"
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
            "obj-13",
            0
          ],
          "destination": [
            "obj-14",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-14",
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
            "obj-36",
            0
          ],
          "destination": [
            "obj-37",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-37",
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
            "obj-44",
            0
          ],
          "destination": [
            "obj-45",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-45",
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
            "obj-47",
            0
          ],
          "destination": [
            "obj-48",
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
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-50",
            0
          ],
          "destination": [
            "obj-51",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-51",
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
            "obj-53",
            0
          ],
          "destination": [
            "obj-54",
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
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-56",
            0
          ],
          "destination": [
            "obj-57",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-57",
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
            "obj-70",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-71",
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
            "obj-73",
            0
          ],
          "destination": [
            "obj-74",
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
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-76",
            0
          ],
          "destination": [
            "obj-77",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-77",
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
            "obj-79",
            0
          ],
          "destination": [
            "obj-80",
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
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-82",
            0
          ],
          "destination": [
            "obj-83",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-83",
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
            "obj-90",
            0
          ],
          "destination": [
            "obj-91",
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
            "obj-96",
            0
          ],
          "destination": [
            "obj-97",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-97",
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
            "obj-99",
            0
          ],
          "destination": [
            "obj-100",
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
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-102",
            0
          ],
          "destination": [
            "obj-103",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-103",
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
            "obj-105",
            0
          ],
          "destination": [
            "obj-106",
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
            "obj-116",
            0
          ],
          "destination": [
            "obj-117",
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
            "obj-122",
            0
          ],
          "destination": [
            "obj-123",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-123",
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
            "obj-129",
            0
          ],
          "destination": [
            "obj-130",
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
            "obj-135",
            0
          ],
          "destination": [
            "obj-136",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-136",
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
            "obj-138",
            0
          ],
          "destination": [
            "obj-139",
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
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-141",
            0
          ],
          "destination": [
            "obj-142",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-142",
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
            "obj-144",
            0
          ],
          "destination": [
            "obj-145",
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
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-147",
            0
          ],
          "destination": [
            "obj-148",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-148",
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
            "obj-147",
            1
          ],
          "destination": [
            "obj-149",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-149",
            0
          ],
          "destination": [
            "obj-150",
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
            "obj-147",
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
            "obj-152",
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
            "obj-1",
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
            "obj-154",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-154",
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
            "obj-157",
            0
          ],
          "destination": [
            "obj-158",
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
            "obj-1",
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
            "obj-160",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-160",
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
            "obj-173",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-173",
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
            "obj-170",
            0
          ],
          "destination": [
            "obj-174",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-174",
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
            "obj-175",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-175",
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
            "obj-172",
            0
          ],
          "destination": [
            "obj-176",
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
            "obj-1",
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
            "obj-180",
            0
          ],
          "destination": [
            "obj-184",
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
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-181",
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
            "obj-182",
            0
          ],
          "destination": [
            "obj-186",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-186",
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
            "obj-193",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-193",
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
            "obj-190",
            0
          ],
          "destination": [
            "obj-194",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-194",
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
            "obj-195",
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
            "obj-1",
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
            "obj-199",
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
            "obj-200",
            0
          ],
          "destination": [
            "obj-204",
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
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-201",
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
            "obj-202",
            0
          ],
          "destination": [
            "obj-206",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-206",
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
            "obj-209",
            0
          ],
          "destination": [
            "obj-213",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-213",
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
            "obj-214",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-214",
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
            "obj-211",
            0
          ],
          "destination": [
            "obj-215",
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
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-212",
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
            "obj-219",
            0
          ],
          "destination": [
            "obj-223",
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
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-220",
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
            "obj-221",
            0
          ],
          "destination": [
            "obj-225",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-225",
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
            "obj-222",
            0
          ],
          "destination": [
            "obj-226",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-226",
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
            "obj-229",
            0
          ],
          "destination": [
            "obj-233",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-233",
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
            "obj-234",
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
            "obj-1",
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
            "obj-232",
            0
          ],
          "destination": [
            "obj-236",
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
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-239",
            0
          ],
          "destination": [
            "obj-243",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-243",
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
            "obj-240",
            0
          ],
          "destination": [
            "obj-244",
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
            "obj-242",
            0
          ],
          "destination": [
            "obj-246",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-246",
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
            "obj-249",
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
            "obj-250",
            0
          ],
          "destination": [
            "obj-254",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-254",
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
            "obj-251",
            0
          ],
          "destination": [
            "obj-255",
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
            "obj-259",
            0
          ],
          "destination": [
            "obj-263",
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
            "obj-260",
            0
          ],
          "destination": [
            "obj-264",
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
            "obj-261",
            0
          ],
          "destination": [
            "obj-265",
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
      },
      {
        "patchline": {
          "source": [
            "obj-262",
            0
          ],
          "destination": [
            "obj-266",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-266",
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
            "obj-269",
            0
          ],
          "destination": [
            "obj-273",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-273",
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
            "obj-270",
            0
          ],
          "destination": [
            "obj-274",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-274",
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
            "obj-271",
            0
          ],
          "destination": [
            "obj-275",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-275",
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
            "obj-272",
            0
          ],
          "destination": [
            "obj-276",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-276",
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
            "obj-279",
            0
          ],
          "destination": [
            "obj-283",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-283",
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
            "obj-280",
            0
          ],
          "destination": [
            "obj-284",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-284",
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
            "obj-281",
            0
          ],
          "destination": [
            "obj-285",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-285",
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
            "obj-282",
            0
          ],
          "destination": [
            "obj-286",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-286",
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
            "obj-289",
            0
          ],
          "destination": [
            "obj-293",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-293",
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
            "obj-290",
            0
          ],
          "destination": [
            "obj-294",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-294",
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
            "obj-291",
            0
          ],
          "destination": [
            "obj-295",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-295",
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
            "obj-292",
            0
          ],
          "destination": [
            "obj-296",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-296",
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
            "obj-299",
            0
          ],
          "destination": [
            "obj-303",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-303",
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
            "obj-300",
            0
          ],
          "destination": [
            "obj-304",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-304",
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
            "obj-301",
            0
          ],
          "destination": [
            "obj-305",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-305",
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
            "obj-302",
            0
          ],
          "destination": [
            "obj-306",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-306",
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
            "obj-309",
            0
          ],
          "destination": [
            "obj-313",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-313",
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
            "obj-310",
            0
          ],
          "destination": [
            "obj-314",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-314",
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
            "obj-311",
            0
          ],
          "destination": [
            "obj-315",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-315",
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
            "obj-312",
            0
          ],
          "destination": [
            "obj-316",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-316",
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
            "obj-319",
            0
          ],
          "destination": [
            "obj-323",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-323",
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
            "obj-320",
            0
          ],
          "destination": [
            "obj-324",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-324",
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
            "obj-321",
            0
          ],
          "destination": [
            "obj-325",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-325",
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
            "obj-322",
            0
          ],
          "destination": [
            "obj-326",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-326",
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
            "obj-330",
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
            "obj-331",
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
            "obj-332",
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
            "obj-333",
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
        "name": "global_motion_ui.js",
        "type": "TEXT",
        "implicit": 1
      },
      {
        "name": "global_motion_meter.js",
        "type": "TEXT",
        "implicit": 1
      },
      {
        "name": "synth_visual.js",
        "type": "TEXT",
        "implicit": 1
      }
    ]
  }
}
