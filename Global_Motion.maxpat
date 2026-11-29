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
            650.0,
            20.0
          ],
          "text": "Two LFOs + two envelopes \u00b7 eight independent routes \u00b7 v0.10.0",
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
            210.0
          ],
          "presentation": 1,
          "presentation_rect": [
            24.0,
            90.0,
            522.0,
            210.0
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
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            134.0,
            104.0,
            260.0,
            24.0
          ],
          "presentation": 1,
          "presentation_rect": [
            134.0,
            104.0,
            260.0,
            24.0
          ],
          "varname": "motion_meter_1",
          "filename": "global_motion_meter.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Actual source output from the audio engine. Static while DSP is off."
        }
      },
      {
        "box": {
          "id": "obj-14",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            138.0,
            174.0,
            16.0
          ],
          "text": "Waveform",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            138.0,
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
          "id": "obj-15",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            40.0,
            158.0,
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
            158.0,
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
          "text": "prepend param gm_lfo1_wave"
        }
      },
      {
        "box": {
          "id": "obj-17",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            226.0,
            138.0,
            128.0,
            16.0
          ],
          "text": "Clock",
          "presentation": 1,
          "presentation_rect": [
            226.0,
            138.0,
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
          "id": "obj-18",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            226.0,
            158.0,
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
            158.0,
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
          "id": "obj-19",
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
          "id": "obj-20",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            366.0,
            138.0,
            164.0,
            16.0
          ],
          "text": "Rate Hz",
          "presentation": 1,
          "presentation_rect": [
            366.0,
            138.0,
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
          "id": "obj-21",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            366.0,
            158.0,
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
            158.0,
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
          "text": "prepend param gm_lfo1_rate"
        }
      },
      {
        "box": {
          "id": "obj-23",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            196.0,
            174.0,
            16.0
          ],
          "text": "Division",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            196.0,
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
          "id": "obj-24",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            40.0,
            216.0,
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
            216.0,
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
          "text": "prepend param gm_lfo1_division"
        }
      },
      {
        "box": {
          "id": "obj-26",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            226.0,
            196.0,
            174.0,
            16.0
          ],
          "text": "Restart",
          "presentation": 1,
          "presentation_rect": [
            226.0,
            196.0,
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
          "varname": "label_gm_lfo1_retrigger"
        }
      },
      {
        "box": {
          "id": "obj-27",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            226.0,
            216.0,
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
            216.0,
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
          "text": "prepend param gm_lfo1_retrigger"
        }
      },
      {
        "box": {
          "id": "obj-29",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            412.0,
            196.0,
            118.0,
            16.0
          ],
          "text": "Slew ms",
          "presentation": 1,
          "presentation_rect": [
            412.0,
            196.0,
            118.0,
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
          "varname": "label_gm_lfo1_slew"
        }
      },
      {
        "box": {
          "id": "obj-30",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            412.0,
            216.0,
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
            216.0,
            118.0,
            28.0
          ],
          "varname": "ui_gm_lfo1_slew",
          "minimum": 0,
          "maximum": 2000,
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
          "hint": "Smooth changes in any LFO waveform. Zero preserves the original waveform."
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
          "text": "prepend param gm_lfo1_slew"
        }
      },
      {
        "box": {
          "id": "obj-32",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            254.0,
            490.0,
            36.0
          ],
          "text": "Waiting for audio engine",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            254.0,
            490.0,
            36.0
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
          "id": "obj-33",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            570.0,
            90.0,
            522.0,
            210.0
          ],
          "presentation": 1,
          "presentation_rect": [
            570.0,
            90.0,
            522.0,
            210.0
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
          "id": "obj-34",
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
          "id": "obj-35",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            680.0,
            104.0,
            260.0,
            24.0
          ],
          "presentation": 1,
          "presentation_rect": [
            680.0,
            104.0,
            260.0,
            24.0
          ],
          "varname": "motion_meter_2",
          "filename": "global_motion_meter.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Actual source output from the audio engine. Static while DSP is off."
        }
      },
      {
        "box": {
          "id": "obj-36",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            586.0,
            138.0,
            174.0,
            16.0
          ],
          "text": "Waveform",
          "presentation": 1,
          "presentation_rect": [
            586.0,
            138.0,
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
          "id": "obj-37",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            586.0,
            158.0,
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
            158.0,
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
          "id": "obj-38",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo2_wave"
        }
      },
      {
        "box": {
          "id": "obj-39",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            772.0,
            138.0,
            128.0,
            16.0
          ],
          "text": "Clock",
          "presentation": 1,
          "presentation_rect": [
            772.0,
            138.0,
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
          "id": "obj-40",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            772.0,
            158.0,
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
            158.0,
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
          "id": "obj-41",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo2_sync"
        }
      },
      {
        "box": {
          "id": "obj-42",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            912.0,
            138.0,
            164.0,
            16.0
          ],
          "text": "Rate Hz",
          "presentation": 1,
          "presentation_rect": [
            912.0,
            138.0,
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
          "id": "obj-43",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            912.0,
            158.0,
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
            158.0,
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
          "id": "obj-44",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo2_rate"
        }
      },
      {
        "box": {
          "id": "obj-45",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            586.0,
            196.0,
            174.0,
            16.0
          ],
          "text": "Division",
          "presentation": 1,
          "presentation_rect": [
            586.0,
            196.0,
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
          "id": "obj-46",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            586.0,
            216.0,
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
            216.0,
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
          "id": "obj-47",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo2_division"
        }
      },
      {
        "box": {
          "id": "obj-48",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            772.0,
            196.0,
            174.0,
            16.0
          ],
          "text": "Restart",
          "presentation": 1,
          "presentation_rect": [
            772.0,
            196.0,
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
          "varname": "label_gm_lfo2_retrigger"
        }
      },
      {
        "box": {
          "id": "obj-49",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            772.0,
            216.0,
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
            216.0,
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
          "id": "obj-50",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo2_retrigger"
        }
      },
      {
        "box": {
          "id": "obj-51",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            958.0,
            196.0,
            118.0,
            16.0
          ],
          "text": "Slew ms",
          "presentation": 1,
          "presentation_rect": [
            958.0,
            196.0,
            118.0,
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
          "varname": "label_gm_lfo2_slew"
        }
      },
      {
        "box": {
          "id": "obj-52",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            958.0,
            216.0,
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
            216.0,
            118.0,
            28.0
          ],
          "varname": "ui_gm_lfo2_slew",
          "minimum": 0,
          "maximum": 2000,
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
          "hint": "Smooth changes in any LFO waveform. Zero preserves the original waveform."
        }
      },
      {
        "box": {
          "id": "obj-53",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_lfo2_slew"
        }
      },
      {
        "box": {
          "id": "obj-54",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            586.0,
            254.0,
            490.0,
            36.0
          ],
          "text": "Waiting for audio engine",
          "presentation": 1,
          "presentation_rect": [
            586.0,
            254.0,
            490.0,
            36.0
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
          "id": "obj-55",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            310.0,
            522.0,
            112.0
          ],
          "presentation": 1,
          "presentation_rect": [
            24.0,
            310.0,
            522.0,
            112.0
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
          "id": "obj-56",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            320.0,
            152.0,
            24.0
          ],
          "text": "ENVELOPE 1",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            320.0,
            152.0,
            24.0
          ],
          "fontsize": 15,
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
          "id": "obj-57",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            202.0,
            322.0,
            160.0,
            24.0
          ],
          "presentation": 1,
          "presentation_rect": [
            202.0,
            322.0,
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
          "id": "obj-58",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            374.0,
            324.0,
            156.0,
            18.0
          ],
          "text": "Note / HIT / Pulse",
          "presentation": 1,
          "presentation_rect": [
            374.0,
            324.0,
            156.0,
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
          "id": "obj-59",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            356.0,
            112.0,
            16.0
          ],
          "text": "Attack ms",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            356.0,
            112.0,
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
          "varname": "label_gm_env1_attack"
        }
      },
      {
        "box": {
          "id": "obj-60",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            40.0,
            376.0,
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
            376.0,
            112.0,
            28.0
          ],
          "varname": "ui_gm_env1_attack",
          "minimum": 1,
          "maximum": 20000,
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
          "id": "obj-61",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_env1_attack"
        }
      },
      {
        "box": {
          "id": "obj-62",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            166.0,
            356.0,
            112.0,
            16.0
          ],
          "text": "Decay ms",
          "presentation": 1,
          "presentation_rect": [
            166.0,
            356.0,
            112.0,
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
          "varname": "label_gm_env1_decay"
        }
      },
      {
        "box": {
          "id": "obj-63",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            166.0,
            376.0,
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
            376.0,
            112.0,
            28.0
          ],
          "varname": "ui_gm_env1_decay",
          "minimum": 1,
          "maximum": 20000,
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
          "id": "obj-64",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_env1_decay"
        }
      },
      {
        "box": {
          "id": "obj-65",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            292.0,
            356.0,
            112.0,
            16.0
          ],
          "text": "Sustain 0\u20131",
          "presentation": 1,
          "presentation_rect": [
            292.0,
            356.0,
            112.0,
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
          "varname": "label_gm_env1_sustain"
        }
      },
      {
        "box": {
          "id": "obj-66",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            292.0,
            376.0,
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
            376.0,
            112.0,
            28.0
          ],
          "varname": "ui_gm_env1_sustain",
          "minimum": 0,
          "maximum": 1,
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
          "id": "obj-67",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_env1_sustain"
        }
      },
      {
        "box": {
          "id": "obj-68",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            418.0,
            356.0,
            112.0,
            16.0
          ],
          "text": "Release ms",
          "presentation": 1,
          "presentation_rect": [
            418.0,
            356.0,
            112.0,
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
          "varname": "label_gm_env1_release"
        }
      },
      {
        "box": {
          "id": "obj-69",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            418.0,
            376.0,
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
            376.0,
            112.0,
            28.0
          ],
          "varname": "ui_gm_env1_release",
          "minimum": 1,
          "maximum": 30000,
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
          "id": "obj-70",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_env1_release"
        }
      },
      {
        "box": {
          "id": "obj-71",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            570.0,
            310.0,
            522.0,
            112.0
          ],
          "presentation": 1,
          "presentation_rect": [
            570.0,
            310.0,
            522.0,
            112.0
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
          "id": "obj-72",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            586.0,
            320.0,
            152.0,
            24.0
          ],
          "text": "ENVELOPE 2",
          "presentation": 1,
          "presentation_rect": [
            586.0,
            320.0,
            152.0,
            24.0
          ],
          "fontsize": 15,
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
          "id": "obj-73",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            748.0,
            322.0,
            160.0,
            24.0
          ],
          "presentation": 1,
          "presentation_rect": [
            748.0,
            322.0,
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
          "id": "obj-74",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            920.0,
            324.0,
            156.0,
            18.0
          ],
          "text": "Note / HIT / Pulse",
          "presentation": 1,
          "presentation_rect": [
            920.0,
            324.0,
            156.0,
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
          "id": "obj-75",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            586.0,
            356.0,
            112.0,
            16.0
          ],
          "text": "Attack ms",
          "presentation": 1,
          "presentation_rect": [
            586.0,
            356.0,
            112.0,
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
          "varname": "label_gm_env2_attack"
        }
      },
      {
        "box": {
          "id": "obj-76",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            586.0,
            376.0,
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
            376.0,
            112.0,
            28.0
          ],
          "varname": "ui_gm_env2_attack",
          "minimum": 1,
          "maximum": 20000,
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
          "id": "obj-77",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_env2_attack"
        }
      },
      {
        "box": {
          "id": "obj-78",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            712.0,
            356.0,
            112.0,
            16.0
          ],
          "text": "Decay ms",
          "presentation": 1,
          "presentation_rect": [
            712.0,
            356.0,
            112.0,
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
          "varname": "label_gm_env2_decay"
        }
      },
      {
        "box": {
          "id": "obj-79",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            712.0,
            376.0,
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
            376.0,
            112.0,
            28.0
          ],
          "varname": "ui_gm_env2_decay",
          "minimum": 1,
          "maximum": 20000,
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
          "id": "obj-80",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_env2_decay"
        }
      },
      {
        "box": {
          "id": "obj-81",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            838.0,
            356.0,
            112.0,
            16.0
          ],
          "text": "Sustain 0\u20131",
          "presentation": 1,
          "presentation_rect": [
            838.0,
            356.0,
            112.0,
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
          "varname": "label_gm_env2_sustain"
        }
      },
      {
        "box": {
          "id": "obj-82",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            838.0,
            376.0,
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
            376.0,
            112.0,
            28.0
          ],
          "varname": "ui_gm_env2_sustain",
          "minimum": 0,
          "maximum": 1,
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
          "id": "obj-83",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_env2_sustain"
        }
      },
      {
        "box": {
          "id": "obj-84",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            964.0,
            356.0,
            112.0,
            16.0
          ],
          "text": "Release ms",
          "presentation": 1,
          "presentation_rect": [
            964.0,
            356.0,
            112.0,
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
          "varname": "label_gm_env2_release"
        }
      },
      {
        "box": {
          "id": "obj-85",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            964.0,
            376.0,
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
            376.0,
            112.0,
            28.0
          ],
          "varname": "ui_gm_env2_release",
          "minimum": 1,
          "maximum": 30000,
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
          "id": "obj-86",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_env2_release"
        }
      },
      {
        "box": {
          "id": "obj-87",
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
          "id": "obj-88",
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
          "id": "obj-89",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_tempo"
        }
      },
      {
        "box": {
          "id": "obj-90",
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
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "label_gm_bypass"
        }
      },
      {
        "box": {
          "id": "obj-91",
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
          "id": "obj-92",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_bypass"
        }
      },
      {
        "box": {
          "id": "obj-93",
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
            0.61,
            0.67,
            0.7,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-94",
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
          "id": "obj-95",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend search"
        }
      },
      {
        "box": {
          "id": "obj-96",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "t b"
        }
      },
      {
        "box": {
          "id": "obj-97",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "deferlow"
        }
      },
      {
        "box": {
          "id": "obj-98",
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
          "varname": "motion_clear_search"
        }
      },
      {
        "box": {
          "id": "obj-99",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1090.0,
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
          "id": "obj-100",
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
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend filter_engine"
        }
      },
      {
        "box": {
          "id": "obj-102",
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
          "id": "obj-103",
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
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "motion_filter_status"
        }
      },
      {
        "box": {
          "id": "obj-104",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            526.0,
            42.0,
            16.0
          ],
          "text": "ROUTE",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            526.0,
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
          "id": "obj-105",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            66.0,
            526.0,
            24.0,
            16.0
          ],
          "text": "ON",
          "presentation": 1,
          "presentation_rect": [
            66.0,
            526.0,
            24.0,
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
          "id": "obj-106",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            102.0,
            526.0,
            126.0,
            16.0
          ],
          "text": "SOURCE",
          "presentation": 1,
          "presentation_rect": [
            102.0,
            526.0,
            126.0,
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
          "id": "obj-107",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            242.0,
            526.0,
            420.0,
            16.0
          ],
          "text": "DESTINATION",
          "presentation": 1,
          "presentation_rect": [
            242.0,
            526.0,
            420.0,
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
          "id": "obj-108",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            676.0,
            526.0,
            98.0,
            16.0
          ],
          "text": "AMOUNT %",
          "presentation": 1,
          "presentation_rect": [
            676.0,
            526.0,
            98.0,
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
          "id": "obj-109",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            788.0,
            526.0,
            304.0,
            16.0
          ],
          "text": "ROUTE STATUS",
          "presentation": 1,
          "presentation_rect": [
            788.0,
            526.0,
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
          ]
        }
      },
      {
        "box": {
          "id": "obj-110",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            556.0,
            30.0,
            20.0
          ],
          "text": "01",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            556.0,
            30.0,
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
          "id": "obj-111",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            66.0,
            556.0,
            22.0,
            22.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            66.0,
            556.0,
            22.0,
            22.0
          ],
          "varname": "ui_gm_route1_enabled",
          "parameter_enable": 0,
          "bgcolor": [
            0.095,
            0.11,
            0.13,
            1.0
          ],
          "checkedcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "uncheckedcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "fontsize": 11
        }
      },
      {
        "box": {
          "id": "obj-112",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            102.0,
            552.0,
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
            552.0,
            126.0,
            28.0
          ],
          "varname": "ui_gm_route1_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2",
            ",",
            "Envelope 1",
            ",",
            "Envelope 2"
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
          "id": "obj-113",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            242.0,
            552.0,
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
            552.0,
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
          "id": "obj-114",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            676.0,
            552.0,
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
            552.0,
            98.0,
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
          "hint": "Signed percentage of the destination range. Negative reverses motion. Bypass retains this amount."
        }
      },
      {
        "box": {
          "id": "obj-115",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route1_enabled"
        }
      },
      {
        "box": {
          "id": "obj-116",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route1_source"
        }
      },
      {
        "box": {
          "id": "obj-117",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route1_target"
        }
      },
      {
        "box": {
          "id": "obj-118",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route1_amount"
        }
      },
      {
        "box": {
          "id": "obj-119",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            788.0,
            556.0,
            304.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            788.0,
            556.0,
            304.0,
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
          "id": "obj-120",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            590.0,
            30.0,
            20.0
          ],
          "text": "02",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            590.0,
            30.0,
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
          "id": "obj-121",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            66.0,
            590.0,
            22.0,
            22.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            66.0,
            590.0,
            22.0,
            22.0
          ],
          "varname": "ui_gm_route2_enabled",
          "parameter_enable": 0,
          "bgcolor": [
            0.095,
            0.11,
            0.13,
            1.0
          ],
          "checkedcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "uncheckedcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "fontsize": 11
        }
      },
      {
        "box": {
          "id": "obj-122",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            102.0,
            586.0,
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
            586.0,
            126.0,
            28.0
          ],
          "varname": "ui_gm_route2_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2",
            ",",
            "Envelope 1",
            ",",
            "Envelope 2"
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
          "id": "obj-123",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            242.0,
            586.0,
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
            586.0,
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
          "id": "obj-124",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            676.0,
            586.0,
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
            586.0,
            98.0,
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
          "hint": "Signed percentage of the destination range. Negative reverses motion. Bypass retains this amount."
        }
      },
      {
        "box": {
          "id": "obj-125",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route2_enabled"
        }
      },
      {
        "box": {
          "id": "obj-126",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route2_source"
        }
      },
      {
        "box": {
          "id": "obj-127",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route2_target"
        }
      },
      {
        "box": {
          "id": "obj-128",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route2_amount"
        }
      },
      {
        "box": {
          "id": "obj-129",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            788.0,
            590.0,
            304.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            788.0,
            590.0,
            304.0,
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
          "id": "obj-130",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            624.0,
            30.0,
            20.0
          ],
          "text": "03",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            624.0,
            30.0,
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
          "id": "obj-131",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            66.0,
            624.0,
            22.0,
            22.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            66.0,
            624.0,
            22.0,
            22.0
          ],
          "varname": "ui_gm_route3_enabled",
          "parameter_enable": 0,
          "bgcolor": [
            0.095,
            0.11,
            0.13,
            1.0
          ],
          "checkedcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "uncheckedcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "fontsize": 11
        }
      },
      {
        "box": {
          "id": "obj-132",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            102.0,
            620.0,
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
            620.0,
            126.0,
            28.0
          ],
          "varname": "ui_gm_route3_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2",
            ",",
            "Envelope 1",
            ",",
            "Envelope 2"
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
          "id": "obj-133",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            242.0,
            620.0,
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
            620.0,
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
          "id": "obj-134",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            676.0,
            620.0,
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
            620.0,
            98.0,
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
          "hint": "Signed percentage of the destination range. Negative reverses motion. Bypass retains this amount."
        }
      },
      {
        "box": {
          "id": "obj-135",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route3_enabled"
        }
      },
      {
        "box": {
          "id": "obj-136",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route3_source"
        }
      },
      {
        "box": {
          "id": "obj-137",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route3_target"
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
          "text": "prepend param gm_route3_amount"
        }
      },
      {
        "box": {
          "id": "obj-139",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            788.0,
            624.0,
            304.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            788.0,
            624.0,
            304.0,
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
          "id": "obj-140",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            658.0,
            30.0,
            20.0
          ],
          "text": "04",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            658.0,
            30.0,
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
          "id": "obj-141",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            66.0,
            658.0,
            22.0,
            22.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            66.0,
            658.0,
            22.0,
            22.0
          ],
          "varname": "ui_gm_route4_enabled",
          "parameter_enable": 0,
          "bgcolor": [
            0.095,
            0.11,
            0.13,
            1.0
          ],
          "checkedcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "uncheckedcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "fontsize": 11
        }
      },
      {
        "box": {
          "id": "obj-142",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            102.0,
            654.0,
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
            654.0,
            126.0,
            28.0
          ],
          "varname": "ui_gm_route4_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2",
            ",",
            "Envelope 1",
            ",",
            "Envelope 2"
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
          "id": "obj-143",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            242.0,
            654.0,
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
            654.0,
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
          "id": "obj-144",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            676.0,
            654.0,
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
            654.0,
            98.0,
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
          "hint": "Signed percentage of the destination range. Negative reverses motion. Bypass retains this amount."
        }
      },
      {
        "box": {
          "id": "obj-145",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route4_enabled"
        }
      },
      {
        "box": {
          "id": "obj-146",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route4_source"
        }
      },
      {
        "box": {
          "id": "obj-147",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route4_target"
        }
      },
      {
        "box": {
          "id": "obj-148",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route4_amount"
        }
      },
      {
        "box": {
          "id": "obj-149",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            788.0,
            658.0,
            304.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            788.0,
            658.0,
            304.0,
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
          "id": "obj-150",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            692.0,
            30.0,
            20.0
          ],
          "text": "05",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            692.0,
            30.0,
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
          "id": "obj-151",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            66.0,
            692.0,
            22.0,
            22.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            66.0,
            692.0,
            22.0,
            22.0
          ],
          "varname": "ui_gm_route5_enabled",
          "parameter_enable": 0,
          "bgcolor": [
            0.095,
            0.11,
            0.13,
            1.0
          ],
          "checkedcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "uncheckedcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "fontsize": 11
        }
      },
      {
        "box": {
          "id": "obj-152",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            102.0,
            688.0,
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
            688.0,
            126.0,
            28.0
          ],
          "varname": "ui_gm_route5_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2",
            ",",
            "Envelope 1",
            ",",
            "Envelope 2"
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
          "id": "obj-153",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            242.0,
            688.0,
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
            688.0,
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
          "id": "obj-154",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            676.0,
            688.0,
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
            688.0,
            98.0,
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
          "hint": "Signed percentage of the destination range. Negative reverses motion. Bypass retains this amount."
        }
      },
      {
        "box": {
          "id": "obj-155",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route5_enabled"
        }
      },
      {
        "box": {
          "id": "obj-156",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route5_source"
        }
      },
      {
        "box": {
          "id": "obj-157",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route5_target"
        }
      },
      {
        "box": {
          "id": "obj-158",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route5_amount"
        }
      },
      {
        "box": {
          "id": "obj-159",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            788.0,
            692.0,
            304.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            788.0,
            692.0,
            304.0,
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
          "id": "obj-160",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            726.0,
            30.0,
            20.0
          ],
          "text": "06",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            726.0,
            30.0,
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
          "id": "obj-161",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            66.0,
            726.0,
            22.0,
            22.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            66.0,
            726.0,
            22.0,
            22.0
          ],
          "varname": "ui_gm_route6_enabled",
          "parameter_enable": 0,
          "bgcolor": [
            0.095,
            0.11,
            0.13,
            1.0
          ],
          "checkedcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "uncheckedcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "fontsize": 11
        }
      },
      {
        "box": {
          "id": "obj-162",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            102.0,
            722.0,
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
            722.0,
            126.0,
            28.0
          ],
          "varname": "ui_gm_route6_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2",
            ",",
            "Envelope 1",
            ",",
            "Envelope 2"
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
          "id": "obj-163",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            242.0,
            722.0,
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
            722.0,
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
          "id": "obj-164",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            676.0,
            722.0,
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
            722.0,
            98.0,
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
          "hint": "Signed percentage of the destination range. Negative reverses motion. Bypass retains this amount."
        }
      },
      {
        "box": {
          "id": "obj-165",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route6_enabled"
        }
      },
      {
        "box": {
          "id": "obj-166",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route6_source"
        }
      },
      {
        "box": {
          "id": "obj-167",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route6_target"
        }
      },
      {
        "box": {
          "id": "obj-168",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route6_amount"
        }
      },
      {
        "box": {
          "id": "obj-169",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            788.0,
            726.0,
            304.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            788.0,
            726.0,
            304.0,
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
          "id": "obj-170",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            760.0,
            30.0,
            20.0
          ],
          "text": "07",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            760.0,
            30.0,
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
          "id": "obj-171",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            66.0,
            760.0,
            22.0,
            22.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            66.0,
            760.0,
            22.0,
            22.0
          ],
          "varname": "ui_gm_route7_enabled",
          "parameter_enable": 0,
          "bgcolor": [
            0.095,
            0.11,
            0.13,
            1.0
          ],
          "checkedcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "uncheckedcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "fontsize": 11
        }
      },
      {
        "box": {
          "id": "obj-172",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            102.0,
            756.0,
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
            756.0,
            126.0,
            28.0
          ],
          "varname": "ui_gm_route7_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2",
            ",",
            "Envelope 1",
            ",",
            "Envelope 2"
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
          "id": "obj-173",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            242.0,
            756.0,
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
            756.0,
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
          "id": "obj-174",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            676.0,
            756.0,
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
            756.0,
            98.0,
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
          "hint": "Signed percentage of the destination range. Negative reverses motion. Bypass retains this amount."
        }
      },
      {
        "box": {
          "id": "obj-175",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route7_enabled"
        }
      },
      {
        "box": {
          "id": "obj-176",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route7_source"
        }
      },
      {
        "box": {
          "id": "obj-177",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route7_target"
        }
      },
      {
        "box": {
          "id": "obj-178",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route7_amount"
        }
      },
      {
        "box": {
          "id": "obj-179",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            788.0,
            760.0,
            304.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            788.0,
            760.0,
            304.0,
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
          "id": "obj-180",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            794.0,
            30.0,
            20.0
          ],
          "text": "08",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            794.0,
            30.0,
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
          "id": "obj-181",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            66.0,
            794.0,
            22.0,
            22.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            66.0,
            794.0,
            22.0,
            22.0
          ],
          "varname": "ui_gm_route8_enabled",
          "parameter_enable": 0,
          "bgcolor": [
            0.095,
            0.11,
            0.13,
            1.0
          ],
          "checkedcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "uncheckedcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "fontsize": 11
        }
      },
      {
        "box": {
          "id": "obj-182",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            102.0,
            790.0,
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
            790.0,
            126.0,
            28.0
          ],
          "varname": "ui_gm_route8_source",
          "items": [
            "LFO 1",
            ",",
            "LFO 2",
            ",",
            "Envelope 1",
            ",",
            "Envelope 2"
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
          "id": "obj-183",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            242.0,
            790.0,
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
            790.0,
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
          "id": "obj-184",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            676.0,
            790.0,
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
            790.0,
            98.0,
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
          "hint": "Signed percentage of the destination range. Negative reverses motion. Bypass retains this amount."
        }
      },
      {
        "box": {
          "id": "obj-185",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route8_enabled"
        }
      },
      {
        "box": {
          "id": "obj-186",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route8_source"
        }
      },
      {
        "box": {
          "id": "obj-187",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route8_target"
        }
      },
      {
        "box": {
          "id": "obj-188",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "prepend param gm_route8_amount"
        }
      },
      {
        "box": {
          "id": "obj-189",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            788.0,
            794.0,
            304.0,
            20.0
          ],
          "text": "Off",
          "presentation": 1,
          "presentation_rect": [
            788.0,
            794.0,
            304.0,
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
          "id": "obj-190",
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
            0.61,
            0.67,
            0.7,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-191",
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
            0.61,
            0.67,
            0.7,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-192",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "r #1-global-motion-state",
          "varname": "accepted_motion_state"
        }
      },
      {
        "box": {
          "id": "obj-193",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "r #1-expanded-editor-command",
          "varname": "accepted_transport_state"
        }
      },
      {
        "box": {
          "id": "obj-194",
          "maxclass": "inlet",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1365.0,
            165.0,
            22.0
          ],
          "varname": "host_commands"
        }
      },
      {
        "box": {
          "id": "obj-195",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1365.0,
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
            "obj-37",
            0
          ],
          "destination": [
            "obj-38",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-38",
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
            "obj-41",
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
            "obj-1",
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
            "obj-44",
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
            "obj-49",
            0
          ],
          "destination": [
            "obj-50",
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
            "obj-60",
            0
          ],
          "destination": [
            "obj-61",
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
            "obj-1",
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
            "obj-66",
            0
          ],
          "destination": [
            "obj-67",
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
            "obj-70",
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
            "obj-88",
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
            "obj-94",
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
            "obj-94",
            1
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
            "obj-94",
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
            "obj-111",
            0
          ],
          "destination": [
            "obj-115",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-115",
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
            "obj-112",
            0
          ],
          "destination": [
            "obj-116",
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
            "obj-114",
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
            "obj-121",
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
            "obj-122",
            0
          ],
          "destination": [
            "obj-126",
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
            "obj-123",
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
            "obj-124",
            0
          ],
          "destination": [
            "obj-128",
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
      },
      {
        "patchline": {
          "source": [
            "obj-131",
            0
          ],
          "destination": [
            "obj-135",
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
            "obj-133",
            0
          ],
          "destination": [
            "obj-137",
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
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-134",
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
            "obj-141",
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
            "obj-142",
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
            "obj-143",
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
            "obj-147",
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
            "obj-151",
            0
          ],
          "destination": [
            "obj-155",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-155",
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
            "obj-156",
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
            "obj-154",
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
            "obj-161",
            0
          ],
          "destination": [
            "obj-165",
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
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-162",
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
            "obj-163",
            0
          ],
          "destination": [
            "obj-167",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-167",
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
            "obj-164",
            0
          ],
          "destination": [
            "obj-168",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-168",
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
            "obj-173",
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
            "obj-174",
            0
          ],
          "destination": [
            "obj-178",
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
            "obj-183",
            0
          ],
          "destination": [
            "obj-187",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-187",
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
            "obj-188",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-188",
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
            "obj-1",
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
            "obj-195",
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
