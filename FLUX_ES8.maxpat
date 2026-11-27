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
      80,
      50,
      1160,
      842
    ],
    "openinpresentation": 1,
    "default_fontname": "Arial",
    "default_fontsize": 12,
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
    "locked_bgcolor": [
      0.055,
      0.065,
      0.08,
      1.0
    ],
    "enablehscroll": 0,
    "enablevscroll": 1,
    "boxes": [
      {
        "box": {
          "id": "obj-1",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            16.0,
            340.0,
            36.0
          ],
          "text": "FLUX / ES-8",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            16.0,
            340.0,
            36.0
          ],
          "fontsize": 26,
          "fontname": "Arial",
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
          "id": "obj-2",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            57.0,
            820.0,
            20.0
          ],
          "text": "Calibrate the controller. Return to the main window to press PLAY.",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            57.0,
            820.0,
            20.0
          ],
          "fontsize": 12,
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
          "id": "obj-3",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            882.0,
            57.0,
            148.0,
            20.0
          ],
          "text": "CV active 0 / 1",
          "presentation": 1,
          "presentation_rect": [
            882.0,
            57.0,
            148.0,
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
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1040.0,
            53.0,
            100.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            1040.0,
            53.0,
            100.0,
            28.0
          ],
          "varname": "live_active",
          "minimum": -10000,
          "maximum": 10000,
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
          "parameter_enable": 0,
          "ignoreclick": 1,
          "cantchange": 1,
          "numdecimalplaces": 0
        }
      },
      {
        "box": {
          "id": "obj-5",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            394.0,
            23.0,
            220.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            394.0,
            23.0,
            220.0,
            28.0
          ],
          "varname": "source_mode",
          "items": [
            "Manual / MIDI",
            ",",
            "FLUX / ES-8"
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
          "id": "obj-6",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            632.0,
            21.0,
            132.0,
            32.0
          ],
          "text": "MONITOR INPUTS",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            632.0,
            21.0,
            132.0,
            32.0
          ],
          "mode": 0,
          "texton": "MONITOR INPUTS",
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
          "varname": "monitor_inputs"
        }
      },
      {
        "box": {
          "id": "obj-7",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            776.0,
            21.0,
            120.0,
            32.0
          ],
          "text": "SAVE SETUP",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            776.0,
            21.0,
            120.0,
            32.0
          ],
          "mode": 0,
          "texton": "SAVE SETUP",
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
          "varname": "save_setup"
        }
      },
      {
        "box": {
          "id": "obj-8",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            908.0,
            21.0,
            120.0,
            32.0
          ],
          "text": "LOAD SETUP",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            908.0,
            21.0,
            120.0,
            32.0
          ],
          "mode": 0,
          "texton": "LOAD SETUP",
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
          "varname": "load_setup"
        }
      },
      {
        "box": {
          "id": "obj-9",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1040.0,
            21.0,
            100.0,
            32.0
          ],
          "text": "AUDIO",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            1040.0,
            21.0,
            100.0,
            32.0
          ],
          "mode": 0,
          "texton": "AUDIO",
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
          "varname": "audio_settings"
        }
      },
      {
        "box": {
          "id": "obj-10",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            20.0,
            94.0,
            1120.0,
            120.0
          ],
          "presentation": 1,
          "presentation_rect": [
            20.0,
            94.0,
            1120.0,
            120.0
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
          "id": "obj-11",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            103.0,
            246.0,
            22.0
          ],
          "text": "PITCH / CV I",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            103.0,
            246.0,
            22.0
          ],
          "fontsize": 13,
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
          "id": "obj-12",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            137.0,
            98.0,
            20.0
          ],
          "text": "Max input",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            137.0,
            98.0,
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
          "id": "obj-13",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            152.0,
            132.0,
            112.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            152.0,
            132.0,
            112.0,
            28.0
          ],
          "varname": "ch_pitch",
          "minimum": 1,
          "maximum": 1024,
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
          "parameter_enable": 0,
          "ignoreclick": 0,
          "cantchange": 0,
          "numdecimalplaces": 0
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
            176.0,
            98.0,
            20.0
          ],
          "text": "Raw sample",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            176.0,
            98.0,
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
          "id": "obj-15",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            152.0,
            170.0,
            112.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            152.0,
            170.0,
            112.0,
            28.0
          ],
          "varname": "raw_pitch",
          "minimum": -10000,
          "maximum": 10000,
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
          "parameter_enable": 0,
          "ignoreclick": 1,
          "cantchange": 1,
          "numdecimalplaces": 6
        }
      },
      {
        "box": {
          "id": "obj-16",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            320.0,
            103.0,
            246.0,
            22.0
          ],
          "text": "VEL I",
          "presentation": 1,
          "presentation_rect": [
            320.0,
            103.0,
            246.0,
            22.0
          ],
          "fontsize": 13,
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
          "id": "obj-17",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            320.0,
            137.0,
            98.0,
            20.0
          ],
          "text": "Max input",
          "presentation": 1,
          "presentation_rect": [
            320.0,
            137.0,
            98.0,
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
          "id": "obj-18",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            432.0,
            132.0,
            112.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            432.0,
            132.0,
            112.0,
            28.0
          ],
          "varname": "ch_vel",
          "minimum": 1,
          "maximum": 1024,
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
          "parameter_enable": 0,
          "ignoreclick": 0,
          "cantchange": 0,
          "numdecimalplaces": 0
        }
      },
      {
        "box": {
          "id": "obj-19",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            320.0,
            176.0,
            98.0,
            20.0
          ],
          "text": "Raw sample",
          "presentation": 1,
          "presentation_rect": [
            320.0,
            176.0,
            98.0,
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
          "id": "obj-20",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            432.0,
            170.0,
            112.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            432.0,
            170.0,
            112.0,
            28.0
          ],
          "varname": "raw_vel",
          "minimum": -10000,
          "maximum": 10000,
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
          "parameter_enable": 0,
          "ignoreclick": 1,
          "cantchange": 1,
          "numdecimalplaces": 6
        }
      },
      {
        "box": {
          "id": "obj-21",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            600.0,
            103.0,
            246.0,
            22.0
          ],
          "text": "GESTURE 1",
          "presentation": 1,
          "presentation_rect": [
            600.0,
            103.0,
            246.0,
            22.0
          ],
          "fontsize": 13,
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
          "id": "obj-22",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            600.0,
            137.0,
            98.0,
            20.0
          ],
          "text": "Max input",
          "presentation": 1,
          "presentation_rect": [
            600.0,
            137.0,
            98.0,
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
          "id": "obj-23",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            712.0,
            132.0,
            112.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            712.0,
            132.0,
            112.0,
            28.0
          ],
          "varname": "ch_g1",
          "minimum": 1,
          "maximum": 1024,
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
          "parameter_enable": 0,
          "ignoreclick": 0,
          "cantchange": 0,
          "numdecimalplaces": 0
        }
      },
      {
        "box": {
          "id": "obj-24",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            600.0,
            176.0,
            98.0,
            20.0
          ],
          "text": "Raw sample",
          "presentation": 1,
          "presentation_rect": [
            600.0,
            176.0,
            98.0,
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
          "id": "obj-25",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            712.0,
            170.0,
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
            170.0,
            112.0,
            28.0
          ],
          "varname": "raw_g1",
          "minimum": -10000,
          "maximum": 10000,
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
          "parameter_enable": 0,
          "ignoreclick": 1,
          "cantchange": 1,
          "numdecimalplaces": 6
        }
      },
      {
        "box": {
          "id": "obj-26",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            880.0,
            103.0,
            246.0,
            22.0
          ],
          "text": "GESTURE 2",
          "presentation": 1,
          "presentation_rect": [
            880.0,
            103.0,
            246.0,
            22.0
          ],
          "fontsize": 13,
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
          "id": "obj-27",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            880.0,
            137.0,
            98.0,
            20.0
          ],
          "text": "Max input",
          "presentation": 1,
          "presentation_rect": [
            880.0,
            137.0,
            98.0,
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
          "id": "obj-28",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            992.0,
            132.0,
            112.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            992.0,
            132.0,
            112.0,
            28.0
          ],
          "varname": "ch_g2",
          "minimum": 1,
          "maximum": 1024,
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
          "parameter_enable": 0,
          "ignoreclick": 0,
          "cantchange": 0,
          "numdecimalplaces": 0
        }
      },
      {
        "box": {
          "id": "obj-29",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            880.0,
            176.0,
            98.0,
            20.0
          ],
          "text": "Raw sample",
          "presentation": 1,
          "presentation_rect": [
            880.0,
            176.0,
            98.0,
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
          "id": "obj-30",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            992.0,
            170.0,
            112.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            992.0,
            170.0,
            112.0,
            28.0
          ],
          "varname": "raw_g2",
          "minimum": -10000,
          "maximum": 10000,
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
          "parameter_enable": 0,
          "ignoreclick": 1,
          "cantchange": 1,
          "numdecimalplaces": 6
        }
      },
      {
        "box": {
          "id": "obj-31",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            20.0,
            230.0,
            552.0,
            252.0
          ],
          "presentation": 1,
          "presentation_rect": [
            20.0,
            230.0,
            552.0,
            252.0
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
          "id": "obj-32",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            240.0,
            510.0,
            22.0
          ],
          "text": "PITCH CALIBRATION",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            240.0,
            510.0,
            22.0
          ],
          "fontsize": 14,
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
          "id": "obj-33",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            284.0,
            102.0,
            20.0
          ],
          "text": "Known MIDI 1",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            284.0,
            102.0,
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
          "id": "obj-34",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            146.0,
            280.0,
            72.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            146.0,
            280.0,
            72.0,
            28.0
          ],
          "varname": "reference_note1",
          "minimum": 0,
          "maximum": 120,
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
          "parameter_enable": 0,
          "ignoreclick": 0,
          "cantchange": 0,
          "numdecimalplaces": 2
        }
      },
      {
        "box": {
          "id": "obj-35",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            230.0,
            278.0,
            112.0,
            32.0
          ],
          "text": "CAPTURE 1",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            230.0,
            278.0,
            112.0,
            32.0
          ],
          "mode": 0,
          "texton": "CAPTURE 1",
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
          "varname": "capture_pitch1"
        }
      },
      {
        "box": {
          "id": "obj-36",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            354.0,
            280.0,
            198.0,
            34.0
          ],
          "text": "Not captured",
          "presentation": 1,
          "presentation_rect": [
            354.0,
            280.0,
            198.0,
            34.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "capture1_status"
        }
      },
      {
        "box": {
          "id": "obj-37",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            324.0,
            102.0,
            20.0
          ],
          "text": "Known MIDI 2",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            324.0,
            102.0,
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
          "id": "obj-38",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            146.0,
            320.0,
            72.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            146.0,
            320.0,
            72.0,
            28.0
          ],
          "varname": "reference_note2",
          "minimum": 0,
          "maximum": 120,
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
          "parameter_enable": 0,
          "ignoreclick": 0,
          "cantchange": 0,
          "numdecimalplaces": 2
        }
      },
      {
        "box": {
          "id": "obj-39",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            230.0,
            318.0,
            112.0,
            32.0
          ],
          "text": "CAPTURE 2",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            230.0,
            318.0,
            112.0,
            32.0
          ],
          "mode": 0,
          "texton": "CAPTURE 2",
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
          "varname": "capture_pitch2"
        }
      },
      {
        "box": {
          "id": "obj-40",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            354.0,
            320.0,
            198.0,
            34.0
          ],
          "text": "Not captured",
          "presentation": 1,
          "presentation_rect": [
            354.0,
            320.0,
            198.0,
            34.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "capture2_status"
        }
      },
      {
        "box": {
          "id": "obj-41",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            40.0,
            363.0,
            174.0,
            32.0
          ],
          "text": "APPLY CALIBRATION",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            40.0,
            363.0,
            174.0,
            32.0
          ],
          "mode": 0,
          "texton": "APPLY CALIBRATION",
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
          "varname": "apply_calibration"
        }
      },
      {
        "box": {
          "id": "obj-42",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            226.0,
            360.0,
            326.0,
            42.0
          ],
          "text": "Capture two known notes an octave apart.",
          "presentation": 1,
          "presentation_rect": [
            226.0,
            360.0,
            326.0,
            42.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "varname": "calibration_status"
        }
      },
      {
        "box": {
          "id": "obj-43",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            416.0,
            130.0,
            18.0
          ],
          "text": "Pitch slew ms",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            416.0,
            130.0,
            18.0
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
          "id": "obj-44",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            40.0,
            440.0,
            100.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            40.0,
            440.0,
            100.0,
            28.0
          ],
          "varname": "pitch_slew_ms",
          "minimum": 0,
          "maximum": 100,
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
          "parameter_enable": 0,
          "ignoreclick": 0,
          "cantchange": 0,
          "numdecimalplaces": 2
        }
      },
      {
        "box": {
          "id": "obj-45",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            220.0,
            416.0,
            130.0,
            18.0
          ],
          "text": "Transpose st",
          "presentation": 1,
          "presentation_rect": [
            220.0,
            416.0,
            130.0,
            18.0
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
          "id": "obj-46",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            220.0,
            440.0,
            100.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            220.0,
            440.0,
            100.0,
            28.0
          ],
          "varname": "transpose",
          "minimum": -48,
          "maximum": 48,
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
          "parameter_enable": 0,
          "ignoreclick": 0,
          "cantchange": 0,
          "numdecimalplaces": 2
        }
      },
      {
        "box": {
          "id": "obj-47",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            400.0,
            416.0,
            140.0,
            18.0
          ],
          "text": "Calibrated MIDI",
          "presentation": 1,
          "presentation_rect": [
            400.0,
            416.0,
            140.0,
            18.0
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
          "id": "obj-48",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            400.0,
            440.0,
            140.0,
            28.0
          ],
          "text": "\u2014",
          "presentation": 1,
          "presentation_rect": [
            400.0,
            440.0,
            140.0,
            28.0
          ],
          "fontsize": 16,
          "fontname": "Arial",
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "varname": "live_note"
        }
      },
      {
        "box": {
          "id": "obj-49",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            588.0,
            230.0,
            552.0,
            252.0
          ],
          "presentation": 1,
          "presentation_rect": [
            588.0,
            230.0,
            552.0,
            252.0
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
          "id": "obj-50",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            608.0,
            240.0,
            510.0,
            22.0
          ],
          "text": "LOUDNESS / ARTICULATION",
          "presentation": 1,
          "presentation_rect": [
            608.0,
            240.0,
            510.0,
            22.0
          ],
          "fontsize": 14,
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
          "id": "obj-51",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            608.0,
            269.0,
            232.0,
            18.0
          ],
          "text": "Rest: raw sample",
          "presentation": 1,
          "presentation_rect": [
            608.0,
            269.0,
            232.0,
            18.0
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
          "id": "obj-52",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            608.0,
            291.0,
            108.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            608.0,
            291.0,
            108.0,
            28.0
          ],
          "varname": "vel_min",
          "minimum": -1,
          "maximum": 1,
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
          "parameter_enable": 0,
          "ignoreclick": 0,
          "cantchange": 0,
          "numdecimalplaces": 6
        }
      },
      {
        "box": {
          "id": "obj-53",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            728.0,
            289.0,
            108.0,
            32.0
          ],
          "text": "CAPTURE",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            728.0,
            289.0,
            108.0,
            32.0
          ],
          "mode": 0,
          "texton": "CAPTURE",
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
          "varname": "capture_vel_min"
        }
      },
      {
        "box": {
          "id": "obj-54",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            864.0,
            269.0,
            232.0,
            18.0
          ],
          "text": "Full: raw sample",
          "presentation": 1,
          "presentation_rect": [
            864.0,
            269.0,
            232.0,
            18.0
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
          "id": "obj-55",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            864.0,
            291.0,
            108.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            864.0,
            291.0,
            108.0,
            28.0
          ],
          "varname": "vel_max",
          "minimum": -1,
          "maximum": 1,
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
          "parameter_enable": 0,
          "ignoreclick": 0,
          "cantchange": 0,
          "numdecimalplaces": 6
        }
      },
      {
        "box": {
          "id": "obj-56",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            984.0,
            289.0,
            108.0,
            32.0
          ],
          "text": "CAPTURE",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            984.0,
            289.0,
            108.0,
            32.0
          ],
          "mode": 0,
          "texton": "CAPTURE",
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
          "varname": "capture_vel_max"
        }
      },
      {
        "box": {
          "id": "obj-57",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            608.0,
            335.0,
            112.0,
            18.0
          ],
          "text": "Curve",
          "presentation": 1,
          "presentation_rect": [
            608.0,
            335.0,
            112.0,
            18.0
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
          "id": "obj-58",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            608.0,
            357.0,
            112.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            608.0,
            357.0,
            112.0,
            28.0
          ],
          "varname": "vel_curve",
          "minimum": 0.25,
          "maximum": 4,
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
          "parameter_enable": 0,
          "ignoreclick": 0,
          "cantchange": 0,
          "numdecimalplaces": 3
        }
      },
      {
        "box": {
          "id": "obj-59",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            738.0,
            335.0,
            112.0,
            18.0
          ],
          "text": "Slew ms",
          "presentation": 1,
          "presentation_rect": [
            738.0,
            335.0,
            112.0,
            18.0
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
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            738.0,
            357.0,
            112.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            738.0,
            357.0,
            112.0,
            28.0
          ],
          "varname": "vel_slew_ms",
          "minimum": 0,
          "maximum": 200,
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
          "parameter_enable": 0,
          "ignoreclick": 0,
          "cantchange": 0,
          "numdecimalplaces": 3
        }
      },
      {
        "box": {
          "id": "obj-61",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            868.0,
            335.0,
            112.0,
            18.0
          ],
          "text": "Gate on",
          "presentation": 1,
          "presentation_rect": [
            868.0,
            335.0,
            112.0,
            18.0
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
          "id": "obj-62",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            868.0,
            357.0,
            112.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            868.0,
            357.0,
            112.0,
            28.0
          ],
          "varname": "gate_on",
          "minimum": 0,
          "maximum": 1,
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
          "parameter_enable": 0,
          "ignoreclick": 0,
          "cantchange": 0,
          "numdecimalplaces": 3
        }
      },
      {
        "box": {
          "id": "obj-63",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            998.0,
            335.0,
            112.0,
            18.0
          ],
          "text": "Gate off",
          "presentation": 1,
          "presentation_rect": [
            998.0,
            335.0,
            112.0,
            18.0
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
          "id": "obj-64",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            998.0,
            357.0,
            112.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            998.0,
            357.0,
            112.0,
            28.0
          ],
          "varname": "gate_off",
          "minimum": 0,
          "maximum": 1,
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
          "parameter_enable": 0,
          "ignoreclick": 0,
          "cantchange": 0,
          "numdecimalplaces": 3
        }
      },
      {
        "box": {
          "id": "obj-65",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            608.0,
            405.0,
            126.0,
            18.0
          ],
          "text": "Live level 0\u20131",
          "presentation": 1,
          "presentation_rect": [
            608.0,
            405.0,
            126.0,
            18.0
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
          "id": "obj-66",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            608.0,
            427.0,
            112.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            608.0,
            427.0,
            112.0,
            28.0
          ],
          "varname": "live_vel",
          "minimum": -10000,
          "maximum": 10000,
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
          "parameter_enable": 0,
          "ignoreclick": 1,
          "cantchange": 1,
          "numdecimalplaces": 3
        }
      },
      {
        "box": {
          "id": "obj-67",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            754.0,
            405.0,
            112.0,
            18.0
          ],
          "text": "Gate 0 / 1",
          "presentation": 1,
          "presentation_rect": [
            754.0,
            405.0,
            112.0,
            18.0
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
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            754.0,
            427.0,
            112.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            754.0,
            427.0,
            112.0,
            28.0
          ],
          "varname": "live_gate",
          "minimum": -10000,
          "maximum": 10000,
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
          "parameter_enable": 0,
          "ignoreclick": 1,
          "cantchange": 1,
          "numdecimalplaces": 0
        }
      },
      {
        "box": {
          "id": "obj-69",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            890.0,
            405.0,
            226.0,
            52.0
          ],
          "text": "Gate thresholds use linear VEL.\nCurve shapes continuous loudness.",
          "presentation": 1,
          "presentation_rect": [
            890.0,
            405.0,
            226.0,
            52.0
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
          "id": "obj-70",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            20.0,
            500.0,
            552.0,
            270.0
          ],
          "presentation": 1,
          "presentation_rect": [
            20.0,
            500.0,
            552.0,
            270.0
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
          "id": "obj-71",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            510.0,
            510.0,
            22.0
          ],
          "text": "GESTURE 1",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            510.0,
            510.0,
            22.0
          ],
          "fontsize": 14,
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
          "id": "obj-72",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            40.0,
            544.0,
            512.0,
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
            544.0,
            512.0,
            28.0
          ],
          "varname": "cv_target1",
          "items": [
            "Off",
            ",",
            "Core: FM/PM index",
            ",",
            "Core: Fold A+B",
            ",",
            "Core: Fold A",
            ",",
            "Core: Fold B",
            ",",
            "Core: Pulse width A+B",
            ",",
            "Core: Stereo fold",
            ",",
            "Core: B detune",
            ",",
            "Plaits A: Harmonics",
            ",",
            "Plaits A: Timbre",
            ",",
            "Plaits A: Morph",
            ",",
            "Plaits B: Harmonics",
            ",",
            "Plaits B: Timbre",
            ",",
            "Plaits B: Morph",
            ",",
            "Plaits A+B: Harmonics",
            ",",
            "Plaits A+B: Timbre",
            ",",
            "Plaits A+B: Morph"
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
          "id": "obj-73",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            584.0,
            150.0,
            18.0
          ],
          "text": "Minimum",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            584.0,
            150.0,
            18.0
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
          "id": "obj-74",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            40.0,
            606.0,
            146.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            40.0,
            606.0,
            146.0,
            28.0
          ],
          "varname": "g1_min",
          "minimum": -1,
          "maximum": 1,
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
          "parameter_enable": 0,
          "ignoreclick": 0,
          "cantchange": 0,
          "numdecimalplaces": 6
        }
      },
      {
        "box": {
          "id": "obj-75",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            40.0,
            641.0,
            146.0,
            32.0
          ],
          "text": "CAPTURE",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            40.0,
            641.0,
            146.0,
            32.0
          ],
          "mode": 0,
          "texton": "CAPTURE",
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
          "varname": "capture_g1_min"
        }
      },
      {
        "box": {
          "id": "obj-76",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            216.0,
            584.0,
            150.0,
            18.0
          ],
          "text": "Center",
          "presentation": 1,
          "presentation_rect": [
            216.0,
            584.0,
            150.0,
            18.0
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
          "id": "obj-77",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            216.0,
            606.0,
            146.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            216.0,
            606.0,
            146.0,
            28.0
          ],
          "varname": "g1_center",
          "minimum": -1,
          "maximum": 1,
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
          "parameter_enable": 0,
          "ignoreclick": 0,
          "cantchange": 0,
          "numdecimalplaces": 6
        }
      },
      {
        "box": {
          "id": "obj-78",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            216.0,
            641.0,
            146.0,
            32.0
          ],
          "text": "CAPTURE",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            216.0,
            641.0,
            146.0,
            32.0
          ],
          "mode": 0,
          "texton": "CAPTURE",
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
          "varname": "capture_g1_center"
        }
      },
      {
        "box": {
          "id": "obj-79",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            392.0,
            584.0,
            150.0,
            18.0
          ],
          "text": "Maximum",
          "presentation": 1,
          "presentation_rect": [
            392.0,
            584.0,
            150.0,
            18.0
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
          "id": "obj-80",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            392.0,
            606.0,
            146.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            392.0,
            606.0,
            146.0,
            28.0
          ],
          "varname": "g1_max",
          "minimum": -1,
          "maximum": 1,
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
          "parameter_enable": 0,
          "ignoreclick": 0,
          "cantchange": 0,
          "numdecimalplaces": 6
        }
      },
      {
        "box": {
          "id": "obj-81",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            392.0,
            641.0,
            146.0,
            32.0
          ],
          "text": "CAPTURE",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            392.0,
            641.0,
            146.0,
            32.0
          ],
          "mode": 0,
          "texton": "CAPTURE",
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
          "varname": "capture_g1_max"
        }
      },
      {
        "box": {
          "id": "obj-82",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            683.0,
            166.0,
            18.0
          ],
          "text": "Range",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            683.0,
            166.0,
            18.0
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
          "id": "obj-83",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            222.0,
            683.0,
            90.0,
            18.0
          ],
          "text": "Amount",
          "presentation": 1,
          "presentation_rect": [
            222.0,
            683.0,
            90.0,
            18.0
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
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            328.0,
            683.0,
            90.0,
            18.0
          ],
          "text": "Slew ms",
          "presentation": 1,
          "presentation_rect": [
            328.0,
            683.0,
            90.0,
            18.0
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
          "id": "obj-85",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            434.0,
            683.0,
            118.0,
            18.0
          ],
          "text": "Live",
          "presentation": 1,
          "presentation_rect": [
            434.0,
            683.0,
            118.0,
            18.0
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
          "id": "obj-86",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            40.0,
            706.0,
            166.0,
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
            706.0,
            166.0,
            28.0
          ],
          "varname": "g1_bipolar",
          "items": [
            "0 to 1",
            ",",
            "\u22121 to +1"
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
          "id": "obj-87",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            222.0,
            706.0,
            90.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            222.0,
            706.0,
            90.0,
            28.0
          ],
          "varname": "g1_depth",
          "minimum": -1,
          "maximum": 1,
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
          "parameter_enable": 0,
          "ignoreclick": 0,
          "cantchange": 0,
          "numdecimalplaces": 3
        }
      },
      {
        "box": {
          "id": "obj-88",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            328.0,
            706.0,
            90.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            328.0,
            706.0,
            90.0,
            28.0
          ],
          "varname": "g1_slew_ms",
          "minimum": 0,
          "maximum": 200,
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
          "parameter_enable": 0,
          "ignoreclick": 0,
          "cantchange": 0,
          "numdecimalplaces": 2
        }
      },
      {
        "box": {
          "id": "obj-89",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            434.0,
            706.0,
            118.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            434.0,
            706.0,
            118.0,
            28.0
          ],
          "varname": "live_g1",
          "minimum": -10000,
          "maximum": 10000,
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
          "parameter_enable": 0,
          "ignoreclick": 1,
          "cantchange": 1,
          "numdecimalplaces": 3
        }
      },
      {
        "box": {
          "id": "obj-90",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            746.0,
            512.0,
            18.0
          ],
          "text": "Amount adds to the saved control. Center is used only for \u22121 to +1.",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            746.0,
            512.0,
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
          "id": "obj-91",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            588.0,
            500.0,
            552.0,
            270.0
          ],
          "presentation": 1,
          "presentation_rect": [
            588.0,
            500.0,
            552.0,
            270.0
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
          "id": "obj-92",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            608.0,
            510.0,
            510.0,
            22.0
          ],
          "text": "GESTURE 2",
          "presentation": 1,
          "presentation_rect": [
            608.0,
            510.0,
            510.0,
            22.0
          ],
          "fontsize": 14,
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
          "id": "obj-93",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            608.0,
            544.0,
            512.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            608.0,
            544.0,
            512.0,
            28.0
          ],
          "varname": "cv_target2",
          "items": [
            "Off",
            ",",
            "Core: FM/PM index",
            ",",
            "Core: Fold A+B",
            ",",
            "Core: Fold A",
            ",",
            "Core: Fold B",
            ",",
            "Core: Pulse width A+B",
            ",",
            "Core: Stereo fold",
            ",",
            "Core: B detune",
            ",",
            "Plaits A: Harmonics",
            ",",
            "Plaits A: Timbre",
            ",",
            "Plaits A: Morph",
            ",",
            "Plaits B: Harmonics",
            ",",
            "Plaits B: Timbre",
            ",",
            "Plaits B: Morph",
            ",",
            "Plaits A+B: Harmonics",
            ",",
            "Plaits A+B: Timbre",
            ",",
            "Plaits A+B: Morph"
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
          "id": "obj-94",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            608.0,
            584.0,
            150.0,
            18.0
          ],
          "text": "Minimum",
          "presentation": 1,
          "presentation_rect": [
            608.0,
            584.0,
            150.0,
            18.0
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
          "id": "obj-95",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            608.0,
            606.0,
            146.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            608.0,
            606.0,
            146.0,
            28.0
          ],
          "varname": "g2_min",
          "minimum": -1,
          "maximum": 1,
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
          "parameter_enable": 0,
          "ignoreclick": 0,
          "cantchange": 0,
          "numdecimalplaces": 6
        }
      },
      {
        "box": {
          "id": "obj-96",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            608.0,
            641.0,
            146.0,
            32.0
          ],
          "text": "CAPTURE",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            608.0,
            641.0,
            146.0,
            32.0
          ],
          "mode": 0,
          "texton": "CAPTURE",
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
          "varname": "capture_g2_min"
        }
      },
      {
        "box": {
          "id": "obj-97",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            784.0,
            584.0,
            150.0,
            18.0
          ],
          "text": "Center",
          "presentation": 1,
          "presentation_rect": [
            784.0,
            584.0,
            150.0,
            18.0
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
          "id": "obj-98",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            784.0,
            606.0,
            146.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            784.0,
            606.0,
            146.0,
            28.0
          ],
          "varname": "g2_center",
          "minimum": -1,
          "maximum": 1,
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
          "parameter_enable": 0,
          "ignoreclick": 0,
          "cantchange": 0,
          "numdecimalplaces": 6
        }
      },
      {
        "box": {
          "id": "obj-99",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            784.0,
            641.0,
            146.0,
            32.0
          ],
          "text": "CAPTURE",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            784.0,
            641.0,
            146.0,
            32.0
          ],
          "mode": 0,
          "texton": "CAPTURE",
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
          "varname": "capture_g2_center"
        }
      },
      {
        "box": {
          "id": "obj-100",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            960.0,
            584.0,
            150.0,
            18.0
          ],
          "text": "Maximum",
          "presentation": 1,
          "presentation_rect": [
            960.0,
            584.0,
            150.0,
            18.0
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
          "id": "obj-101",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            960.0,
            606.0,
            146.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            960.0,
            606.0,
            146.0,
            28.0
          ],
          "varname": "g2_max",
          "minimum": -1,
          "maximum": 1,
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
          "parameter_enable": 0,
          "ignoreclick": 0,
          "cantchange": 0,
          "numdecimalplaces": 6
        }
      },
      {
        "box": {
          "id": "obj-102",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            960.0,
            641.0,
            146.0,
            32.0
          ],
          "text": "CAPTURE",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            960.0,
            641.0,
            146.0,
            32.0
          ],
          "mode": 0,
          "texton": "CAPTURE",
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
          "varname": "capture_g2_max"
        }
      },
      {
        "box": {
          "id": "obj-103",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            608.0,
            683.0,
            166.0,
            18.0
          ],
          "text": "Range",
          "presentation": 1,
          "presentation_rect": [
            608.0,
            683.0,
            166.0,
            18.0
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
          "id": "obj-104",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            790.0,
            683.0,
            90.0,
            18.0
          ],
          "text": "Amount",
          "presentation": 1,
          "presentation_rect": [
            790.0,
            683.0,
            90.0,
            18.0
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
          "id": "obj-105",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            896.0,
            683.0,
            90.0,
            18.0
          ],
          "text": "Slew ms",
          "presentation": 1,
          "presentation_rect": [
            896.0,
            683.0,
            90.0,
            18.0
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
          "id": "obj-106",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1002.0,
            683.0,
            118.0,
            18.0
          ],
          "text": "Live",
          "presentation": 1,
          "presentation_rect": [
            1002.0,
            683.0,
            118.0,
            18.0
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
          "id": "obj-107",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            608.0,
            706.0,
            166.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            608.0,
            706.0,
            166.0,
            28.0
          ],
          "varname": "g2_bipolar",
          "items": [
            "0 to 1",
            ",",
            "\u22121 to +1"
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
          "id": "obj-108",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            790.0,
            706.0,
            90.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            790.0,
            706.0,
            90.0,
            28.0
          ],
          "varname": "g2_depth",
          "minimum": -1,
          "maximum": 1,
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
          "parameter_enable": 0,
          "ignoreclick": 0,
          "cantchange": 0,
          "numdecimalplaces": 3
        }
      },
      {
        "box": {
          "id": "obj-109",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            896.0,
            706.0,
            90.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            896.0,
            706.0,
            90.0,
            28.0
          ],
          "varname": "g2_slew_ms",
          "minimum": 0,
          "maximum": 200,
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
          "parameter_enable": 0,
          "ignoreclick": 0,
          "cantchange": 0,
          "numdecimalplaces": 2
        }
      },
      {
        "box": {
          "id": "obj-110",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1002.0,
            706.0,
            118.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            1002.0,
            706.0,
            118.0,
            28.0
          ],
          "varname": "live_g2",
          "minimum": -10000,
          "maximum": 10000,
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
          "parameter_enable": 0,
          "ignoreclick": 1,
          "cantchange": 1,
          "numdecimalplaces": 3
        }
      },
      {
        "box": {
          "id": "obj-111",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            608.0,
            746.0,
            512.0,
            18.0
          ],
          "text": "Amount adds to the saved control. Center is used only for \u22121 to +1.",
          "presentation": 1,
          "presentation_rect": [
            608.0,
            746.0,
            512.0,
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
          "id": "obj-112",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            786.0,
            1114.0,
            42.0
          ],
          "text": "Start MONITOR INPUTS, verify channels, then capture pitch references.",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            786.0,
            1114.0,
            42.0
          ],
          "fontsize": 12,
          "fontname": "Arial",
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "varname": "flux_status"
        }
      },
      {
        "box": {
          "id": "obj-113",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 5,
          "patching_rect": [
            20.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "js flux_settings.js",
          "outlettype": [
            "",
            "",
            "",
            "bang",
            ""
          ],
          "varname": "flux_controller"
        }
      },
      {
        "box": {
          "id": "obj-114",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            870.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "sample_counter",
          "minimum": 0,
          "maximum": 1000000000,
          "ignoreclick": 1,
          "cantchange": 1
        }
      },
      {
        "box": {
          "id": "obj-115",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 4,
          "patching_rect": [
            380.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "adc~ 1 2 3 4",
          "outlettype": [
            "signal",
            "signal",
            "signal",
            "signal"
          ],
          "varname": "flux_adc"
        }
      },
      {
        "box": {
          "id": "obj-116",
          "maxclass": "newobj",
          "numinlets": 4,
          "numoutlets": 12,
          "patching_rect": [
            560.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "gen~ flux_input",
          "outlettype": [
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal"
          ],
          "varname": "flux_conditioner"
        }
      },
      {
        "box": {
          "id": "obj-117",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "prepend source"
        }
      },
      {
        "box": {
          "id": "obj-118",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "prepend set_param ch_pitch"
        }
      },
      {
        "box": {
          "id": "obj-119",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "prepend set_param ch_vel"
        }
      },
      {
        "box": {
          "id": "obj-120",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend set_param ch_g1"
        }
      },
      {
        "box": {
          "id": "obj-121",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend set_param ch_g2"
        }
      },
      {
        "box": {
          "id": "obj-122",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend set_param reference_note1"
        }
      },
      {
        "box": {
          "id": "obj-123",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend set_param reference_note2"
        }
      },
      {
        "box": {
          "id": "obj-124",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend set_param pitch_slew_ms"
        }
      },
      {
        "box": {
          "id": "obj-125",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend set_param transpose"
        }
      },
      {
        "box": {
          "id": "obj-126",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend set_param vel_min"
        }
      },
      {
        "box": {
          "id": "obj-127",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend set_param vel_max"
        }
      },
      {
        "box": {
          "id": "obj-128",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend set_param vel_curve"
        }
      },
      {
        "box": {
          "id": "obj-129",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend set_param vel_slew_ms"
        }
      },
      {
        "box": {
          "id": "obj-130",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend set_param gate_on"
        }
      },
      {
        "box": {
          "id": "obj-131",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend set_param gate_off"
        }
      },
      {
        "box": {
          "id": "obj-132",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend set_param cv_target1"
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
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend set_param g1_min"
        }
      },
      {
        "box": {
          "id": "obj-134",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend set_param g1_center"
        }
      },
      {
        "box": {
          "id": "obj-135",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend set_param g1_max"
        }
      },
      {
        "box": {
          "id": "obj-136",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend set_param g1_bipolar"
        }
      },
      {
        "box": {
          "id": "obj-137",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend set_param g1_depth"
        }
      },
      {
        "box": {
          "id": "obj-138",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend set_param g1_slew_ms"
        }
      },
      {
        "box": {
          "id": "obj-139",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend set_param cv_target2"
        }
      },
      {
        "box": {
          "id": "obj-140",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend set_param g2_min"
        }
      },
      {
        "box": {
          "id": "obj-141",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend set_param g2_center"
        }
      },
      {
        "box": {
          "id": "obj-142",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend set_param g2_max"
        }
      },
      {
        "box": {
          "id": "obj-143",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend set_param g2_bipolar"
        }
      },
      {
        "box": {
          "id": "obj-144",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend set_param g2_depth"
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
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend set_param g2_slew_ms"
        }
      },
      {
        "box": {
          "id": "obj-146",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "capture_pitch 0",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-147",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "capture_pitch 1",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-148",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "apply_pitch",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-149",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "capture_input vel_min",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-150",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "capture_input vel_max",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-151",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "capture_input g1_min",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-152",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "capture_input g1_center",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-153",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "capture_input g1_max",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-154",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "capture_input g2_min",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-155",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "capture_input g2_center",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-156",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "capture_input g2_max",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-157",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "start",
          "outlettype": [
            ""
          ]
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
          "text": "open",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-159",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            740.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "savedialog",
          "outlettype": [
            "",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-160",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "prepend save_to"
        }
      },
      {
        "box": {
          "id": "obj-161",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1100.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "opendialog",
          "outlettype": [
            "",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-162",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend load_from"
        }
      },
      {
        "box": {
          "id": "obj-163",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend set"
        }
      },
      {
        "box": {
          "id": "obj-164",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            380.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "s #1-core-params"
        }
      },
      {
        "box": {
          "id": "obj-165",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            560.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "s #1-flux-targets"
        }
      },
      {
        "box": {
          "id": "obj-166",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            740.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "s #1-flux-mute"
        }
      },
      {
        "box": {
          "id": "obj-167",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            920.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "route cv_enable",
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-168",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1100.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "s #1-flux-source"
        }
      },
      {
        "box": {
          "id": "obj-169",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            30.0,
            2320.0,
            80.0,
            22.0
          ],
          "text": "outlet",
          "comment": "midi_note"
        }
      },
      {
        "box": {
          "id": "obj-170",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            180.0,
            2320.0,
            80.0,
            22.0
          ],
          "text": "outlet",
          "comment": "expression"
        }
      },
      {
        "box": {
          "id": "obj-171",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            330.0,
            2320.0,
            80.0,
            22.0
          ],
          "text": "outlet",
          "comment": "gate"
        }
      },
      {
        "box": {
          "id": "obj-172",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            480.0,
            2320.0,
            80.0,
            22.0
          ],
          "text": "outlet",
          "comment": "retrigger"
        }
      },
      {
        "box": {
          "id": "obj-173",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            630.0,
            2320.0,
            80.0,
            22.0
          ],
          "text": "outlet",
          "comment": "gesture1"
        }
      },
      {
        "box": {
          "id": "obj-174",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            780.0,
            2320.0,
            80.0,
            22.0
          ],
          "text": "outlet",
          "comment": "gesture2"
        }
      },
      {
        "box": {
          "id": "obj-175",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            930.0,
            2320.0,
            80.0,
            22.0
          ],
          "text": "outlet",
          "comment": "active"
        }
      },
      {
        "box": {
          "id": "obj-176",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            30.0,
            2250.0,
            80.0,
            22.0
          ],
          "text": "inlet"
        }
      },
      {
        "box": {
          "id": "obj-177",
          "maxclass": "newobj",
          "numinlets": 11,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.",
          "varname": "flux_meter_pack"
        }
      },
      {
        "box": {
          "id": "obj-178",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 11,
          "patching_rect": [
            200.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "t b b b b b b b b b b b",
          "outlettype": [
            "bang",
            "bang",
            "bang",
            "bang",
            "bang",
            "bang",
            "bang",
            "bang",
            "bang",
            "bang",
            "bang"
          ],
          "varname": "flux_meter_order"
        }
      },
      {
        "box": {
          "id": "obj-179",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "snapshot~",
          "outlettype": [
            "float"
          ],
          "varname": "flux_snapshot_0"
        }
      },
      {
        "box": {
          "id": "obj-180",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "snapshot~",
          "outlettype": [
            "float"
          ],
          "varname": "flux_snapshot_1"
        }
      },
      {
        "box": {
          "id": "obj-181",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "snapshot~",
          "outlettype": [
            "float"
          ],
          "varname": "flux_snapshot_2"
        }
      },
      {
        "box": {
          "id": "obj-182",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "snapshot~",
          "outlettype": [
            "float"
          ],
          "varname": "flux_snapshot_3"
        }
      },
      {
        "box": {
          "id": "obj-183",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "snapshot~",
          "outlettype": [
            "float"
          ],
          "varname": "flux_snapshot_4"
        }
      },
      {
        "box": {
          "id": "obj-184",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "snapshot~",
          "outlettype": [
            "float"
          ],
          "varname": "flux_snapshot_5"
        }
      },
      {
        "box": {
          "id": "obj-185",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "snapshot~",
          "outlettype": [
            "float"
          ],
          "varname": "flux_snapshot_6"
        }
      },
      {
        "box": {
          "id": "obj-186",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "snapshot~",
          "outlettype": [
            "float"
          ],
          "varname": "flux_snapshot_7"
        }
      },
      {
        "box": {
          "id": "obj-187",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "snapshot~",
          "outlettype": [
            "float"
          ],
          "varname": "flux_snapshot_8"
        }
      },
      {
        "box": {
          "id": "obj-188",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "snapshot~",
          "outlettype": [
            "float"
          ],
          "varname": "flux_snapshot_9"
        }
      },
      {
        "box": {
          "id": "obj-189",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "snapshot~",
          "outlettype": [
            "float"
          ],
          "varname": "flux_snapshot_10"
        }
      },
      {
        "box": {
          "id": "obj-190",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "prepend meter"
        }
      },
      {
        "box": {
          "id": "obj-191",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "qmetro 40",
          "outlettype": [
            "bang"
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
            200.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "loadmess 1"
        }
      },
      {
        "box": {
          "id": "obj-193",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "loadbang"
        }
      },
      {
        "box": {
          "id": "obj-194",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "delay 100",
          "outlettype": [
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-195",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "init",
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
            "obj-115",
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
            "obj-115",
            1
          ],
          "destination": [
            "obj-116",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-115",
            2
          ],
          "destination": [
            "obj-116",
            2
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-115",
            3
          ],
          "destination": [
            "obj-116",
            3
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
            "obj-116",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-113",
            4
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
            "obj-5",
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
            "obj-113",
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
            "obj-113",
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
            "obj-113",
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
            "obj-113",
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
            "obj-113",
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
            "obj-122",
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
            "obj-113",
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
            "obj-113",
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
            "obj-124",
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
            "obj-113",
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
            "obj-113",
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
            "obj-113",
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
            "obj-113",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-58",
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
            "obj-113",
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
            "obj-129",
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
            "obj-113",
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
            "obj-113",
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
            "obj-113",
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
            "obj-132",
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
            "obj-113",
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
            "obj-113",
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
            "obj-134",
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
            "obj-113",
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
            "obj-113",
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
            "obj-113",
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
            "obj-113",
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
            "obj-113",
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
            "obj-113",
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
            "obj-113",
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
            "obj-141",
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
            "obj-113",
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
            "obj-113",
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
            "obj-143",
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
            "obj-113",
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
            "obj-113",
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
            "obj-113",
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
            "obj-113",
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
            "obj-113",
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
            "obj-113",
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
            "obj-113",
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
            "obj-113",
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
            "obj-113",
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
            "obj-113",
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
            "obj-113",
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
            "obj-113",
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
            "obj-113",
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
            "obj-113",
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
            "obj-115",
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
            "obj-115",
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
            "obj-113",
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
            "obj-161",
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
            "obj-162",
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
            "obj-113",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-113",
            1
          ],
          "destination": [
            "obj-163",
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
            "obj-112",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-113",
            2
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
            "obj-113",
            2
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
            "obj-113",
            3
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
            "obj-113",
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
            "obj-168",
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
            "obj-169",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-116",
            1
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
            "obj-116",
            2
          ],
          "destination": [
            "obj-171",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-116",
            3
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
            "obj-116",
            4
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
            "obj-116",
            5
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
            "obj-116",
            6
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
            "obj-176",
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
            "obj-115",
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
            "obj-177",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-115",
            1
          ],
          "destination": [
            "obj-180",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-178",
            1
          ],
          "destination": [
            "obj-180",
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
            "obj-177",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-115",
            2
          ],
          "destination": [
            "obj-181",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-178",
            2
          ],
          "destination": [
            "obj-181",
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
            "obj-177",
            2
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-115",
            3
          ],
          "destination": [
            "obj-182",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-178",
            3
          ],
          "destination": [
            "obj-182",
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
            "obj-177",
            3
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
            "obj-183",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-178",
            4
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
            "obj-177",
            4
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-116",
            1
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
            "obj-178",
            5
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
            "obj-177",
            5
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-116",
            2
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
            "obj-178",
            6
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
            "obj-177",
            6
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-116",
            9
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
            "obj-178",
            7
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
            "obj-177",
            7
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-116",
            10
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
            "obj-178",
            8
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
            "obj-177",
            8
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-116",
            6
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
            "obj-178",
            9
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
            "obj-177",
            9
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-116",
            7
          ],
          "destination": [
            "obj-189",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-178",
            10
          ],
          "destination": [
            "obj-189",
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
            "obj-177",
            10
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
            "obj-113",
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
            "obj-178",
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
            "obj-191",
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
            "obj-113",
            0
          ]
        }
      }
    ],
    "dependency_cache": [
      {
        "name": "flux_settings.js",
        "type": "TEXT",
        "implicit": 1
      },
      {
        "name": "flux_input.gendsp",
        "type": "gDSP",
        "implicit": 1
      }
    ],
    "autosave": 0
  }
}
