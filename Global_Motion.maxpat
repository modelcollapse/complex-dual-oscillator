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
      760.0
    ],
    "openinpresentation": 1,
    "bgcolor": [
      0.055,
      0.065,
      0.08,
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
            52.0,
            610.0,
            20.0
          ],
          "text": "Two shared LFOs \u00b7 eight independent routes \u00b7 v0.7.0",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            52.0,
            610.0,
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
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activebgoncolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activetextcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activetextoncolor": [
            0.055,
            0.065,
            0.08,
            1.0
          ],
          "bordercolor": [
            0.22,
            0.26,
            0.29,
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
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activebgoncolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activetextcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activetextoncolor": [
            0.055,
            0.065,
            0.08,
            1.0
          ],
          "bordercolor": [
            0.22,
            0.26,
            0.29,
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
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activebgoncolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activetextcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activetextoncolor": [
            0.055,
            0.065,
            0.08,
            1.0
          ],
          "bordercolor": [
            0.22,
            0.26,
            0.29,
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
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "varname": "motion_transport_status"
        }
      },
      {
        "box": {
          "id": "obj-11",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            90.0,
            522.0,
            222.0
          ],
          "presentation": 1,
          "presentation_rect": [
            24.0,
            90.0,
            522.0,
            222.0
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
          "id": "obj-12",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            102.0,
            80.0,
            24.0
          ],
          "text": "LFO 1",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            102.0,
            80.0,
            24.0
          ],
          "fontsize": 16,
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
          "id": "obj-13",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            142.0,
            174.0,
            16.0
          ],
          "text": "Waveform",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            142.0,
            174.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "label_gm_lfo1_wave"
        }
      },
      {
        "box": {
          "id": "obj-14",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            40.0,
            162.0,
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
            162.0,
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
            "Sample & hold"
          ],
          "fontsize": 11,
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
          "id": "obj-15",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo1_wave"
        }
      },
      {
        "box": {
          "id": "obj-16",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            226.0,
            142.0,
            128.0,
            16.0
          ],
          "text": "Clock",
          "presentation": 1,
          "presentation_rect": [
            226.0,
            142.0,
            128.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "label_gm_lfo1_sync"
        }
      },
      {
        "box": {
          "id": "obj-17",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            226.0,
            162.0,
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
            162.0,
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
          "id": "obj-18",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo1_sync"
        }
      },
      {
        "box": {
          "id": "obj-19",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            366.0,
            142.0,
            164.0,
            16.0
          ],
          "text": "Rate Hz",
          "presentation": 1,
          "presentation_rect": [
            366.0,
            142.0,
            164.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "label_gm_lfo1_rate"
        }
      },
      {
        "box": {
          "id": "obj-20",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            366.0,
            162.0,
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
            162.0,
            164.0,
            28.0
          ],
          "varname": "ui_gm_lfo1_rate",
          "minimum": 0.01,
          "maximum": 40,
          "parameter_enable": 0,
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
          "fontsize": 13
        }
      },
      {
        "box": {
          "id": "obj-21",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo1_rate"
        }
      },
      {
        "box": {
          "id": "obj-22",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            202.0,
            174.0,
            16.0
          ],
          "text": "Division",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            202.0,
            174.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "label_gm_lfo1_division"
        }
      },
      {
        "box": {
          "id": "obj-23",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            40.0,
            222.0,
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
            222.0,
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
          "id": "obj-24",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo1_division"
        }
      },
      {
        "box": {
          "id": "obj-25",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            226.0,
            202.0,
            304.0,
            16.0
          ],
          "text": "Restart",
          "presentation": 1,
          "presentation_rect": [
            226.0,
            202.0,
            304.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "label_gm_lfo1_retrigger"
        }
      },
      {
        "box": {
          "id": "obj-26",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            226.0,
            222.0,
            304.0,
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
            222.0,
            304.0,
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
          "id": "obj-27",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo1_retrigger"
        }
      },
      {
        "box": {
          "id": "obj-28",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            134.0,
            106.0,
            260.0,
            26.0
          ],
          "presentation": 1,
          "presentation_rect": [
            134.0,
            106.0,
            260.0,
            26.0
          ],
          "varname": "motion_meter_1",
          "filename": "global_motion_meter.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Actual LFO output and cycle position from the audio engine. Static while DSP is off."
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
            274.0,
            490.0,
            18.0
          ],
          "text": "Waiting for audio engine",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            274.0,
            490.0,
            18.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "lfo_status_1"
        }
      },
      {
        "box": {
          "id": "obj-30",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            570.0,
            90.0,
            522.0,
            222.0
          ],
          "presentation": 1,
          "presentation_rect": [
            570.0,
            90.0,
            522.0,
            222.0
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
          "id": "obj-31",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            586.0,
            102.0,
            80.0,
            24.0
          ],
          "text": "LFO 2",
          "presentation": 1,
          "presentation_rect": [
            586.0,
            102.0,
            80.0,
            24.0
          ],
          "fontsize": 16,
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
          "id": "obj-32",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            586.0,
            142.0,
            174.0,
            16.0
          ],
          "text": "Waveform",
          "presentation": 1,
          "presentation_rect": [
            586.0,
            142.0,
            174.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "label_gm_lfo2_wave"
        }
      },
      {
        "box": {
          "id": "obj-33",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            586.0,
            162.0,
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
            162.0,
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
            "Sample & hold"
          ],
          "fontsize": 11,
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
          "id": "obj-34",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo2_wave"
        }
      },
      {
        "box": {
          "id": "obj-35",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            772.0,
            142.0,
            128.0,
            16.0
          ],
          "text": "Clock",
          "presentation": 1,
          "presentation_rect": [
            772.0,
            142.0,
            128.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "label_gm_lfo2_sync"
        }
      },
      {
        "box": {
          "id": "obj-36",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            772.0,
            162.0,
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
            162.0,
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
          "id": "obj-37",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo2_sync"
        }
      },
      {
        "box": {
          "id": "obj-38",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            912.0,
            142.0,
            164.0,
            16.0
          ],
          "text": "Rate Hz",
          "presentation": 1,
          "presentation_rect": [
            912.0,
            142.0,
            164.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "label_gm_lfo2_rate"
        }
      },
      {
        "box": {
          "id": "obj-39",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            912.0,
            162.0,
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
            162.0,
            164.0,
            28.0
          ],
          "varname": "ui_gm_lfo2_rate",
          "minimum": 0.01,
          "maximum": 40,
          "parameter_enable": 0,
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
          "fontsize": 13
        }
      },
      {
        "box": {
          "id": "obj-40",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo2_rate"
        }
      },
      {
        "box": {
          "id": "obj-41",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            586.0,
            202.0,
            174.0,
            16.0
          ],
          "text": "Division",
          "presentation": 1,
          "presentation_rect": [
            586.0,
            202.0,
            174.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "label_gm_lfo2_division"
        }
      },
      {
        "box": {
          "id": "obj-42",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            586.0,
            222.0,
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
            222.0,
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
          "id": "obj-43",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo2_division"
        }
      },
      {
        "box": {
          "id": "obj-44",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            772.0,
            202.0,
            304.0,
            16.0
          ],
          "text": "Restart",
          "presentation": 1,
          "presentation_rect": [
            772.0,
            202.0,
            304.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "label_gm_lfo2_retrigger"
        }
      },
      {
        "box": {
          "id": "obj-45",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            772.0,
            222.0,
            304.0,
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
            222.0,
            304.0,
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
          "id": "obj-46",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo2_retrigger"
        }
      },
      {
        "box": {
          "id": "obj-47",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            680.0,
            106.0,
            260.0,
            26.0
          ],
          "presentation": 1,
          "presentation_rect": [
            680.0,
            106.0,
            260.0,
            26.0
          ],
          "varname": "motion_meter_2",
          "filename": "global_motion_meter.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Actual LFO output and cycle position from the audio engine. Static while DSP is off."
        }
      },
      {
        "box": {
          "id": "obj-48",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            586.0,
            274.0,
            490.0,
            18.0
          ],
          "text": "Waiting for audio engine",
          "presentation": 1,
          "presentation_rect": [
            586.0,
            274.0,
            490.0,
            18.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "lfo_status_2"
        }
      },
      {
        "box": {
          "id": "obj-49",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            326.0,
            244.0,
            16.0
          ],
          "text": "Tempo BPM \u00b7 shared by both LFOs",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            326.0,
            244.0,
            16.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "label_gm_tempo"
        }
      },
      {
        "box": {
          "id": "obj-50",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            24.0,
            346.0,
            244.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            24.0,
            346.0,
            244.0,
            28.0
          ],
          "varname": "ui_gm_tempo",
          "minimum": 20,
          "maximum": 300,
          "parameter_enable": 0,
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
          "fontsize": 13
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
          "text": "prepend param gm_tempo"
        }
      },
      {
        "box": {
          "id": "obj-52",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            284.0,
            350.0,
            420.0,
            20.0
          ],
          "text": "Tempo sync uses this saved instrument tempo.",
          "presentation": 1,
          "presentation_rect": [
            284.0,
            350.0,
            420.0,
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
          "id": "obj-53",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            718.0,
            350.0,
            374.0,
            20.0
          ],
          "text": "Current engine: Expanded",
          "presentation": 1,
          "presentation_rect": [
            718.0,
            350.0,
            374.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "varname": "motion_engine_status"
        }
      },
      {
        "box": {
          "id": "obj-54",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            394.0,
            42.0,
            16.0
          ],
          "text": "ROUTE",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            394.0,
            42.0,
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
          "id": "obj-55",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            78.0,
            394.0,
            106.0,
            16.0
          ],
          "text": "SOURCE",
          "presentation": 1,
          "presentation_rect": [
            78.0,
            394.0,
            106.0,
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
          "id": "obj-56",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            198.0,
            394.0,
            438.0,
            16.0
          ],
          "text": "DESTINATION",
          "presentation": 1,
          "presentation_rect": [
            198.0,
            394.0,
            438.0,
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
          "id": "obj-57",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            650.0,
            394.0,
            102.0,
            16.0
          ],
          "text": "AMOUNT %",
          "presentation": 1,
          "presentation_rect": [
            650.0,
            394.0,
            102.0,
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
          "id": "obj-58",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            768.0,
            394.0,
            324.0,
            16.0
          ],
          "text": "ROUTE STATUS",
          "presentation": 1,
          "presentation_rect": [
            768.0,
            394.0,
            324.0,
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
          "id": "obj-59",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            424.0,
            42.0,
            20.0
          ],
          "text": "01",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            424.0,
            42.0,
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
          "id": "obj-60",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            78.0,
            420.0,
            106.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            78.0,
            420.0,
            106.0,
            28.0
          ],
          "varname": "ui_gm_route1_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2"
          ],
          "fontsize": 11,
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
          "id": "obj-61",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            198.0,
            420.0,
            438.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            198.0,
            420.0,
            438.0,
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
            "Expanded \u00b7 B Grain stereo"
          ],
          "fontsize": 11,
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
          "id": "obj-62",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            650.0,
            420.0,
            102.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            650.0,
            420.0,
            102.0,
            28.0
          ],
          "varname": "ui_gm_route1_amount",
          "minimum": -100,
          "maximum": 100,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hint": "Signed percentage of the destination range. Negative values reverse the LFO; zero makes this route silent."
        }
      },
      {
        "box": {
          "id": "obj-63",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route1_source"
        }
      },
      {
        "box": {
          "id": "obj-64",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route1_target"
        }
      },
      {
        "box": {
          "id": "obj-65",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route1_amount"
        }
      },
      {
        "box": {
          "id": "obj-66",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            768.0,
            424.0,
            324.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            768.0,
            424.0,
            324.0,
            20.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "route_status_1"
        }
      },
      {
        "box": {
          "id": "obj-67",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            458.0,
            42.0,
            20.0
          ],
          "text": "02",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            458.0,
            42.0,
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
          "id": "obj-68",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            78.0,
            454.0,
            106.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            78.0,
            454.0,
            106.0,
            28.0
          ],
          "varname": "ui_gm_route2_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2"
          ],
          "fontsize": 11,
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
          "id": "obj-69",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            198.0,
            454.0,
            438.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            198.0,
            454.0,
            438.0,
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
            "Expanded \u00b7 B Grain stereo"
          ],
          "fontsize": 11,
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
          "id": "obj-70",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            650.0,
            454.0,
            102.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            650.0,
            454.0,
            102.0,
            28.0
          ],
          "varname": "ui_gm_route2_amount",
          "minimum": -100,
          "maximum": 100,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hint": "Signed percentage of the destination range. Negative values reverse the LFO; zero makes this route silent."
        }
      },
      {
        "box": {
          "id": "obj-71",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route2_source"
        }
      },
      {
        "box": {
          "id": "obj-72",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route2_target"
        }
      },
      {
        "box": {
          "id": "obj-73",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route2_amount"
        }
      },
      {
        "box": {
          "id": "obj-74",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            768.0,
            458.0,
            324.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            768.0,
            458.0,
            324.0,
            20.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "route_status_2"
        }
      },
      {
        "box": {
          "id": "obj-75",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            492.0,
            42.0,
            20.0
          ],
          "text": "03",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            492.0,
            42.0,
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
          "id": "obj-76",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            78.0,
            488.0,
            106.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            78.0,
            488.0,
            106.0,
            28.0
          ],
          "varname": "ui_gm_route3_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2"
          ],
          "fontsize": 11,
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
          "id": "obj-77",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            198.0,
            488.0,
            438.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            198.0,
            488.0,
            438.0,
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
            "Expanded \u00b7 B Grain stereo"
          ],
          "fontsize": 11,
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
          "id": "obj-78",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            650.0,
            488.0,
            102.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            650.0,
            488.0,
            102.0,
            28.0
          ],
          "varname": "ui_gm_route3_amount",
          "minimum": -100,
          "maximum": 100,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hint": "Signed percentage of the destination range. Negative values reverse the LFO; zero makes this route silent."
        }
      },
      {
        "box": {
          "id": "obj-79",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route3_source"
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
          "text": "prepend param gm_route3_target"
        }
      },
      {
        "box": {
          "id": "obj-81",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route3_amount"
        }
      },
      {
        "box": {
          "id": "obj-82",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            768.0,
            492.0,
            324.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            768.0,
            492.0,
            324.0,
            20.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "route_status_3"
        }
      },
      {
        "box": {
          "id": "obj-83",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            526.0,
            42.0,
            20.0
          ],
          "text": "04",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            526.0,
            42.0,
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
          "id": "obj-84",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            78.0,
            522.0,
            106.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            78.0,
            522.0,
            106.0,
            28.0
          ],
          "varname": "ui_gm_route4_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2"
          ],
          "fontsize": 11,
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
          "id": "obj-85",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            198.0,
            522.0,
            438.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            198.0,
            522.0,
            438.0,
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
            "Expanded \u00b7 B Grain stereo"
          ],
          "fontsize": 11,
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
          "id": "obj-86",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            650.0,
            522.0,
            102.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            650.0,
            522.0,
            102.0,
            28.0
          ],
          "varname": "ui_gm_route4_amount",
          "minimum": -100,
          "maximum": 100,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hint": "Signed percentage of the destination range. Negative values reverse the LFO; zero makes this route silent."
        }
      },
      {
        "box": {
          "id": "obj-87",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route4_source"
        }
      },
      {
        "box": {
          "id": "obj-88",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route4_target"
        }
      },
      {
        "box": {
          "id": "obj-89",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route4_amount"
        }
      },
      {
        "box": {
          "id": "obj-90",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            768.0,
            526.0,
            324.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            768.0,
            526.0,
            324.0,
            20.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "route_status_4"
        }
      },
      {
        "box": {
          "id": "obj-91",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            560.0,
            42.0,
            20.0
          ],
          "text": "05",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            560.0,
            42.0,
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
          "id": "obj-92",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            78.0,
            556.0,
            106.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            78.0,
            556.0,
            106.0,
            28.0
          ],
          "varname": "ui_gm_route5_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2"
          ],
          "fontsize": 11,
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
          "id": "obj-93",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            198.0,
            556.0,
            438.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            198.0,
            556.0,
            438.0,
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
            "Expanded \u00b7 B Grain stereo"
          ],
          "fontsize": 11,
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
          "id": "obj-94",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            650.0,
            556.0,
            102.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            650.0,
            556.0,
            102.0,
            28.0
          ],
          "varname": "ui_gm_route5_amount",
          "minimum": -100,
          "maximum": 100,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hint": "Signed percentage of the destination range. Negative values reverse the LFO; zero makes this route silent."
        }
      },
      {
        "box": {
          "id": "obj-95",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route5_source"
        }
      },
      {
        "box": {
          "id": "obj-96",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route5_target"
        }
      },
      {
        "box": {
          "id": "obj-97",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route5_amount"
        }
      },
      {
        "box": {
          "id": "obj-98",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            768.0,
            560.0,
            324.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            768.0,
            560.0,
            324.0,
            20.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "route_status_5"
        }
      },
      {
        "box": {
          "id": "obj-99",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            594.0,
            42.0,
            20.0
          ],
          "text": "06",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            594.0,
            42.0,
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
          "id": "obj-100",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            78.0,
            590.0,
            106.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            78.0,
            590.0,
            106.0,
            28.0
          ],
          "varname": "ui_gm_route6_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2"
          ],
          "fontsize": 11,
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
          "id": "obj-101",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            198.0,
            590.0,
            438.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            198.0,
            590.0,
            438.0,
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
            "Expanded \u00b7 B Grain stereo"
          ],
          "fontsize": 11,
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
          "id": "obj-102",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            650.0,
            590.0,
            102.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            650.0,
            590.0,
            102.0,
            28.0
          ],
          "varname": "ui_gm_route6_amount",
          "minimum": -100,
          "maximum": 100,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hint": "Signed percentage of the destination range. Negative values reverse the LFO; zero makes this route silent."
        }
      },
      {
        "box": {
          "id": "obj-103",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route6_source"
        }
      },
      {
        "box": {
          "id": "obj-104",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route6_target"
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
          "text": "prepend param gm_route6_amount"
        }
      },
      {
        "box": {
          "id": "obj-106",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            768.0,
            594.0,
            324.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            768.0,
            594.0,
            324.0,
            20.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "route_status_6"
        }
      },
      {
        "box": {
          "id": "obj-107",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            628.0,
            42.0,
            20.0
          ],
          "text": "07",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            628.0,
            42.0,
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
          "id": "obj-108",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            78.0,
            624.0,
            106.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            78.0,
            624.0,
            106.0,
            28.0
          ],
          "varname": "ui_gm_route7_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2"
          ],
          "fontsize": 11,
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
          "id": "obj-109",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            198.0,
            624.0,
            438.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            198.0,
            624.0,
            438.0,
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
            "Expanded \u00b7 B Grain stereo"
          ],
          "fontsize": 11,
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
          "id": "obj-110",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            650.0,
            624.0,
            102.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            650.0,
            624.0,
            102.0,
            28.0
          ],
          "varname": "ui_gm_route7_amount",
          "minimum": -100,
          "maximum": 100,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hint": "Signed percentage of the destination range. Negative values reverse the LFO; zero makes this route silent."
        }
      },
      {
        "box": {
          "id": "obj-111",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route7_source"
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
          "text": "prepend param gm_route7_target"
        }
      },
      {
        "box": {
          "id": "obj-113",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route7_amount"
        }
      },
      {
        "box": {
          "id": "obj-114",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            768.0,
            628.0,
            324.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            768.0,
            628.0,
            324.0,
            20.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "route_status_7"
        }
      },
      {
        "box": {
          "id": "obj-115",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            662.0,
            42.0,
            20.0
          ],
          "text": "08",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            662.0,
            42.0,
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
          "id": "obj-116",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            78.0,
            658.0,
            106.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            78.0,
            658.0,
            106.0,
            28.0
          ],
          "varname": "ui_gm_route8_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2"
          ],
          "fontsize": 11,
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
          "id": "obj-117",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            198.0,
            658.0,
            438.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            198.0,
            658.0,
            438.0,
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
            "Expanded \u00b7 B Grain stereo"
          ],
          "fontsize": 11,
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
          "id": "obj-118",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            650.0,
            658.0,
            102.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            650.0,
            658.0,
            102.0,
            28.0
          ],
          "varname": "ui_gm_route8_amount",
          "minimum": -100,
          "maximum": 100,
          "parameter_enable": 0,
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
          "fontsize": 13,
          "hint": "Signed percentage of the destination range. Negative values reverse the LFO; zero makes this route silent."
        }
      },
      {
        "box": {
          "id": "obj-119",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route8_source"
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
          "text": "prepend param gm_route8_target"
        }
      },
      {
        "box": {
          "id": "obj-121",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route8_amount"
        }
      },
      {
        "box": {
          "id": "obj-122",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            768.0,
            662.0,
            324.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            768.0,
            662.0,
            324.0,
            20.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "route_status_8"
        }
      },
      {
        "box": {
          "id": "obj-123",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            704.0,
            1068.0,
            18.0
          ],
          "text": "Amount is a signed percentage of each destination range. Pitch: 100% = 12 semitones. Base controls stay editable.",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            704.0,
            1068.0,
            18.0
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
          "id": "obj-124",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            726.0,
            1068.0,
            18.0
          ],
          "text": "Routes follow the active engine and source method. Inactive routes keep their saved settings. Save Sound stores this panel.",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            726.0,
            1068.0,
            18.0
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
          "id": "obj-125",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "r #1-global-motion-state",
          "varname": "accepted_motion_state"
        }
      },
      {
        "box": {
          "id": "obj-126",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "r #1-expanded-editor-command",
          "varname": "accepted_transport_state"
        }
      },
      {
        "box": {
          "id": "obj-127",
          "maxclass": "inlet",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1145.0,
            165.0,
            22.0
          ],
          "varname": "host_commands"
        }
      },
      {
        "box": {
          "id": "obj-128",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1200.0,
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
            "obj-14",
            0
          ],
          "destination": [
            "obj-15",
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
            "obj-1",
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
            "obj-18",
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
            "obj-1",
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
            "obj-21",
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
            "obj-26",
            0
          ],
          "destination": [
            "obj-27",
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
            "obj-42",
            0
          ],
          "destination": [
            "obj-43",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-43",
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
            "obj-45",
            0
          ],
          "destination": [
            "obj-46",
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
            "obj-60",
            0
          ],
          "destination": [
            "obj-63",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-63",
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
            "obj-64",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-64",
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
            "obj-62",
            0
          ],
          "destination": [
            "obj-65",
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
            "obj-1",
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
            "obj-69",
            0
          ],
          "destination": [
            "obj-72",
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
            "obj-76",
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
            "obj-77",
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
            "obj-78",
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
            "obj-84",
            0
          ],
          "destination": [
            "obj-87",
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
            "obj-86",
            0
          ],
          "destination": [
            "obj-89",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-89",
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
            "obj-92",
            0
          ],
          "destination": [
            "obj-95",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-95",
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
            "obj-96",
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
            "obj-1",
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
            "obj-100",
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
            "obj-101",
            0
          ],
          "destination": [
            "obj-104",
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
            "obj-108",
            0
          ],
          "destination": [
            "obj-111",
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
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-109",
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
            "obj-110",
            0
          ],
          "destination": [
            "obj-113",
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
            "obj-119",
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
            "obj-118",
            0
          ],
          "destination": [
            "obj-121",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-121",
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
            "obj-1",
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
            "obj-128",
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
      }
    ]
  }
}
