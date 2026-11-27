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
      40.0,
      40.0,
      1280.0,
      900.0
    ],
    "openinpresentation": 1,
    "default_fontsize": 12.0,
    "default_fontface": 0,
    "default_fontname": "Arial",
    "gridonopen": 0,
    "gridsize": [
      15.0,
      15.0
    ],
    "gridsnaponopen": 0,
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
            22.0,
            14.0,
            620.0,
            36.0
          ],
          "text": "COMPLEX DUAL OSCILLATOR",
          "presentation": 1,
          "presentation_rect": [
            22.0,
            14.0,
            620.0,
            36.0
          ],
          "fontsize": 25,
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
            51.0,
            610.0,
            20.0
          ],
          "text": "A + B \u00b7 sound shaping, articulation and measurement \u00b7 v0.6.3",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            51.0,
            610.0,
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
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            668.0,
            22.0,
            132.0,
            32.0
          ],
          "text": "FLUX / ES-8",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            22.0,
            132.0,
            32.0
          ],
          "mode": 0,
          "texton": "FLUX / ES-8",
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
          "varname": "flux_settings_button"
        }
      },
      {
        "box": {
          "id": "obj-4",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            812.0,
            22.0,
            110.0,
            32.0
          ],
          "text": "PLAY",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            812.0,
            22.0,
            110.0,
            32.0
          ],
          "mode": 1,
          "texton": "STOP",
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
          "varname": "play"
        }
      },
      {
        "box": {
          "id": "obj-5",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            934.0,
            22.0,
            80.0,
            32.0
          ],
          "text": "HIT",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            934.0,
            22.0,
            80.0,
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
          "varname": "hit_button"
        }
      },
      {
        "box": {
          "id": "obj-6",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1026.0,
            22.0,
            132.0,
            32.0
          ],
          "text": "AUDIO SETTINGS",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            1026.0,
            22.0,
            132.0,
            32.0
          ],
          "mode": 0,
          "texton": "AUDIO SETTINGS",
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
          "id": "obj-7",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1170.0,
            22.0,
            90.0,
            32.0
          ],
          "text": "PANIC",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            1170.0,
            22.0,
            90.0,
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
          "varname": "panic_button"
        }
      },
      {
        "box": {
          "id": "obj-8",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            75.0,
            260.0,
            14.0
          ],
          "text": "FACTORY PRESET",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            75.0,
            260.0,
            14.0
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
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            528.0,
            75.0,
            144.0,
            14.0
          ],
          "text": "PLAY MODE",
          "presentation": 1,
          "presentation_rect": [
            528.0,
            75.0,
            144.0,
            14.0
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
          "id": "obj-10",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            688.0,
            75.0,
            72.0,
            14.0
          ],
          "text": "NOTE",
          "presentation": 1,
          "presentation_rect": [
            688.0,
            75.0,
            72.0,
            14.0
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
          "id": "obj-11",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            884.0,
            75.0,
            80.0,
            14.0
          ],
          "text": "PULSE HZ",
          "presentation": 1,
          "presentation_rect": [
            884.0,
            75.0,
            80.0,
            14.0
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
          "id": "obj-12",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            24.0,
            94.0,
            260.0,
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
            94.0,
            260.0,
            28.0
          ],
          "varname": "factory",
          "items": [
            "01  Clean coupled pair",
            ",",
            "02  Through-zero pair",
            ",",
            "03  Phase and fold",
            ",",
            "04  Sync and pulse",
            ",",
            "05  FM envelope",
            ",",
            "06  Slow stereo folds",
            ",",
            "07  Plaits \u2014 wavetable motion",
            ",",
            "08  Plaits \u2014 string + resonator",
            ",",
            "09  Plaits \u2014 speech + ring",
            ",",
            "10  Plaits \u2014 percussion pair",
            ",",
            "11  Editable wavetable + sine",
            ",",
            "12  Additive spectrum",
            ",",
            "13  Eight-voice ensemble",
            ",",
            "14  Phase distortion + FM",
            ",",
            "15  Wave terrain",
            ",",
            "16  Scanned string",
            ",",
            "17  Spectral capture",
            ",",
            "18  Recorded grains"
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
          "id": "obj-13",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            296.0,
            92.0,
            100.0,
            32.0
          ],
          "text": "SAVE SOUND",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            296.0,
            92.0,
            100.0,
            32.0
          ],
          "mode": 0,
          "texton": "SAVE SOUND",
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
          "varname": "save_button"
        }
      },
      {
        "box": {
          "id": "obj-14",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            408.0,
            92.0,
            100.0,
            32.0
          ],
          "text": "LOAD SOUND",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            408.0,
            92.0,
            100.0,
            32.0
          ],
          "mode": 0,
          "texton": "LOAD SOUND",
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
          "varname": "load_button"
        }
      },
      {
        "box": {
          "id": "obj-15",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            20.0,
            870.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "engine",
          "minimum": 0,
          "maximum": 2,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-16",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            528.0,
            94.0,
            144.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            528.0,
            94.0,
            144.0,
            28.0
          ],
          "varname": "mode",
          "items": [
            "Drone",
            ",",
            "Keys / MIDI",
            ",",
            "Pulse"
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
          "allowdrag": 0,
          "hint": "Drone sustains continuously. Pulse repeats automatically at PULSE HZ. Keys / MIDI uses MIDI notes, HOLD or HIT.",
          "annotation": "Drone sustains continuously. Pulse repeats automatically at PULSE HZ. Keys / MIDI uses MIDI notes, HOLD or HIT."
        }
      },
      {
        "box": {
          "id": "obj-17",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            688.0,
            94.0,
            72.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            688.0,
            94.0,
            72.0,
            28.0
          ],
          "varname": "note",
          "minimum": 12,
          "maximum": 108,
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
          "fontsize": 14,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-18",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            772.0,
            92.0,
            88.0,
            32.0
          ],
          "text": "HOLD",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            772.0,
            92.0,
            88.0,
            32.0
          ],
          "mode": 1,
          "texton": "RELEASE",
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
          "varname": "gate"
        }
      },
      {
        "box": {
          "id": "obj-19",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            884.0,
            94.0,
            80.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            884.0,
            94.0,
            80.0,
            28.0
          ],
          "varname": "pulse_rate",
          "minimum": 0.1,
          "maximum": 8,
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
          "fontsize": 14,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-20",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            874.0,
            124.0,
            100.0,
            16.0
          ],
          "text": "Pulse mode only",
          "presentation": 1,
          "presentation_rect": [
            874.0,
            124.0,
            100.0,
            16.0
          ],
          "fontsize": 9,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "pulse_rate_note"
        }
      },
      {
        "box": {
          "id": "obj-21",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            982.0,
            85.0,
            278.0,
            44.0
          ],
          "text": "Input: Manual / MIDI \u00b7 last held note takes priority",
          "presentation": 1,
          "presentation_rect": [
            982.0,
            85.0,
            278.0,
            44.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "performance_source"
        }
      },
      {
        "box": {
          "id": "obj-22",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            24.0,
            126.0,
            114.0,
            24.0
          ],
          "text": "UNDO SOUND",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            24.0,
            126.0,
            114.0,
            24.0
          ],
          "mode": 0,
          "texton": "UNDO SOUND",
          "rounded": 6,
          "fontsize": 10,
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
          "varname": "sound_undo"
        }
      },
      {
        "box": {
          "id": "obj-23",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            148.0,
            126.0,
            78.0,
            24.0
          ],
          "text": "REDO",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            148.0,
            126.0,
            78.0,
            24.0
          ],
          "mode": 0,
          "texton": "REDO",
          "rounded": 6,
          "fontsize": 10,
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
          "varname": "sound_redo"
        }
      },
      {
        "box": {
          "id": "obj-24",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            240.0,
            128.0,
            262.0,
            18.0
          ],
          "text": "No sound changes to undo",
          "presentation": 1,
          "presentation_rect": [
            240.0,
            128.0,
            262.0,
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
          "varname": "sound_history_status"
        }
      },
      {
        "box": {
          "id": "obj-25",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            528.0,
            128.0,
            320.0,
            18.0
          ],
          "text": "Stopped",
          "presentation": 1,
          "presentation_rect": [
            528.0,
            128.0,
            320.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "varname": "transport_status"
        }
      },
      {
        "box": {
          "id": "obj-26",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            20.0,
            152.0,
            130.0,
            32.0
          ],
          "text": "COUPLED",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            20.0,
            152.0,
            130.0,
            32.0
          ],
          "mode": 1,
          "texton": "COUPLED",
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
          "varname": "tab_core"
        }
      },
      {
        "box": {
          "id": "obj-27",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            494.0,
            152.0,
            152.0,
            32.0
          ],
          "text": "CORE MOTION",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            494.0,
            152.0,
            152.0,
            32.0
          ],
          "mode": 1,
          "texton": "CORE MOTION",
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
          "varname": "tab_motion",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-28",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            162.0,
            152.0,
            148.0,
            32.0
          ],
          "text": "PLAITS / WARPS",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            162.0,
            152.0,
            148.0,
            32.0
          ],
          "mode": 1,
          "texton": "PLAITS / WARPS",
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
          "varname": "tab_plaits"
        }
      },
      {
        "box": {
          "id": "obj-29",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            322.0,
            152.0,
            160.0,
            32.0
          ],
          "text": "EXPANDED",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            322.0,
            152.0,
            160.0,
            32.0
          ],
          "mode": 1,
          "texton": "EXPANDED",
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
          "varname": "tab_expanded"
        }
      },
      {
        "box": {
          "id": "obj-30",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            700.0,
            152.0,
            144.0,
            32.0
          ],
          "text": "STORE SCENE A",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            700.0,
            152.0,
            144.0,
            32.0
          ],
          "mode": 0,
          "texton": "STORE SCENE A",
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
          "varname": "capture_a"
        }
      },
      {
        "box": {
          "id": "obj-31",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            856.0,
            152.0,
            144.0,
            32.0
          ],
          "text": "STORE SCENE B",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            856.0,
            152.0,
            144.0,
            32.0
          ],
          "mode": 0,
          "texton": "STORE SCENE B",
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
          "varname": "capture_b"
        }
      },
      {
        "box": {
          "id": "obj-32",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1012.0,
            130.0,
            88.0,
            64.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1012.0,
            130.0,
            88.0,
            64.0
          ],
          "varname": "scene_morph",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "scene_morph",
              "parameter_shortname": "Scene A \u2192 B",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          }
        }
      },
      {
        "box": {
          "id": "obj-33",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1116.0,
            150.0,
            144.0,
            40.0
          ],
          "text": "Store two sounds.\nMorph between scenes.",
          "presentation": 1,
          "presentation_rect": [
            1116.0,
            150.0,
            144.0,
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
          "id": "obj-34",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            186.0,
            960.0,
            14.0
          ],
          "text": "Expanded \u00b7 editable wave, partial and audio banks",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            186.0,
            960.0,
            14.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "engine_context"
        }
      },
      {
        "box": {
          "id": "obj-35",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            20.0,
            218.0,
            360.0,
            256.0
          ],
          "presentation": 1,
          "presentation_rect": [
            20.0,
            218.0,
            360.0,
            256.0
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
          "ignoreclick": 1,
          "varname": "page0_obj-35",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-36",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            400.0,
            218.0,
            360.0,
            256.0
          ],
          "presentation": 1,
          "presentation_rect": [
            400.0,
            218.0,
            360.0,
            256.0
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
          "ignoreclick": 1,
          "varname": "page0_obj-36",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-37",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            780.0,
            218.0,
            360.0,
            330.0
          ],
          "presentation": 1,
          "presentation_rect": [
            780.0,
            218.0,
            360.0,
            330.0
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
          "ignoreclick": 1,
          "varname": "page0_obj-37",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-38",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            20.0,
            486.0,
            740.0,
            62.0
          ],
          "presentation": 1,
          "presentation_rect": [
            20.0,
            486.0,
            740.0,
            62.0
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
          "ignoreclick": 1,
          "varname": "core_shared_panel",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-39",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            232.0,
            146.0,
            24.0
          ],
          "text": "OSCILLATOR A",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            232.0,
            146.0,
            24.0
          ],
          "fontsize": 15,
          "fontname": "Arial",
          "textcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "varname": "page0_obj-39",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-40",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            200.0,
            237.0,
            164.0,
            18.0
          ],
          "text": "Pitch follows selected input",
          "presentation": 1,
          "presentation_rect": [
            200.0,
            237.0,
            164.0,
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
          "varname": "page0_obj-40",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-41",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            264.0,
            154.0,
            14.0
          ],
          "text": "WAVEFORM",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            264.0,
            154.0,
            14.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page0_obj-41",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-42",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            210.0,
            264.0,
            150.0,
            14.0
          ],
          "text": "OUTGOING MOD WAVE",
          "presentation": 1,
          "presentation_rect": [
            210.0,
            264.0,
            150.0,
            14.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page0_obj-42",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-43",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            40.0,
            284.0,
            160.0,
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
            284.0,
            160.0,
            28.0
          ],
          "varname": "c_wave_a",
          "items": [
            "Sine",
            ",",
            "Triangle",
            ",",
            "Saw",
            ",",
            "Pulse"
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
          "allowdrag": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-44",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            210.0,
            284.0,
            150.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            210.0,
            284.0,
            150.0,
            28.0
          ],
          "varname": "c_mod_a",
          "items": [
            "Sine",
            ",",
            "Raw waveform",
            ",",
            "Folded"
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
          "allowdrag": 0,
          "hint": "Chooses the signal this core sends to the other core for FM and PM. Audio level does not reduce this signal.",
          "annotation": "Chooses the signal this core sends to the other core for FM and PM. Audio level does not reduce this signal.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-45",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            46.0,
            320.0,
            76.0,
            62.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            46.0,
            320.0,
            76.0,
            62.0
          ],
          "varname": "c_pw_a",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_pw_a",
              "parameter_shortname": "Pulse width",
              "parameter_type": 0,
              "parameter_mmin": 0.05,
              "parameter_mmax": 0.95,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.5
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-46",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            156.0,
            320.0,
            76.0,
            62.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            156.0,
            320.0,
            76.0,
            62.0
          ],
          "varname": "c_fold_a",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_fold_a",
              "parameter_shortname": "Fold",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 4.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-47",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            266.0,
            320.0,
            76.0,
            62.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            266.0,
            320.0,
            76.0,
            62.0
          ],
          "varname": "c_bias_a",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_bias_a",
              "parameter_shortname": "Bias",
              "parameter_type": 0,
              "parameter_mmin": -0.8,
              "parameter_mmax": 0.8,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-48",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            46.0,
            392.0,
            76.0,
            62.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            46.0,
            392.0,
            76.0,
            62.0
          ],
          "varname": "c_sub_a",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_sub_a",
              "parameter_shortname": "Sine sub mix",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hint": "Blends a half-frequency sine with this core: equal carrier/sub at 1. Increasing the blend also reduces the relative carrier level.",
          "annotation": "Blends a half-frequency sine with this core: equal carrier/sub at 1. Increasing the blend also reduces the relative carrier level.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-49",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            156.0,
            392.0,
            76.0,
            62.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            156.0,
            392.0,
            76.0,
            62.0
          ],
          "varname": "c_level_a",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_level_a",
              "parameter_shortname": "Audio level",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.7
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hint": "Sets audible level only. This core continues modulating the other core at zero audio level.",
          "annotation": "Sets audible level only. This core continues modulating the other core at zero audio level.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-50",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            456.0,
            320.0,
            18.0
          ],
          "text": "Pulse width is inactive for this waveform.",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            456.0,
            320.0,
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
          "varname": "core_a_pw_note",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-51",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            420.0,
            232.0,
            146.0,
            24.0
          ],
          "text": "OSCILLATOR B",
          "presentation": 1,
          "presentation_rect": [
            420.0,
            232.0,
            146.0,
            24.0
          ],
          "fontsize": 15,
          "fontname": "Arial",
          "textcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "varname": "page0_obj-51",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-52",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            574.0,
            237.0,
            64.0,
            16.0
          ],
          "text": "B CENTS",
          "presentation": 1,
          "presentation_rect": [
            574.0,
            237.0,
            64.0,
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
          "varname": "page0_obj-52",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-53",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            646.0,
            230.0,
            94.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            646.0,
            230.0,
            94.0,
            28.0
          ],
          "varname": "c_detune",
          "minimum": -50.0,
          "maximum": 50.0,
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
          "fontsize": 14,
          "parameter_enable": 0,
          "hint": "B detune in cents, added to the B/A ratio.",
          "annotation": "B detune in cents, added to the B/A ratio.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-54",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            420.0,
            264.0,
            154.0,
            14.0
          ],
          "text": "WAVEFORM",
          "presentation": 1,
          "presentation_rect": [
            420.0,
            264.0,
            154.0,
            14.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page0_obj-54",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-55",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            590.0,
            264.0,
            150.0,
            14.0
          ],
          "text": "OUTGOING MOD WAVE",
          "presentation": 1,
          "presentation_rect": [
            590.0,
            264.0,
            150.0,
            14.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page0_obj-55",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-56",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            420.0,
            284.0,
            160.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            420.0,
            284.0,
            160.0,
            28.0
          ],
          "varname": "c_wave_b",
          "items": [
            "Sine",
            ",",
            "Triangle",
            ",",
            "Saw",
            ",",
            "Pulse"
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
          "allowdrag": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-57",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            590.0,
            284.0,
            150.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            590.0,
            284.0,
            150.0,
            28.0
          ],
          "varname": "c_mod_b",
          "items": [
            "Sine",
            ",",
            "Raw waveform",
            ",",
            "Folded"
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
          "allowdrag": 0,
          "hint": "Chooses the signal this core sends to the other core for FM and PM. Audio level does not reduce this signal.",
          "annotation": "Chooses the signal this core sends to the other core for FM and PM. Audio level does not reduce this signal.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-58",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            426.0,
            320.0,
            76.0,
            62.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            426.0,
            320.0,
            76.0,
            62.0
          ],
          "varname": "c_pw_b",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_pw_b",
              "parameter_shortname": "Pulse width",
              "parameter_type": 0,
              "parameter_mmin": 0.05,
              "parameter_mmax": 0.95,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.5
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-59",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            536.0,
            320.0,
            76.0,
            62.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            536.0,
            320.0,
            76.0,
            62.0
          ],
          "varname": "c_fold_b",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_fold_b",
              "parameter_shortname": "Fold",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 4.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-60",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            646.0,
            320.0,
            76.0,
            62.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            646.0,
            320.0,
            76.0,
            62.0
          ],
          "varname": "c_bias_b",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_bias_b",
              "parameter_shortname": "Bias",
              "parameter_type": 0,
              "parameter_mmin": -0.8,
              "parameter_mmax": 0.8,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-61",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            426.0,
            392.0,
            76.0,
            62.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            426.0,
            392.0,
            76.0,
            62.0
          ],
          "varname": "c_sub_b",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_sub_b",
              "parameter_shortname": "Sine sub mix",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hint": "Blends a half-frequency sine with this core: equal carrier/sub at 1. Increasing the blend also reduces the relative carrier level.",
          "annotation": "Blends a half-frequency sine with this core: equal carrier/sub at 1. Increasing the blend also reduces the relative carrier level.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-62",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            536.0,
            392.0,
            76.0,
            62.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            536.0,
            392.0,
            76.0,
            62.0
          ],
          "varname": "c_level_b",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_level_b",
              "parameter_shortname": "Audio level",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.5
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hint": "Sets audible level only. This core continues modulating the other core at zero audio level.",
          "annotation": "Sets audible level only. This core continues modulating the other core at zero audio level.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-63",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            646.0,
            392.0,
            76.0,
            62.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            646.0,
            392.0,
            76.0,
            62.0
          ],
          "varname": "c_ratio",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_ratio",
              "parameter_shortname": "B / A ratio",
              "parameter_type": 0,
              "parameter_mmin": 0.125,
              "parameter_mmax": 8.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                2.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hint": "B nominal frequency divided by A nominal frequency, before cents detuning.",
          "annotation": "B nominal frequency divided by A nominal frequency, before cents detuning.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-64",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            420.0,
            456.0,
            320.0,
            18.0
          ],
          "text": "Pulse width is inactive for this waveform.",
          "presentation": 1,
          "presentation_rect": [
            420.0,
            456.0,
            320.0,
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
          "varname": "core_b_pw_note",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-65",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            492.0,
            248.0,
            16.0
          ],
          "text": "PHASE ON TRIGGER \u00b7 BOTH CORES",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            492.0,
            248.0,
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
          "varname": "page0_obj-65",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-66",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            40.0,
            516.0,
            248.0,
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
            516.0,
            248.0,
            28.0
          ],
          "varname": "c_reset",
          "items": [
            "Free-running phases",
            ",",
            "Restart both phases"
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
          "allowdrag": 0,
          "hint": "When enabled, notes, HIT and Pulse gate rises reset both oscillator phases.",
          "annotation": "When enabled, notes, HIT and Pulse gate rises reset both oscillator phases.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-67",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            308.0,
            490.0,
            96.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            308.0,
            490.0,
            96.0,
            54.0
          ],
          "varname": "c_stereo",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_stereo",
              "parameter_shortname": "Stereo fold",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hint": "Changes opposing left/right fold offsets for both A and B. This changes stereo timbre rather than panning.",
          "annotation": "Changes opposing left/right fold offsets for both A and B. This changes stereo timbre rather than panning.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-68",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            428.0,
            495.0,
            314.0,
            44.0
          ],
          "text": "Shared by A + B\nStereo fold shapes both; phase reset restarts both.",
          "presentation": 1,
          "presentation_rect": [
            428.0,
            495.0,
            314.0,
            44.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page0_obj-68",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-69",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            800.0,
            232.0,
            300.0,
            24.0
          ],
          "text": "INTERACTION",
          "presentation": 1,
          "presentation_rect": [
            800.0,
            232.0,
            300.0,
            24.0
          ],
          "fontsize": 15,
          "fontname": "Arial",
          "textcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "varname": "page0_obj-69",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-70",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            800.0,
            264.0,
            300.0,
            14.0
          ],
          "text": "SYNCHRONIZATION",
          "presentation": 1,
          "presentation_rect": [
            800.0,
            264.0,
            300.0,
            14.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page0_obj-70",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-71",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            800.0,
            284.0,
            320.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            800.0,
            284.0,
            320.0,
            28.0
          ],
          "varname": "c_sync",
          "items": [
            "Free-running",
            ",",
            "A resets B",
            ",",
            "A reverses B"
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
          "allowdrag": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-72",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            806.0,
            326.0,
            76.0,
            64.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            326.0,
            76.0,
            64.0
          ],
          "varname": "c_fm_ab",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_fm_ab",
              "parameter_shortname": "FM A \u2192 B",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 4.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-73",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            916.0,
            326.0,
            76.0,
            64.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            916.0,
            326.0,
            76.0,
            64.0
          ],
          "varname": "c_fm_ba",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_fm_ba",
              "parameter_shortname": "FM B \u2192 A",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 4.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-74",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1026.0,
            326.0,
            76.0,
            64.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1026.0,
            326.0,
            76.0,
            64.0
          ],
          "varname": "c_index",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_index",
              "parameter_shortname": "FM/PM index",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                1.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hint": "Scales cross-FM, cross-PM and self-PM for both cores. Does not scale sync or folding. Positive envelope modulation needs room below 1.",
          "annotation": "Scales cross-FM, cross-PM and self-PM for both cores. Does not scale sync or folding. Positive envelope modulation needs room below 1.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-75",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            806.0,
            400.0,
            76.0,
            64.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            400.0,
            76.0,
            64.0
          ],
          "varname": "c_pm_ab",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_pm_ab",
              "parameter_shortname": "PM A \u2192 B",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-76",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            916.0,
            400.0,
            76.0,
            64.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            916.0,
            400.0,
            76.0,
            64.0
          ],
          "varname": "c_pm_ba",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_pm_ba",
              "parameter_shortname": "PM B \u2192 A",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-77",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1026.0,
            400.0,
            76.0,
            64.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1026.0,
            400.0,
            76.0,
            64.0
          ],
          "varname": "c_feedback",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_feedback",
              "parameter_shortname": "Self-PM",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hint": "Self-phase modulation of both cores. Each uses its own previous folded sample; the shared FM/PM index scales the amount.",
          "annotation": "Self-phase modulation of both cores. Each uses its own previous folded sample; the shared FM/PM index scales the amount.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-78",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            800.0,
            476.0,
            320.0,
            60.0
          ],
          "text": "FM/PM index scales both directions and self-PM.\nPositive envelope movement needs room below 1.",
          "presentation": 1,
          "presentation_rect": [
            800.0,
            476.0,
            320.0,
            60.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "core_scope_note",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-79",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            20.0,
            218.0,
            360.0,
            330.0
          ],
          "presentation": 1,
          "presentation_rect": [
            20.0,
            218.0,
            360.0,
            330.0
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
          "ignoreclick": 1,
          "varname": "page1_obj-79",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-80",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            400.0,
            218.0,
            360.0,
            330.0
          ],
          "presentation": 1,
          "presentation_rect": [
            400.0,
            218.0,
            360.0,
            330.0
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
          "ignoreclick": 1,
          "varname": "page1_obj-80",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-81",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            780.0,
            218.0,
            360.0,
            330.0
          ],
          "presentation": 1,
          "presentation_rect": [
            780.0,
            218.0,
            360.0,
            330.0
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
          "ignoreclick": 1,
          "varname": "page1_obj-81",
          "hidden": 1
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
            232.0,
            320.0,
            24.0
          ],
          "text": "CORE TIMBRE ENVELOPE",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            232.0,
            320.0,
            24.0
          ],
          "fontsize": 15,
          "fontname": "Arial",
          "textcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "varname": "page1_obj-82",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-83",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            263.0,
            320.0,
            22.0
          ],
          "text": "Core timbre and LFOs affect A + B",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            263.0,
            320.0,
            22.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "core_motion_note",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-84",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            30.0,
            302.0,
            82.0,
            68.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            30.0,
            302.0,
            82.0,
            68.0
          ],
          "varname": "c_mattack",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_mattack",
              "parameter_shortname": "Attack ms",
              "parameter_type": 0,
              "parameter_mmin": 1.0,
              "parameter_mmax": 2000.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                5.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-85",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            116.0,
            302.0,
            82.0,
            68.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            116.0,
            302.0,
            82.0,
            68.0
          ],
          "varname": "c_mdecay",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_mdecay",
              "parameter_shortname": "Decay ms",
              "parameter_type": 0,
              "parameter_mmin": 5.0,
              "parameter_mmax": 5000.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                300.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-86",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            202.0,
            302.0,
            82.0,
            68.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            202.0,
            302.0,
            82.0,
            68.0
          ],
          "varname": "c_msustain",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_msustain",
              "parameter_shortname": "Sustain",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-87",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            288.0,
            302.0,
            82.0,
            68.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            288.0,
            302.0,
            82.0,
            68.0
          ],
          "varname": "c_mrelease",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_mrelease",
              "parameter_shortname": "Release ms",
              "parameter_type": 0,
              "parameter_mmin": 5.0,
              "parameter_mmax": 8000.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                250.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-88",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            46.0,
            405.0,
            92.0,
            64.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            46.0,
            405.0,
            92.0,
            64.0
          ],
          "varname": "c_env_fm",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_env_fm",
              "parameter_shortname": "Env \u2192 index",
              "parameter_type": 0,
              "parameter_mmin": -1.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hint": "Adds the timbre envelope to the shared FM/PM index. Positive modulation can clip when the base index is already 1.",
          "annotation": "Adds the timbre envelope to the shared FM/PM index. Positive modulation can clip when the base index is already 1.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-89",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            156.0,
            405.0,
            92.0,
            64.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            156.0,
            405.0,
            92.0,
            64.0
          ],
          "varname": "c_env_fold",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_env_fold",
              "parameter_shortname": "Env \u2192 folds",
              "parameter_type": 0,
              "parameter_mmin": -4.0,
              "parameter_mmax": 4.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hint": "Adds the same signed envelope amount to the fold settings of both A and B.",
          "annotation": "Adds the same signed envelope amount to the fold settings of both A and B.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-90",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            266.0,
            414.0,
            98.0,
            48.0
          ],
          "text": "Signed amounts\nmove up or down.",
          "presentation": 1,
          "presentation_rect": [
            266.0,
            414.0,
            98.0,
            48.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page1_obj-90",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-91",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            490.0,
            320.0,
            42.0
          ],
          "text": "The timbre envelope follows note triggers\nand the Pulse clock.",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            490.0,
            320.0,
            42.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page1_obj-91",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-92",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            420.0,
            232.0,
            320.0,
            24.0
          ],
          "text": "CORE LFO 1",
          "presentation": 1,
          "presentation_rect": [
            420.0,
            232.0,
            320.0,
            24.0
          ],
          "fontsize": 15,
          "fontname": "Arial",
          "textcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "varname": "page1_obj-92",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-93",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            420.0,
            269.0,
            320.0,
            20.0
          ],
          "text": "One destination, with a signed amount",
          "presentation": 1,
          "presentation_rect": [
            420.0,
            269.0,
            320.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page1_obj-93",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-94",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            434.0,
            309.0,
            108.0,
            78.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            434.0,
            309.0,
            108.0,
            78.0
          ],
          "varname": "c_lfo1_rate",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_lfo1_rate",
              "parameter_shortname": "Rate Hz",
              "parameter_type": 0,
              "parameter_mmin": 0.01,
              "parameter_mmax": 20.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.13
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-95",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            604.0,
            309.0,
            108.0,
            78.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            604.0,
            309.0,
            108.0,
            78.0
          ],
          "varname": "c_lfo1_depth",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_lfo1_depth",
              "parameter_shortname": "Amount",
              "parameter_type": 0,
              "parameter_mmin": -1.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-96",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            420.0,
            416.0,
            320.0,
            18.0
          ],
          "text": "DESTINATION",
          "presentation": 1,
          "presentation_rect": [
            420.0,
            416.0,
            320.0,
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
          "varname": "page1_obj-96",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-97",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            420.0,
            443.0,
            320.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            420.0,
            443.0,
            320.0,
            28.0
          ],
          "varname": "c_lfo1_target",
          "items": [
            "Off",
            ",",
            "FM/PM index \u00b7 both",
            ",",
            "Fold \u00b7 both",
            ",",
            "Pulse width \u00b7 both",
            ",",
            "Stereo fold \u00b7 both",
            ",",
            "B detune"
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
          "allowdrag": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-98",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            420.0,
            490.0,
            320.0,
            42.0
          ],
          "text": "Expanded sources have their own A/B motion\ncontrols on the Expanded playing surface.",
          "presentation": 1,
          "presentation_rect": [
            420.0,
            490.0,
            320.0,
            42.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page1_obj-98",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-99",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            800.0,
            232.0,
            320.0,
            24.0
          ],
          "text": "CORE LFO 2",
          "presentation": 1,
          "presentation_rect": [
            800.0,
            232.0,
            320.0,
            24.0
          ],
          "fontsize": 15,
          "fontname": "Arial",
          "textcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "varname": "page1_obj-99",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-100",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            800.0,
            269.0,
            320.0,
            20.0
          ],
          "text": "One destination, with a signed amount",
          "presentation": 1,
          "presentation_rect": [
            800.0,
            269.0,
            320.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page1_obj-100",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-101",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            814.0,
            309.0,
            108.0,
            78.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            814.0,
            309.0,
            108.0,
            78.0
          ],
          "varname": "c_lfo2_rate",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_lfo2_rate",
              "parameter_shortname": "Rate Hz",
              "parameter_type": 0,
              "parameter_mmin": 0.01,
              "parameter_mmax": 20.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.07
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-102",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            984.0,
            309.0,
            108.0,
            78.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            984.0,
            309.0,
            108.0,
            78.0
          ],
          "varname": "c_lfo2_depth",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_lfo2_depth",
              "parameter_shortname": "Amount",
              "parameter_type": 0,
              "parameter_mmin": -1.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-103",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            800.0,
            416.0,
            320.0,
            18.0
          ],
          "text": "DESTINATION",
          "presentation": 1,
          "presentation_rect": [
            800.0,
            416.0,
            320.0,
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
          "varname": "page1_obj-103",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-104",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            800.0,
            443.0,
            320.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            800.0,
            443.0,
            320.0,
            28.0
          ],
          "varname": "c_lfo2_target",
          "items": [
            "Off",
            ",",
            "FM/PM index \u00b7 both",
            ",",
            "Fold \u00b7 both",
            ",",
            "Pulse width \u00b7 both",
            ",",
            "Stereo fold \u00b7 both",
            ",",
            "B detune"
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
          "allowdrag": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-105",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            800.0,
            490.0,
            320.0,
            42.0
          ],
          "text": "Expanded sources have their own A/B motion\ncontrols on the Expanded playing surface.",
          "presentation": 1,
          "presentation_rect": [
            800.0,
            490.0,
            320.0,
            42.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page1_obj-105",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-106",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            20.0,
            218.0,
            360.0,
            230.0
          ],
          "presentation": 1,
          "presentation_rect": [
            20.0,
            218.0,
            360.0,
            230.0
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
          "ignoreclick": 1,
          "varname": "page2_obj-106",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-107",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            400.0,
            218.0,
            360.0,
            230.0
          ],
          "presentation": 1,
          "presentation_rect": [
            400.0,
            218.0,
            360.0,
            230.0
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
          "ignoreclick": 1,
          "varname": "page2_obj-107",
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
            780.0,
            218.0,
            360.0,
            230.0
          ],
          "presentation": 1,
          "presentation_rect": [
            780.0,
            218.0,
            360.0,
            230.0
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
          "ignoreclick": 1,
          "varname": "page2_obj-108",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-109",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            20.0,
            450.0,
            360.0,
            98.0
          ],
          "presentation": 1,
          "presentation_rect": [
            20.0,
            450.0,
            360.0,
            98.0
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
          "ignoreclick": 1,
          "varname": "page2_obj-109",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-110",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            400.0,
            450.0,
            360.0,
            98.0
          ],
          "presentation": 1,
          "presentation_rect": [
            400.0,
            450.0,
            360.0,
            98.0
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
          "ignoreclick": 1,
          "varname": "page2_obj-110",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-111",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            780.0,
            450.0,
            360.0,
            98.0
          ],
          "presentation": 1,
          "presentation_rect": [
            780.0,
            450.0,
            360.0,
            98.0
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
          "ignoreclick": 1,
          "varname": "plaits_shared_panel",
          "hidden": 1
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
            230.0,
            136.0,
            22.0
          ],
          "text": "PLAITS A",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            230.0,
            136.0,
            22.0
          ],
          "fontsize": 15,
          "fontname": "Arial",
          "textcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "varname": "page2_obj-112",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-113",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            186.0,
            236.0,
            178.0,
            16.0
          ],
          "text": "Pitch follows selected input",
          "presentation": 1,
          "presentation_rect": [
            186.0,
            236.0,
            178.0,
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
          "varname": "page2_obj-113",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-114",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            40.0,
            272.0,
            320.0,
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
            272.0,
            320.0,
            28.0
          ],
          "varname": "a_model",
          "items": [
            "Virtual analog",
            ",",
            "Waveshaping",
            ",",
            "Two-operator FM",
            ",",
            "Granular formant",
            ",",
            "Harmonic oscillator",
            ",",
            "Wavetable",
            ",",
            "Chord",
            ",",
            "Speech",
            ",",
            "Swarm",
            ",",
            "Filtered noise",
            ",",
            "Particle noise",
            ",",
            "Inharmonic string",
            ",",
            "Modal resonator",
            ",",
            "Bass drum",
            ",",
            "Snare",
            ",",
            "Hi-hat"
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
          "allowdrag": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-115",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            34.0,
            304.0,
            108.0,
            28.0
          ],
          "text": "Internal detune",
          "presentation": 1,
          "presentation_rect": [
            34.0,
            304.0,
            108.0,
            28.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "varname": "a_harmonics_label",
          "textjustification": 1,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-116",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            46.0,
            333.0,
            76.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            46.0,
            333.0,
            76.0,
            54.0
          ],
          "varname": "a_harmonics",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "a_harmonics",
              "parameter_shortname": "Harmonics",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.3
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hint": "Detunes the two waves inside this Plaits model.",
          "annotation": "Detunes the two waves inside this Plaits model.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-117",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            144.0,
            304.0,
            108.0,
            28.0
          ],
          "text": "Pulse / sync shape",
          "presentation": 1,
          "presentation_rect": [
            144.0,
            304.0,
            108.0,
            28.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "varname": "a_timbre_label",
          "textjustification": 1,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-118",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            156.0,
            333.0,
            76.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            156.0,
            333.0,
            76.0,
            54.0
          ],
          "varname": "a_timbre",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "a_timbre",
              "parameter_shortname": "Timbre",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.37
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hint": "Moves from pulse width into hard-sync shaping.",
          "annotation": "Moves from pulse width into hard-sync shaping.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-119",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            254.0,
            304.0,
            108.0,
            28.0
          ],
          "text": "Saw / notch shape",
          "presentation": 1,
          "presentation_rect": [
            254.0,
            304.0,
            108.0,
            28.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "varname": "a_morph_label",
          "textjustification": 1,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-120",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            266.0,
            333.0,
            76.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            266.0,
            333.0,
            76.0,
            54.0
          ],
          "varname": "a_morph",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "a_morph",
              "parameter_shortname": "Morph",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.42
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hint": "Moves through triangle, saw, and a widening notch.",
          "annotation": "Moves through triangle, saw, and a widening notch.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-121",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            266.0,
            390.0,
            90.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            266.0,
            390.0,
            90.0,
            54.0
          ],
          "varname": "a_aux",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "a_aux",
              "parameter_shortname": "OUT / AUX",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hint": "Blends this model's main output with its alternate output. AUX is not a stereo channel.",
          "annotation": "Blends this model's main output with its alternate output. AUX is not a stereo channel.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-122",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            396.0,
            202.0,
            42.0
          ],
          "text": "AUX: synced waveform pair",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            396.0,
            202.0,
            42.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "a_aux_note",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-123",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            420.0,
            230.0,
            136.0,
            22.0
          ],
          "text": "PLAITS B",
          "presentation": 1,
          "presentation_rect": [
            420.0,
            230.0,
            136.0,
            22.0
          ],
          "fontsize": 15,
          "fontname": "Arial",
          "textcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "varname": "page2_obj-123",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-124",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            564.0,
            224.0,
            82.0,
            14.0
          ],
          "text": "B SEMITONES",
          "presentation": 1,
          "presentation_rect": [
            564.0,
            224.0,
            82.0,
            14.0
          ],
          "fontsize": 9,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page2_obj-124",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-125",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            654.0,
            224.0,
            82.0,
            14.0
          ],
          "text": "B CENTS",
          "presentation": 1,
          "presentation_rect": [
            654.0,
            224.0,
            82.0,
            14.0
          ],
          "fontsize": 9,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page2_obj-125",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-126",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            564.0,
            240.0,
            82.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            564.0,
            240.0,
            82.0,
            28.0
          ],
          "varname": "interval",
          "minimum": -24,
          "maximum": 24,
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
          "fontsize": 14,
          "parameter_enable": 0,
          "hint": "B pitch offset from A, in semitones.",
          "annotation": "B pitch offset from A, in semitones.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-127",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            654.0,
            240.0,
            82.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            654.0,
            240.0,
            82.0,
            28.0
          ],
          "varname": "detune",
          "minimum": -50,
          "maximum": 50,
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
          "fontsize": 14,
          "parameter_enable": 0,
          "hint": "Additional B pitch offset in cents.",
          "annotation": "Additional B pitch offset in cents.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-128",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            420.0,
            272.0,
            320.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            420.0,
            272.0,
            320.0,
            28.0
          ],
          "varname": "b_model",
          "items": [
            "Virtual analog",
            ",",
            "Waveshaping",
            ",",
            "Two-operator FM",
            ",",
            "Granular formant",
            ",",
            "Harmonic oscillator",
            ",",
            "Wavetable",
            ",",
            "Chord",
            ",",
            "Speech",
            ",",
            "Swarm",
            ",",
            "Filtered noise",
            ",",
            "Particle noise",
            ",",
            "Inharmonic string",
            ",",
            "Modal resonator",
            ",",
            "Bass drum",
            ",",
            "Snare",
            ",",
            "Hi-hat"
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
          "allowdrag": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-129",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            414.0,
            304.0,
            108.0,
            28.0
          ],
          "text": "Shaper curve",
          "presentation": 1,
          "presentation_rect": [
            414.0,
            304.0,
            108.0,
            28.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "varname": "b_harmonics_label",
          "textjustification": 1,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-130",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            426.0,
            333.0,
            76.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            426.0,
            333.0,
            76.0,
            54.0
          ],
          "varname": "b_harmonics",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "b_harmonics",
              "parameter_shortname": "Harmonics",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.22
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hint": "Selects the waveshaping curve.",
          "annotation": "Selects the waveshaping curve.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-131",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            524.0,
            304.0,
            108.0,
            28.0
          ],
          "text": "Fold amount",
          "presentation": 1,
          "presentation_rect": [
            524.0,
            304.0,
            108.0,
            28.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "varname": "b_timbre_label",
          "textjustification": 1,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-132",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            536.0,
            333.0,
            76.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            536.0,
            333.0,
            76.0,
            54.0
          ],
          "varname": "b_timbre",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "b_timbre",
              "parameter_shortname": "Timbre",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.34
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hint": "Sets folding intensity.",
          "annotation": "Sets folding intensity.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-133",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            634.0,
            304.0,
            108.0,
            28.0
          ],
          "text": "Asymmetry",
          "presentation": 1,
          "presentation_rect": [
            634.0,
            304.0,
            108.0,
            28.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "varname": "b_morph_label",
          "textjustification": 1,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-134",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            646.0,
            333.0,
            76.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            646.0,
            333.0,
            76.0,
            54.0
          ],
          "varname": "b_morph",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "b_morph",
              "parameter_shortname": "Morph",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.38
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hint": "Changes the source triangle symmetry.",
          "annotation": "Changes the source triangle symmetry.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-135",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            646.0,
            390.0,
            90.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            646.0,
            390.0,
            90.0,
            54.0
          ],
          "varname": "b_aux",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "b_aux",
              "parameter_shortname": "OUT / AUX",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hint": "Blends this model's main output with its alternate output. AUX is not a stereo channel.",
          "annotation": "Blends this model's main output with its alternate output. AUX is not a stereo channel.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-136",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            420.0,
            396.0,
            202.0,
            42.0
          ],
          "text": "AUX: alternate folding",
          "presentation": 1,
          "presentation_rect": [
            420.0,
            396.0,
            202.0,
            42.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "b_aux_note",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-137",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            800.0,
            230.0,
            300.0,
            22.0
          ],
          "text": "WARPS",
          "presentation": 1,
          "presentation_rect": [
            800.0,
            230.0,
            300.0,
            22.0
          ],
          "fontsize": 15,
          "fontname": "Arial",
          "textcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "varname": "page2_obj-137",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-138",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            800.0,
            272.0,
            320.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            800.0,
            272.0,
            320.0,
            28.0
          ],
          "varname": "shape_anchor",
          "items": [
            "Crossfade",
            ",",
            "Wavefold",
            ",",
            "Analog ring",
            ",",
            "Digital ring",
            ",",
            "XOR",
            ",",
            "Comparator",
            ",",
            "Vocoder",
            ",",
            "Continuous setting"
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
          "allowdrag": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-139",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            800.0,
            305.0,
            320.0,
            20.0
          ],
          "text": "Processes the Plaits A + B signals",
          "presentation": 1,
          "presentation_rect": [
            800.0,
            305.0,
            320.0,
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
          "varname": "page2_obj-139",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-140",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            806.0,
            333.0,
            76.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            333.0,
            76.0,
            54.0
          ],
          "varname": "algorithm",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "algorithm",
              "parameter_shortname": "Algorithm",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 8.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                1.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-141",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            916.0,
            333.0,
            76.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            916.0,
            333.0,
            76.0,
            54.0
          ],
          "varname": "shape_timbre",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "shape_timbre",
              "parameter_shortname": "Shape",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.45
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-142",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1026.0,
            333.0,
            76.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1026.0,
            333.0,
            76.0,
            54.0
          ],
          "varname": "wet",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "wet",
              "parameter_shortname": "Processed",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.65
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-143",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            806.0,
            390.0,
            76.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            390.0,
            76.0,
            54.0
          ],
          "varname": "drive_a",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "drive_a",
              "parameter_shortname": "Drive A",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.6
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-144",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            916.0,
            390.0,
            76.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            916.0,
            390.0,
            76.0,
            54.0
          ],
          "varname": "drive_b",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "drive_b",
              "parameter_shortname": "Drive B",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.6
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-145",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1024.0,
            403.0,
            110.0,
            35.0
          ],
          "text": "6\u20138: vocoder\nvariation",
          "presentation": 1,
          "presentation_rect": [
            1024.0,
            403.0,
            110.0,
            35.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page2_obj-145",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-146",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            459.0,
            320.0,
            18.0
          ],
          "text": "PLAITS A MOTION",
          "presentation": 1,
          "presentation_rect": [
            40.0,
            459.0,
            320.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "varname": "page2_obj-146",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-147",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            46.0,
            482.0,
            76.0,
            58.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            46.0,
            482.0,
            76.0,
            58.0
          ],
          "varname": "a_rate",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "a_rate",
              "parameter_shortname": "Rate Hz",
              "parameter_type": 0,
              "parameter_mmin": 0.01,
              "parameter_mmax": 10.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.11
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-148",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            156.0,
            482.0,
            76.0,
            58.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            156.0,
            482.0,
            76.0,
            58.0
          ],
          "varname": "a_depth",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "a_depth",
              "parameter_shortname": "Depth",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 0.8,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.13
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-149",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            252.0,
            481.0,
            110.0,
            14.0
          ],
          "text": "DESTINATION",
          "presentation": 1,
          "presentation_rect": [
            252.0,
            481.0,
            110.0,
            14.0
          ],
          "fontsize": 9,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page2_obj-149",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-150",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            252.0,
            505.0,
            110.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            252.0,
            505.0,
            110.0,
            28.0
          ],
          "varname": "a_target",
          "items": [
            "Harmonics",
            ",",
            "Timbre",
            ",",
            "Morph"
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
          "allowdrag": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-151",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            420.0,
            459.0,
            320.0,
            18.0
          ],
          "text": "PLAITS B MOTION",
          "presentation": 1,
          "presentation_rect": [
            420.0,
            459.0,
            320.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "varname": "page2_obj-151",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-152",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            426.0,
            482.0,
            76.0,
            58.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            426.0,
            482.0,
            76.0,
            58.0
          ],
          "varname": "b_rate",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "b_rate",
              "parameter_shortname": "Rate Hz",
              "parameter_type": 0,
              "parameter_mmin": 0.01,
              "parameter_mmax": 10.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.07
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-153",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            536.0,
            482.0,
            76.0,
            58.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            536.0,
            482.0,
            76.0,
            58.0
          ],
          "varname": "b_depth",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "b_depth",
              "parameter_shortname": "Depth",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 0.8,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.16
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-154",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            632.0,
            481.0,
            110.0,
            14.0
          ],
          "text": "DESTINATION",
          "presentation": 1,
          "presentation_rect": [
            632.0,
            481.0,
            110.0,
            14.0
          ],
          "fontsize": 9,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page2_obj-154",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-155",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            632.0,
            505.0,
            110.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            632.0,
            505.0,
            110.0,
            28.0
          ],
          "varname": "b_target",
          "items": [
            "Harmonics",
            ",",
            "Timbre",
            ",",
            "Morph"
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
          "allowdrag": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-156",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            800.0,
            457.0,
            108.0,
            20.0
          ],
          "text": "SHARED MIX",
          "presentation": 1,
          "presentation_rect": [
            800.0,
            457.0,
            108.0,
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
          "varname": "page2_obj-156",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-157",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            910.0,
            455.0,
            210.0,
            30.0
          ],
          "text": "LPG decay: Pulse mode only",
          "presentation": 1,
          "presentation_rect": [
            910.0,
            455.0,
            210.0,
            30.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "plaits_decay_note",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-158",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            806.0,
            490.0,
            76.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            490.0,
            76.0,
            54.0
          ],
          "varname": "balance",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "balance",
              "parameter_shortname": "Dry A / B",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.5
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-159",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            916.0,
            490.0,
            76.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            916.0,
            490.0,
            76.0,
            54.0
          ],
          "varname": "width",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "width",
              "parameter_shortname": "Dry width",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.55
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-160",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1026.0,
            490.0,
            76.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1026.0,
            490.0,
            76.0,
            54.0
          ],
          "varname": "decay",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "decay",
              "parameter_shortname": "LPG decay",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.55
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hint": "Shared Plaits internal LPG/envelope duration. Used by continuous models in Pulse mode. Physical and drum models use their own Morph decay.",
          "annotation": "Shared Plaits internal LPG/envelope duration. Used by continuous models in Pulse mode. Physical and drum models use their own Morph decay.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-161",
          "maxclass": "bpatcher",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            20.0,
            200.0,
            1240.0,
            440.0
          ],
          "presentation": 1,
          "presentation_rect": [
            20.0,
            200.0,
            1240.0,
            440.0
          ],
          "varname": "expanded_performance",
          "name": "Expanded_Performance.maxpat",
          "args": [
            "#0"
          ],
          "embed": 0,
          "offset": [
            0.0,
            0.0
          ],
          "border": 0,
          "clickthrough": 0,
          "enablehscroll": 0,
          "enablevscroll": 0,
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-162",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            870.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_a_model",
          "minimum": 0,
          "maximum": 8,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-163",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            380.0,
            870.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_semitones",
          "minimum": -48,
          "maximum": 48,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-164",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            560.0,
            870.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_cents",
          "minimum": -100,
          "maximum": 100,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-165",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            740.0,
            870.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_level",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-166",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            920.0,
            870.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_pan",
          "minimum": -1,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-167",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1100.0,
            870.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_fold",
          "minimum": 0,
          "maximum": 4,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-168",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            20.0,
            925.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_bias",
          "minimum": -0.8,
          "maximum": 0.8,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-169",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            925.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_a_wave",
          "minimum": 0,
          "maximum": 3,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-170",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            380.0,
            925.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_pw",
          "minimum": 0.02,
          "maximum": 0.98,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-171",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            560.0,
            925.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_position",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-172",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            740.0,
            925.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_a_navigation",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-173",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            920.0,
            925.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_row",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-174",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1100.0,
            925.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_column",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-175",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            20.0,
            980.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_a_interp",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-176",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            980.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_a_partials",
          "minimum": 1,
          "maximum": 32,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-177",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            380.0,
            980.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_stretch",
          "minimum": 0.25,
          "maximum": 3,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-178",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            560.0,
            980.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_tilt",
          "minimum": -2,
          "maximum": 2,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-179",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            740.0,
            980.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_odd_even",
          "minimum": -1,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-180",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            920.0,
            980.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_a_voices",
          "minimum": 1,
          "maximum": 8,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-181",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1100.0,
            980.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_ensemble_detune",
          "minimum": 0,
          "maximum": 100,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-182",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            20.0,
            1035.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_ensemble_spread",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-183",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            1035.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_a_ensemble_wave",
          "minimum": 0,
          "maximum": 2,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-184",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            380.0,
            1035.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_pd_bend",
          "minimum": -0.95,
          "maximum": 0.95,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-185",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            560.0,
            1035.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_a_pd_shape",
          "minimum": 0,
          "maximum": 2,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-186",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            740.0,
            1035.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_pd_resonance",
          "minimum": 1,
          "maximum": 16,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-187",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            920.0,
            1035.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_a_terrain_surface",
          "minimum": 0,
          "maximum": 3,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-188",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1100.0,
            1035.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_terrain_x",
          "minimum": -1,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-189",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            20.0,
            1090.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_terrain_y",
          "minimum": -1,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-190",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            1090.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_terrain_radius",
          "minimum": 0.01,
          "maximum": 2,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-191",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            380.0,
            1090.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_terrain_ratio",
          "minimum": 0.125,
          "maximum": 8,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-192",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            560.0,
            1090.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_terrain_warp",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-193",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            740.0,
            1090.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_scan_speed",
          "minimum": 0.1,
          "maximum": 8,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-194",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            920.0,
            1090.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_scan_tension",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-195",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1100.0,
            1090.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_scan_damping",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-196",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            20.0,
            1145.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_scan_strike",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-197",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            1145.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_scan_excite",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-198",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            380.0,
            1145.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_scan_input",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-199",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            560.0,
            1145.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_lfo_rate",
          "minimum": 0.01,
          "maximum": 40,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-200",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            740.0,
            1145.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_lfo_depth",
          "minimum": -1,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-201",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            920.0,
            1145.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_a_lfo_target",
          "minimum": 0,
          "maximum": 7,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-202",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1100.0,
            1145.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_b_model",
          "minimum": 0,
          "maximum": 8,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-203",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            20.0,
            1200.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_semitones",
          "minimum": -48,
          "maximum": 48,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-204",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            1200.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_cents",
          "minimum": -100,
          "maximum": 100,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-205",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            380.0,
            1200.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_level",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-206",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            560.0,
            1200.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_pan",
          "minimum": -1,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-207",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            740.0,
            1200.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_fold",
          "minimum": 0,
          "maximum": 4,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-208",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            920.0,
            1200.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_bias",
          "minimum": -0.8,
          "maximum": 0.8,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-209",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1100.0,
            1200.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_b_wave",
          "minimum": 0,
          "maximum": 3,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-210",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            20.0,
            1255.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_pw",
          "minimum": 0.02,
          "maximum": 0.98,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-211",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            1255.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_position",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-212",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            380.0,
            1255.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_b_navigation",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-213",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            560.0,
            1255.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_row",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-214",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            740.0,
            1255.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_column",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-215",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            920.0,
            1255.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_b_interp",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-216",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1100.0,
            1255.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_b_partials",
          "minimum": 1,
          "maximum": 32,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-217",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            20.0,
            1310.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_stretch",
          "minimum": 0.25,
          "maximum": 3,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-218",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            1310.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_tilt",
          "minimum": -2,
          "maximum": 2,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-219",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            380.0,
            1310.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_odd_even",
          "minimum": -1,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-220",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            560.0,
            1310.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_b_voices",
          "minimum": 1,
          "maximum": 8,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-221",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            740.0,
            1310.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_ensemble_detune",
          "minimum": 0,
          "maximum": 100,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-222",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            920.0,
            1310.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_ensemble_spread",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-223",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1100.0,
            1310.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_b_ensemble_wave",
          "minimum": 0,
          "maximum": 2,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-224",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            20.0,
            1365.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_pd_bend",
          "minimum": -0.95,
          "maximum": 0.95,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-225",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            1365.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_b_pd_shape",
          "minimum": 0,
          "maximum": 2,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-226",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            380.0,
            1365.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_pd_resonance",
          "minimum": 1,
          "maximum": 16,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-227",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            560.0,
            1365.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_b_terrain_surface",
          "minimum": 0,
          "maximum": 3,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-228",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            740.0,
            1365.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_terrain_x",
          "minimum": -1,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-229",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            920.0,
            1365.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_terrain_y",
          "minimum": -1,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-230",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1100.0,
            1365.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_terrain_radius",
          "minimum": 0.01,
          "maximum": 2,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-231",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            20.0,
            1420.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_terrain_ratio",
          "minimum": 0.125,
          "maximum": 8,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-232",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            1420.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_terrain_warp",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-233",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            380.0,
            1420.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_scan_speed",
          "minimum": 0.1,
          "maximum": 8,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-234",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            560.0,
            1420.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_scan_tension",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-235",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            740.0,
            1420.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_scan_damping",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-236",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            920.0,
            1420.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_scan_strike",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-237",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1100.0,
            1420.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_scan_excite",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-238",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            20.0,
            1475.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_scan_input",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-239",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            1475.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_lfo_rate",
          "minimum": 0.01,
          "maximum": 40,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-240",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            380.0,
            1475.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_lfo_depth",
          "minimum": -1,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-241",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            560.0,
            1475.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_b_lfo_target",
          "minimum": 0,
          "maximum": 7,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-242",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            740.0,
            1475.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_ratio",
          "minimum": 0.125,
          "maximum": 8,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-243",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            920.0,
            1475.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_fm_ab",
          "minimum": 0,
          "maximum": 4,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-244",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1100.0,
            1475.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_fm_ba",
          "minimum": 0,
          "maximum": 4,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-245",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            20.0,
            1530.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_pm_ab",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-246",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            1530.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_pm_ba",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-247",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            380.0,
            1530.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_feedback",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-248",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            560.0,
            1530.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_index",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-249",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            740.0,
            1530.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_sync",
          "minimum": 0,
          "maximum": 2,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-250",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            920.0,
            1530.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_reset",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-251",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1100.0,
            1530.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_g1_target",
          "minimum": 0,
          "maximum": 10,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-252",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            20.0,
            1585.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_g2_target",
          "minimum": 0,
          "maximum": 10,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-253",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            1585.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_analysis_hz",
          "minimum": 20,
          "maximum": 2000,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-254",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            380.0,
            1585.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_a_spectral_mode",
          "minimum": 0,
          "maximum": 2,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-255",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            560.0,
            1585.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_spectral_time",
          "minimum": 5,
          "maximum": 2000,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-256",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            740.0,
            1585.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_spectral_scan",
          "minimum": 0,
          "maximum": 15,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-257",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            920.0,
            1585.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_a_spectral_store",
          "minimum": 0,
          "maximum": 15,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-258",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1100.0,
            1585.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_spectral_tilt",
          "minimum": -2,
          "maximum": 2,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-259",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            20.0,
            1640.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_spectral_blur",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-260",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            1640.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_a_spectral_shift",
          "minimum": -16,
          "maximum": 16,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-261",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            380.0,
            1640.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_grain_position",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-262",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            560.0,
            1640.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_grain_ms",
          "minimum": 5,
          "maximum": 1000,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-263",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            740.0,
            1640.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_grain_density",
          "minimum": 0.25,
          "maximum": 100,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-264",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            920.0,
            1640.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_grain_pitch",
          "minimum": -36,
          "maximum": 36,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-265",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1100.0,
            1640.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_a_grain_root",
          "minimum": 12,
          "maximum": 108,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-266",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            20.0,
            1695.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_a_grain_reverse",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-267",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            1695.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_grain_jitter",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-268",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            380.0,
            1695.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_grain_pitchrand",
          "minimum": 0,
          "maximum": 24,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-269",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            560.0,
            1695.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_a_grain_width",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-270",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            740.0,
            1695.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_analysis_hz",
          "minimum": 20,
          "maximum": 2000,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-271",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            920.0,
            1695.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_b_spectral_mode",
          "minimum": 0,
          "maximum": 2,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-272",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1100.0,
            1695.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_spectral_time",
          "minimum": 5,
          "maximum": 2000,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-273",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            20.0,
            1750.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_spectral_scan",
          "minimum": 0,
          "maximum": 15,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-274",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            1750.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_b_spectral_store",
          "minimum": 0,
          "maximum": 15,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-275",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            380.0,
            1750.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_spectral_tilt",
          "minimum": -2,
          "maximum": 2,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-276",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            560.0,
            1750.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_spectral_blur",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-277",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            740.0,
            1750.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_b_spectral_shift",
          "minimum": -16,
          "maximum": 16,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-278",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            920.0,
            1750.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_grain_position",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-279",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1100.0,
            1750.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_grain_ms",
          "minimum": 5,
          "maximum": 1000,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-280",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            20.0,
            1805.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_grain_density",
          "minimum": 0.25,
          "maximum": 100,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-281",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            1805.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_grain_pitch",
          "minimum": -36,
          "maximum": 36,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-282",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            380.0,
            1805.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_b_grain_root",
          "minimum": 12,
          "maximum": 108,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-283",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            560.0,
            1805.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "varname": "x_b_grain_reverse",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-284",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            740.0,
            1805.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_grain_jitter",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-285",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            920.0,
            1805.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_grain_pitchrand",
          "minimum": 0,
          "maximum": 24,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-286",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1100.0,
            1805.0,
            165.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "x_b_grain_width",
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-287",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            20.0,
            650.0,
            396.0,
            90.0
          ],
          "presentation": 1,
          "presentation_rect": [
            20.0,
            650.0,
            396.0,
            90.0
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
          "ignoreclick": 1,
          "varname": "amplitude_panel"
        }
      },
      {
        "box": {
          "id": "obj-288",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            32.0,
            654.0,
            366.0,
            16.0
          ],
          "text": "AMPLITUDE \u00b7 KEYS / PULSE",
          "presentation": 1,
          "presentation_rect": [
            32.0,
            654.0,
            366.0,
            16.0
          ],
          "fontsize": 10,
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
          "id": "obj-289",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            24.0,
            675.0,
            90.0,
            60.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            24.0,
            675.0,
            90.0,
            60.0
          ],
          "varname": "c_attack",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_attack",
              "parameter_shortname": "Attack ms",
              "parameter_type": 0,
              "parameter_mmin": 1.0,
              "parameter_mmax": 2000.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                10.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hint": "Shared amplitude envelope for the selected engine. Keys and Pulse use this envelope; Drone sustains continuously.",
          "annotation": "Shared amplitude envelope for the selected engine. Keys and Pulse use this envelope; Drone sustains continuously."
        }
      },
      {
        "box": {
          "id": "obj-290",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            122.0,
            675.0,
            90.0,
            60.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            122.0,
            675.0,
            90.0,
            60.0
          ],
          "varname": "c_decay",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_decay",
              "parameter_shortname": "Decay ms",
              "parameter_type": 0,
              "parameter_mmin": 5.0,
              "parameter_mmax": 5000.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                250.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hint": "Shared amplitude envelope for the selected engine. Keys and Pulse use this envelope; Drone sustains continuously.",
          "annotation": "Shared amplitude envelope for the selected engine. Keys and Pulse use this envelope; Drone sustains continuously."
        }
      },
      {
        "box": {
          "id": "obj-291",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            220.0,
            675.0,
            90.0,
            60.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            220.0,
            675.0,
            90.0,
            60.0
          ],
          "varname": "c_sustain",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_sustain",
              "parameter_shortname": "Sustain",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.75
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hint": "Shared amplitude envelope for the selected engine. Keys and Pulse use this envelope; Drone sustains continuously.",
          "annotation": "Shared amplitude envelope for the selected engine. Keys and Pulse use this envelope; Drone sustains continuously."
        }
      },
      {
        "box": {
          "id": "obj-292",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            318.0,
            675.0,
            90.0,
            60.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            318.0,
            675.0,
            90.0,
            60.0
          ],
          "varname": "c_release",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "c_release",
              "parameter_shortname": "Release ms",
              "parameter_type": 0,
              "parameter_mmin": 5.0,
              "parameter_mmax": 8000.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                350.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hint": "Shared amplitude envelope for the selected engine. Keys and Pulse use this envelope; Drone sustains continuously.",
          "annotation": "Shared amplitude envelope for the selected engine. Keys and Pulse use this envelope; Drone sustains continuously."
        }
      },
      {
        "box": {
          "id": "obj-293",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            434.0,
            665.0,
            84.0,
            68.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            434.0,
            665.0,
            84.0,
            68.0
          ],
          "varname": "master",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "activedialcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "activefgdialcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "activeneedlecolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "dialcolor": [
            0.15,
            0.17,
            0.19,
            1.0
          ],
          "fgdialcolor": [
            0.35,
            0.39,
            0.41,
            1.0
          ],
          "needlecolor": [
            0.49,
            0.53,
            0.55,
            1.0
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "master",
              "parameter_shortname": "Master dB",
              "parameter_type": 0,
              "parameter_mmin": -60.0,
              "parameter_mmax": 0.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                -18.0
              ],
              "parameter_unitstyle": 4,
              "parameter_modmode": 0
            }
          }
        }
      },
      {
        "box": {
          "id": "obj-294",
          "maxclass": "bpatcher",
          "numinlets": 2,
          "numoutlets": 0,
          "patching_rect": [
            530.0,
            650.0,
            730.0,
            90.0
          ],
          "presentation": 1,
          "presentation_rect": [
            530.0,
            650.0,
            730.0,
            90.0
          ],
          "varname": "monitor_strip",
          "name": "Monitor_Strip.maxpat",
          "args": [
            "#0"
          ],
          "embed": 0,
          "offset": [
            0.0,
            0.0
          ],
          "border": 0,
          "clickthrough": 0,
          "enablehscroll": 0,
          "enablevscroll": 0
        }
      },
      {
        "box": {
          "id": "obj-295",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            750.0,
            112.0,
            18.0
          ],
          "text": "WAVEFORM",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            750.0,
            112.0,
            18.0
          ],
          "fontsize": 10,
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
          "id": "obj-296",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            142.0,
            744.0,
            202.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            142.0,
            744.0,
            202.0,
            28.0
          ],
          "varname": "view",
          "items": [
            "Mix",
            ",",
            "Source A",
            ",",
            "Source B",
            ",",
            "Warps",
            ",",
            "Amp + expression",
            ",",
            "Timbre envelope"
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
          "id": "obj-297",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            824.0,
            750.0,
            200.0,
            18.0
          ],
          "text": "SPECTRUM",
          "presentation": 1,
          "presentation_rect": [
            824.0,
            750.0,
            200.0,
            18.0
          ],
          "fontsize": 10,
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
          "id": "obj-298",
          "maxclass": "scope~",
          "numinlets": 2,
          "numoutlets": 0,
          "patching_rect": [
            20.0,
            778.0,
            780.0,
            66.0
          ],
          "presentation": 1,
          "presentation_rect": [
            20.0,
            778.0,
            780.0,
            66.0
          ],
          "varname": "scope",
          "bufsize": 256,
          "calccount": 8,
          "range": [
            -1.1,
            1.1
          ],
          "bgcolor": [
            0.095,
            0.11,
            0.13,
            1.0
          ],
          "fgcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "gridcolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-299",
          "maxclass": "spectroscope~",
          "numinlets": 2,
          "numoutlets": 0,
          "patching_rect": [
            820.0,
            778.0,
            440.0,
            66.0
          ],
          "presentation": 1,
          "presentation_rect": [
            820.0,
            778.0,
            440.0,
            66.0
          ],
          "varname": "spectrum",
          "bgcolor": [
            0.095,
            0.11,
            0.13,
            1.0
          ],
          "fgcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.22,
            0.26,
            0.29,
            1.0
          ],
          "logfreq": 1
        }
      },
      {
        "box": {
          "id": "obj-300",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            854.0,
            770.0,
            23.0
          ],
          "text": "Ready. Choose A/B sources, then press PLAY.",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            854.0,
            770.0,
            23.0
          ],
          "fontsize": 12,
          "fontname": "Arial",
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "varname": "status"
        }
      },
      {
        "box": {
          "id": "obj-301",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            820.0,
            854.0,
            440.0,
            20.0
          ],
          "text": "Plaits / Warps: \u00c9milie Gillet \u00b7 ports: Volker B\u00f6hm",
          "presentation": 1,
          "presentation_rect": [
            820.0,
            854.0,
            440.0,
            20.0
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
          "id": "obj-302",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            880.0,
            1236.0,
            16.0
          ],
          "text": "v0.6.3 \u00b7 main controls are live \u00b7 editors retain drafts and material history",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            880.0,
            1236.0,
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
          "id": "obj-303",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 5,
          "patching_rect": [
            20.0,
            1860.0,
            165.0,
            22.0
          ],
          "text": "js oscillator_presets.js #0",
          "outlettype": [
            "",
            "",
            "",
            "bang",
            "float"
          ],
          "varname": "controller"
        }
      },
      {
        "box": {
          "id": "obj-304",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1860.0,
            165.0,
            22.0
          ],
          "text": "prepend play_changed"
        }
      },
      {
        "box": {
          "id": "obj-305",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1860.0,
            165.0,
            22.0
          ],
          "text": "r #0-transport-output",
          "varname": "accepted_playback"
        }
      },
      {
        "box": {
          "id": "obj-306",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1860.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit engine"
        }
      },
      {
        "box": {
          "id": "obj-307",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1860.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit mode"
        }
      },
      {
        "box": {
          "id": "obj-308",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1860.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit note"
        }
      },
      {
        "box": {
          "id": "obj-309",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1860.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit pulse_rate"
        }
      },
      {
        "box": {
          "id": "obj-310",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1915.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_wave_a"
        }
      },
      {
        "box": {
          "id": "obj-311",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1915.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_mod_a"
        }
      },
      {
        "box": {
          "id": "obj-312",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1915.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_pw_a"
        }
      },
      {
        "box": {
          "id": "obj-313",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1915.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_fold_a"
        }
      },
      {
        "box": {
          "id": "obj-314",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1915.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_bias_a"
        }
      },
      {
        "box": {
          "id": "obj-315",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1915.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_sub_a"
        }
      },
      {
        "box": {
          "id": "obj-316",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1915.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_level_a"
        }
      },
      {
        "box": {
          "id": "obj-317",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1970.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_detune"
        }
      },
      {
        "box": {
          "id": "obj-318",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1970.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_wave_b"
        }
      },
      {
        "box": {
          "id": "obj-319",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1970.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_mod_b"
        }
      },
      {
        "box": {
          "id": "obj-320",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1970.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_pw_b"
        }
      },
      {
        "box": {
          "id": "obj-321",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1970.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_fold_b"
        }
      },
      {
        "box": {
          "id": "obj-322",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1970.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_bias_b"
        }
      },
      {
        "box": {
          "id": "obj-323",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1970.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_sub_b"
        }
      },
      {
        "box": {
          "id": "obj-324",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2025.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_level_b"
        }
      },
      {
        "box": {
          "id": "obj-325",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2025.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_ratio"
        }
      },
      {
        "box": {
          "id": "obj-326",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2025.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_reset"
        }
      },
      {
        "box": {
          "id": "obj-327",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2025.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_stereo"
        }
      },
      {
        "box": {
          "id": "obj-328",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2025.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_sync"
        }
      },
      {
        "box": {
          "id": "obj-329",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2025.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_fm_ab"
        }
      },
      {
        "box": {
          "id": "obj-330",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2025.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_fm_ba"
        }
      },
      {
        "box": {
          "id": "obj-331",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2080.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_index"
        }
      },
      {
        "box": {
          "id": "obj-332",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2080.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_pm_ab"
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
            2080.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_pm_ba"
        }
      },
      {
        "box": {
          "id": "obj-334",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2080.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_feedback"
        }
      },
      {
        "box": {
          "id": "obj-335",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2080.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_mattack"
        }
      },
      {
        "box": {
          "id": "obj-336",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2080.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_mdecay"
        }
      },
      {
        "box": {
          "id": "obj-337",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2080.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_msustain"
        }
      },
      {
        "box": {
          "id": "obj-338",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2135.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_mrelease"
        }
      },
      {
        "box": {
          "id": "obj-339",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2135.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_env_fm"
        }
      },
      {
        "box": {
          "id": "obj-340",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2135.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_env_fold"
        }
      },
      {
        "box": {
          "id": "obj-341",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2135.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_lfo1_rate"
        }
      },
      {
        "box": {
          "id": "obj-342",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2135.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_lfo1_depth"
        }
      },
      {
        "box": {
          "id": "obj-343",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2135.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_lfo1_target"
        }
      },
      {
        "box": {
          "id": "obj-344",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2135.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_lfo2_rate"
        }
      },
      {
        "box": {
          "id": "obj-345",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2190.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_lfo2_depth"
        }
      },
      {
        "box": {
          "id": "obj-346",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2190.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_lfo2_target"
        }
      },
      {
        "box": {
          "id": "obj-347",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2190.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit a_model"
        }
      },
      {
        "box": {
          "id": "obj-348",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2190.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit a_harmonics"
        }
      },
      {
        "box": {
          "id": "obj-349",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2190.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit a_timbre"
        }
      },
      {
        "box": {
          "id": "obj-350",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2190.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit a_morph"
        }
      },
      {
        "box": {
          "id": "obj-351",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2190.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit a_aux"
        }
      },
      {
        "box": {
          "id": "obj-352",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2245.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit interval"
        }
      },
      {
        "box": {
          "id": "obj-353",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2245.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit detune"
        }
      },
      {
        "box": {
          "id": "obj-354",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2245.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit b_model"
        }
      },
      {
        "box": {
          "id": "obj-355",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2245.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit b_harmonics"
        }
      },
      {
        "box": {
          "id": "obj-356",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2245.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit b_timbre"
        }
      },
      {
        "box": {
          "id": "obj-357",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2245.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit b_morph"
        }
      },
      {
        "box": {
          "id": "obj-358",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2245.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit b_aux"
        }
      },
      {
        "box": {
          "id": "obj-359",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2300.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit algorithm"
        }
      },
      {
        "box": {
          "id": "obj-360",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2300.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit shape_timbre"
        }
      },
      {
        "box": {
          "id": "obj-361",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2300.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit wet"
        }
      },
      {
        "box": {
          "id": "obj-362",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2300.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit drive_a"
        }
      },
      {
        "box": {
          "id": "obj-363",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2300.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit drive_b"
        }
      },
      {
        "box": {
          "id": "obj-364",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2300.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit a_rate"
        }
      },
      {
        "box": {
          "id": "obj-365",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2300.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit a_depth"
        }
      },
      {
        "box": {
          "id": "obj-366",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2355.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit a_target"
        }
      },
      {
        "box": {
          "id": "obj-367",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2355.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit b_rate"
        }
      },
      {
        "box": {
          "id": "obj-368",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2355.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit b_depth"
        }
      },
      {
        "box": {
          "id": "obj-369",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2355.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit b_target"
        }
      },
      {
        "box": {
          "id": "obj-370",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2355.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit balance"
        }
      },
      {
        "box": {
          "id": "obj-371",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2355.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit width"
        }
      },
      {
        "box": {
          "id": "obj-372",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2355.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit decay"
        }
      },
      {
        "box": {
          "id": "obj-373",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2410.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_model"
        }
      },
      {
        "box": {
          "id": "obj-374",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2410.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_semitones"
        }
      },
      {
        "box": {
          "id": "obj-375",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2410.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_cents"
        }
      },
      {
        "box": {
          "id": "obj-376",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2410.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_level"
        }
      },
      {
        "box": {
          "id": "obj-377",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2410.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_pan"
        }
      },
      {
        "box": {
          "id": "obj-378",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2410.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_fold"
        }
      },
      {
        "box": {
          "id": "obj-379",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2410.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_bias"
        }
      },
      {
        "box": {
          "id": "obj-380",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2465.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_wave"
        }
      },
      {
        "box": {
          "id": "obj-381",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2465.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_pw"
        }
      },
      {
        "box": {
          "id": "obj-382",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2465.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_position"
        }
      },
      {
        "box": {
          "id": "obj-383",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2465.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_navigation"
        }
      },
      {
        "box": {
          "id": "obj-384",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2465.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_row"
        }
      },
      {
        "box": {
          "id": "obj-385",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2465.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_column"
        }
      },
      {
        "box": {
          "id": "obj-386",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2465.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_interp"
        }
      },
      {
        "box": {
          "id": "obj-387",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2520.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_partials"
        }
      },
      {
        "box": {
          "id": "obj-388",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2520.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_stretch"
        }
      },
      {
        "box": {
          "id": "obj-389",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2520.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_tilt"
        }
      },
      {
        "box": {
          "id": "obj-390",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2520.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_odd_even"
        }
      },
      {
        "box": {
          "id": "obj-391",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2520.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_voices"
        }
      },
      {
        "box": {
          "id": "obj-392",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2520.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_ensemble_detune"
        }
      },
      {
        "box": {
          "id": "obj-393",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2520.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_ensemble_spread"
        }
      },
      {
        "box": {
          "id": "obj-394",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2575.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_ensemble_wave"
        }
      },
      {
        "box": {
          "id": "obj-395",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2575.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_pd_bend"
        }
      },
      {
        "box": {
          "id": "obj-396",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2575.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_pd_shape"
        }
      },
      {
        "box": {
          "id": "obj-397",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2575.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_pd_resonance"
        }
      },
      {
        "box": {
          "id": "obj-398",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2575.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_terrain_surface"
        }
      },
      {
        "box": {
          "id": "obj-399",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2575.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_terrain_x"
        }
      },
      {
        "box": {
          "id": "obj-400",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2575.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_terrain_y"
        }
      },
      {
        "box": {
          "id": "obj-401",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2630.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_terrain_radius"
        }
      },
      {
        "box": {
          "id": "obj-402",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2630.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_terrain_ratio"
        }
      },
      {
        "box": {
          "id": "obj-403",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2630.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_terrain_warp"
        }
      },
      {
        "box": {
          "id": "obj-404",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2630.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_scan_speed"
        }
      },
      {
        "box": {
          "id": "obj-405",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2630.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_scan_tension"
        }
      },
      {
        "box": {
          "id": "obj-406",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2630.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_scan_damping"
        }
      },
      {
        "box": {
          "id": "obj-407",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2630.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_scan_strike"
        }
      },
      {
        "box": {
          "id": "obj-408",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2685.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_scan_excite"
        }
      },
      {
        "box": {
          "id": "obj-409",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2685.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_scan_input"
        }
      },
      {
        "box": {
          "id": "obj-410",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2685.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_lfo_rate"
        }
      },
      {
        "box": {
          "id": "obj-411",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2685.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_lfo_depth"
        }
      },
      {
        "box": {
          "id": "obj-412",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2685.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_lfo_target"
        }
      },
      {
        "box": {
          "id": "obj-413",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2685.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_model"
        }
      },
      {
        "box": {
          "id": "obj-414",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2685.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_semitones"
        }
      },
      {
        "box": {
          "id": "obj-415",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2740.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_cents"
        }
      },
      {
        "box": {
          "id": "obj-416",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2740.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_level"
        }
      },
      {
        "box": {
          "id": "obj-417",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2740.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_pan"
        }
      },
      {
        "box": {
          "id": "obj-418",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2740.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_fold"
        }
      },
      {
        "box": {
          "id": "obj-419",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2740.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_bias"
        }
      },
      {
        "box": {
          "id": "obj-420",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2740.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_wave"
        }
      },
      {
        "box": {
          "id": "obj-421",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2740.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_pw"
        }
      },
      {
        "box": {
          "id": "obj-422",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2795.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_position"
        }
      },
      {
        "box": {
          "id": "obj-423",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2795.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_navigation"
        }
      },
      {
        "box": {
          "id": "obj-424",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2795.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_row"
        }
      },
      {
        "box": {
          "id": "obj-425",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2795.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_column"
        }
      },
      {
        "box": {
          "id": "obj-426",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2795.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_interp"
        }
      },
      {
        "box": {
          "id": "obj-427",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2795.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_partials"
        }
      },
      {
        "box": {
          "id": "obj-428",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2795.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_stretch"
        }
      },
      {
        "box": {
          "id": "obj-429",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2850.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_tilt"
        }
      },
      {
        "box": {
          "id": "obj-430",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2850.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_odd_even"
        }
      },
      {
        "box": {
          "id": "obj-431",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2850.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_voices"
        }
      },
      {
        "box": {
          "id": "obj-432",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2850.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_ensemble_detune"
        }
      },
      {
        "box": {
          "id": "obj-433",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2850.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_ensemble_spread"
        }
      },
      {
        "box": {
          "id": "obj-434",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2850.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_ensemble_wave"
        }
      },
      {
        "box": {
          "id": "obj-435",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2850.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_pd_bend"
        }
      },
      {
        "box": {
          "id": "obj-436",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2905.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_pd_shape"
        }
      },
      {
        "box": {
          "id": "obj-437",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2905.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_pd_resonance"
        }
      },
      {
        "box": {
          "id": "obj-438",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2905.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_terrain_surface"
        }
      },
      {
        "box": {
          "id": "obj-439",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2905.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_terrain_x"
        }
      },
      {
        "box": {
          "id": "obj-440",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2905.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_terrain_y"
        }
      },
      {
        "box": {
          "id": "obj-441",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2905.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_terrain_radius"
        }
      },
      {
        "box": {
          "id": "obj-442",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2905.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_terrain_ratio"
        }
      },
      {
        "box": {
          "id": "obj-443",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2960.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_terrain_warp"
        }
      },
      {
        "box": {
          "id": "obj-444",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2960.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_scan_speed"
        }
      },
      {
        "box": {
          "id": "obj-445",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2960.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_scan_tension"
        }
      },
      {
        "box": {
          "id": "obj-446",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2960.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_scan_damping"
        }
      },
      {
        "box": {
          "id": "obj-447",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2960.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_scan_strike"
        }
      },
      {
        "box": {
          "id": "obj-448",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2960.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_scan_excite"
        }
      },
      {
        "box": {
          "id": "obj-449",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2960.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_scan_input"
        }
      },
      {
        "box": {
          "id": "obj-450",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            3015.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_lfo_rate"
        }
      },
      {
        "box": {
          "id": "obj-451",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            3015.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_lfo_depth"
        }
      },
      {
        "box": {
          "id": "obj-452",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            3015.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_lfo_target"
        }
      },
      {
        "box": {
          "id": "obj-453",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            3015.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_ratio"
        }
      },
      {
        "box": {
          "id": "obj-454",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            3015.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_fm_ab"
        }
      },
      {
        "box": {
          "id": "obj-455",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            3015.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_fm_ba"
        }
      },
      {
        "box": {
          "id": "obj-456",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            3015.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_pm_ab"
        }
      },
      {
        "box": {
          "id": "obj-457",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            3070.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_pm_ba"
        }
      },
      {
        "box": {
          "id": "obj-458",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            3070.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_feedback"
        }
      },
      {
        "box": {
          "id": "obj-459",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            3070.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_index"
        }
      },
      {
        "box": {
          "id": "obj-460",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            3070.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_sync"
        }
      },
      {
        "box": {
          "id": "obj-461",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            3070.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_reset"
        }
      },
      {
        "box": {
          "id": "obj-462",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            3070.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_g1_target"
        }
      },
      {
        "box": {
          "id": "obj-463",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            3070.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_g2_target"
        }
      },
      {
        "box": {
          "id": "obj-464",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            3125.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_analysis_hz"
        }
      },
      {
        "box": {
          "id": "obj-465",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            3125.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_spectral_mode"
        }
      },
      {
        "box": {
          "id": "obj-466",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            3125.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_spectral_time"
        }
      },
      {
        "box": {
          "id": "obj-467",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            3125.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_spectral_scan"
        }
      },
      {
        "box": {
          "id": "obj-468",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            3125.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_spectral_store"
        }
      },
      {
        "box": {
          "id": "obj-469",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            3125.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_spectral_tilt"
        }
      },
      {
        "box": {
          "id": "obj-470",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            3125.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_spectral_blur"
        }
      },
      {
        "box": {
          "id": "obj-471",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            3180.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_spectral_shift"
        }
      },
      {
        "box": {
          "id": "obj-472",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            3180.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_grain_position"
        }
      },
      {
        "box": {
          "id": "obj-473",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            3180.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_grain_ms"
        }
      },
      {
        "box": {
          "id": "obj-474",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            3180.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_grain_density"
        }
      },
      {
        "box": {
          "id": "obj-475",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            3180.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_grain_pitch"
        }
      },
      {
        "box": {
          "id": "obj-476",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            3180.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_grain_root"
        }
      },
      {
        "box": {
          "id": "obj-477",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            3180.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_grain_reverse"
        }
      },
      {
        "box": {
          "id": "obj-478",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            3235.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_grain_jitter"
        }
      },
      {
        "box": {
          "id": "obj-479",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            3235.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_grain_pitchrand"
        }
      },
      {
        "box": {
          "id": "obj-480",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            3235.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_a_grain_width"
        }
      },
      {
        "box": {
          "id": "obj-481",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            3235.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_analysis_hz"
        }
      },
      {
        "box": {
          "id": "obj-482",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            3235.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_spectral_mode"
        }
      },
      {
        "box": {
          "id": "obj-483",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            3235.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_spectral_time"
        }
      },
      {
        "box": {
          "id": "obj-484",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            3235.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_spectral_scan"
        }
      },
      {
        "box": {
          "id": "obj-485",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            3290.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_spectral_store"
        }
      },
      {
        "box": {
          "id": "obj-486",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            3290.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_spectral_tilt"
        }
      },
      {
        "box": {
          "id": "obj-487",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            3290.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_spectral_blur"
        }
      },
      {
        "box": {
          "id": "obj-488",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            3290.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_spectral_shift"
        }
      },
      {
        "box": {
          "id": "obj-489",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            3290.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_grain_position"
        }
      },
      {
        "box": {
          "id": "obj-490",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            3290.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_grain_ms"
        }
      },
      {
        "box": {
          "id": "obj-491",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            3290.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_grain_density"
        }
      },
      {
        "box": {
          "id": "obj-492",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            3345.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_grain_pitch"
        }
      },
      {
        "box": {
          "id": "obj-493",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            3345.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_grain_root"
        }
      },
      {
        "box": {
          "id": "obj-494",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            3345.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_grain_reverse"
        }
      },
      {
        "box": {
          "id": "obj-495",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            3345.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_grain_jitter"
        }
      },
      {
        "box": {
          "id": "obj-496",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            3345.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_grain_pitchrand"
        }
      },
      {
        "box": {
          "id": "obj-497",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            3345.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit x_b_grain_width"
        }
      },
      {
        "box": {
          "id": "obj-498",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            3345.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_attack"
        }
      },
      {
        "box": {
          "id": "obj-499",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            3400.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_decay"
        }
      },
      {
        "box": {
          "id": "obj-500",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            3400.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_sustain"
        }
      },
      {
        "box": {
          "id": "obj-501",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            3400.0,
            165.0,
            22.0
          ],
          "text": "prepend sound_edit c_release"
        }
      },
      {
        "box": {
          "id": "obj-502",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            3400.0,
            165.0,
            22.0
          ],
          "text": "undo_sound",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-503",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            3400.0,
            165.0,
            22.0
          ],
          "text": "redo_sound",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-504",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            3400.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit mode"
        }
      },
      {
        "box": {
          "id": "obj-505",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            3400.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit note"
        }
      },
      {
        "box": {
          "id": "obj-506",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            3455.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit a_model"
        }
      },
      {
        "box": {
          "id": "obj-507",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            3455.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit b_model"
        }
      },
      {
        "box": {
          "id": "obj-508",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            3455.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit a_harmonics"
        }
      },
      {
        "box": {
          "id": "obj-509",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            3455.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit a_timbre"
        }
      },
      {
        "box": {
          "id": "obj-510",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            3455.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit a_morph"
        }
      },
      {
        "box": {
          "id": "obj-511",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            3455.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit b_harmonics"
        }
      },
      {
        "box": {
          "id": "obj-512",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            3455.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit b_timbre"
        }
      },
      {
        "box": {
          "id": "obj-513",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            3510.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit b_morph"
        }
      },
      {
        "box": {
          "id": "obj-514",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            3510.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit a_aux"
        }
      },
      {
        "box": {
          "id": "obj-515",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            3510.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit b_aux"
        }
      },
      {
        "box": {
          "id": "obj-516",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            3510.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit interval"
        }
      },
      {
        "box": {
          "id": "obj-517",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            3510.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit detune"
        }
      },
      {
        "box": {
          "id": "obj-518",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            3510.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit decay"
        }
      },
      {
        "box": {
          "id": "obj-519",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            3510.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit pulse_rate"
        }
      },
      {
        "box": {
          "id": "obj-520",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            3565.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit algorithm"
        }
      },
      {
        "box": {
          "id": "obj-521",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            3565.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit shape_timbre"
        }
      },
      {
        "box": {
          "id": "obj-522",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            3565.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit wet"
        }
      },
      {
        "box": {
          "id": "obj-523",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            3565.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit drive_a"
        }
      },
      {
        "box": {
          "id": "obj-524",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            3565.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit drive_b"
        }
      },
      {
        "box": {
          "id": "obj-525",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            3565.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit a_rate"
        }
      },
      {
        "box": {
          "id": "obj-526",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            3565.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit b_rate"
        }
      },
      {
        "box": {
          "id": "obj-527",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            3620.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit a_depth"
        }
      },
      {
        "box": {
          "id": "obj-528",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            3620.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit b_depth"
        }
      },
      {
        "box": {
          "id": "obj-529",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            3620.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit a_target"
        }
      },
      {
        "box": {
          "id": "obj-530",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            3620.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit b_target"
        }
      },
      {
        "box": {
          "id": "obj-531",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            3620.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit balance"
        }
      },
      {
        "box": {
          "id": "obj-532",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            3620.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit width"
        }
      },
      {
        "box": {
          "id": "obj-533",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            3620.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit engine"
        }
      },
      {
        "box": {
          "id": "obj-534",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            3675.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_wave_a"
        }
      },
      {
        "box": {
          "id": "obj-535",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            3675.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_wave_b"
        }
      },
      {
        "box": {
          "id": "obj-536",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            3675.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_pw_a"
        }
      },
      {
        "box": {
          "id": "obj-537",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            3675.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_pw_b"
        }
      },
      {
        "box": {
          "id": "obj-538",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            3675.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_fold_a"
        }
      },
      {
        "box": {
          "id": "obj-539",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            3675.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_fold_b"
        }
      },
      {
        "box": {
          "id": "obj-540",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            3675.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_bias_a"
        }
      },
      {
        "box": {
          "id": "obj-541",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            3730.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_bias_b"
        }
      },
      {
        "box": {
          "id": "obj-542",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            3730.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_sub_a"
        }
      },
      {
        "box": {
          "id": "obj-543",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            3730.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_sub_b"
        }
      },
      {
        "box": {
          "id": "obj-544",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            3730.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_level_a"
        }
      },
      {
        "box": {
          "id": "obj-545",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            3730.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_level_b"
        }
      },
      {
        "box": {
          "id": "obj-546",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            3730.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_ratio"
        }
      },
      {
        "box": {
          "id": "obj-547",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            3730.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_detune"
        }
      },
      {
        "box": {
          "id": "obj-548",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            3785.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_mod_a"
        }
      },
      {
        "box": {
          "id": "obj-549",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            3785.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_mod_b"
        }
      },
      {
        "box": {
          "id": "obj-550",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            3785.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_fm_ab"
        }
      },
      {
        "box": {
          "id": "obj-551",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            3785.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_fm_ba"
        }
      },
      {
        "box": {
          "id": "obj-552",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            3785.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_pm_ab"
        }
      },
      {
        "box": {
          "id": "obj-553",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            3785.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_pm_ba"
        }
      },
      {
        "box": {
          "id": "obj-554",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            3785.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_feedback"
        }
      },
      {
        "box": {
          "id": "obj-555",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            3840.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_index"
        }
      },
      {
        "box": {
          "id": "obj-556",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            3840.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_sync"
        }
      },
      {
        "box": {
          "id": "obj-557",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            3840.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_reset"
        }
      },
      {
        "box": {
          "id": "obj-558",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            3840.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_stereo"
        }
      },
      {
        "box": {
          "id": "obj-559",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            3840.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_attack"
        }
      },
      {
        "box": {
          "id": "obj-560",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            3840.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_decay"
        }
      },
      {
        "box": {
          "id": "obj-561",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            3840.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_sustain"
        }
      },
      {
        "box": {
          "id": "obj-562",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            3895.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_release"
        }
      },
      {
        "box": {
          "id": "obj-563",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            3895.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_mattack"
        }
      },
      {
        "box": {
          "id": "obj-564",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            3895.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_mdecay"
        }
      },
      {
        "box": {
          "id": "obj-565",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            3895.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_msustain"
        }
      },
      {
        "box": {
          "id": "obj-566",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            3895.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_mrelease"
        }
      },
      {
        "box": {
          "id": "obj-567",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            3895.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_env_fm"
        }
      },
      {
        "box": {
          "id": "obj-568",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            3895.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_env_fold"
        }
      },
      {
        "box": {
          "id": "obj-569",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            3950.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_lfo1_rate"
        }
      },
      {
        "box": {
          "id": "obj-570",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            3950.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_lfo2_rate"
        }
      },
      {
        "box": {
          "id": "obj-571",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            3950.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_lfo1_depth"
        }
      },
      {
        "box": {
          "id": "obj-572",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            3950.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_lfo2_depth"
        }
      },
      {
        "box": {
          "id": "obj-573",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            3950.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_lfo1_target"
        }
      },
      {
        "box": {
          "id": "obj-574",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            3950.0,
            165.0,
            22.0
          ],
          "text": "prepend live_edit c_lfo2_target"
        }
      },
      {
        "box": {
          "id": "obj-575",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 7,
          "patching_rect": [
            1100.0,
            3950.0,
            165.0,
            22.0
          ],
          "text": "FLUX_ES8 #0",
          "outlettype": [
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal"
          ],
          "varname": "flux_bridge"
        }
      },
      {
        "box": {
          "id": "obj-576",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            4005.0,
            165.0,
            22.0
          ],
          "text": "*~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-577",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            4005.0,
            165.0,
            22.0
          ],
          "text": "*~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-578",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            4005.0,
            165.0,
            22.0
          ],
          "text": "*~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-579",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            4005.0,
            165.0,
            22.0
          ],
          "text": "*~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-580",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            4005.0,
            165.0,
            22.0
          ],
          "text": "*~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-581",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            4005.0,
            165.0,
            22.0
          ],
          "text": "*~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-582",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            4005.0,
            165.0,
            22.0
          ],
          "text": "*~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-583",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            4060.0,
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
          "id": "obj-584",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            4060.0,
            165.0,
            22.0
          ],
          "text": "pcontrol"
        }
      },
      {
        "box": {
          "id": "obj-585",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            4060.0,
            165.0,
            22.0
          ],
          "text": "r #0-flux-source"
        }
      },
      {
        "box": {
          "id": "obj-586",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            4060.0,
            165.0,
            22.0
          ],
          "text": "prepend external_input"
        }
      },
      {
        "box": {
          "id": "obj-587",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            4060.0,
            165.0,
            22.0
          ],
          "text": "r #0-flux-mute"
        }
      },
      {
        "box": {
          "id": "obj-588",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            4060.0,
            165.0,
            22.0
          ],
          "text": "0",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-589",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            4060.0,
            165.0,
            22.0
          ],
          "text": "r #0-flux-targets"
        }
      },
      {
        "box": {
          "id": "obj-590",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            20.0,
            4115.0,
            165.0,
            22.0
          ],
          "text": "route cv_target1 cv_target2",
          "outlettype": [
            "",
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-591",
          "maxclass": "newobj",
          "numinlets": 6,
          "numoutlets": 7,
          "patching_rect": [
            200.0,
            4115.0,
            165.0,
            22.0
          ],
          "text": "poly~ complex_voice 1 up 4 @resampling 1 @args #0",
          "outlettype": [
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal"
          ],
          "varname": "coupled_engine"
        }
      },
      {
        "box": {
          "id": "obj-592",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            4115.0,
            165.0,
            22.0
          ],
          "text": "*~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-593",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            4115.0,
            165.0,
            22.0
          ],
          "text": "*~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-594",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            4115.0,
            165.0,
            22.0
          ],
          "text": "*~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-595",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            4115.0,
            165.0,
            22.0
          ],
          "text": "*~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-596",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            4115.0,
            165.0,
            22.0
          ],
          "text": "*~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-597",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            4170.0,
            165.0,
            22.0
          ],
          "text": "*~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-598",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            4170.0,
            165.0,
            22.0
          ],
          "text": "*~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-599",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            380.0,
            4170.0,
            165.0,
            22.0
          ],
          "text": "s #0-core-params"
        }
      },
      {
        "box": {
          "id": "obj-600",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            4170.0,
            165.0,
            22.0
          ],
          "text": "prepend c_wave_a"
        }
      },
      {
        "box": {
          "id": "obj-601",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            4170.0,
            165.0,
            22.0
          ],
          "text": "prepend c_wave_b"
        }
      },
      {
        "box": {
          "id": "obj-602",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            4170.0,
            165.0,
            22.0
          ],
          "text": "prepend c_pw_a"
        }
      },
      {
        "box": {
          "id": "obj-603",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            4170.0,
            165.0,
            22.0
          ],
          "text": "prepend c_pw_b"
        }
      },
      {
        "box": {
          "id": "obj-604",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            4225.0,
            165.0,
            22.0
          ],
          "text": "prepend c_fold_a"
        }
      },
      {
        "box": {
          "id": "obj-605",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            4225.0,
            165.0,
            22.0
          ],
          "text": "prepend c_fold_b"
        }
      },
      {
        "box": {
          "id": "obj-606",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            4225.0,
            165.0,
            22.0
          ],
          "text": "prepend c_bias_a"
        }
      },
      {
        "box": {
          "id": "obj-607",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            4225.0,
            165.0,
            22.0
          ],
          "text": "prepend c_bias_b"
        }
      },
      {
        "box": {
          "id": "obj-608",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            4225.0,
            165.0,
            22.0
          ],
          "text": "prepend c_sub_a"
        }
      },
      {
        "box": {
          "id": "obj-609",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            4225.0,
            165.0,
            22.0
          ],
          "text": "prepend c_sub_b"
        }
      },
      {
        "box": {
          "id": "obj-610",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            4225.0,
            165.0,
            22.0
          ],
          "text": "prepend c_level_a"
        }
      },
      {
        "box": {
          "id": "obj-611",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            4280.0,
            165.0,
            22.0
          ],
          "text": "prepend c_level_b"
        }
      },
      {
        "box": {
          "id": "obj-612",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            4280.0,
            165.0,
            22.0
          ],
          "text": "prepend c_ratio"
        }
      },
      {
        "box": {
          "id": "obj-613",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            4280.0,
            165.0,
            22.0
          ],
          "text": "prepend c_detune"
        }
      },
      {
        "box": {
          "id": "obj-614",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            4280.0,
            165.0,
            22.0
          ],
          "text": "prepend c_mod_a"
        }
      },
      {
        "box": {
          "id": "obj-615",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            4280.0,
            165.0,
            22.0
          ],
          "text": "prepend c_mod_b"
        }
      },
      {
        "box": {
          "id": "obj-616",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            4280.0,
            165.0,
            22.0
          ],
          "text": "prepend c_fm_ab"
        }
      },
      {
        "box": {
          "id": "obj-617",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            4280.0,
            165.0,
            22.0
          ],
          "text": "prepend c_fm_ba"
        }
      },
      {
        "box": {
          "id": "obj-618",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            4335.0,
            165.0,
            22.0
          ],
          "text": "prepend c_pm_ab"
        }
      },
      {
        "box": {
          "id": "obj-619",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            4335.0,
            165.0,
            22.0
          ],
          "text": "prepend c_pm_ba"
        }
      },
      {
        "box": {
          "id": "obj-620",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            4335.0,
            165.0,
            22.0
          ],
          "text": "prepend c_feedback"
        }
      },
      {
        "box": {
          "id": "obj-621",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            4335.0,
            165.0,
            22.0
          ],
          "text": "prepend c_index"
        }
      },
      {
        "box": {
          "id": "obj-622",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            4335.0,
            165.0,
            22.0
          ],
          "text": "prepend c_sync"
        }
      },
      {
        "box": {
          "id": "obj-623",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            4335.0,
            165.0,
            22.0
          ],
          "text": "prepend c_reset"
        }
      },
      {
        "box": {
          "id": "obj-624",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            4335.0,
            165.0,
            22.0
          ],
          "text": "prepend c_stereo"
        }
      },
      {
        "box": {
          "id": "obj-625",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            4390.0,
            165.0,
            22.0
          ],
          "text": "prepend c_attack"
        }
      },
      {
        "box": {
          "id": "obj-626",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            4390.0,
            165.0,
            22.0
          ],
          "text": "prepend c_decay"
        }
      },
      {
        "box": {
          "id": "obj-627",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            4390.0,
            165.0,
            22.0
          ],
          "text": "prepend c_sustain"
        }
      },
      {
        "box": {
          "id": "obj-628",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            4390.0,
            165.0,
            22.0
          ],
          "text": "prepend c_release"
        }
      },
      {
        "box": {
          "id": "obj-629",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            4390.0,
            165.0,
            22.0
          ],
          "text": "prepend c_mattack"
        }
      },
      {
        "box": {
          "id": "obj-630",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            4390.0,
            165.0,
            22.0
          ],
          "text": "prepend c_mdecay"
        }
      },
      {
        "box": {
          "id": "obj-631",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            4390.0,
            165.0,
            22.0
          ],
          "text": "prepend c_msustain"
        }
      },
      {
        "box": {
          "id": "obj-632",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            4445.0,
            165.0,
            22.0
          ],
          "text": "prepend c_mrelease"
        }
      },
      {
        "box": {
          "id": "obj-633",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            4445.0,
            165.0,
            22.0
          ],
          "text": "prepend c_env_fm"
        }
      },
      {
        "box": {
          "id": "obj-634",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            4445.0,
            165.0,
            22.0
          ],
          "text": "prepend c_env_fold"
        }
      },
      {
        "box": {
          "id": "obj-635",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            4445.0,
            165.0,
            22.0
          ],
          "text": "prepend c_lfo1_rate"
        }
      },
      {
        "box": {
          "id": "obj-636",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            4445.0,
            165.0,
            22.0
          ],
          "text": "prepend c_lfo2_rate"
        }
      },
      {
        "box": {
          "id": "obj-637",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            4445.0,
            165.0,
            22.0
          ],
          "text": "prepend c_lfo1_depth"
        }
      },
      {
        "box": {
          "id": "obj-638",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            4445.0,
            165.0,
            22.0
          ],
          "text": "prepend c_lfo2_depth"
        }
      },
      {
        "box": {
          "id": "obj-639",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            4500.0,
            165.0,
            22.0
          ],
          "text": "prepend c_lfo1_target"
        }
      },
      {
        "box": {
          "id": "obj-640",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            4500.0,
            165.0,
            22.0
          ],
          "text": "prepend c_lfo2_target"
        }
      },
      {
        "box": {
          "id": "obj-641",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            4500.0,
            165.0,
            22.0
          ],
          "text": "prepend mode"
        }
      },
      {
        "box": {
          "id": "obj-642",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            4500.0,
            165.0,
            22.0
          ],
          "text": "prepend pulse_rate"
        }
      },
      {
        "box": {
          "id": "obj-643",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            4500.0,
            165.0,
            22.0
          ],
          "text": "mtof"
        }
      },
      {
        "box": {
          "id": "obj-644",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            4500.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 5"
        }
      },
      {
        "box": {
          "id": "obj-645",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            1100.0,
            4500.0,
            165.0,
            22.0
          ],
          "text": "line~ 130.81278265",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-646",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            4555.0,
            165.0,
            22.0
          ],
          "text": "mtof~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-647",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            4555.0,
            165.0,
            22.0
          ],
          "text": "!-~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-648",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            4555.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-649",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            4555.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-650",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            4555.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-651",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            4555.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 5"
        }
      },
      {
        "box": {
          "id": "obj-652",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            1100.0,
            4555.0,
            165.0,
            22.0
          ],
          "text": "line~ 48.0",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-653",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            4610.0,
            165.0,
            22.0
          ],
          "text": "!-~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-654",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            4610.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-655",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            4610.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-656",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            4610.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-657",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            4610.0,
            165.0,
            22.0
          ],
          "text": "sig~ 0.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-658",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            4610.0,
            165.0,
            22.0
          ],
          "text": "!-~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-659",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            4610.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-660",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            4665.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-661",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            4665.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-662",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            4665.0,
            165.0,
            22.0
          ],
          "text": "click~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-663",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            4665.0,
            165.0,
            22.0
          ],
          "text": "!-~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-664",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            4665.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-665",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            4665.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-666",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            4665.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-667",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            4720.0,
            165.0,
            22.0
          ],
          "text": "sig~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-668",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            4720.0,
            165.0,
            22.0
          ],
          "text": "sig~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-669",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            4720.0,
            165.0,
            22.0
          ],
          "text": "!-~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-670",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            4720.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-671",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            4720.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-672",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            4720.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-673",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            4720.0,
            165.0,
            22.0
          ],
          "text": "!-~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-674",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            4775.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-675",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            4775.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-676",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            4775.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-677",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            560.0,
            4775.0,
            165.0,
            22.0
          ],
          "text": "notein",
          "outlettype": [
            "int",
            "int",
            "int"
          ]
        }
      },
      {
        "box": {
          "id": "obj-678",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            4775.0,
            165.0,
            22.0
          ],
          "text": "pack 0 0 1"
        }
      },
      {
        "box": {
          "id": "obj-679",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            4775.0,
            165.0,
            22.0
          ],
          "text": "prepend midi"
        }
      },
      {
        "box": {
          "id": "obj-680",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            4775.0,
            165.0,
            22.0
          ],
          "text": "prepend manual_gate"
        }
      },
      {
        "box": {
          "id": "obj-681",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            4830.0,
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
          "id": "obj-682",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            4830.0,
            165.0,
            22.0
          ],
          "text": "panic",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-683",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            4830.0,
            165.0,
            22.0
          ],
          "text": "capture_scene 0",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-684",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            4830.0,
            165.0,
            22.0
          ],
          "text": "capture_scene 1",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-685",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            4830.0,
            165.0,
            22.0
          ],
          "text": "0",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-686",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            4830.0,
            165.0,
            22.0
          ],
          "text": "prepend morph"
        }
      },
      {
        "box": {
          "id": "obj-687",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            4830.0,
            165.0,
            22.0
          ],
          "text": "prepend engine_changed"
        }
      },
      {
        "box": {
          "id": "obj-688",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            4885.0,
            165.0,
            22.0
          ],
          "text": "prepend mode_changed"
        }
      },
      {
        "box": {
          "id": "obj-689",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            4885.0,
            165.0,
            22.0
          ],
          "text": "prepend algorithm_changed"
        }
      },
      {
        "box": {
          "id": "obj-690",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            4885.0,
            165.0,
            22.0
          ],
          "text": "prepend ui_changed"
        }
      },
      {
        "box": {
          "id": "obj-691",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            4885.0,
            165.0,
            22.0
          ],
          "text": "prepend ui_changed"
        }
      },
      {
        "box": {
          "id": "obj-692",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            4885.0,
            165.0,
            22.0
          ],
          "text": "prepend ui_changed"
        }
      },
      {
        "box": {
          "id": "obj-693",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            4885.0,
            165.0,
            22.0
          ],
          "text": "prepend ui_changed"
        }
      },
      {
        "box": {
          "id": "obj-694",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            4885.0,
            165.0,
            22.0
          ],
          "text": "prepend ui_changed"
        }
      },
      {
        "box": {
          "id": "obj-695",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            4940.0,
            165.0,
            22.0
          ],
          "text": "prepend ui_changed"
        }
      },
      {
        "box": {
          "id": "obj-696",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            4940.0,
            165.0,
            22.0
          ],
          "text": "page 0",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-697",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            4940.0,
            165.0,
            22.0
          ],
          "text": "page 1",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-698",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            4940.0,
            165.0,
            22.0
          ],
          "text": "page 2",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-699",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            4940.0,
            165.0,
            22.0
          ],
          "text": "page 3",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-700",
          "maxclass": "newobj",
          "numinlets": 8,
          "numoutlets": 3,
          "patching_rect": [
            920.0,
            4940.0,
            165.0,
            22.0
          ],
          "text": "vb.mi.plts~ @engine 0",
          "outlettype": [
            "signal",
            "signal",
            ""
          ],
          "varname": "engine_a"
        }
      },
      {
        "box": {
          "id": "obj-701",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            4940.0,
            165.0,
            22.0
          ],
          "text": "prepend engine"
        }
      },
      {
        "box": {
          "id": "obj-702",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            4995.0,
            165.0,
            22.0
          ],
          "text": "prepend harmonics"
        }
      },
      {
        "box": {
          "id": "obj-703",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            4995.0,
            165.0,
            22.0
          ],
          "text": "prepend timbre"
        }
      },
      {
        "box": {
          "id": "obj-704",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            4995.0,
            165.0,
            22.0
          ],
          "text": "prepend morph"
        }
      },
      {
        "box": {
          "id": "obj-705",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            4995.0,
            165.0,
            22.0
          ],
          "text": "loadmess note 0."
        }
      },
      {
        "box": {
          "id": "obj-706",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            4995.0,
            165.0,
            22.0
          ],
          "text": "loadmess freq_mod 0."
        }
      },
      {
        "box": {
          "id": "obj-707",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            4995.0,
            165.0,
            22.0
          ],
          "text": "loadmess timbre_mod 1."
        }
      },
      {
        "box": {
          "id": "obj-708",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            4995.0,
            165.0,
            22.0
          ],
          "text": "loadmess morph_mod 1."
        }
      },
      {
        "box": {
          "id": "obj-709",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            5050.0,
            165.0,
            22.0
          ],
          "text": "loadmess lpg_colour 0.5"
        }
      },
      {
        "box": {
          "id": "obj-710",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            5050.0,
            165.0,
            22.0
          ],
          "text": "loadmess 1"
        }
      },
      {
        "box": {
          "id": "obj-711",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            5050.0,
            165.0,
            22.0
          ],
          "text": "loadmess 1"
        }
      },
      {
        "box": {
          "id": "obj-712",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            5050.0,
            165.0,
            22.0
          ],
          "text": "loadmess 0"
        }
      },
      {
        "box": {
          "id": "obj-713",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            5050.0,
            165.0,
            22.0
          ],
          "text": "prepend decay"
        }
      },
      {
        "box": {
          "id": "obj-714",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            5050.0,
            165.0,
            22.0
          ],
          "text": "pak 0 0"
        }
      },
      {
        "box": {
          "id": "obj-715",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1100.0,
            5050.0,
            165.0,
            22.0
          ],
          "text": "unpack i i",
          "outlettype": [
            "int",
            "int"
          ]
        }
      },
      {
        "box": {
          "id": "obj-716",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            5105.0,
            165.0,
            22.0
          ],
          "text": "expr ($i1 == 2) || (($i1 == 1) && ($i2 >= 11))"
        }
      },
      {
        "box": {
          "id": "obj-717",
          "maxclass": "newobj",
          "numinlets": 8,
          "numoutlets": 3,
          "patching_rect": [
            200.0,
            5105.0,
            165.0,
            22.0
          ],
          "text": "vb.mi.plts~ @engine 0",
          "outlettype": [
            "signal",
            "signal",
            ""
          ],
          "varname": "engine_b"
        }
      },
      {
        "box": {
          "id": "obj-718",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            5105.0,
            165.0,
            22.0
          ],
          "text": "prepend engine"
        }
      },
      {
        "box": {
          "id": "obj-719",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            5105.0,
            165.0,
            22.0
          ],
          "text": "prepend harmonics"
        }
      },
      {
        "box": {
          "id": "obj-720",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            5105.0,
            165.0,
            22.0
          ],
          "text": "prepend timbre"
        }
      },
      {
        "box": {
          "id": "obj-721",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            5105.0,
            165.0,
            22.0
          ],
          "text": "prepend morph"
        }
      },
      {
        "box": {
          "id": "obj-722",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            5105.0,
            165.0,
            22.0
          ],
          "text": "loadmess note 0."
        }
      },
      {
        "box": {
          "id": "obj-723",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            5160.0,
            165.0,
            22.0
          ],
          "text": "loadmess freq_mod 0."
        }
      },
      {
        "box": {
          "id": "obj-724",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            5160.0,
            165.0,
            22.0
          ],
          "text": "loadmess timbre_mod 1."
        }
      },
      {
        "box": {
          "id": "obj-725",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            5160.0,
            165.0,
            22.0
          ],
          "text": "loadmess morph_mod 1."
        }
      },
      {
        "box": {
          "id": "obj-726",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            5160.0,
            165.0,
            22.0
          ],
          "text": "loadmess lpg_colour 0.5"
        }
      },
      {
        "box": {
          "id": "obj-727",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            5160.0,
            165.0,
            22.0
          ],
          "text": "loadmess 1"
        }
      },
      {
        "box": {
          "id": "obj-728",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            5160.0,
            165.0,
            22.0
          ],
          "text": "loadmess 1"
        }
      },
      {
        "box": {
          "id": "obj-729",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            5160.0,
            165.0,
            22.0
          ],
          "text": "loadmess 0"
        }
      },
      {
        "box": {
          "id": "obj-730",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            5215.0,
            165.0,
            22.0
          ],
          "text": "prepend decay"
        }
      },
      {
        "box": {
          "id": "obj-731",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            5215.0,
            165.0,
            22.0
          ],
          "text": "pak 0 0"
        }
      },
      {
        "box": {
          "id": "obj-732",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            380.0,
            5215.0,
            165.0,
            22.0
          ],
          "text": "unpack i i",
          "outlettype": [
            "int",
            "int"
          ]
        }
      },
      {
        "box": {
          "id": "obj-733",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            5215.0,
            165.0,
            22.0
          ],
          "text": "expr ($i1 == 2) || (($i1 == 1) && ($i2 >= 11))"
        }
      },
      {
        "box": {
          "id": "obj-734",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            5215.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 5"
        }
      },
      {
        "box": {
          "id": "obj-735",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            920.0,
            5215.0,
            165.0,
            22.0
          ],
          "text": "line~ 7",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-736",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            5215.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 5"
        }
      },
      {
        "box": {
          "id": "obj-737",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            20.0,
            5270.0,
            165.0,
            22.0
          ],
          "text": "line~ 3",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-738",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            5270.0,
            165.0,
            22.0
          ],
          "text": "*~ 0.01",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-739",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            5270.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-740",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            5270.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-741",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            5270.0,
            165.0,
            22.0
          ],
          "text": ">~ 0.5",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-742",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            5270.0,
            165.0,
            22.0
          ],
          "text": "delta~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-743",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            5270.0,
            165.0,
            22.0
          ],
          "text": ">~ 0.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-744",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            5325.0,
            165.0,
            22.0
          ],
          "text": "== 2"
        }
      },
      {
        "box": {
          "id": "obj-745",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            5325.0,
            165.0,
            22.0
          ],
          "text": "*~ 0.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-746",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            5325.0,
            165.0,
            22.0
          ],
          "text": "gen~ legacy_trigger",
          "outlettype": [
            "signal"
          ],
          "varname": "legacy_trigger"
        }
      },
      {
        "box": {
          "id": "obj-747",
          "maxclass": "newobj",
          "numinlets": 6,
          "numoutlets": 2,
          "patching_rect": [
            560.0,
            5325.0,
            165.0,
            22.0
          ],
          "text": "vb.mi.wrps~",
          "outlettype": [
            "signal",
            "signal"
          ],
          "varname": "warps"
        }
      },
      {
        "box": {
          "id": "obj-748",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            5325.0,
            165.0,
            22.0
          ],
          "text": "loadmess osc_shape 0"
        }
      },
      {
        "box": {
          "id": "obj-749",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            5325.0,
            165.0,
            22.0
          ],
          "text": "loadmess level1 0.6"
        }
      },
      {
        "box": {
          "id": "obj-750",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            5325.0,
            165.0,
            22.0
          ],
          "text": "loadmess level2 0.6"
        }
      },
      {
        "box": {
          "id": "obj-751",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            5380.0,
            165.0,
            22.0
          ],
          "text": "loadmess easteregg 0"
        }
      },
      {
        "box": {
          "id": "obj-752",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            5380.0,
            165.0,
            22.0
          ],
          "text": "loadmess bypass 0"
        }
      },
      {
        "box": {
          "id": "obj-753",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            5380.0,
            165.0,
            22.0
          ],
          "text": "prepend algo"
        }
      },
      {
        "box": {
          "id": "obj-754",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            5380.0,
            165.0,
            22.0
          ],
          "text": "prepend timbre"
        }
      },
      {
        "box": {
          "id": "obj-755",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            5380.0,
            165.0,
            22.0
          ],
          "text": "prepend level1"
        }
      },
      {
        "box": {
          "id": "obj-756",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            5380.0,
            165.0,
            22.0
          ],
          "text": "prepend level2"
        }
      },
      {
        "box": {
          "id": "obj-757",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1100.0,
            5380.0,
            165.0,
            22.0
          ],
          "text": "sel 7",
          "outlettype": [
            "bang",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-758",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            5435.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 20"
        }
      },
      {
        "box": {
          "id": "obj-759",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            5435.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.1",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-760",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            5435.0,
            165.0,
            22.0
          ],
          "text": "cycle~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-761",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            5435.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 20"
        }
      },
      {
        "box": {
          "id": "obj-762",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            740.0,
            5435.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.0",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-763",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            5435.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-764",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            5435.0,
            165.0,
            22.0
          ],
          "text": "== 0"
        }
      },
      {
        "box": {
          "id": "obj-765",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            5490.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 20"
        }
      },
      {
        "box": {
          "id": "obj-766",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            5490.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.0",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-767",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            5490.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-768",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            5490.0,
            165.0,
            22.0
          ],
          "text": "expr ($i1 == 8) || ($i1 == 14)"
        }
      },
      {
        "box": {
          "id": "obj-769",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            5490.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 10"
        }
      },
      {
        "box": {
          "id": "obj-770",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            920.0,
            5490.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.0",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-771",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            5490.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-772",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            5545.0,
            165.0,
            22.0
          ],
          "text": "expr ($i1 == 8) || ($i1 == 14)"
        }
      },
      {
        "box": {
          "id": "obj-773",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            5545.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 10"
        }
      },
      {
        "box": {
          "id": "obj-774",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            380.0,
            5545.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.0",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-775",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            5545.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-776",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            5545.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-777",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            5545.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-778",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            5545.0,
            165.0,
            22.0
          ],
          "text": "== 1"
        }
      },
      {
        "box": {
          "id": "obj-779",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            5600.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 20"
        }
      },
      {
        "box": {
          "id": "obj-780",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            5600.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.0",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-781",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            5600.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-782",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            5600.0,
            165.0,
            22.0
          ],
          "text": "expr ($i1 == 9) || ($i1 == 15)"
        }
      },
      {
        "box": {
          "id": "obj-783",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            5600.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 10"
        }
      },
      {
        "box": {
          "id": "obj-784",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            920.0,
            5600.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.0",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-785",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            5600.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-786",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            5655.0,
            165.0,
            22.0
          ],
          "text": "expr ($i1 == 9) || ($i1 == 15)"
        }
      },
      {
        "box": {
          "id": "obj-787",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            5655.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 10"
        }
      },
      {
        "box": {
          "id": "obj-788",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            380.0,
            5655.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.0",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-789",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            5655.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-790",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            5655.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-791",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            5655.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-792",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            5655.0,
            165.0,
            22.0
          ],
          "text": "== 2"
        }
      },
      {
        "box": {
          "id": "obj-793",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            5710.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 20"
        }
      },
      {
        "box": {
          "id": "obj-794",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            5710.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.0",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-795",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            5710.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-796",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            5710.0,
            165.0,
            22.0
          ],
          "text": "expr ($i1 == 10) || ($i1 == 16)"
        }
      },
      {
        "box": {
          "id": "obj-797",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            5710.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 10"
        }
      },
      {
        "box": {
          "id": "obj-798",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            920.0,
            5710.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.0",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-799",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            5710.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-800",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            5765.0,
            165.0,
            22.0
          ],
          "text": "expr ($i1 == 10) || ($i1 == 16)"
        }
      },
      {
        "box": {
          "id": "obj-801",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            5765.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 10"
        }
      },
      {
        "box": {
          "id": "obj-802",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            380.0,
            5765.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.0",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-803",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            5765.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-804",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            5765.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-805",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            5765.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-806",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            5765.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 20"
        }
      },
      {
        "box": {
          "id": "obj-807",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            20.0,
            5820.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.1",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-808",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            5820.0,
            165.0,
            22.0
          ],
          "text": "cycle~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-809",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            5820.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 20"
        }
      },
      {
        "box": {
          "id": "obj-810",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            560.0,
            5820.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.0",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-811",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            5820.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-812",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            5820.0,
            165.0,
            22.0
          ],
          "text": "== 0"
        }
      },
      {
        "box": {
          "id": "obj-813",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            5820.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 20"
        }
      },
      {
        "box": {
          "id": "obj-814",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            20.0,
            5875.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.0",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-815",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            5875.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-816",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            5875.0,
            165.0,
            22.0
          ],
          "text": "expr ($i1 == 11) || ($i1 == 14)"
        }
      },
      {
        "box": {
          "id": "obj-817",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            5875.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 10"
        }
      },
      {
        "box": {
          "id": "obj-818",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            740.0,
            5875.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.0",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-819",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            5875.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-820",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            5875.0,
            165.0,
            22.0
          ],
          "text": "expr ($i1 == 11) || ($i1 == 14)"
        }
      },
      {
        "box": {
          "id": "obj-821",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            5930.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 10"
        }
      },
      {
        "box": {
          "id": "obj-822",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            5930.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.0",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-823",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            5930.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-824",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            5930.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-825",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            5930.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-826",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            5930.0,
            165.0,
            22.0
          ],
          "text": "== 1"
        }
      },
      {
        "box": {
          "id": "obj-827",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            5930.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 20"
        }
      },
      {
        "box": {
          "id": "obj-828",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            20.0,
            5985.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.0",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-829",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            5985.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-830",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            5985.0,
            165.0,
            22.0
          ],
          "text": "expr ($i1 == 12) || ($i1 == 15)"
        }
      },
      {
        "box": {
          "id": "obj-831",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            5985.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 10"
        }
      },
      {
        "box": {
          "id": "obj-832",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            740.0,
            5985.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.0",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-833",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            5985.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-834",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            5985.0,
            165.0,
            22.0
          ],
          "text": "expr ($i1 == 12) || ($i1 == 15)"
        }
      },
      {
        "box": {
          "id": "obj-835",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            6040.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 10"
        }
      },
      {
        "box": {
          "id": "obj-836",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            6040.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.0",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-837",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            6040.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-838",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            6040.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-839",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            6040.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-840",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            6040.0,
            165.0,
            22.0
          ],
          "text": "== 2"
        }
      },
      {
        "box": {
          "id": "obj-841",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            6040.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 20"
        }
      },
      {
        "box": {
          "id": "obj-842",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            20.0,
            6095.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.0",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-843",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            6095.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-844",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            6095.0,
            165.0,
            22.0
          ],
          "text": "expr ($i1 == 13) || ($i1 == 16)"
        }
      },
      {
        "box": {
          "id": "obj-845",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            6095.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 10"
        }
      },
      {
        "box": {
          "id": "obj-846",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            740.0,
            6095.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.0",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-847",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            6095.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-848",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            6095.0,
            165.0,
            22.0
          ],
          "text": "expr ($i1 == 13) || ($i1 == 16)"
        }
      },
      {
        "box": {
          "id": "obj-849",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            6150.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 10"
        }
      },
      {
        "box": {
          "id": "obj-850",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            6150.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.0",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-851",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            6150.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-852",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            6150.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-853",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            6150.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-854",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            6150.0,
            165.0,
            22.0
          ],
          "text": "*~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-855",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            6150.0,
            165.0,
            22.0
          ],
          "text": "*~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-856",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            6205.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 20"
        }
      },
      {
        "box": {
          "id": "obj-857",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            6205.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.0",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-858",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            6205.0,
            165.0,
            22.0
          ],
          "text": "!-~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-859",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            6205.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-860",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            6205.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-861",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            6205.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-862",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            6205.0,
            165.0,
            22.0
          ],
          "text": "*~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-863",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            6260.0,
            165.0,
            22.0
          ],
          "text": "*~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-864",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            6260.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 20"
        }
      },
      {
        "box": {
          "id": "obj-865",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            380.0,
            6260.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.0",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-866",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            6260.0,
            165.0,
            22.0
          ],
          "text": "!-~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-867",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            6260.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-868",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            6260.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-869",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            6260.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-870",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            6315.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 20"
        }
      },
      {
        "box": {
          "id": "obj-871",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            6315.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.5",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-872",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            6315.0,
            165.0,
            22.0
          ],
          "text": "!-~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-873",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            6315.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-874",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            6315.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-875",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            6315.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 20"
        }
      },
      {
        "box": {
          "id": "obj-876",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            1100.0,
            6315.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.55",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-877",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            6370.0,
            165.0,
            22.0
          ],
          "text": "+~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-878",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            6370.0,
            165.0,
            22.0
          ],
          "text": "*~ 0.5",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-879",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            6370.0,
            165.0,
            22.0
          ],
          "text": "clip~ 0. 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-880",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            6370.0,
            165.0,
            22.0
          ],
          "text": "sqrt~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-881",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            6370.0,
            165.0,
            22.0
          ],
          "text": "!-~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-882",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            6370.0,
            165.0,
            22.0
          ],
          "text": "*~ 0.5",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-883",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            6370.0,
            165.0,
            22.0
          ],
          "text": "clip~ 0. 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-884",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            6425.0,
            165.0,
            22.0
          ],
          "text": "sqrt~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-885",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            6425.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-886",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            6425.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-887",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            6425.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-888",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            6425.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-889",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            6425.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-890",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            6425.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-891",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            6480.0,
            165.0,
            22.0
          ],
          "text": "delay~ 128 59",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-892",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            6480.0,
            165.0,
            22.0
          ],
          "text": "delay~ 128 59",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-893",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            6480.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 20"
        }
      },
      {
        "box": {
          "id": "obj-894",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            560.0,
            6480.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.65",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-895",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            6480.0,
            165.0,
            22.0
          ],
          "text": "*~ 0.70710678",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-896",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            6480.0,
            165.0,
            22.0
          ],
          "text": "!-~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-897",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            6480.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-898",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            6535.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-899",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            6535.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-900",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            6535.0,
            165.0,
            22.0
          ],
          "text": "!-~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-901",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            6535.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-902",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            6535.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-903",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            6535.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-904",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            6535.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-905",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            6590.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-906",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            6590.0,
            165.0,
            22.0
          ],
          "text": "== 1"
        }
      },
      {
        "box": {
          "id": "obj-907",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            6590.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 25"
        }
      },
      {
        "box": {
          "id": "obj-908",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            560.0,
            6590.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.0",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-909",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            6590.0,
            165.0,
            22.0
          ],
          "text": "!-~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-910",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            6590.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-911",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            6590.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-912",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            6645.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-913",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            6645.0,
            165.0,
            22.0
          ],
          "text": "!-~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-914",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            6645.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-915",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            6645.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-916",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            6645.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-917",
          "maxclass": "newobj",
          "numinlets": 4,
          "numoutlets": 6,
          "patching_rect": [
            920.0,
            6645.0,
            165.0,
            22.0
          ],
          "text": "Expanded_Oscillators_v061 #0",
          "outlettype": [
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal"
          ],
          "varname": "expanded_engine"
        }
      },
      {
        "box": {
          "id": "obj-918",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            6645.0,
            165.0,
            22.0
          ],
          "text": "*~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-919",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            6700.0,
            165.0,
            22.0
          ],
          "text": "*~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-920",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            6700.0,
            165.0,
            22.0
          ],
          "text": "*~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-921",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            6700.0,
            165.0,
            22.0
          ],
          "text": "*~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-922",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            6700.0,
            165.0,
            22.0
          ],
          "text": "*~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-923",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            6700.0,
            165.0,
            22.0
          ],
          "text": "*~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-924",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            920.0,
            6700.0,
            165.0,
            22.0
          ],
          "text": "s #0-expanded-params"
        }
      },
      {
        "box": {
          "id": "obj-925",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            6700.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_model"
        }
      },
      {
        "box": {
          "id": "obj-926",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            6755.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_semitones"
        }
      },
      {
        "box": {
          "id": "obj-927",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            6755.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_cents"
        }
      },
      {
        "box": {
          "id": "obj-928",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            6755.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_level"
        }
      },
      {
        "box": {
          "id": "obj-929",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            6755.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_pan"
        }
      },
      {
        "box": {
          "id": "obj-930",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            6755.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_fold"
        }
      },
      {
        "box": {
          "id": "obj-931",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            6755.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_bias"
        }
      },
      {
        "box": {
          "id": "obj-932",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            6755.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_wave"
        }
      },
      {
        "box": {
          "id": "obj-933",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            6810.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_pw"
        }
      },
      {
        "box": {
          "id": "obj-934",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            6810.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_position"
        }
      },
      {
        "box": {
          "id": "obj-935",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            6810.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_navigation"
        }
      },
      {
        "box": {
          "id": "obj-936",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            6810.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_row"
        }
      },
      {
        "box": {
          "id": "obj-937",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            6810.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_column"
        }
      },
      {
        "box": {
          "id": "obj-938",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            6810.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_interp"
        }
      },
      {
        "box": {
          "id": "obj-939",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            6810.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_partials"
        }
      },
      {
        "box": {
          "id": "obj-940",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            6865.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_stretch"
        }
      },
      {
        "box": {
          "id": "obj-941",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            6865.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_tilt"
        }
      },
      {
        "box": {
          "id": "obj-942",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            6865.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_odd_even"
        }
      },
      {
        "box": {
          "id": "obj-943",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            6865.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_voices"
        }
      },
      {
        "box": {
          "id": "obj-944",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            6865.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_ensemble_detune"
        }
      },
      {
        "box": {
          "id": "obj-945",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            6865.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_ensemble_spread"
        }
      },
      {
        "box": {
          "id": "obj-946",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            6865.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_ensemble_wave"
        }
      },
      {
        "box": {
          "id": "obj-947",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            6920.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_pd_bend"
        }
      },
      {
        "box": {
          "id": "obj-948",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            6920.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_pd_shape"
        }
      },
      {
        "box": {
          "id": "obj-949",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            6920.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_pd_resonance"
        }
      },
      {
        "box": {
          "id": "obj-950",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            6920.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_terrain_surface"
        }
      },
      {
        "box": {
          "id": "obj-951",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            6920.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_terrain_x"
        }
      },
      {
        "box": {
          "id": "obj-952",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            6920.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_terrain_y"
        }
      },
      {
        "box": {
          "id": "obj-953",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            6920.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_terrain_radius"
        }
      },
      {
        "box": {
          "id": "obj-954",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            6975.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_terrain_ratio"
        }
      },
      {
        "box": {
          "id": "obj-955",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            6975.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_terrain_warp"
        }
      },
      {
        "box": {
          "id": "obj-956",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            6975.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_scan_speed"
        }
      },
      {
        "box": {
          "id": "obj-957",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            6975.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_scan_tension"
        }
      },
      {
        "box": {
          "id": "obj-958",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            6975.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_scan_damping"
        }
      },
      {
        "box": {
          "id": "obj-959",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            6975.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_scan_strike"
        }
      },
      {
        "box": {
          "id": "obj-960",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            6975.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_scan_excite"
        }
      },
      {
        "box": {
          "id": "obj-961",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            7030.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_scan_input"
        }
      },
      {
        "box": {
          "id": "obj-962",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            7030.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_lfo_rate"
        }
      },
      {
        "box": {
          "id": "obj-963",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            7030.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_lfo_depth"
        }
      },
      {
        "box": {
          "id": "obj-964",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            7030.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_lfo_target"
        }
      },
      {
        "box": {
          "id": "obj-965",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            7030.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_model"
        }
      },
      {
        "box": {
          "id": "obj-966",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            7030.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_semitones"
        }
      },
      {
        "box": {
          "id": "obj-967",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            7030.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_cents"
        }
      },
      {
        "box": {
          "id": "obj-968",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            7085.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_level"
        }
      },
      {
        "box": {
          "id": "obj-969",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            7085.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_pan"
        }
      },
      {
        "box": {
          "id": "obj-970",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            7085.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_fold"
        }
      },
      {
        "box": {
          "id": "obj-971",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            7085.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_bias"
        }
      },
      {
        "box": {
          "id": "obj-972",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            7085.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_wave"
        }
      },
      {
        "box": {
          "id": "obj-973",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            7085.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_pw"
        }
      },
      {
        "box": {
          "id": "obj-974",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            7085.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_position"
        }
      },
      {
        "box": {
          "id": "obj-975",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            7140.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_navigation"
        }
      },
      {
        "box": {
          "id": "obj-976",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            7140.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_row"
        }
      },
      {
        "box": {
          "id": "obj-977",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            7140.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_column"
        }
      },
      {
        "box": {
          "id": "obj-978",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            7140.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_interp"
        }
      },
      {
        "box": {
          "id": "obj-979",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            7140.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_partials"
        }
      },
      {
        "box": {
          "id": "obj-980",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            7140.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_stretch"
        }
      },
      {
        "box": {
          "id": "obj-981",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            7140.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_tilt"
        }
      },
      {
        "box": {
          "id": "obj-982",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            7195.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_odd_even"
        }
      },
      {
        "box": {
          "id": "obj-983",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            7195.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_voices"
        }
      },
      {
        "box": {
          "id": "obj-984",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            7195.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_ensemble_detune"
        }
      },
      {
        "box": {
          "id": "obj-985",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            7195.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_ensemble_spread"
        }
      },
      {
        "box": {
          "id": "obj-986",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            7195.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_ensemble_wave"
        }
      },
      {
        "box": {
          "id": "obj-987",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            7195.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_pd_bend"
        }
      },
      {
        "box": {
          "id": "obj-988",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            7195.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_pd_shape"
        }
      },
      {
        "box": {
          "id": "obj-989",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            7250.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_pd_resonance"
        }
      },
      {
        "box": {
          "id": "obj-990",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            7250.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_terrain_surface"
        }
      },
      {
        "box": {
          "id": "obj-991",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            7250.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_terrain_x"
        }
      },
      {
        "box": {
          "id": "obj-992",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            7250.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_terrain_y"
        }
      },
      {
        "box": {
          "id": "obj-993",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            7250.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_terrain_radius"
        }
      },
      {
        "box": {
          "id": "obj-994",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            7250.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_terrain_ratio"
        }
      },
      {
        "box": {
          "id": "obj-995",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            7250.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_terrain_warp"
        }
      },
      {
        "box": {
          "id": "obj-996",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            7305.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_scan_speed"
        }
      },
      {
        "box": {
          "id": "obj-997",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            7305.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_scan_tension"
        }
      },
      {
        "box": {
          "id": "obj-998",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            7305.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_scan_damping"
        }
      },
      {
        "box": {
          "id": "obj-999",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            7305.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_scan_strike"
        }
      },
      {
        "box": {
          "id": "obj-1000",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            7305.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_scan_excite"
        }
      },
      {
        "box": {
          "id": "obj-1001",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            7305.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_scan_input"
        }
      },
      {
        "box": {
          "id": "obj-1002",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            7305.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_lfo_rate"
        }
      },
      {
        "box": {
          "id": "obj-1003",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            7360.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_lfo_depth"
        }
      },
      {
        "box": {
          "id": "obj-1004",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            7360.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_lfo_target"
        }
      },
      {
        "box": {
          "id": "obj-1005",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            7360.0,
            165.0,
            22.0
          ],
          "text": "prepend x_ratio"
        }
      },
      {
        "box": {
          "id": "obj-1006",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            7360.0,
            165.0,
            22.0
          ],
          "text": "prepend x_fm_ab"
        }
      },
      {
        "box": {
          "id": "obj-1007",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            7360.0,
            165.0,
            22.0
          ],
          "text": "prepend x_fm_ba"
        }
      },
      {
        "box": {
          "id": "obj-1008",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            7360.0,
            165.0,
            22.0
          ],
          "text": "prepend x_pm_ab"
        }
      },
      {
        "box": {
          "id": "obj-1009",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            7360.0,
            165.0,
            22.0
          ],
          "text": "prepend x_pm_ba"
        }
      },
      {
        "box": {
          "id": "obj-1010",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            7415.0,
            165.0,
            22.0
          ],
          "text": "prepend x_feedback"
        }
      },
      {
        "box": {
          "id": "obj-1011",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            7415.0,
            165.0,
            22.0
          ],
          "text": "prepend x_index"
        }
      },
      {
        "box": {
          "id": "obj-1012",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            7415.0,
            165.0,
            22.0
          ],
          "text": "prepend x_sync"
        }
      },
      {
        "box": {
          "id": "obj-1013",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            7415.0,
            165.0,
            22.0
          ],
          "text": "prepend x_reset"
        }
      },
      {
        "box": {
          "id": "obj-1014",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            7415.0,
            165.0,
            22.0
          ],
          "text": "prepend x_g1_target"
        }
      },
      {
        "box": {
          "id": "obj-1015",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            7415.0,
            165.0,
            22.0
          ],
          "text": "prepend x_g2_target"
        }
      },
      {
        "box": {
          "id": "obj-1016",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            7415.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_analysis_hz"
        }
      },
      {
        "box": {
          "id": "obj-1017",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            7470.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_spectral_mode"
        }
      },
      {
        "box": {
          "id": "obj-1018",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            7470.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_spectral_time"
        }
      },
      {
        "box": {
          "id": "obj-1019",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            7470.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_spectral_scan"
        }
      },
      {
        "box": {
          "id": "obj-1020",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            7470.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_spectral_store"
        }
      },
      {
        "box": {
          "id": "obj-1021",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            7470.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_spectral_tilt"
        }
      },
      {
        "box": {
          "id": "obj-1022",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            7470.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_spectral_blur"
        }
      },
      {
        "box": {
          "id": "obj-1023",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            7470.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_spectral_shift"
        }
      },
      {
        "box": {
          "id": "obj-1024",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            7525.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_grain_position"
        }
      },
      {
        "box": {
          "id": "obj-1025",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            7525.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_grain_ms"
        }
      },
      {
        "box": {
          "id": "obj-1026",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            7525.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_grain_density"
        }
      },
      {
        "box": {
          "id": "obj-1027",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            7525.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_grain_pitch"
        }
      },
      {
        "box": {
          "id": "obj-1028",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            7525.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_grain_root"
        }
      },
      {
        "box": {
          "id": "obj-1029",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            7525.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_grain_reverse"
        }
      },
      {
        "box": {
          "id": "obj-1030",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            7525.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_grain_jitter"
        }
      },
      {
        "box": {
          "id": "obj-1031",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            7580.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_grain_pitchrand"
        }
      },
      {
        "box": {
          "id": "obj-1032",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            7580.0,
            165.0,
            22.0
          ],
          "text": "prepend x_a_grain_width"
        }
      },
      {
        "box": {
          "id": "obj-1033",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            7580.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_analysis_hz"
        }
      },
      {
        "box": {
          "id": "obj-1034",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            7580.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_spectral_mode"
        }
      },
      {
        "box": {
          "id": "obj-1035",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            7580.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_spectral_time"
        }
      },
      {
        "box": {
          "id": "obj-1036",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            7580.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_spectral_scan"
        }
      },
      {
        "box": {
          "id": "obj-1037",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            7580.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_spectral_store"
        }
      },
      {
        "box": {
          "id": "obj-1038",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            7635.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_spectral_tilt"
        }
      },
      {
        "box": {
          "id": "obj-1039",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            7635.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_spectral_blur"
        }
      },
      {
        "box": {
          "id": "obj-1040",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            7635.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_spectral_shift"
        }
      },
      {
        "box": {
          "id": "obj-1041",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            7635.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_grain_position"
        }
      },
      {
        "box": {
          "id": "obj-1042",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            7635.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_grain_ms"
        }
      },
      {
        "box": {
          "id": "obj-1043",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            7635.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_grain_density"
        }
      },
      {
        "box": {
          "id": "obj-1044",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            7635.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_grain_pitch"
        }
      },
      {
        "box": {
          "id": "obj-1045",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            7690.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_grain_root"
        }
      },
      {
        "box": {
          "id": "obj-1046",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            7690.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_grain_reverse"
        }
      },
      {
        "box": {
          "id": "obj-1047",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            7690.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_grain_jitter"
        }
      },
      {
        "box": {
          "id": "obj-1048",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            7690.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_grain_pitchrand"
        }
      },
      {
        "box": {
          "id": "obj-1049",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            7690.0,
            165.0,
            22.0
          ],
          "text": "prepend x_b_grain_width"
        }
      },
      {
        "box": {
          "id": "obj-1050",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            7690.0,
            165.0,
            22.0
          ],
          "text": "r #0-expanded-edit"
        }
      },
      {
        "box": {
          "id": "obj-1051",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            7690.0,
            165.0,
            22.0
          ],
          "text": "prepend expanded_edit"
        }
      },
      {
        "box": {
          "id": "obj-1052",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            7745.0,
            165.0,
            22.0
          ],
          "text": "r #0-expanded-host-command"
        }
      },
      {
        "box": {
          "id": "obj-1053",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            7745.0,
            165.0,
            22.0
          ],
          "text": "prepend expanded_command"
        }
      },
      {
        "box": {
          "id": "obj-1054",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            7745.0,
            165.0,
            22.0
          ],
          "text": "r #0-expanded-ui"
        }
      },
      {
        "box": {
          "id": "obj-1055",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            7745.0,
            165.0,
            22.0
          ],
          "text": "prepend material_param"
        }
      },
      {
        "box": {
          "id": "obj-1056",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            7745.0,
            165.0,
            22.0
          ],
          "text": "r #0-material-ready"
        }
      },
      {
        "box": {
          "id": "obj-1057",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            7745.0,
            165.0,
            22.0
          ],
          "text": "prepend materials_changed"
        }
      },
      {
        "box": {
          "id": "obj-1058",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            7745.0,
            165.0,
            22.0
          ],
          "text": "r #0-material-transport",
          "varname": "material_transport_receive"
        }
      },
      {
        "box": {
          "id": "obj-1059",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            7800.0,
            165.0,
            22.0
          ],
          "text": "r #0-expanded-mute"
        }
      },
      {
        "box": {
          "id": "obj-1060",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            7800.0,
            165.0,
            22.0
          ],
          "text": "prepend material_mute"
        }
      },
      {
        "box": {
          "id": "obj-1061",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            7800.0,
            165.0,
            22.0
          ],
          "text": "r #0-expanded-editor",
          "varname": "editor_request"
        }
      },
      {
        "box": {
          "id": "obj-1062",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            560.0,
            7800.0,
            165.0,
            22.0
          ],
          "text": "t b l",
          "outlettype": [
            "bang",
            "list"
          ],
          "varname": "editor_open_order"
        }
      },
      {
        "box": {
          "id": "obj-1063",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            740.0,
            7800.0,
            165.0,
            22.0
          ],
          "text": "s #0-expanded-editor-command"
        }
      },
      {
        "box": {
          "id": "obj-1064",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            7800.0,
            165.0,
            22.0
          ],
          "text": "prepend open_editor"
        }
      },
      {
        "box": {
          "id": "obj-1065",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            7800.0,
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
          "id": "obj-1066",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            7855.0,
            165.0,
            22.0
          ],
          "text": "pcontrol"
        }
      },
      {
        "box": {
          "id": "obj-1067",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            7855.0,
            165.0,
            22.0
          ],
          "text": "== 2"
        }
      },
      {
        "box": {
          "id": "obj-1068",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            7855.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 25"
        }
      },
      {
        "box": {
          "id": "obj-1069",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            560.0,
            7855.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.0",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1070",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            7855.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1071",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            7855.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1072",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            7855.0,
            165.0,
            22.0
          ],
          "text": "!-~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1073",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            7910.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1074",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            7910.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1075",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            7910.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1076",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            7910.0,
            165.0,
            22.0
          ],
          "text": "!-~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1077",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            7910.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1078",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            7910.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1079",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            7910.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1080",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            7965.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1081",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            7965.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1082",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            7965.0,
            165.0,
            22.0
          ],
          "text": "dbtoa"
        }
      },
      {
        "box": {
          "id": "obj-1083",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            7965.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 30"
        }
      },
      {
        "box": {
          "id": "obj-1084",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            740.0,
            7965.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.12589254",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1085",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            7965.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 35"
        }
      },
      {
        "box": {
          "id": "obj-1086",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            1100.0,
            7965.0,
            165.0,
            22.0
          ],
          "text": "line~ 0.0",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1087",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            8020.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 15"
        }
      },
      {
        "box": {
          "id": "obj-1088",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            8020.0,
            165.0,
            22.0
          ],
          "text": "line~ 1.0",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1089",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            8020.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1090",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            8020.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1091",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            8020.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1092",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            8020.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1093",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            8020.0,
            165.0,
            22.0
          ],
          "text": "clip~ -0.98 0.98",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1094",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            8075.0,
            165.0,
            22.0
          ],
          "text": "clip~ -0.98 0.98",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1095",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 0,
          "patching_rect": [
            200.0,
            8075.0,
            165.0,
            22.0
          ],
          "text": "dac~ 1 2",
          "varname": "audio_out"
        }
      },
      {
        "box": {
          "id": "obj-1096",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            380.0,
            8075.0,
            165.0,
            22.0
          ],
          "text": "sel 1",
          "outlettype": [
            "bang",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-1097",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            8075.0,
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
          "id": "obj-1098",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            8075.0,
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
          "id": "obj-1099",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            8075.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1100",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            8075.0,
            165.0,
            22.0
          ],
          "text": "*~ 0.5",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1101",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            8130.0,
            165.0,
            22.0
          ],
          "text": "!-~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1102",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            8130.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1103",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            8130.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1104",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            8130.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1105",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            8130.0,
            165.0,
            22.0
          ],
          "text": "!-~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1106",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            8130.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1107",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            8130.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1108",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            8185.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1109",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            8185.0,
            165.0,
            22.0
          ],
          "text": "!-~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1110",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            8185.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1111",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            8185.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1112",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            8185.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1113",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            8185.0,
            165.0,
            22.0
          ],
          "text": "!-~ 1.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1114",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            8185.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1115",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            8240.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1116",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            8240.0,
            165.0,
            22.0
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1117",
          "maxclass": "newobj",
          "numinlets": 8,
          "numoutlets": 0,
          "patching_rect": [
            380.0,
            8240.0,
            165.0,
            22.0
          ],
          "text": "Monitor #0",
          "varname": "monitor"
        }
      },
      {
        "box": {
          "id": "obj-1118",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            8240.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1119",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            8240.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1120",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            8240.0,
            165.0,
            22.0
          ],
          "text": "r #0-monitor-open"
        }
      },
      {
        "box": {
          "id": "obj-1121",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            8240.0,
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
          "id": "obj-1122",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            8295.0,
            165.0,
            22.0
          ],
          "text": "pcontrol"
        }
      },
      {
        "box": {
          "id": "obj-1123",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            8295.0,
            165.0,
            22.0
          ],
          "text": "snapshot~ 50",
          "outlettype": [
            "float"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1124",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            380.0,
            8295.0,
            165.0,
            22.0
          ],
          "text": "s #0-monitor-expected"
        }
      },
      {
        "box": {
          "id": "obj-1125",
          "maxclass": "newobj",
          "numinlets": 7,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            8295.0,
            165.0,
            22.0
          ],
          "text": "selector~ 6 1",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1126",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            8295.0,
            165.0,
            22.0
          ],
          "text": "+ 1"
        }
      },
      {
        "box": {
          "id": "obj-1127",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            8295.0,
            165.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1128",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            8295.0,
            165.0,
            22.0
          ],
          "text": "prepend factory"
        }
      },
      {
        "box": {
          "id": "obj-1129",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            20.0,
            8350.0,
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
          "id": "obj-1130",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            8350.0,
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
          "id": "obj-1131",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            8350.0,
            165.0,
            22.0
          ],
          "text": "prepend save_to"
        }
      },
      {
        "box": {
          "id": "obj-1132",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            8350.0,
            165.0,
            22.0
          ],
          "text": "prepend load_from"
        }
      },
      {
        "box": {
          "id": "obj-1133",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            8350.0,
            165.0,
            22.0
          ],
          "text": "prepend set"
        }
      },
      {
        "box": {
          "id": "obj-1134",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            8350.0,
            165.0,
            22.0
          ],
          "text": "loadbang"
        }
      },
      {
        "box": {
          "id": "obj-1135",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            8350.0,
            165.0,
            22.0
          ],
          "text": "deferlow"
        }
      },
      {
        "box": {
          "id": "obj-1136",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            8405.0,
            165.0,
            22.0
          ],
          "text": "delay 80"
        }
      },
      {
        "box": {
          "id": "obj-1137",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 5,
          "patching_rect": [
            200.0,
            8405.0,
            165.0,
            22.0
          ],
          "text": "t b b b b b",
          "outlettype": [
            "bang",
            "bang",
            "bang",
            "bang",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-1138",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            8405.0,
            165.0,
            22.0
          ],
          "text": "register_page 0 page0_obj-35 page0_obj-36 page0_obj-37 core_shared_panel page0_obj-39 page0_obj-40 page0_obj-41 page0_obj-42 c_wave_a c_mod_a c_pw_a c_fold_a c_bias_a c_sub_a c_level_a core_a_pw_note page0_obj-51 page0_obj-52 c_detune page0_obj-54 page0_obj-55 c_wave_b c_mod_b c_pw_b c_fold_b c_bias_b c_sub_b c_level_b c_ratio core_b_pw_note page0_obj-65 c_reset c_stereo page0_obj-68 page0_obj-69 page0_obj-70 c_sync c_fm_ab c_fm_ba c_index c_pm_ab c_pm_ba c_feedback core_scope_note",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-1139",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            8405.0,
            165.0,
            22.0
          ],
          "text": "register_page 1 page1_obj-79 page1_obj-80 page1_obj-81 page1_obj-82 core_motion_note c_mattack c_mdecay c_msustain c_mrelease c_env_fm c_env_fold page1_obj-90 page1_obj-91 page1_obj-92 page1_obj-93 c_lfo1_rate c_lfo1_depth page1_obj-96 c_lfo1_target page1_obj-98 page1_obj-99 page1_obj-100 c_lfo2_rate c_lfo2_depth page1_obj-103 c_lfo2_target page1_obj-105",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-1140",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            8405.0,
            165.0,
            22.0
          ],
          "text": "register_page 2 page2_obj-106 page2_obj-107 page2_obj-108 page2_obj-109 page2_obj-110 plaits_shared_panel page2_obj-112 page2_obj-113 a_model a_harmonics_label a_harmonics a_timbre_label a_timbre a_morph_label a_morph a_aux a_aux_note page2_obj-123 page2_obj-124 page2_obj-125 interval detune b_model b_harmonics_label b_harmonics b_timbre_label b_timbre b_morph_label b_morph b_aux b_aux_note page2_obj-137 shape_anchor page2_obj-139 algorithm shape_timbre wet drive_a drive_b page2_obj-145 page2_obj-146 a_rate a_depth page2_obj-149 a_target page2_obj-151 b_rate b_depth page2_obj-154 b_target page2_obj-156 plaits_decay_note balance width decay",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-1141",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            8405.0,
            165.0,
            22.0
          ],
          "text": "register_page 3 expanded_performance",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-1142",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            8405.0,
            165.0,
            22.0
          ],
          "text": "init 10",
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
            "obj-4",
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
            "obj-303",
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
            "obj-303",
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
            "obj-307",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-307",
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
            "obj-17",
            0
          ],
          "destination": [
            "obj-308",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-308",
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
            "obj-19",
            0
          ],
          "destination": [
            "obj-309",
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
            "obj-303",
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
            "obj-310",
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
            "obj-303",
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
            "obj-311",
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
            "obj-303",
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
            "obj-312",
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
            "obj-303",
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
            "obj-303",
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
            "obj-303",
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
            "obj-303",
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
            "obj-303",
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
            "obj-317",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-317",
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
            "obj-56",
            0
          ],
          "destination": [
            "obj-318",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-318",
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
            "obj-57",
            0
          ],
          "destination": [
            "obj-319",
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
            "obj-303",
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
            "obj-320",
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
            "obj-303",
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
            "obj-321",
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
            "obj-303",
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
            "obj-322",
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
            "obj-303",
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
            "obj-303",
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
            "obj-303",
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
            "obj-303",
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
            "obj-303",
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
            "obj-327",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-327",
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
            "obj-71",
            0
          ],
          "destination": [
            "obj-328",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-328",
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
            "obj-72",
            0
          ],
          "destination": [
            "obj-329",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-329",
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
            "obj-73",
            0
          ],
          "destination": [
            "obj-330",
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
            "obj-303",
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
            "obj-331",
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
            "obj-303",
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
            "obj-332",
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
            "obj-303",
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
            "obj-333",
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
            "obj-303",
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
            "obj-334",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-334",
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
            "obj-84",
            0
          ],
          "destination": [
            "obj-335",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-335",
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
            "obj-85",
            0
          ],
          "destination": [
            "obj-336",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-336",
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
            "obj-86",
            0
          ],
          "destination": [
            "obj-337",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-337",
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
            "obj-87",
            0
          ],
          "destination": [
            "obj-338",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-338",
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
            "obj-88",
            0
          ],
          "destination": [
            "obj-339",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-339",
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
            "obj-89",
            0
          ],
          "destination": [
            "obj-340",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-340",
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
            "obj-94",
            0
          ],
          "destination": [
            "obj-341",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-341",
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
            "obj-95",
            0
          ],
          "destination": [
            "obj-342",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-342",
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
            "obj-97",
            0
          ],
          "destination": [
            "obj-343",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-343",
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
            "obj-101",
            0
          ],
          "destination": [
            "obj-344",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-344",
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
            "obj-102",
            0
          ],
          "destination": [
            "obj-345",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-345",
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
            "obj-104",
            0
          ],
          "destination": [
            "obj-346",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-346",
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
            "obj-114",
            0
          ],
          "destination": [
            "obj-347",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-347",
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
            "obj-116",
            0
          ],
          "destination": [
            "obj-348",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-348",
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
            "obj-118",
            0
          ],
          "destination": [
            "obj-349",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-349",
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
            "obj-120",
            0
          ],
          "destination": [
            "obj-350",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-350",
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
            "obj-121",
            0
          ],
          "destination": [
            "obj-351",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-351",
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
            "obj-126",
            0
          ],
          "destination": [
            "obj-352",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-352",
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
            "obj-127",
            0
          ],
          "destination": [
            "obj-353",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-353",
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
            "obj-128",
            0
          ],
          "destination": [
            "obj-354",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-354",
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
            "obj-130",
            0
          ],
          "destination": [
            "obj-355",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-355",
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
            "obj-132",
            0
          ],
          "destination": [
            "obj-356",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-356",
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
            "obj-134",
            0
          ],
          "destination": [
            "obj-357",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-357",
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
            "obj-135",
            0
          ],
          "destination": [
            "obj-358",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-358",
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
            "obj-140",
            0
          ],
          "destination": [
            "obj-359",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-359",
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
            "obj-141",
            0
          ],
          "destination": [
            "obj-360",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-360",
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
            "obj-142",
            0
          ],
          "destination": [
            "obj-361",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-361",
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
            "obj-143",
            0
          ],
          "destination": [
            "obj-362",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-362",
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
            "obj-144",
            0
          ],
          "destination": [
            "obj-363",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-363",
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
            "obj-147",
            0
          ],
          "destination": [
            "obj-364",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-364",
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
            "obj-148",
            0
          ],
          "destination": [
            "obj-365",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-365",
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
            "obj-150",
            0
          ],
          "destination": [
            "obj-366",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-366",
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
            "obj-152",
            0
          ],
          "destination": [
            "obj-367",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-367",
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
            "obj-153",
            0
          ],
          "destination": [
            "obj-368",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-368",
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
            "obj-155",
            0
          ],
          "destination": [
            "obj-369",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-369",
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
            "obj-158",
            0
          ],
          "destination": [
            "obj-370",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-370",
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
            "obj-159",
            0
          ],
          "destination": [
            "obj-371",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-371",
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
            "obj-160",
            0
          ],
          "destination": [
            "obj-372",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-372",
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
            "obj-162",
            0
          ],
          "destination": [
            "obj-373",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-373",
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
            "obj-163",
            0
          ],
          "destination": [
            "obj-374",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-374",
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
            "obj-164",
            0
          ],
          "destination": [
            "obj-375",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-375",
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
            "obj-165",
            0
          ],
          "destination": [
            "obj-376",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-376",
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
            "obj-166",
            0
          ],
          "destination": [
            "obj-377",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-377",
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
            "obj-167",
            0
          ],
          "destination": [
            "obj-378",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-378",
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
            "obj-168",
            0
          ],
          "destination": [
            "obj-379",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-379",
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
            "obj-169",
            0
          ],
          "destination": [
            "obj-380",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-380",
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
            "obj-170",
            0
          ],
          "destination": [
            "obj-381",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-381",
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
            "obj-171",
            0
          ],
          "destination": [
            "obj-382",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-382",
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
            "obj-172",
            0
          ],
          "destination": [
            "obj-383",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-383",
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
            "obj-173",
            0
          ],
          "destination": [
            "obj-384",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-384",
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
            "obj-174",
            0
          ],
          "destination": [
            "obj-385",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-385",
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
            "obj-175",
            0
          ],
          "destination": [
            "obj-386",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-386",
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
            "obj-176",
            0
          ],
          "destination": [
            "obj-387",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-387",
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
            "obj-177",
            0
          ],
          "destination": [
            "obj-388",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-388",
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
            "obj-178",
            0
          ],
          "destination": [
            "obj-389",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-389",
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
            "obj-179",
            0
          ],
          "destination": [
            "obj-390",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-390",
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
            "obj-180",
            0
          ],
          "destination": [
            "obj-391",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-391",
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
            "obj-181",
            0
          ],
          "destination": [
            "obj-392",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-392",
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
            "obj-182",
            0
          ],
          "destination": [
            "obj-393",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-393",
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
            "obj-183",
            0
          ],
          "destination": [
            "obj-394",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-394",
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
            "obj-184",
            0
          ],
          "destination": [
            "obj-395",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-395",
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
            "obj-185",
            0
          ],
          "destination": [
            "obj-396",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-396",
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
            "obj-186",
            0
          ],
          "destination": [
            "obj-397",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-397",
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
            "obj-187",
            0
          ],
          "destination": [
            "obj-398",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-398",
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
            "obj-188",
            0
          ],
          "destination": [
            "obj-399",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-399",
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
            "obj-189",
            0
          ],
          "destination": [
            "obj-400",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-400",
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
            "obj-190",
            0
          ],
          "destination": [
            "obj-401",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-401",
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
            "obj-191",
            0
          ],
          "destination": [
            "obj-402",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-402",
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
            "obj-192",
            0
          ],
          "destination": [
            "obj-403",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-403",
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
            "obj-193",
            0
          ],
          "destination": [
            "obj-404",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-404",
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
            "obj-194",
            0
          ],
          "destination": [
            "obj-405",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-405",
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
            "obj-195",
            0
          ],
          "destination": [
            "obj-406",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-406",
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
            "obj-196",
            0
          ],
          "destination": [
            "obj-407",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-407",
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
            "obj-197",
            0
          ],
          "destination": [
            "obj-408",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-408",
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
            "obj-198",
            0
          ],
          "destination": [
            "obj-409",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-409",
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
            "obj-199",
            0
          ],
          "destination": [
            "obj-410",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-410",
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
            "obj-200",
            0
          ],
          "destination": [
            "obj-411",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-411",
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
            "obj-201",
            0
          ],
          "destination": [
            "obj-412",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-412",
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
            "obj-202",
            0
          ],
          "destination": [
            "obj-413",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-413",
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
            "obj-203",
            0
          ],
          "destination": [
            "obj-414",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-414",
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
            "obj-204",
            0
          ],
          "destination": [
            "obj-415",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-415",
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
            "obj-205",
            0
          ],
          "destination": [
            "obj-416",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-416",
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
            "obj-206",
            0
          ],
          "destination": [
            "obj-417",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-417",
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
            "obj-207",
            0
          ],
          "destination": [
            "obj-418",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-418",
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
            "obj-208",
            0
          ],
          "destination": [
            "obj-419",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-419",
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
            "obj-209",
            0
          ],
          "destination": [
            "obj-420",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-420",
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
            "obj-210",
            0
          ],
          "destination": [
            "obj-421",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-421",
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
            "obj-211",
            0
          ],
          "destination": [
            "obj-422",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-422",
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
            "obj-212",
            0
          ],
          "destination": [
            "obj-423",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-423",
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
            "obj-213",
            0
          ],
          "destination": [
            "obj-424",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-424",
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
            "obj-214",
            0
          ],
          "destination": [
            "obj-425",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-425",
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
            "obj-215",
            0
          ],
          "destination": [
            "obj-426",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-426",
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
            "obj-216",
            0
          ],
          "destination": [
            "obj-427",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-427",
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
            "obj-217",
            0
          ],
          "destination": [
            "obj-428",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-428",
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
            "obj-218",
            0
          ],
          "destination": [
            "obj-429",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-429",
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
            "obj-219",
            0
          ],
          "destination": [
            "obj-430",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-430",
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
            "obj-220",
            0
          ],
          "destination": [
            "obj-431",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-431",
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
            "obj-221",
            0
          ],
          "destination": [
            "obj-432",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-432",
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
            "obj-222",
            0
          ],
          "destination": [
            "obj-433",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-433",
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
            "obj-223",
            0
          ],
          "destination": [
            "obj-434",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-434",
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
            "obj-224",
            0
          ],
          "destination": [
            "obj-435",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-435",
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
            "obj-225",
            0
          ],
          "destination": [
            "obj-436",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-436",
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
            "obj-226",
            0
          ],
          "destination": [
            "obj-437",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-437",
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
            "obj-227",
            0
          ],
          "destination": [
            "obj-438",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-438",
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
            "obj-228",
            0
          ],
          "destination": [
            "obj-439",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-439",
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
            "obj-229",
            0
          ],
          "destination": [
            "obj-440",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-440",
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
            "obj-230",
            0
          ],
          "destination": [
            "obj-441",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-441",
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
            "obj-231",
            0
          ],
          "destination": [
            "obj-442",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-442",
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
            "obj-232",
            0
          ],
          "destination": [
            "obj-443",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-443",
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
            "obj-233",
            0
          ],
          "destination": [
            "obj-444",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-444",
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
            "obj-234",
            0
          ],
          "destination": [
            "obj-445",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-445",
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
            "obj-235",
            0
          ],
          "destination": [
            "obj-446",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-446",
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
            "obj-236",
            0
          ],
          "destination": [
            "obj-447",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-447",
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
            "obj-237",
            0
          ],
          "destination": [
            "obj-448",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-448",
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
            "obj-238",
            0
          ],
          "destination": [
            "obj-449",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-449",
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
            "obj-239",
            0
          ],
          "destination": [
            "obj-450",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-450",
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
            "obj-240",
            0
          ],
          "destination": [
            "obj-451",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-451",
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
            "obj-241",
            0
          ],
          "destination": [
            "obj-452",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-452",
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
            "obj-242",
            0
          ],
          "destination": [
            "obj-453",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-453",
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
            "obj-243",
            0
          ],
          "destination": [
            "obj-454",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-454",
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
            "obj-244",
            0
          ],
          "destination": [
            "obj-455",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-455",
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
            "obj-245",
            0
          ],
          "destination": [
            "obj-456",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-456",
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
            "obj-246",
            0
          ],
          "destination": [
            "obj-457",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-457",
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
            "obj-247",
            0
          ],
          "destination": [
            "obj-458",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-458",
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
            "obj-248",
            0
          ],
          "destination": [
            "obj-459",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-459",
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
            "obj-249",
            0
          ],
          "destination": [
            "obj-460",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-460",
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
            "obj-250",
            0
          ],
          "destination": [
            "obj-461",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-461",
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
            "obj-251",
            0
          ],
          "destination": [
            "obj-462",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-462",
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
            "obj-252",
            0
          ],
          "destination": [
            "obj-463",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-463",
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
            "obj-253",
            0
          ],
          "destination": [
            "obj-464",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-464",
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
            "obj-254",
            0
          ],
          "destination": [
            "obj-465",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-465",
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
            "obj-255",
            0
          ],
          "destination": [
            "obj-466",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-466",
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
            "obj-256",
            0
          ],
          "destination": [
            "obj-467",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-467",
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
            "obj-257",
            0
          ],
          "destination": [
            "obj-468",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-468",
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
            "obj-258",
            0
          ],
          "destination": [
            "obj-469",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-469",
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
            "obj-259",
            0
          ],
          "destination": [
            "obj-470",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-470",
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
            "obj-260",
            0
          ],
          "destination": [
            "obj-471",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-471",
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
            "obj-261",
            0
          ],
          "destination": [
            "obj-472",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-472",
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
            "obj-262",
            0
          ],
          "destination": [
            "obj-473",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-473",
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
            "obj-263",
            0
          ],
          "destination": [
            "obj-474",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-474",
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
            "obj-264",
            0
          ],
          "destination": [
            "obj-475",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-475",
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
            "obj-265",
            0
          ],
          "destination": [
            "obj-476",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-476",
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
            "obj-266",
            0
          ],
          "destination": [
            "obj-477",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-477",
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
            "obj-267",
            0
          ],
          "destination": [
            "obj-478",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-478",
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
            "obj-268",
            0
          ],
          "destination": [
            "obj-479",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-479",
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
            "obj-269",
            0
          ],
          "destination": [
            "obj-480",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-480",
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
            "obj-270",
            0
          ],
          "destination": [
            "obj-481",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-481",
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
            "obj-271",
            0
          ],
          "destination": [
            "obj-482",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-482",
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
            "obj-272",
            0
          ],
          "destination": [
            "obj-483",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-483",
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
            "obj-273",
            0
          ],
          "destination": [
            "obj-484",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-484",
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
            "obj-274",
            0
          ],
          "destination": [
            "obj-485",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-485",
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
            "obj-275",
            0
          ],
          "destination": [
            "obj-486",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-486",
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
            "obj-276",
            0
          ],
          "destination": [
            "obj-487",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-487",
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
            "obj-277",
            0
          ],
          "destination": [
            "obj-488",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-488",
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
            "obj-278",
            0
          ],
          "destination": [
            "obj-489",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-489",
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
            "obj-279",
            0
          ],
          "destination": [
            "obj-490",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-490",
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
            "obj-280",
            0
          ],
          "destination": [
            "obj-491",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-491",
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
            "obj-281",
            0
          ],
          "destination": [
            "obj-492",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-492",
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
            "obj-282",
            0
          ],
          "destination": [
            "obj-493",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-493",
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
            "obj-283",
            0
          ],
          "destination": [
            "obj-494",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-494",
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
            "obj-284",
            0
          ],
          "destination": [
            "obj-495",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-495",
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
            "obj-285",
            0
          ],
          "destination": [
            "obj-496",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-496",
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
            "obj-286",
            0
          ],
          "destination": [
            "obj-497",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-497",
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
            "obj-289",
            0
          ],
          "destination": [
            "obj-498",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-498",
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
            "obj-290",
            0
          ],
          "destination": [
            "obj-499",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-499",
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
            "obj-291",
            0
          ],
          "destination": [
            "obj-500",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-500",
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
            "obj-292",
            0
          ],
          "destination": [
            "obj-501",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-501",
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
            "obj-22",
            0
          ],
          "destination": [
            "obj-502",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-502",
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
            "obj-23",
            0
          ],
          "destination": [
            "obj-503",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-503",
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
            "obj-16",
            0
          ],
          "destination": [
            "obj-504",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-504",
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
            "obj-17",
            0
          ],
          "destination": [
            "obj-505",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-505",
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
            "obj-114",
            0
          ],
          "destination": [
            "obj-506",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-506",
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
            "obj-128",
            0
          ],
          "destination": [
            "obj-507",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-507",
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
            "obj-116",
            0
          ],
          "destination": [
            "obj-508",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-508",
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
            "obj-118",
            0
          ],
          "destination": [
            "obj-509",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-509",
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
            "obj-120",
            0
          ],
          "destination": [
            "obj-510",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-510",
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
            "obj-130",
            0
          ],
          "destination": [
            "obj-511",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-511",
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
            "obj-132",
            0
          ],
          "destination": [
            "obj-512",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-512",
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
            "obj-134",
            0
          ],
          "destination": [
            "obj-513",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-513",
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
            "obj-121",
            0
          ],
          "destination": [
            "obj-514",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-514",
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
            "obj-135",
            0
          ],
          "destination": [
            "obj-515",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-515",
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
            "obj-126",
            0
          ],
          "destination": [
            "obj-516",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-516",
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
            "obj-127",
            0
          ],
          "destination": [
            "obj-517",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-517",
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
            "obj-160",
            0
          ],
          "destination": [
            "obj-518",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-518",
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
            "obj-19",
            0
          ],
          "destination": [
            "obj-519",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-519",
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
            "obj-140",
            0
          ],
          "destination": [
            "obj-520",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-520",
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
            "obj-141",
            0
          ],
          "destination": [
            "obj-521",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-521",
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
            "obj-142",
            0
          ],
          "destination": [
            "obj-522",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-522",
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
            "obj-143",
            0
          ],
          "destination": [
            "obj-523",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-523",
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
            "obj-144",
            0
          ],
          "destination": [
            "obj-524",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-524",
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
            "obj-147",
            0
          ],
          "destination": [
            "obj-525",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-525",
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
            "obj-152",
            0
          ],
          "destination": [
            "obj-526",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-526",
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
            "obj-148",
            0
          ],
          "destination": [
            "obj-527",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-527",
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
            "obj-153",
            0
          ],
          "destination": [
            "obj-528",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-528",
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
            "obj-150",
            0
          ],
          "destination": [
            "obj-529",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-529",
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
            "obj-155",
            0
          ],
          "destination": [
            "obj-530",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-530",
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
            "obj-158",
            0
          ],
          "destination": [
            "obj-531",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-531",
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
            "obj-159",
            0
          ],
          "destination": [
            "obj-532",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-532",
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
            "obj-15",
            0
          ],
          "destination": [
            "obj-533",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-533",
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
            "obj-43",
            0
          ],
          "destination": [
            "obj-534",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-534",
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
            "obj-56",
            0
          ],
          "destination": [
            "obj-535",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-535",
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
            "obj-45",
            0
          ],
          "destination": [
            "obj-536",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-536",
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
            "obj-58",
            0
          ],
          "destination": [
            "obj-537",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-537",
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
            "obj-46",
            0
          ],
          "destination": [
            "obj-538",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-538",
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
            "obj-59",
            0
          ],
          "destination": [
            "obj-539",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-539",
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
            "obj-47",
            0
          ],
          "destination": [
            "obj-540",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-540",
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
            "obj-60",
            0
          ],
          "destination": [
            "obj-541",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-541",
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
            "obj-48",
            0
          ],
          "destination": [
            "obj-542",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-542",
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
            "obj-61",
            0
          ],
          "destination": [
            "obj-543",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-543",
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
            "obj-49",
            0
          ],
          "destination": [
            "obj-544",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-544",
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
            "obj-62",
            0
          ],
          "destination": [
            "obj-545",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-545",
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
            "obj-63",
            0
          ],
          "destination": [
            "obj-546",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-546",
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
            "obj-53",
            0
          ],
          "destination": [
            "obj-547",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-547",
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
            "obj-44",
            0
          ],
          "destination": [
            "obj-548",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-548",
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
            "obj-57",
            0
          ],
          "destination": [
            "obj-549",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-549",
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
            "obj-72",
            0
          ],
          "destination": [
            "obj-550",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-550",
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
            "obj-73",
            0
          ],
          "destination": [
            "obj-551",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-551",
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
            "obj-75",
            0
          ],
          "destination": [
            "obj-552",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-552",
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
            "obj-76",
            0
          ],
          "destination": [
            "obj-553",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-553",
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
            "obj-77",
            0
          ],
          "destination": [
            "obj-554",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-554",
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
            "obj-74",
            0
          ],
          "destination": [
            "obj-555",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-555",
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
            "obj-71",
            0
          ],
          "destination": [
            "obj-556",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-556",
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
            "obj-66",
            0
          ],
          "destination": [
            "obj-557",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-557",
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
            "obj-67",
            0
          ],
          "destination": [
            "obj-558",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-558",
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
            "obj-289",
            0
          ],
          "destination": [
            "obj-559",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-559",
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
            "obj-290",
            0
          ],
          "destination": [
            "obj-560",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-560",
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
            "obj-291",
            0
          ],
          "destination": [
            "obj-561",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-561",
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
            "obj-292",
            0
          ],
          "destination": [
            "obj-562",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-562",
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
            "obj-84",
            0
          ],
          "destination": [
            "obj-563",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-563",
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
            "obj-85",
            0
          ],
          "destination": [
            "obj-564",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-564",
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
            "obj-86",
            0
          ],
          "destination": [
            "obj-565",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-565",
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
            "obj-87",
            0
          ],
          "destination": [
            "obj-566",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-566",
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
            "obj-88",
            0
          ],
          "destination": [
            "obj-567",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-567",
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
            "obj-89",
            0
          ],
          "destination": [
            "obj-568",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-568",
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
            "obj-94",
            0
          ],
          "destination": [
            "obj-569",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-569",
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
            "obj-101",
            0
          ],
          "destination": [
            "obj-570",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-570",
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
            "obj-95",
            0
          ],
          "destination": [
            "obj-571",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-571",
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
            "obj-102",
            0
          ],
          "destination": [
            "obj-572",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-572",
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
            "obj-97",
            0
          ],
          "destination": [
            "obj-573",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-573",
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
            "obj-104",
            0
          ],
          "destination": [
            "obj-574",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-574",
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
            "obj-575",
            0
          ],
          "destination": [
            "obj-576",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-575",
            1
          ],
          "destination": [
            "obj-577",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-575",
            2
          ],
          "destination": [
            "obj-578",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-575",
            3
          ],
          "destination": [
            "obj-579",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-575",
            4
          ],
          "destination": [
            "obj-580",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-575",
            5
          ],
          "destination": [
            "obj-581",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-575",
            6
          ],
          "destination": [
            "obj-582",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-3",
            0
          ],
          "destination": [
            "obj-583",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-583",
            0
          ],
          "destination": [
            "obj-584",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-584",
            0
          ],
          "destination": [
            "obj-575",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-585",
            0
          ],
          "destination": [
            "obj-586",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-586",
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
            "obj-587",
            0
          ],
          "destination": [
            "obj-588",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-588",
            0
          ],
          "destination": [
            "obj-4",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-589",
            0
          ],
          "destination": [
            "obj-590",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-591",
            0
          ],
          "destination": [
            "obj-592",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-591",
            1
          ],
          "destination": [
            "obj-593",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-591",
            2
          ],
          "destination": [
            "obj-594",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-591",
            3
          ],
          "destination": [
            "obj-595",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-591",
            4
          ],
          "destination": [
            "obj-596",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-591",
            5
          ],
          "destination": [
            "obj-597",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-591",
            6
          ],
          "destination": [
            "obj-598",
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
            "obj-600",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-600",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-601",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-601",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-602",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-602",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-603",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-603",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-604",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-604",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-605",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-605",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-606",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-606",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-607",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-607",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-608",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-608",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-609",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-609",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-610",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-610",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-611",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-611",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-612",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-612",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-613",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-613",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-614",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-614",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-615",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-615",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-616",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-616",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-617",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-617",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-618",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-618",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-619",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-619",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-620",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-620",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-621",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-621",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-622",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-622",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-623",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-623",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-624",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-624",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-625",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-625",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-626",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-626",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-627",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-627",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-628",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-628",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-629",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-629",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-630",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-630",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-631",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-631",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-632",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-632",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-633",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-633",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-634",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-634",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-635",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-635",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-636",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-636",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-637",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-637",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-638",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-638",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-639",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-639",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-640",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-640",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-641",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-641",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-642",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-642",
            0
          ],
          "destination": [
            "obj-599",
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
            "obj-643",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-643",
            0
          ],
          "destination": [
            "obj-644",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-644",
            0
          ],
          "destination": [
            "obj-645",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-576",
            0
          ],
          "destination": [
            "obj-646",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-582",
            0
          ],
          "destination": [
            "obj-647",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-645",
            0
          ],
          "destination": [
            "obj-648",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-647",
            0
          ],
          "destination": [
            "obj-648",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-646",
            0
          ],
          "destination": [
            "obj-649",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-582",
            0
          ],
          "destination": [
            "obj-649",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-648",
            0
          ],
          "destination": [
            "obj-650",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-649",
            0
          ],
          "destination": [
            "obj-650",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-650",
            0
          ],
          "destination": [
            "obj-591",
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
            "obj-651",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-651",
            0
          ],
          "destination": [
            "obj-652",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-582",
            0
          ],
          "destination": [
            "obj-653",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-652",
            0
          ],
          "destination": [
            "obj-654",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-653",
            0
          ],
          "destination": [
            "obj-654",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-576",
            0
          ],
          "destination": [
            "obj-655",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-582",
            0
          ],
          "destination": [
            "obj-655",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-654",
            0
          ],
          "destination": [
            "obj-656",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-655",
            0
          ],
          "destination": [
            "obj-656",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-303",
            2
          ],
          "destination": [
            "obj-657",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-582",
            0
          ],
          "destination": [
            "obj-658",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-657",
            0
          ],
          "destination": [
            "obj-659",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-658",
            0
          ],
          "destination": [
            "obj-659",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-578",
            0
          ],
          "destination": [
            "obj-660",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-582",
            0
          ],
          "destination": [
            "obj-660",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-659",
            0
          ],
          "destination": [
            "obj-661",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-660",
            0
          ],
          "destination": [
            "obj-661",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-661",
            0
          ],
          "destination": [
            "obj-591",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-303",
            3
          ],
          "destination": [
            "obj-662",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-582",
            0
          ],
          "destination": [
            "obj-663",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-662",
            0
          ],
          "destination": [
            "obj-664",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-663",
            0
          ],
          "destination": [
            "obj-664",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-579",
            0
          ],
          "destination": [
            "obj-665",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-582",
            0
          ],
          "destination": [
            "obj-665",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-664",
            0
          ],
          "destination": [
            "obj-666",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-665",
            0
          ],
          "destination": [
            "obj-666",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-666",
            0
          ],
          "destination": [
            "obj-591",
            2
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-303",
            4
          ],
          "destination": [
            "obj-667",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-582",
            0
          ],
          "destination": [
            "obj-669",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-667",
            0
          ],
          "destination": [
            "obj-670",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-669",
            0
          ],
          "destination": [
            "obj-670",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-668",
            0
          ],
          "destination": [
            "obj-671",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-582",
            0
          ],
          "destination": [
            "obj-671",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-670",
            0
          ],
          "destination": [
            "obj-672",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-671",
            0
          ],
          "destination": [
            "obj-672",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-672",
            0
          ],
          "destination": [
            "obj-591",
            3
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-580",
            0
          ],
          "destination": [
            "obj-591",
            4
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-581",
            0
          ],
          "destination": [
            "obj-591",
            5
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-582",
            0
          ],
          "destination": [
            "obj-673",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-668",
            0
          ],
          "destination": [
            "obj-674",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-673",
            0
          ],
          "destination": [
            "obj-674",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-577",
            0
          ],
          "destination": [
            "obj-675",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-582",
            0
          ],
          "destination": [
            "obj-675",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-674",
            0
          ],
          "destination": [
            "obj-676",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-675",
            0
          ],
          "destination": [
            "obj-676",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-677",
            0
          ],
          "destination": [
            "obj-678",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-677",
            1
          ],
          "destination": [
            "obj-678",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-677",
            2
          ],
          "destination": [
            "obj-678",
            2
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-678",
            0
          ],
          "destination": [
            "obj-679",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-679",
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
            "obj-18",
            0
          ],
          "destination": [
            "obj-680",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-680",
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
            "obj-5",
            0
          ],
          "destination": [
            "obj-681",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-681",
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
            "obj-7",
            0
          ],
          "destination": [
            "obj-682",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-682",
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
            "obj-30",
            0
          ],
          "destination": [
            "obj-683",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-683",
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
            "obj-31",
            0
          ],
          "destination": [
            "obj-684",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-684",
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
            "obj-7",
            0
          ],
          "destination": [
            "obj-685",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-685",
            0
          ],
          "destination": [
            "obj-4",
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
            "obj-686",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-686",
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
            "obj-15",
            0
          ],
          "destination": [
            "obj-687",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-687",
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
            "obj-16",
            0
          ],
          "destination": [
            "obj-688",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-688",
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
            "obj-140",
            0
          ],
          "destination": [
            "obj-689",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-689",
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
            "obj-114",
            0
          ],
          "destination": [
            "obj-690",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-690",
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
            "obj-128",
            0
          ],
          "destination": [
            "obj-691",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-691",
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
            "obj-43",
            0
          ],
          "destination": [
            "obj-692",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-692",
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
            "obj-56",
            0
          ],
          "destination": [
            "obj-693",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-693",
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
            "obj-97",
            0
          ],
          "destination": [
            "obj-694",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-694",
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
            "obj-104",
            0
          ],
          "destination": [
            "obj-695",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-695",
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
            "obj-26",
            0
          ],
          "destination": [
            "obj-696",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-696",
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
            "obj-27",
            0
          ],
          "destination": [
            "obj-697",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-697",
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
            "obj-28",
            0
          ],
          "destination": [
            "obj-698",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-698",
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
            "obj-29",
            0
          ],
          "destination": [
            "obj-699",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-699",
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
            "obj-114",
            0
          ],
          "destination": [
            "obj-701",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-701",
            0
          ],
          "destination": [
            "obj-700",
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
            "obj-702",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-702",
            0
          ],
          "destination": [
            "obj-700",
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
            "obj-703",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-703",
            0
          ],
          "destination": [
            "obj-700",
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
            "obj-704",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-704",
            0
          ],
          "destination": [
            "obj-700",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-705",
            0
          ],
          "destination": [
            "obj-700",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-706",
            0
          ],
          "destination": [
            "obj-700",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-707",
            0
          ],
          "destination": [
            "obj-700",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-708",
            0
          ],
          "destination": [
            "obj-700",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-709",
            0
          ],
          "destination": [
            "obj-700",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-710",
            0
          ],
          "destination": [
            "obj-700",
            4
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-711",
            0
          ],
          "destination": [
            "obj-700",
            5
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-712",
            0
          ],
          "destination": [
            "obj-700",
            7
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
            "obj-713",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-713",
            0
          ],
          "destination": [
            "obj-700",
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
            "obj-714",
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
            "obj-714",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-714",
            0
          ],
          "destination": [
            "obj-715",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-715",
            0
          ],
          "destination": [
            "obj-716",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-715",
            1
          ],
          "destination": [
            "obj-716",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-716",
            0
          ],
          "destination": [
            "obj-700",
            6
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
            "obj-718",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-718",
            0
          ],
          "destination": [
            "obj-717",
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
            "obj-719",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-719",
            0
          ],
          "destination": [
            "obj-717",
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
            "obj-720",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-720",
            0
          ],
          "destination": [
            "obj-717",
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
            "obj-721",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-721",
            0
          ],
          "destination": [
            "obj-717",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-722",
            0
          ],
          "destination": [
            "obj-717",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-723",
            0
          ],
          "destination": [
            "obj-717",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-724",
            0
          ],
          "destination": [
            "obj-717",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-725",
            0
          ],
          "destination": [
            "obj-717",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-726",
            0
          ],
          "destination": [
            "obj-717",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-727",
            0
          ],
          "destination": [
            "obj-717",
            4
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-728",
            0
          ],
          "destination": [
            "obj-717",
            5
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-729",
            0
          ],
          "destination": [
            "obj-717",
            7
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
            "obj-730",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-730",
            0
          ],
          "destination": [
            "obj-717",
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
            "obj-731",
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
            "obj-731",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-731",
            0
          ],
          "destination": [
            "obj-732",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-732",
            0
          ],
          "destination": [
            "obj-733",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-732",
            1
          ],
          "destination": [
            "obj-733",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-733",
            0
          ],
          "destination": [
            "obj-717",
            6
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-656",
            0
          ],
          "destination": [
            "obj-700",
            1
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
            "obj-734",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-734",
            0
          ],
          "destination": [
            "obj-735",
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
            "obj-736",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-736",
            0
          ],
          "destination": [
            "obj-737",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-737",
            0
          ],
          "destination": [
            "obj-738",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-735",
            0
          ],
          "destination": [
            "obj-739",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-738",
            0
          ],
          "destination": [
            "obj-739",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-656",
            0
          ],
          "destination": [
            "obj-740",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-739",
            0
          ],
          "destination": [
            "obj-740",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-740",
            0
          ],
          "destination": [
            "obj-717",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-598",
            0
          ],
          "destination": [
            "obj-741",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-741",
            0
          ],
          "destination": [
            "obj-742",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-742",
            0
          ],
          "destination": [
            "obj-743",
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
            "obj-744",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-743",
            0
          ],
          "destination": [
            "obj-745",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-744",
            0
          ],
          "destination": [
            "obj-745",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-666",
            0
          ],
          "destination": [
            "obj-746",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-745",
            0
          ],
          "destination": [
            "obj-746",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-746",
            0
          ],
          "destination": [
            "obj-700",
            6
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-746",
            0
          ],
          "destination": [
            "obj-717",
            6
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-748",
            0
          ],
          "destination": [
            "obj-747",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-749",
            0
          ],
          "destination": [
            "obj-747",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-750",
            0
          ],
          "destination": [
            "obj-747",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-751",
            0
          ],
          "destination": [
            "obj-747",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-752",
            0
          ],
          "destination": [
            "obj-747",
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
            "obj-753",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-753",
            0
          ],
          "destination": [
            "obj-747",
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
            "obj-754",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-754",
            0
          ],
          "destination": [
            "obj-747",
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
            "obj-755",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-755",
            0
          ],
          "destination": [
            "obj-747",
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
            "obj-756",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-756",
            0
          ],
          "destination": [
            "obj-747",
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
            "obj-757",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-757",
            1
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
            "obj-147",
            0
          ],
          "destination": [
            "obj-758",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-758",
            0
          ],
          "destination": [
            "obj-759",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-759",
            0
          ],
          "destination": [
            "obj-760",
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
            "obj-761",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-761",
            0
          ],
          "destination": [
            "obj-762",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-760",
            0
          ],
          "destination": [
            "obj-763",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-762",
            0
          ],
          "destination": [
            "obj-763",
            1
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
            "obj-764",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-764",
            0
          ],
          "destination": [
            "obj-765",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-765",
            0
          ],
          "destination": [
            "obj-766",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-763",
            0
          ],
          "destination": [
            "obj-767",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-766",
            0
          ],
          "destination": [
            "obj-767",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-590",
            0
          ],
          "destination": [
            "obj-768",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-768",
            0
          ],
          "destination": [
            "obj-769",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-769",
            0
          ],
          "destination": [
            "obj-770",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-580",
            0
          ],
          "destination": [
            "obj-771",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-770",
            0
          ],
          "destination": [
            "obj-771",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-590",
            1
          ],
          "destination": [
            "obj-772",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-772",
            0
          ],
          "destination": [
            "obj-773",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-773",
            0
          ],
          "destination": [
            "obj-774",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-581",
            0
          ],
          "destination": [
            "obj-775",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-774",
            0
          ],
          "destination": [
            "obj-775",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-767",
            0
          ],
          "destination": [
            "obj-776",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-771",
            0
          ],
          "destination": [
            "obj-776",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-776",
            0
          ],
          "destination": [
            "obj-777",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-775",
            0
          ],
          "destination": [
            "obj-777",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-777",
            0
          ],
          "destination": [
            "obj-700",
            3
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
            "obj-778",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-778",
            0
          ],
          "destination": [
            "obj-779",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-779",
            0
          ],
          "destination": [
            "obj-780",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-763",
            0
          ],
          "destination": [
            "obj-781",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-780",
            0
          ],
          "destination": [
            "obj-781",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-590",
            0
          ],
          "destination": [
            "obj-782",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-782",
            0
          ],
          "destination": [
            "obj-783",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-783",
            0
          ],
          "destination": [
            "obj-784",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-580",
            0
          ],
          "destination": [
            "obj-785",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-784",
            0
          ],
          "destination": [
            "obj-785",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-590",
            1
          ],
          "destination": [
            "obj-786",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-786",
            0
          ],
          "destination": [
            "obj-787",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-787",
            0
          ],
          "destination": [
            "obj-788",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-581",
            0
          ],
          "destination": [
            "obj-789",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-788",
            0
          ],
          "destination": [
            "obj-789",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-781",
            0
          ],
          "destination": [
            "obj-790",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-785",
            0
          ],
          "destination": [
            "obj-790",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-790",
            0
          ],
          "destination": [
            "obj-791",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-789",
            0
          ],
          "destination": [
            "obj-791",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-791",
            0
          ],
          "destination": [
            "obj-700",
            4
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
            "obj-792",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-792",
            0
          ],
          "destination": [
            "obj-793",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-793",
            0
          ],
          "destination": [
            "obj-794",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-763",
            0
          ],
          "destination": [
            "obj-795",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-794",
            0
          ],
          "destination": [
            "obj-795",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-590",
            0
          ],
          "destination": [
            "obj-796",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-796",
            0
          ],
          "destination": [
            "obj-797",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-797",
            0
          ],
          "destination": [
            "obj-798",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-580",
            0
          ],
          "destination": [
            "obj-799",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-798",
            0
          ],
          "destination": [
            "obj-799",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-590",
            1
          ],
          "destination": [
            "obj-800",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-800",
            0
          ],
          "destination": [
            "obj-801",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-801",
            0
          ],
          "destination": [
            "obj-802",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-581",
            0
          ],
          "destination": [
            "obj-803",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-802",
            0
          ],
          "destination": [
            "obj-803",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-795",
            0
          ],
          "destination": [
            "obj-804",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-799",
            0
          ],
          "destination": [
            "obj-804",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-804",
            0
          ],
          "destination": [
            "obj-805",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-803",
            0
          ],
          "destination": [
            "obj-805",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-805",
            0
          ],
          "destination": [
            "obj-700",
            5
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
            "obj-806",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-806",
            0
          ],
          "destination": [
            "obj-807",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-807",
            0
          ],
          "destination": [
            "obj-808",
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
            "obj-809",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-809",
            0
          ],
          "destination": [
            "obj-810",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-808",
            0
          ],
          "destination": [
            "obj-811",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-810",
            0
          ],
          "destination": [
            "obj-811",
            1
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
            "obj-812",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-812",
            0
          ],
          "destination": [
            "obj-813",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-813",
            0
          ],
          "destination": [
            "obj-814",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-811",
            0
          ],
          "destination": [
            "obj-815",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-814",
            0
          ],
          "destination": [
            "obj-815",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-590",
            0
          ],
          "destination": [
            "obj-816",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-816",
            0
          ],
          "destination": [
            "obj-817",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-817",
            0
          ],
          "destination": [
            "obj-818",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-580",
            0
          ],
          "destination": [
            "obj-819",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-818",
            0
          ],
          "destination": [
            "obj-819",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-590",
            1
          ],
          "destination": [
            "obj-820",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-820",
            0
          ],
          "destination": [
            "obj-821",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-821",
            0
          ],
          "destination": [
            "obj-822",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-581",
            0
          ],
          "destination": [
            "obj-823",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-822",
            0
          ],
          "destination": [
            "obj-823",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-815",
            0
          ],
          "destination": [
            "obj-824",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-819",
            0
          ],
          "destination": [
            "obj-824",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-824",
            0
          ],
          "destination": [
            "obj-825",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-823",
            0
          ],
          "destination": [
            "obj-825",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-825",
            0
          ],
          "destination": [
            "obj-717",
            3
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
            "obj-826",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-826",
            0
          ],
          "destination": [
            "obj-827",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-827",
            0
          ],
          "destination": [
            "obj-828",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-811",
            0
          ],
          "destination": [
            "obj-829",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-828",
            0
          ],
          "destination": [
            "obj-829",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-590",
            0
          ],
          "destination": [
            "obj-830",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-830",
            0
          ],
          "destination": [
            "obj-831",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-831",
            0
          ],
          "destination": [
            "obj-832",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-580",
            0
          ],
          "destination": [
            "obj-833",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-832",
            0
          ],
          "destination": [
            "obj-833",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-590",
            1
          ],
          "destination": [
            "obj-834",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-834",
            0
          ],
          "destination": [
            "obj-835",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-835",
            0
          ],
          "destination": [
            "obj-836",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-581",
            0
          ],
          "destination": [
            "obj-837",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-836",
            0
          ],
          "destination": [
            "obj-837",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-829",
            0
          ],
          "destination": [
            "obj-838",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-833",
            0
          ],
          "destination": [
            "obj-838",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-838",
            0
          ],
          "destination": [
            "obj-839",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-837",
            0
          ],
          "destination": [
            "obj-839",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-839",
            0
          ],
          "destination": [
            "obj-717",
            4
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
            "obj-840",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-840",
            0
          ],
          "destination": [
            "obj-841",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-841",
            0
          ],
          "destination": [
            "obj-842",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-811",
            0
          ],
          "destination": [
            "obj-843",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-842",
            0
          ],
          "destination": [
            "obj-843",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-590",
            0
          ],
          "destination": [
            "obj-844",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-844",
            0
          ],
          "destination": [
            "obj-845",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-845",
            0
          ],
          "destination": [
            "obj-846",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-580",
            0
          ],
          "destination": [
            "obj-847",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-846",
            0
          ],
          "destination": [
            "obj-847",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-590",
            1
          ],
          "destination": [
            "obj-848",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-848",
            0
          ],
          "destination": [
            "obj-849",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-849",
            0
          ],
          "destination": [
            "obj-850",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-581",
            0
          ],
          "destination": [
            "obj-851",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-850",
            0
          ],
          "destination": [
            "obj-851",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-843",
            0
          ],
          "destination": [
            "obj-852",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-847",
            0
          ],
          "destination": [
            "obj-852",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-852",
            0
          ],
          "destination": [
            "obj-853",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-851",
            0
          ],
          "destination": [
            "obj-853",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-853",
            0
          ],
          "destination": [
            "obj-717",
            5
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-700",
            0
          ],
          "destination": [
            "obj-854",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-700",
            1
          ],
          "destination": [
            "obj-855",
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
            "obj-856",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-856",
            0
          ],
          "destination": [
            "obj-857",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-857",
            0
          ],
          "destination": [
            "obj-858",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-854",
            0
          ],
          "destination": [
            "obj-859",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-858",
            0
          ],
          "destination": [
            "obj-859",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-855",
            0
          ],
          "destination": [
            "obj-860",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-857",
            0
          ],
          "destination": [
            "obj-860",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-859",
            0
          ],
          "destination": [
            "obj-861",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-860",
            0
          ],
          "destination": [
            "obj-861",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-717",
            0
          ],
          "destination": [
            "obj-862",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-717",
            1
          ],
          "destination": [
            "obj-863",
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
            "obj-864",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-864",
            0
          ],
          "destination": [
            "obj-865",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-865",
            0
          ],
          "destination": [
            "obj-866",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-862",
            0
          ],
          "destination": [
            "obj-867",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-866",
            0
          ],
          "destination": [
            "obj-867",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-863",
            0
          ],
          "destination": [
            "obj-868",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-865",
            0
          ],
          "destination": [
            "obj-868",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-867",
            0
          ],
          "destination": [
            "obj-869",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-868",
            0
          ],
          "destination": [
            "obj-869",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-861",
            0
          ],
          "destination": [
            "obj-747",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-869",
            0
          ],
          "destination": [
            "obj-747",
            1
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
            "obj-870",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-870",
            0
          ],
          "destination": [
            "obj-871",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-871",
            0
          ],
          "destination": [
            "obj-872",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-861",
            0
          ],
          "destination": [
            "obj-873",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-872",
            0
          ],
          "destination": [
            "obj-873",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-869",
            0
          ],
          "destination": [
            "obj-874",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-871",
            0
          ],
          "destination": [
            "obj-874",
            1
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
            "obj-875",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-875",
            0
          ],
          "destination": [
            "obj-876",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-876",
            0
          ],
          "destination": [
            "obj-877",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-877",
            0
          ],
          "destination": [
            "obj-878",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-878",
            0
          ],
          "destination": [
            "obj-879",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-879",
            0
          ],
          "destination": [
            "obj-880",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-876",
            0
          ],
          "destination": [
            "obj-881",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-881",
            0
          ],
          "destination": [
            "obj-882",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-882",
            0
          ],
          "destination": [
            "obj-883",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-883",
            0
          ],
          "destination": [
            "obj-884",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-873",
            0
          ],
          "destination": [
            "obj-885",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-880",
            0
          ],
          "destination": [
            "obj-885",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-874",
            0
          ],
          "destination": [
            "obj-886",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-884",
            0
          ],
          "destination": [
            "obj-886",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-885",
            0
          ],
          "destination": [
            "obj-887",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-886",
            0
          ],
          "destination": [
            "obj-887",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-873",
            0
          ],
          "destination": [
            "obj-888",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-884",
            0
          ],
          "destination": [
            "obj-888",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-874",
            0
          ],
          "destination": [
            "obj-889",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-880",
            0
          ],
          "destination": [
            "obj-889",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-888",
            0
          ],
          "destination": [
            "obj-890",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-889",
            0
          ],
          "destination": [
            "obj-890",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-887",
            0
          ],
          "destination": [
            "obj-891",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-890",
            0
          ],
          "destination": [
            "obj-892",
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
            "obj-893",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-893",
            0
          ],
          "destination": [
            "obj-894",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-747",
            0
          ],
          "destination": [
            "obj-895",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-894",
            0
          ],
          "destination": [
            "obj-896",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-891",
            0
          ],
          "destination": [
            "obj-897",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-896",
            0
          ],
          "destination": [
            "obj-897",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-895",
            0
          ],
          "destination": [
            "obj-898",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-894",
            0
          ],
          "destination": [
            "obj-898",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-897",
            0
          ],
          "destination": [
            "obj-899",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-898",
            0
          ],
          "destination": [
            "obj-899",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-894",
            0
          ],
          "destination": [
            "obj-900",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-892",
            0
          ],
          "destination": [
            "obj-901",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-900",
            0
          ],
          "destination": [
            "obj-901",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-895",
            0
          ],
          "destination": [
            "obj-902",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-894",
            0
          ],
          "destination": [
            "obj-902",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-901",
            0
          ],
          "destination": [
            "obj-903",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-902",
            0
          ],
          "destination": [
            "obj-903",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-899",
            0
          ],
          "destination": [
            "obj-904",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-596",
            0
          ],
          "destination": [
            "obj-904",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-903",
            0
          ],
          "destination": [
            "obj-905",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-596",
            0
          ],
          "destination": [
            "obj-905",
            1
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
            "obj-906",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-906",
            0
          ],
          "destination": [
            "obj-907",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-907",
            0
          ],
          "destination": [
            "obj-908",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-908",
            0
          ],
          "destination": [
            "obj-909",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-592",
            0
          ],
          "destination": [
            "obj-910",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-909",
            0
          ],
          "destination": [
            "obj-910",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-904",
            0
          ],
          "destination": [
            "obj-911",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-908",
            0
          ],
          "destination": [
            "obj-911",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-910",
            0
          ],
          "destination": [
            "obj-912",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-911",
            0
          ],
          "destination": [
            "obj-912",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-908",
            0
          ],
          "destination": [
            "obj-913",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-593",
            0
          ],
          "destination": [
            "obj-914",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-913",
            0
          ],
          "destination": [
            "obj-914",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-905",
            0
          ],
          "destination": [
            "obj-915",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-908",
            0
          ],
          "destination": [
            "obj-915",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-914",
            0
          ],
          "destination": [
            "obj-916",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-915",
            0
          ],
          "destination": [
            "obj-916",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-917",
            0
          ],
          "destination": [
            "obj-918",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-917",
            1
          ],
          "destination": [
            "obj-919",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-917",
            2
          ],
          "destination": [
            "obj-920",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-917",
            3
          ],
          "destination": [
            "obj-921",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-917",
            4
          ],
          "destination": [
            "obj-922",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-917",
            5
          ],
          "destination": [
            "obj-923",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-650",
            0
          ],
          "destination": [
            "obj-917",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-746",
            0
          ],
          "destination": [
            "obj-917",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-580",
            0
          ],
          "destination": [
            "obj-917",
            2
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-581",
            0
          ],
          "destination": [
            "obj-917",
            3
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
            "obj-925",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-925",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-926",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-926",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-927",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-927",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-928",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-928",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-929",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-929",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-930",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-930",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-931",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-931",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-932",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-932",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-933",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-933",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-934",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-934",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-935",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-935",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-936",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-936",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-937",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-937",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-938",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-938",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-939",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-939",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-940",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-940",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-941",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-941",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-942",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-942",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-943",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-943",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-944",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-944",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-945",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-945",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-946",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-946",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-947",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-947",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-948",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-948",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-949",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-949",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-950",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-950",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-951",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-951",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-952",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-952",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-953",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-953",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-954",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-954",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-955",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-955",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-956",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-956",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-957",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-957",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-958",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-958",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-959",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-959",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-960",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-960",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-961",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-961",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-962",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-962",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-963",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-963",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-964",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-964",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-965",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-965",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-966",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-966",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-967",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-967",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-968",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-968",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-969",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-969",
            0
          ],
          "destination": [
            "obj-924",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-207",
            0
          ],
          "destination": [
            "obj-970",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-970",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-971",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-971",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-972",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-972",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-973",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-973",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-974",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-974",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-975",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-975",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-976",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-976",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-977",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-977",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-978",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-978",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-979",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-979",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-980",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-980",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-981",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-981",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-982",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-982",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-983",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-983",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-984",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-984",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-985",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-985",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-986",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-986",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-987",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-987",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-988",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-988",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-989",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-989",
            0
          ],
          "destination": [
            "obj-924",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-227",
            0
          ],
          "destination": [
            "obj-990",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-990",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-991",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-991",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-992",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-992",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-993",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-993",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-994",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-994",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-995",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-995",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-996",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-996",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-997",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-997",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-998",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-998",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-999",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-999",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1000",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1000",
            0
          ],
          "destination": [
            "obj-924",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-238",
            0
          ],
          "destination": [
            "obj-1001",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1001",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1002",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1002",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1003",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1003",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1004",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1004",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1005",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1005",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1006",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1006",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1007",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1007",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1008",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1008",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1009",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1009",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1010",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1010",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1011",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1011",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1012",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1012",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1013",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1013",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1014",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1014",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1015",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1015",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1016",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1016",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1017",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1017",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1018",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1018",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1019",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1019",
            0
          ],
          "destination": [
            "obj-924",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-257",
            0
          ],
          "destination": [
            "obj-1020",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1020",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1021",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1021",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1022",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1022",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1023",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1023",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1024",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1024",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1025",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1025",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1026",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1026",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1027",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1027",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1028",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1028",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1029",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1029",
            0
          ],
          "destination": [
            "obj-924",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-267",
            0
          ],
          "destination": [
            "obj-1030",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1030",
            0
          ],
          "destination": [
            "obj-924",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-268",
            0
          ],
          "destination": [
            "obj-1031",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1031",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1032",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1032",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1033",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1033",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1034",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1034",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1035",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1035",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1036",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1036",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1037",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1037",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1038",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1038",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1039",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1039",
            0
          ],
          "destination": [
            "obj-924",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-277",
            0
          ],
          "destination": [
            "obj-1040",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1040",
            0
          ],
          "destination": [
            "obj-924",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-278",
            0
          ],
          "destination": [
            "obj-1041",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1041",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1042",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1042",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1043",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1043",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1044",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1044",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1045",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1045",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1046",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1046",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1047",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1047",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1048",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1048",
            0
          ],
          "destination": [
            "obj-924",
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
            "obj-1049",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1049",
            0
          ],
          "destination": [
            "obj-924",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1050",
            0
          ],
          "destination": [
            "obj-1051",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1051",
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
            "obj-1052",
            0
          ],
          "destination": [
            "obj-1053",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1053",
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
            "obj-1054",
            0
          ],
          "destination": [
            "obj-1055",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1055",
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
            "obj-1056",
            0
          ],
          "destination": [
            "obj-1057",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1057",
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
            "obj-1058",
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
            "obj-1059",
            0
          ],
          "destination": [
            "obj-1060",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1060",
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
            "obj-1061",
            0
          ],
          "destination": [
            "obj-1062",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1062",
            1
          ],
          "destination": [
            "obj-1064",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1064",
            0
          ],
          "destination": [
            "obj-1063",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1062",
            0
          ],
          "destination": [
            "obj-1065",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1065",
            0
          ],
          "destination": [
            "obj-1066",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1066",
            0
          ],
          "destination": [
            "obj-917",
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
            "obj-1067",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1067",
            0
          ],
          "destination": [
            "obj-1068",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1068",
            0
          ],
          "destination": [
            "obj-1069",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-918",
            0
          ],
          "destination": [
            "obj-1070",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-596",
            0
          ],
          "destination": [
            "obj-1070",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-919",
            0
          ],
          "destination": [
            "obj-1071",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-596",
            0
          ],
          "destination": [
            "obj-1071",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1069",
            0
          ],
          "destination": [
            "obj-1072",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-912",
            0
          ],
          "destination": [
            "obj-1073",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1072",
            0
          ],
          "destination": [
            "obj-1073",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1070",
            0
          ],
          "destination": [
            "obj-1074",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1069",
            0
          ],
          "destination": [
            "obj-1074",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1073",
            0
          ],
          "destination": [
            "obj-1075",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1074",
            0
          ],
          "destination": [
            "obj-1075",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1069",
            0
          ],
          "destination": [
            "obj-1076",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-916",
            0
          ],
          "destination": [
            "obj-1077",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1076",
            0
          ],
          "destination": [
            "obj-1077",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1071",
            0
          ],
          "destination": [
            "obj-1078",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1069",
            0
          ],
          "destination": [
            "obj-1078",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1077",
            0
          ],
          "destination": [
            "obj-1079",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1078",
            0
          ],
          "destination": [
            "obj-1079",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1075",
            0
          ],
          "destination": [
            "obj-1080",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-676",
            0
          ],
          "destination": [
            "obj-1080",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1079",
            0
          ],
          "destination": [
            "obj-1081",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-676",
            0
          ],
          "destination": [
            "obj-1081",
            1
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
            "obj-1082",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1082",
            0
          ],
          "destination": [
            "obj-1083",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1083",
            0
          ],
          "destination": [
            "obj-1084",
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
            "obj-1085",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1085",
            0
          ],
          "destination": [
            "obj-1086",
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
            "obj-1087",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1087",
            0
          ],
          "destination": [
            "obj-1088",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1084",
            0
          ],
          "destination": [
            "obj-1089",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1086",
            0
          ],
          "destination": [
            "obj-1089",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1089",
            0
          ],
          "destination": [
            "obj-1090",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1088",
            0
          ],
          "destination": [
            "obj-1090",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1080",
            0
          ],
          "destination": [
            "obj-1091",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1090",
            0
          ],
          "destination": [
            "obj-1091",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1081",
            0
          ],
          "destination": [
            "obj-1092",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1090",
            0
          ],
          "destination": [
            "obj-1092",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1091",
            0
          ],
          "destination": [
            "obj-1093",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1092",
            0
          ],
          "destination": [
            "obj-1094",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1093",
            0
          ],
          "destination": [
            "obj-1095",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1094",
            0
          ],
          "destination": [
            "obj-1095",
            1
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
            "obj-1096",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1096",
            0
          ],
          "destination": [
            "obj-1097",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1097",
            0
          ],
          "destination": [
            "obj-1095",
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
            "obj-1098",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1098",
            0
          ],
          "destination": [
            "obj-1095",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1080",
            0
          ],
          "destination": [
            "obj-1099",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1081",
            0
          ],
          "destination": [
            "obj-1099",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1099",
            0
          ],
          "destination": [
            "obj-1100",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-908",
            0
          ],
          "destination": [
            "obj-1101",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-594",
            0
          ],
          "destination": [
            "obj-1102",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1101",
            0
          ],
          "destination": [
            "obj-1102",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-861",
            0
          ],
          "destination": [
            "obj-1103",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-908",
            0
          ],
          "destination": [
            "obj-1103",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1102",
            0
          ],
          "destination": [
            "obj-1104",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1103",
            0
          ],
          "destination": [
            "obj-1104",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-908",
            0
          ],
          "destination": [
            "obj-1105",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-595",
            0
          ],
          "destination": [
            "obj-1106",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1105",
            0
          ],
          "destination": [
            "obj-1106",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-869",
            0
          ],
          "destination": [
            "obj-1107",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-908",
            0
          ],
          "destination": [
            "obj-1107",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1106",
            0
          ],
          "destination": [
            "obj-1108",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1107",
            0
          ],
          "destination": [
            "obj-1108",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1069",
            0
          ],
          "destination": [
            "obj-1109",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1104",
            0
          ],
          "destination": [
            "obj-1110",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1109",
            0
          ],
          "destination": [
            "obj-1110",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-920",
            0
          ],
          "destination": [
            "obj-1111",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1069",
            0
          ],
          "destination": [
            "obj-1111",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1110",
            0
          ],
          "destination": [
            "obj-1112",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1111",
            0
          ],
          "destination": [
            "obj-1112",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1069",
            0
          ],
          "destination": [
            "obj-1113",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1108",
            0
          ],
          "destination": [
            "obj-1114",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1113",
            0
          ],
          "destination": [
            "obj-1114",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-921",
            0
          ],
          "destination": [
            "obj-1115",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1069",
            0
          ],
          "destination": [
            "obj-1115",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1114",
            0
          ],
          "destination": [
            "obj-1116",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1115",
            0
          ],
          "destination": [
            "obj-1116",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-922",
            0
          ],
          "destination": [
            "obj-1118",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1069",
            0
          ],
          "destination": [
            "obj-1118",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-923",
            0
          ],
          "destination": [
            "obj-1119",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1069",
            0
          ],
          "destination": [
            "obj-1119",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1093",
            0
          ],
          "destination": [
            "obj-1117",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1094",
            0
          ],
          "destination": [
            "obj-1117",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1091",
            0
          ],
          "destination": [
            "obj-1117",
            2
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1092",
            0
          ],
          "destination": [
            "obj-1117",
            3
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1112",
            0
          ],
          "destination": [
            "obj-1117",
            4
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1116",
            0
          ],
          "destination": [
            "obj-1117",
            5
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1118",
            0
          ],
          "destination": [
            "obj-1117",
            6
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1119",
            0
          ],
          "destination": [
            "obj-1117",
            7
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1120",
            0
          ],
          "destination": [
            "obj-1121",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1121",
            0
          ],
          "destination": [
            "obj-1122",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1122",
            0
          ],
          "destination": [
            "obj-1117",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1093",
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
            "obj-1094",
            0
          ],
          "destination": [
            "obj-294",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-650",
            0
          ],
          "destination": [
            "obj-1123",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1123",
            0
          ],
          "destination": [
            "obj-1124",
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
            "obj-1126",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1126",
            0
          ],
          "destination": [
            "obj-1125",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-596",
            0
          ],
          "destination": [
            "obj-1127",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-676",
            0
          ],
          "destination": [
            "obj-1127",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1100",
            0
          ],
          "destination": [
            "obj-1125",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1112",
            0
          ],
          "destination": [
            "obj-1125",
            2
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1116",
            0
          ],
          "destination": [
            "obj-1125",
            3
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-747",
            0
          ],
          "destination": [
            "obj-1125",
            4
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1127",
            0
          ],
          "destination": [
            "obj-1125",
            5
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-597",
            0
          ],
          "destination": [
            "obj-1125",
            6
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1125",
            0
          ],
          "destination": [
            "obj-298",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1125",
            0
          ],
          "destination": [
            "obj-299",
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
            "obj-1128",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1128",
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
            "obj-13",
            0
          ],
          "destination": [
            "obj-1129",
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
            "obj-1130",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1129",
            0
          ],
          "destination": [
            "obj-1131",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1131",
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
            "obj-1130",
            0
          ],
          "destination": [
            "obj-1132",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1132",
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
            1
          ],
          "destination": [
            "obj-1133",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1133",
            0
          ],
          "destination": [
            "obj-300",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1134",
            0
          ],
          "destination": [
            "obj-1135",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1135",
            0
          ],
          "destination": [
            "obj-1136",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1136",
            0
          ],
          "destination": [
            "obj-1137",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1137",
            4
          ],
          "destination": [
            "obj-1138",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1138",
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
            "obj-1137",
            3
          ],
          "destination": [
            "obj-1139",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1139",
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
            "obj-1137",
            2
          ],
          "destination": [
            "obj-1140",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1140",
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
            "obj-1137",
            1
          ],
          "destination": [
            "obj-1141",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1141",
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
            "obj-1137",
            0
          ],
          "destination": [
            "obj-1142",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1142",
            0
          ],
          "destination": [
            "obj-303",
            0
          ]
        }
      }
    ],
    "dependency_cache": [
      {
        "name": "oscillator_presets.js",
        "bootpath": ".",
        "type": "TEXT",
        "implicit": 1
      },
      {
        "name": "complex_voice.maxpat",
        "bootpath": ".",
        "type": "JSON",
        "implicit": 1
      },
      {
        "name": "coupled_core.gendsp",
        "bootpath": ".",
        "type": "gDSP",
        "implicit": 1
      },
      {
        "name": "legacy_trigger.gendsp",
        "bootpath": ".",
        "type": "gDSP",
        "implicit": 1
      },
      {
        "name": "FLUX_ES8.maxpat",
        "bootpath": ".",
        "type": "JSON",
        "implicit": 1
      },
      {
        "name": "Expanded_Oscillators_v061.maxpat",
        "bootpath": ".",
        "type": "JSON",
        "implicit": 1
      },
      {
        "name": "Expanded_Performance.maxpat",
        "bootpath": ".",
        "type": "JSON",
        "implicit": 1
      },
      {
        "name": "Monitor.maxpat",
        "bootpath": ".",
        "type": "JSON",
        "implicit": 1
      },
      {
        "name": "Monitor_Strip.maxpat",
        "bootpath": ".",
        "type": "JSON",
        "implicit": 1
      },
      {
        "name": "vb.mi.plts~.mxo",
        "type": "iLaX"
      },
      {
        "name": "vb.mi.wrps~.mxo",
        "type": "iLaX"
      }
    ],
    "autosave": 0
  }
}
