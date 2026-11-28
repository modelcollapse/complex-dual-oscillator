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
      944.0
    ],
    "openinpresentation": 1,
    "bgcolor": [
      0.055,
      0.065,
      0.08,
      1.0
    ],
    "default_fontname": "Arial",
    "default_fontsize": 12.0,
    "enablehscroll": 0,
    "enablevscroll": 1,
    "boxes": [
      {
        "box": {
          "id": "obj-1",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "js expanded_ui.js #1",
          "varname": "expanded_ui"
        }
      },
      {
        "box": {
          "id": "obj-2",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            200.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "js oscillator_materials_v061.js #1",
          "outlettype": [
            "",
            "",
            ""
          ],
          "varname": "materials"
        }
      },
      {
        "box": {
          "id": "obj-3",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            22.0,
            14.0,
            850.0,
            34.0
          ],
          "text": "SOURCE EDITORS",
          "presentation": 1,
          "presentation_rect": [
            22.0,
            14.0,
            850.0,
            34.0
          ],
          "fontsize": 25,
          "fontname": "Arial",
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "varname": "editor_title"
        }
      },
      {
        "box": {
          "id": "obj-4",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            52.0,
            1150.0,
            22.0
          ],
          "text": "Advanced source controls \u00b7 the main instrument also has A + B controls",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            52.0,
            1150.0,
            22.0
          ],
          "fontsize": 12,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "editor_context"
        }
      },
      {
        "box": {
          "id": "obj-5",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            20.0,
            82.0,
            180.0,
            32.0
          ],
          "text": "SOURCES",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            20.0,
            82.0,
            180.0,
            32.0
          ],
          "mode": 1,
          "texton": "SOURCES",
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
          "varname": "expanded_tab_0"
        }
      },
      {
        "box": {
          "id": "obj-6",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            870.0,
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
          "id": "obj-7",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            214.0,
            82.0,
            190.0,
            32.0
          ],
          "text": "INTERACTION",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            214.0,
            82.0,
            190.0,
            32.0
          ],
          "mode": 1,
          "texton": "INTERACTION",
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
          "varname": "expanded_tab_1"
        }
      },
      {
        "box": {
          "id": "obj-8",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            870.0,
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
          "id": "obj-9",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            418.0,
            82.0,
            220.0,
            32.0
          ],
          "text": "TABLES / BANKS",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            418.0,
            82.0,
            220.0,
            32.0
          ],
          "mode": 1,
          "texton": "TABLES / BANKS",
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
          "varname": "expanded_tab_2"
        }
      },
      {
        "box": {
          "id": "obj-10",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            870.0,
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
          "id": "obj-11",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            652.0,
            82.0,
            230.0,
            32.0
          ],
          "text": "AUDIO / SPECTRA",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            652.0,
            82.0,
            230.0,
            32.0
          ],
          "mode": 1,
          "texton": "AUDIO / SPECTRA",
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
          "varname": "expanded_tab_3"
        }
      },
      {
        "box": {
          "id": "obj-12",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            870.0,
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
          "id": "obj-13",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            902.0,
            82.0,
            150.0,
            32.0
          ],
          "text": "PLAY",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            902.0,
            82.0,
            150.0,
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
          "varname": "expanded_play"
        }
      },
      {
        "box": {
          "id": "obj-14",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "play_stop",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-15",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1064.0,
            82.0,
            84.0,
            32.0
          ],
          "text": "HIT",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            1064.0,
            82.0,
            84.0,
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
          "varname": "expanded_hit"
        }
      },
      {
        "box": {
          "id": "obj-16",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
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
          "id": "obj-17",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1160.0,
            82.0,
            100.0,
            32.0
          ],
          "text": "PANIC",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            1160.0,
            82.0,
            100.0,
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
          "varname": "expanded_panic"
        }
      },
      {
        "box": {
          "id": "obj-18",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            925.0,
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
          "id": "obj-19",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            116.0,
            270.0,
            14.0
          ],
          "text": "Stopped",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            116.0,
            270.0,
            14.0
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
          "id": "obj-20",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            310.0,
            116.0,
            940.0,
            14.0
          ],
          "text": "Ready",
          "presentation": 1,
          "presentation_rect": [
            310.0,
            116.0,
            940.0,
            14.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "operation_status"
        }
      },
      {
        "box": {
          "id": "obj-21",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            20.0,
            132.0,
            610.0,
            624.0
          ],
          "presentation": 1,
          "presentation_rect": [
            20.0,
            132.0,
            610.0,
            624.0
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
          "varname": "page0_obj-21",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-22",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            38.0,
            144.0,
            570.0,
            25.0
          ],
          "text": "OSCILLATOR A",
          "presentation": 1,
          "presentation_rect": [
            38.0,
            144.0,
            570.0,
            25.0
          ],
          "fontsize": 17,
          "fontname": "Arial",
          "textcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "varname": "page0_obj-22",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-23",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            38.0,
            180.0,
            570.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            180.0,
            570.0,
            28.0
          ],
          "varname": "x_a_model",
          "items": [
            "Classic",
            ",",
            "Wavetable",
            ",",
            "Additive",
            ",",
            "Ensemble",
            ",",
            "Phase distortion",
            ",",
            "Wave terrain",
            ",",
            "Scanned",
            ",",
            "Spectral",
            ",",
            "Granular"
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-24",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_model"
        }
      },
      {
        "box": {
          "id": "obj-25",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            36.0,
            222.0,
            93.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            36.0,
            222.0,
            93.0,
            72.0
          ],
          "varname": "x_a_semitones",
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
              "parameter_longname": "x_a_semitones",
              "parameter_shortname": "Semitones",
              "parameter_type": 0,
              "parameter_mmin": -48.0,
              "parameter_mmax": 48.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-26",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            560.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "js global_motion_indicators.js #1",
          "varname": "motion_indicators"
        }
      },
      {
        "box": {
          "id": "obj-27",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "r #1-global-motion-state",
          "varname": "accepted_motion_indicators"
        }
      },
      {
        "box": {
          "id": "obj-28",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "loadmess init"
        }
      },
      {
        "box": {
          "id": "obj-29",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            36.0,
            222.0,
            93.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            36.0,
            222.0,
            93.0,
            72.0
          ],
          "varname": "mod_range_x_a_semitones",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-30",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            37.0,
            283.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            37.0,
            283.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_semitones",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_semitones"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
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
            1100.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_semitones x_a_semitones -48.0 48.0"
        }
      },
      {
        "box": {
          "id": "obj-32",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_semitones"
        }
      },
      {
        "box": {
          "id": "obj-33",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            133.0,
            222.0,
            93.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            133.0,
            222.0,
            93.0,
            72.0
          ],
          "varname": "x_a_cents",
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
              "parameter_longname": "x_a_cents",
              "parameter_shortname": "Cents",
              "parameter_type": 0,
              "parameter_mmin": -100.0,
              "parameter_mmax": 100.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-34",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            133.0,
            222.0,
            93.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            133.0,
            222.0,
            93.0,
            72.0
          ],
          "varname": "mod_range_x_a_cents",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-35",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            134.0,
            283.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            134.0,
            283.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_cents",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_cents"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-36",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_cents x_a_cents -100.0 100.0"
        }
      },
      {
        "box": {
          "id": "obj-37",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_cents"
        }
      },
      {
        "box": {
          "id": "obj-38",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            230.0,
            222.0,
            93.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            230.0,
            222.0,
            93.0,
            72.0
          ],
          "varname": "x_a_level",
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
              "parameter_longname": "x_a_level",
              "parameter_shortname": "Level",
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-39",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            230.0,
            222.0,
            93.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            230.0,
            222.0,
            93.0,
            72.0
          ],
          "varname": "mod_range_x_a_level",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-40",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            231.0,
            283.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            231.0,
            283.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_level",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_level"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-41",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_level x_a_level 0.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-42",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_level"
        }
      },
      {
        "box": {
          "id": "obj-43",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            327.0,
            222.0,
            93.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            327.0,
            222.0,
            93.0,
            72.0
          ],
          "varname": "x_a_pan",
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
              "parameter_longname": "x_a_pan",
              "parameter_shortname": "Pan",
              "parameter_type": 0,
              "parameter_mmin": -1.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                -0.25
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-44",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            327.0,
            222.0,
            93.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            327.0,
            222.0,
            93.0,
            72.0
          ],
          "varname": "mod_range_x_a_pan",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-45",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            328.0,
            283.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            328.0,
            283.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_pan",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_pan"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-46",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_pan x_a_pan -1.0 1.0"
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
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_pan"
        }
      },
      {
        "box": {
          "id": "obj-48",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            424.0,
            222.0,
            93.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            424.0,
            222.0,
            93.0,
            72.0
          ],
          "varname": "x_a_fold",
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
              "parameter_longname": "x_a_fold",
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-49",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            424.0,
            222.0,
            93.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            424.0,
            222.0,
            93.0,
            72.0
          ],
          "varname": "mod_range_x_a_fold",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-50",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            425.0,
            283.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            425.0,
            283.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_fold",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_fold"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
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
            1035.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_fold x_a_fold 0.0 4.0"
        }
      },
      {
        "box": {
          "id": "obj-52",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_fold"
        }
      },
      {
        "box": {
          "id": "obj-53",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            521.0,
            222.0,
            93.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            521.0,
            222.0,
            93.0,
            72.0
          ],
          "varname": "x_a_bias",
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
              "parameter_longname": "x_a_bias",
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-54",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            521.0,
            222.0,
            93.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            521.0,
            222.0,
            93.0,
            72.0
          ],
          "varname": "mod_range_x_a_bias",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-55",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            522.0,
            283.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            522.0,
            283.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_bias",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_bias"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-56",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_bias x_a_bias -0.8 0.8"
        }
      },
      {
        "box": {
          "id": "obj-57",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_bias"
        }
      },
      {
        "box": {
          "id": "obj-58",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            38.0,
            302.0,
            570.0,
            22.0
          ],
          "text": "METHOD CONTROLS",
          "presentation": 1,
          "presentation_rect": [
            38.0,
            302.0,
            570.0,
            22.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "varname": "page0_obj-58",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-59",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            38.0,
            602.0,
            570.0,
            46.0
          ],
          "text": "",
          "presentation": 1,
          "presentation_rect": [
            38.0,
            602.0,
            570.0,
            46.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "method_note_a",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-60",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            38.0,
            659.0,
            570.0,
            20.0
          ],
          "text": "MOTION",
          "presentation": 1,
          "presentation_rect": [
            38.0,
            659.0,
            570.0,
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
          "varname": "page0_obj-60",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-61",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            38.0,
            683.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            683.0,
            110.0,
            72.0
          ],
          "varname": "x_a_lfo_rate",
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
              "parameter_longname": "x_a_lfo_rate",
              "parameter_shortname": "LFO rate Hz",
              "parameter_type": 0,
              "parameter_mmin": 0.01,
              "parameter_mmax": 40.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.11
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-62",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_lfo_rate"
        }
      },
      {
        "box": {
          "id": "obj-63",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            232.0,
            683.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            232.0,
            683.0,
            110.0,
            72.0
          ],
          "varname": "x_a_lfo_depth",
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
              "parameter_longname": "x_a_lfo_depth",
              "parameter_shortname": "LFO amount",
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-64",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_lfo_depth"
        }
      },
      {
        "box": {
          "id": "obj-65",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            426.0,
            683.0,
            178.0,
            24.0
          ],
          "text": "LFO destination",
          "presentation": 1,
          "presentation_rect": [
            426.0,
            683.0,
            178.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page0_obj-65",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-66",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            426.0,
            709.0,
            178.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            426.0,
            709.0,
            178.0,
            28.0
          ],
          "varname": "x_a_lfo_target",
          "items": [
            "Off",
            ",",
            "Position / row",
            ",",
            "Column / spread",
            ",",
            "Shape",
            ",",
            "Fold",
            ",",
            "Pan",
            ",",
            "Pitch",
            ",",
            "Level"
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-67",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_lfo_target"
        }
      },
      {
        "box": {
          "id": "obj-68",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            650.0,
            132.0,
            610.0,
            624.0
          ],
          "presentation": 1,
          "presentation_rect": [
            650.0,
            132.0,
            610.0,
            624.0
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
          "varname": "page0_obj-68",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-69",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            668.0,
            144.0,
            570.0,
            25.0
          ],
          "text": "OSCILLATOR B",
          "presentation": 1,
          "presentation_rect": [
            668.0,
            144.0,
            570.0,
            25.0
          ],
          "fontsize": 17,
          "fontname": "Arial",
          "textcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "varname": "page0_obj-69",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-70",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            668.0,
            180.0,
            570.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            180.0,
            570.0,
            28.0
          ],
          "varname": "x_b_model",
          "items": [
            "Classic",
            ",",
            "Wavetable",
            ",",
            "Additive",
            ",",
            "Ensemble",
            ",",
            "Phase distortion",
            ",",
            "Wave terrain",
            ",",
            "Scanned",
            ",",
            "Spectral",
            ",",
            "Granular"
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-71",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_model"
        }
      },
      {
        "box": {
          "id": "obj-72",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            666.0,
            222.0,
            93.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            666.0,
            222.0,
            93.0,
            72.0
          ],
          "varname": "x_b_semitones",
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
              "parameter_longname": "x_b_semitones",
              "parameter_shortname": "Semitones",
              "parameter_type": 0,
              "parameter_mmin": -48.0,
              "parameter_mmax": 48.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-73",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            666.0,
            222.0,
            93.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            666.0,
            222.0,
            93.0,
            72.0
          ],
          "varname": "mod_range_x_b_semitones",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-74",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            667.0,
            283.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            667.0,
            283.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_semitones",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_semitones"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-75",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_semitones x_b_semitones -48.0 48.0"
        }
      },
      {
        "box": {
          "id": "obj-76",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_semitones"
        }
      },
      {
        "box": {
          "id": "obj-77",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            763.0,
            222.0,
            93.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            763.0,
            222.0,
            93.0,
            72.0
          ],
          "varname": "x_b_cents",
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
              "parameter_longname": "x_b_cents",
              "parameter_shortname": "Cents",
              "parameter_type": 0,
              "parameter_mmin": -100.0,
              "parameter_mmax": 100.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                4.0
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-78",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            763.0,
            222.0,
            93.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            763.0,
            222.0,
            93.0,
            72.0
          ],
          "varname": "mod_range_x_b_cents",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-79",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            764.0,
            283.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            764.0,
            283.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_cents",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_cents"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-80",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_cents x_b_cents -100.0 100.0"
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
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_cents"
        }
      },
      {
        "box": {
          "id": "obj-82",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            860.0,
            222.0,
            93.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            860.0,
            222.0,
            93.0,
            72.0
          ],
          "varname": "x_b_level",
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
              "parameter_longname": "x_b_level",
              "parameter_shortname": "Level",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.4
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-83",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            860.0,
            222.0,
            93.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            860.0,
            222.0,
            93.0,
            72.0
          ],
          "varname": "mod_range_x_b_level",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-84",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            861.0,
            283.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            861.0,
            283.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_level",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_level"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-85",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_level x_b_level 0.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-86",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_level"
        }
      },
      {
        "box": {
          "id": "obj-87",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            957.0,
            222.0,
            93.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            957.0,
            222.0,
            93.0,
            72.0
          ],
          "varname": "x_b_pan",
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
              "parameter_longname": "x_b_pan",
              "parameter_shortname": "Pan",
              "parameter_type": 0,
              "parameter_mmin": -1.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.25
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-88",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            957.0,
            222.0,
            93.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            957.0,
            222.0,
            93.0,
            72.0
          ],
          "varname": "mod_range_x_b_pan",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-89",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            958.0,
            283.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            958.0,
            283.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_pan",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_pan"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-90",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_pan x_b_pan -1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-91",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_pan"
        }
      },
      {
        "box": {
          "id": "obj-92",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1054.0,
            222.0,
            93.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1054.0,
            222.0,
            93.0,
            72.0
          ],
          "varname": "x_b_fold",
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
              "parameter_longname": "x_b_fold",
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-93",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1054.0,
            222.0,
            93.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1054.0,
            222.0,
            93.0,
            72.0
          ],
          "varname": "mod_range_x_b_fold",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-94",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1055.0,
            283.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1055.0,
            283.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_fold",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_fold"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-95",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_fold x_b_fold 0.0 4.0"
        }
      },
      {
        "box": {
          "id": "obj-96",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_fold"
        }
      },
      {
        "box": {
          "id": "obj-97",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1151.0,
            222.0,
            93.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1151.0,
            222.0,
            93.0,
            72.0
          ],
          "varname": "x_b_bias",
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
              "parameter_longname": "x_b_bias",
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-98",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1151.0,
            222.0,
            93.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1151.0,
            222.0,
            93.0,
            72.0
          ],
          "varname": "mod_range_x_b_bias",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-99",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1152.0,
            283.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1152.0,
            283.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_bias",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_bias"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-100",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_bias x_b_bias -0.8 0.8"
        }
      },
      {
        "box": {
          "id": "obj-101",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_bias"
        }
      },
      {
        "box": {
          "id": "obj-102",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            668.0,
            302.0,
            570.0,
            22.0
          ],
          "text": "METHOD CONTROLS",
          "presentation": 1,
          "presentation_rect": [
            668.0,
            302.0,
            570.0,
            22.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "varname": "page0_obj-102",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-103",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            668.0,
            602.0,
            570.0,
            46.0
          ],
          "text": "",
          "presentation": 1,
          "presentation_rect": [
            668.0,
            602.0,
            570.0,
            46.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "method_note_b",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-104",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            668.0,
            659.0,
            570.0,
            20.0
          ],
          "text": "MOTION",
          "presentation": 1,
          "presentation_rect": [
            668.0,
            659.0,
            570.0,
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
          "varname": "page0_obj-104",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-105",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            668.0,
            683.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            683.0,
            110.0,
            72.0
          ],
          "varname": "x_b_lfo_rate",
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
              "parameter_longname": "x_b_lfo_rate",
              "parameter_shortname": "LFO rate Hz",
              "parameter_type": 0,
              "parameter_mmin": 0.01,
              "parameter_mmax": 40.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.07
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-106",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_lfo_rate"
        }
      },
      {
        "box": {
          "id": "obj-107",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            862.0,
            683.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            862.0,
            683.0,
            110.0,
            72.0
          ],
          "varname": "x_b_lfo_depth",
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
              "parameter_longname": "x_b_lfo_depth",
              "parameter_shortname": "LFO amount",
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-108",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_lfo_depth"
        }
      },
      {
        "box": {
          "id": "obj-109",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1056.0,
            683.0,
            178.0,
            24.0
          ],
          "text": "LFO destination",
          "presentation": 1,
          "presentation_rect": [
            1056.0,
            683.0,
            178.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page0_obj-109",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-110",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            1056.0,
            709.0,
            178.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            1056.0,
            709.0,
            178.0,
            28.0
          ],
          "varname": "x_b_lfo_target",
          "items": [
            "Off",
            ",",
            "Position / row",
            ",",
            "Column / spread",
            ",",
            "Shape",
            ",",
            "Fold",
            ",",
            "Pan",
            ",",
            "Pitch",
            ",",
            "Level"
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-111",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_lfo_target"
        }
      },
      {
        "box": {
          "id": "obj-112",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            38.0,
            334.0,
            132.0,
            24.0
          ],
          "text": "Waveform",
          "presentation": 1,
          "presentation_rect": [
            38.0,
            334.0,
            132.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "model_a_0_obj-112",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-113",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            38.0,
            360.0,
            132.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            360.0,
            132.0,
            28.0
          ],
          "varname": "x_a_wave",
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
          "id": "obj-114",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_wave"
        }
      },
      {
        "box": {
          "id": "obj-115",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            183.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            183.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_a_pw",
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
              "parameter_longname": "x_a_pw",
              "parameter_shortname": "Pulse width",
              "parameter_type": 0,
              "parameter_mmin": 0.02,
              "parameter_mmax": 0.98,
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
          "id": "obj-116",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            183.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            183.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_pw",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-117",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            184.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            184.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_pw",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_pw"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-118",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_pw x_a_pw 0.02 0.98"
        }
      },
      {
        "box": {
          "id": "obj-119",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_pw"
        }
      },
      {
        "box": {
          "id": "obj-120",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            38.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_a_position",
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
              "parameter_longname": "x_a_position",
              "parameter_shortname": "Position",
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-121",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            38.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_position",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-122",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            39.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            39.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_position",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_position"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 0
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
            1200.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_position x_a_position 0.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-124",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_position"
        }
      },
      {
        "box": {
          "id": "obj-125",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            183.0,
            334.0,
            132.0,
            24.0
          ],
          "text": "Navigation",
          "presentation": 1,
          "presentation_rect": [
            183.0,
            334.0,
            132.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "model_a_1_obj-125",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-126",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            183.0,
            360.0,
            132.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            183.0,
            360.0,
            132.0,
            28.0
          ],
          "varname": "x_a_navigation",
          "items": [
            "Linear",
            ",",
            "8 \u00d7 4 grid"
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
          "hidden": 0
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
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_navigation"
        }
      },
      {
        "box": {
          "id": "obj-128",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_a_row",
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
              "parameter_longname": "x_a_row",
              "parameter_shortname": "Row",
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-129",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_row",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-130",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            329.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            329.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_row",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_row"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-131",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_row x_a_row 0.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-132",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_row"
        }
      },
      {
        "box": {
          "id": "obj-133",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            473.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            473.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_a_column",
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
              "parameter_longname": "x_a_column",
              "parameter_shortname": "Column",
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-134",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            473.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            473.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_column",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-135",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            474.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            474.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_column",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_column"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-136",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_column x_a_column 0.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-137",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_column"
        }
      },
      {
        "box": {
          "id": "obj-138",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            38.0,
            422.0,
            132.0,
            24.0
          ],
          "text": "Frame blend",
          "presentation": 1,
          "presentation_rect": [
            38.0,
            422.0,
            132.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "model_a_1_obj-138",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-139",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            38.0,
            448.0,
            132.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            448.0,
            132.0,
            28.0
          ],
          "varname": "x_a_interp",
          "items": [
            "Stepped",
            ",",
            "Smooth"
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
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-140",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_interp"
        }
      },
      {
        "box": {
          "id": "obj-141",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            38.0,
            334.0,
            132.0,
            24.0
          ],
          "text": "Partial count",
          "presentation": 1,
          "presentation_rect": [
            38.0,
            334.0,
            132.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "model_a_2_obj-141",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-142",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            38.0,
            360.0,
            120.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            360.0,
            120.0,
            28.0
          ],
          "varname": "x_a_partials",
          "minimum": 1,
          "maximum": 32,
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
          "fontsize": 15,
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-143",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_partials"
        }
      },
      {
        "box": {
          "id": "obj-144",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            183.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            183.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_a_stretch",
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
              "parameter_longname": "x_a_stretch",
              "parameter_shortname": "Ratio stretch",
              "parameter_type": 0,
              "parameter_mmin": 0.25,
              "parameter_mmax": 3.0,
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
          "id": "obj-145",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            183.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            183.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_stretch",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-146",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            184.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            184.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_stretch",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_stretch"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-147",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_stretch x_a_stretch 0.25 3.0"
        }
      },
      {
        "box": {
          "id": "obj-148",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_stretch"
        }
      },
      {
        "box": {
          "id": "obj-149",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_a_tilt",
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
              "parameter_longname": "x_a_tilt",
              "parameter_shortname": "Spectral tilt",
              "parameter_type": 0,
              "parameter_mmin": -2.0,
              "parameter_mmax": 2.0,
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
          "id": "obj-150",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_tilt",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-151",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            329.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            329.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_tilt",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_tilt"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-152",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_tilt x_a_tilt -2.0 2.0"
        }
      },
      {
        "box": {
          "id": "obj-153",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_tilt"
        }
      },
      {
        "box": {
          "id": "obj-154",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            473.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            473.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_a_odd_even",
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
              "parameter_longname": "x_a_odd_even",
              "parameter_shortname": "Odd / even",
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
          "id": "obj-155",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            473.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            473.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_odd_even",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-156",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            474.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            474.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_odd_even",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_odd_even"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-157",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_odd_even x_a_odd_even -1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-158",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_odd_even"
        }
      },
      {
        "box": {
          "id": "obj-159",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            38.0,
            334.0,
            132.0,
            24.0
          ],
          "text": "Voice count",
          "presentation": 1,
          "presentation_rect": [
            38.0,
            334.0,
            132.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "model_a_3_obj-159",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-160",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            38.0,
            360.0,
            120.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            360.0,
            120.0,
            28.0
          ],
          "varname": "x_a_voices",
          "minimum": 1,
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
          "fontsize": 15,
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-161",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_voices"
        }
      },
      {
        "box": {
          "id": "obj-162",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            183.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            183.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_a_ensemble_detune",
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
              "parameter_longname": "x_a_ensemble_detune",
              "parameter_shortname": "Detune cents",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 100.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                12.0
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
          "id": "obj-163",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            183.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            183.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_ensemble_detune",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-164",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            184.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            184.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_ensemble_detune",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_ensemble_detune"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-165",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_ensemble_detune x_a_ensemble_detune 0.0 100.0"
        }
      },
      {
        "box": {
          "id": "obj-166",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_ensemble_detune"
        }
      },
      {
        "box": {
          "id": "obj-167",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_a_ensemble_spread",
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
              "parameter_longname": "x_a_ensemble_spread",
              "parameter_shortname": "Stereo spread",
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
          "id": "obj-168",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_ensemble_spread",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-169",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            329.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            329.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_ensemble_spread",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_ensemble_spread"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-170",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_ensemble_spread x_a_ensemble_spread 0.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-171",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_ensemble_spread"
        }
      },
      {
        "box": {
          "id": "obj-172",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            473.0,
            334.0,
            132.0,
            24.0
          ],
          "text": "Voice waveform",
          "presentation": 1,
          "presentation_rect": [
            473.0,
            334.0,
            132.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "model_a_3_obj-172",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-173",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            473.0,
            360.0,
            132.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            473.0,
            360.0,
            132.0,
            28.0
          ],
          "varname": "x_a_ensemble_wave",
          "items": [
            "Sine",
            ",",
            "Triangle",
            ",",
            "Saw"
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
          "id": "obj-174",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_ensemble_wave"
        }
      },
      {
        "box": {
          "id": "obj-175",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            38.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_a_pd_bend",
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
              "parameter_longname": "x_a_pd_bend",
              "parameter_shortname": "Phase bend",
              "parameter_type": 0,
              "parameter_mmin": -0.95,
              "parameter_mmax": 0.95,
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
          "id": "obj-176",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            38.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_pd_bend",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-177",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            39.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            39.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_pd_bend",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_pd_bend"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-178",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_pd_bend x_a_pd_bend -0.95 0.95"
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
            1365.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_pd_bend"
        }
      },
      {
        "box": {
          "id": "obj-180",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            183.0,
            334.0,
            132.0,
            24.0
          ],
          "text": "Phase mapping",
          "presentation": 1,
          "presentation_rect": [
            183.0,
            334.0,
            132.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "model_a_4_obj-180",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-181",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            183.0,
            360.0,
            132.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            183.0,
            360.0,
            132.0,
            28.0
          ],
          "varname": "x_a_pd_shape",
          "items": [
            "Breakpoint",
            ",",
            "Sinusoidal",
            ",",
            "Resonant window"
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
          "id": "obj-182",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_pd_shape"
        }
      },
      {
        "box": {
          "id": "obj-183",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_a_pd_resonance",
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
              "parameter_longname": "x_a_pd_resonance",
              "parameter_shortname": "Resonance ratio",
              "parameter_type": 0,
              "parameter_mmin": 1.0,
              "parameter_mmax": 16.0,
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
          "id": "obj-184",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_pd_resonance",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-185",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            329.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            329.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_pd_resonance",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_pd_resonance"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-186",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_pd_resonance x_a_pd_resonance 1.0 16.0"
        }
      },
      {
        "box": {
          "id": "obj-187",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_pd_resonance"
        }
      },
      {
        "box": {
          "id": "obj-188",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            38.0,
            334.0,
            132.0,
            24.0
          ],
          "text": "Surface",
          "presentation": 1,
          "presentation_rect": [
            38.0,
            334.0,
            132.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "model_a_5_obj-188",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-189",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            38.0,
            360.0,
            132.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            360.0,
            132.0,
            28.0
          ],
          "varname": "x_a_terrain_surface",
          "items": [
            "Crossed sines",
            ",",
            "Radial ripples",
            ",",
            "Saddle",
            ",",
            "Sine product"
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
          "id": "obj-190",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_terrain_surface"
        }
      },
      {
        "box": {
          "id": "obj-191",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            183.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            183.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_a_terrain_x",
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
              "parameter_longname": "x_a_terrain_x",
              "parameter_shortname": "X offset",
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
          "id": "obj-192",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            183.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            183.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_terrain_x",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-193",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            184.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            184.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_terrain_x",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_terrain_x"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-194",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_terrain_x x_a_terrain_x -1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-195",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_terrain_x"
        }
      },
      {
        "box": {
          "id": "obj-196",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_a_terrain_y",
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
              "parameter_longname": "x_a_terrain_y",
              "parameter_shortname": "Y offset",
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
          "id": "obj-197",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_terrain_y",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-198",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            329.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            329.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_terrain_y",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_terrain_y"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-199",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_terrain_y x_a_terrain_y -1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-200",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1475.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_terrain_y"
        }
      },
      {
        "box": {
          "id": "obj-201",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            473.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            473.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_a_terrain_radius",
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
              "parameter_longname": "x_a_terrain_radius",
              "parameter_shortname": "Orbit radius",
              "parameter_type": 0,
              "parameter_mmin": 0.01,
              "parameter_mmax": 2.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.7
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
          "id": "obj-202",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            473.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            473.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_terrain_radius",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-203",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            474.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            474.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_terrain_radius",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_terrain_radius"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-204",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1475.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_terrain_radius x_a_terrain_radius 0.01 2.0"
        }
      },
      {
        "box": {
          "id": "obj-205",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1475.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_terrain_radius"
        }
      },
      {
        "box": {
          "id": "obj-206",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            38.0,
            422.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "x_a_terrain_ratio",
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
              "parameter_longname": "x_a_terrain_ratio",
              "parameter_shortname": "Y / X ratio",
              "parameter_type": 0,
              "parameter_mmin": 0.125,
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
          "id": "obj-207",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            38.0,
            422.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_terrain_ratio",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-208",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            39.0,
            483.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            39.0,
            483.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_terrain_ratio",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_terrain_ratio"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-209",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1475.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_terrain_ratio x_a_terrain_ratio 0.125 8.0"
        }
      },
      {
        "box": {
          "id": "obj-210",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1475.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_terrain_ratio"
        }
      },
      {
        "box": {
          "id": "obj-211",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            183.0,
            422.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            183.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "x_a_terrain_warp",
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
              "parameter_longname": "x_a_terrain_warp",
              "parameter_shortname": "Surface detail",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.2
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
          "id": "obj-212",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            183.0,
            422.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            183.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_terrain_warp",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-213",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            184.0,
            483.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            184.0,
            483.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_terrain_warp",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_terrain_warp"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-214",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1475.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_terrain_warp x_a_terrain_warp 0.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-215",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1475.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_terrain_warp"
        }
      },
      {
        "box": {
          "id": "obj-216",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            38.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_a_scan_speed",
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
              "parameter_longname": "x_a_scan_speed",
              "parameter_shortname": "Motion speed",
              "parameter_type": 0,
              "parameter_mmin": 0.1,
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
          "id": "obj-217",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            38.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_scan_speed",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-218",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            39.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            39.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_scan_speed",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_scan_speed"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-219",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1530.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_scan_speed x_a_scan_speed 0.1 8.0"
        }
      },
      {
        "box": {
          "id": "obj-220",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1530.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_scan_speed"
        }
      },
      {
        "box": {
          "id": "obj-221",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            183.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            183.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_a_scan_tension",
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
              "parameter_longname": "x_a_scan_tension",
              "parameter_shortname": "Spring tension",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.25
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
          "id": "obj-222",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            183.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            183.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_scan_tension",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-223",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            184.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            184.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_scan_tension",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_scan_tension"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-224",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1530.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_scan_tension x_a_scan_tension 0.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-225",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1530.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_scan_tension"
        }
      },
      {
        "box": {
          "id": "obj-226",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_a_scan_damping",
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
              "parameter_longname": "x_a_scan_damping",
              "parameter_shortname": "Damping",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.08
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
          "id": "obj-227",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_scan_damping",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-228",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            329.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            329.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_scan_damping",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_scan_damping"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-229",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1530.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_scan_damping x_a_scan_damping 0.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-230",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1530.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_scan_damping"
        }
      },
      {
        "box": {
          "id": "obj-231",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            473.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            473.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_a_scan_strike",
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
              "parameter_longname": "x_a_scan_strike",
              "parameter_shortname": "Strike position",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.25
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
          "id": "obj-232",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            473.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            473.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_scan_strike",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-233",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            474.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            474.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_scan_strike",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_scan_strike"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-234",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1530.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_scan_strike x_a_scan_strike 0.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-235",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1585.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_scan_strike"
        }
      },
      {
        "box": {
          "id": "obj-236",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            38.0,
            422.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "x_a_scan_excite",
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
              "parameter_longname": "x_a_scan_excite",
              "parameter_shortname": "Strike energy",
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
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-237",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            38.0,
            422.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_scan_excite",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-238",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            39.0,
            483.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            39.0,
            483.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_scan_excite",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_scan_excite"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-239",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1585.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_scan_excite x_a_scan_excite 0.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-240",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1585.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_scan_excite"
        }
      },
      {
        "box": {
          "id": "obj-241",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            183.0,
            422.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            183.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "x_a_scan_input",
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
              "parameter_longname": "x_a_scan_input",
              "parameter_shortname": "Audio excitation",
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
          "id": "obj-242",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            183.0,
            422.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            183.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_scan_input",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-243",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            184.0,
            483.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            184.0,
            483.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_scan_input",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_scan_input"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-244",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1585.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_scan_input x_a_scan_input 0.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-245",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1585.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_scan_input"
        }
      },
      {
        "box": {
          "id": "obj-246",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            38.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_a_analysis_hz",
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
              "parameter_longname": "x_a_analysis_hz",
              "parameter_shortname": "Analysis Hz",
              "parameter_type": 0,
              "parameter_mmin": 20.0,
              "parameter_mmax": 2000.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                110.0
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
          "id": "obj-247",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            38.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_analysis_hz",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-248",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            39.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            39.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_analysis_hz",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_analysis_hz"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-249",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1585.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_analysis_hz x_a_analysis_hz 20.0 2000.0"
        }
      },
      {
        "box": {
          "id": "obj-250",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1585.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_analysis_hz"
        }
      },
      {
        "box": {
          "id": "obj-251",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            183.0,
            334.0,
            132.0,
            24.0
          ],
          "text": "Spectrum source",
          "presentation": 1,
          "presentation_rect": [
            183.0,
            334.0,
            132.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "model_a_7_obj-251",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-252",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            183.0,
            360.0,
            132.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            183.0,
            360.0,
            132.0,
            28.0
          ],
          "varname": "x_a_spectral_mode",
          "items": [
            "Live analysis",
            ",",
            "Hold analysis",
            ",",
            "Stored spectra"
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
          "id": "obj-253",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1640.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_spectral_mode"
        }
      },
      {
        "box": {
          "id": "obj-254",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_a_spectral_time",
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
              "parameter_longname": "x_a_spectral_time",
              "parameter_shortname": "Response ms",
              "parameter_type": 0,
              "parameter_mmin": 5.0,
              "parameter_mmax": 2000.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                80.0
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
          "id": "obj-255",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_spectral_time",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-256",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            329.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            329.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_spectral_time",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_spectral_time"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-257",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1640.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_spectral_time x_a_spectral_time 5.0 2000.0"
        }
      },
      {
        "box": {
          "id": "obj-258",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1640.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_spectral_time"
        }
      },
      {
        "box": {
          "id": "obj-259",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            473.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            473.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_a_spectral_scan",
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
              "parameter_longname": "x_a_spectral_scan",
              "parameter_shortname": "Spectrum frame",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 15.0,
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
          "id": "obj-260",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            473.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            473.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_spectral_scan",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-261",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            474.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            474.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_spectral_scan",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_spectral_scan"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-262",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1640.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_spectral_scan x_a_spectral_scan 0.0 15.0"
        }
      },
      {
        "box": {
          "id": "obj-263",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1640.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_spectral_scan"
        }
      },
      {
        "box": {
          "id": "obj-264",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            38.0,
            422.0,
            132.0,
            24.0
          ],
          "text": "Store slot",
          "presentation": 1,
          "presentation_rect": [
            38.0,
            422.0,
            132.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "model_a_7_obj-264",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-265",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            38.0,
            448.0,
            120.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            448.0,
            120.0,
            28.0
          ],
          "varname": "x_a_spectral_store",
          "minimum": 0,
          "maximum": 15,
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
          "fontsize": 15,
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-266",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1640.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_spectral_store"
        }
      },
      {
        "box": {
          "id": "obj-267",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            183.0,
            422.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            183.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "x_a_spectral_tilt",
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
              "parameter_longname": "x_a_spectral_tilt",
              "parameter_shortname": "Spectral tilt",
              "parameter_type": 0,
              "parameter_mmin": -2.0,
              "parameter_mmax": 2.0,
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
          "id": "obj-268",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            183.0,
            422.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            183.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_spectral_tilt",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-269",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            184.0,
            483.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            184.0,
            483.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_spectral_tilt",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_spectral_tilt"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-270",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1640.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_spectral_tilt x_a_spectral_tilt -2.0 2.0"
        }
      },
      {
        "box": {
          "id": "obj-271",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1695.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_spectral_tilt"
        }
      },
      {
        "box": {
          "id": "obj-272",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            328.0,
            422.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            328.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "x_a_spectral_blur",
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
              "parameter_longname": "x_a_spectral_blur",
              "parameter_shortname": "Spectral blur",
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
          "id": "obj-273",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            328.0,
            422.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            328.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_spectral_blur",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-274",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            329.0,
            483.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            329.0,
            483.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_spectral_blur",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_spectral_blur"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-275",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1695.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_spectral_blur x_a_spectral_blur 0.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-276",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1695.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_spectral_blur"
        }
      },
      {
        "box": {
          "id": "obj-277",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            473.0,
            422.0,
            132.0,
            24.0
          ],
          "text": "Partial shift",
          "presentation": 1,
          "presentation_rect": [
            473.0,
            422.0,
            132.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "model_a_7_obj-277",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-278",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            473.0,
            448.0,
            120.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            473.0,
            448.0,
            120.0,
            28.0
          ],
          "varname": "x_a_spectral_shift",
          "minimum": -16,
          "maximum": 16,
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
          "fontsize": 15,
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-279",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1695.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_spectral_shift"
        }
      },
      {
        "box": {
          "id": "obj-280",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            38.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_a_grain_position",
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
              "parameter_longname": "x_a_grain_position",
              "parameter_shortname": "Source position",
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
          "id": "obj-281",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            38.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_grain_position",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-282",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            39.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            39.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_grain_position",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_grain_position"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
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
            740.0,
            1695.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_grain_position x_a_grain_position 0.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-284",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1695.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_grain_position"
        }
      },
      {
        "box": {
          "id": "obj-285",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            183.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            183.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_a_grain_ms",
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
              "parameter_longname": "x_a_grain_ms",
              "parameter_shortname": "Grain ms",
              "parameter_type": 0,
              "parameter_mmin": 5.0,
              "parameter_mmax": 1000.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                120.0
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
          "id": "obj-286",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            183.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            183.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_grain_ms",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-287",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            184.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            184.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_grain_ms",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_grain_ms"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-288",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1695.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_grain_ms x_a_grain_ms 5.0 1000.0"
        }
      },
      {
        "box": {
          "id": "obj-289",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1750.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_grain_ms"
        }
      },
      {
        "box": {
          "id": "obj-290",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_a_grain_density",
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
              "parameter_longname": "x_a_grain_density",
              "parameter_shortname": "Density / s",
              "parameter_type": 0,
              "parameter_mmin": 0.25,
              "parameter_mmax": 100.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                12.0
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
          "id": "obj-291",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            328.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_grain_density",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-292",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            329.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            329.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_grain_density",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_grain_density"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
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
            200.0,
            1750.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_grain_density x_a_grain_density 0.25 100.0"
        }
      },
      {
        "box": {
          "id": "obj-294",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1750.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_grain_density"
        }
      },
      {
        "box": {
          "id": "obj-295",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            473.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            473.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_a_grain_pitch",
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
              "parameter_longname": "x_a_grain_pitch",
              "parameter_shortname": "Transpose st",
              "parameter_type": 0,
              "parameter_mmin": -36.0,
              "parameter_mmax": 36.0,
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
          "id": "obj-296",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            473.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            473.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_grain_pitch",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-297",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            474.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            474.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_grain_pitch",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_grain_pitch"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-298",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1750.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_grain_pitch x_a_grain_pitch -36.0 36.0"
        }
      },
      {
        "box": {
          "id": "obj-299",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1750.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_grain_pitch"
        }
      },
      {
        "box": {
          "id": "obj-300",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            38.0,
            422.0,
            132.0,
            24.0
          ],
          "text": "Source root MIDI",
          "presentation": 1,
          "presentation_rect": [
            38.0,
            422.0,
            132.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "model_a_8_obj-300",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-301",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            38.0,
            448.0,
            120.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            448.0,
            120.0,
            28.0
          ],
          "varname": "x_a_grain_root",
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
          "fontsize": 15,
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-302",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1750.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_grain_root"
        }
      },
      {
        "box": {
          "id": "obj-303",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            183.0,
            422.0,
            132.0,
            24.0
          ],
          "text": "Reverse",
          "presentation": 1,
          "presentation_rect": [
            183.0,
            422.0,
            132.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "model_a_8_obj-303",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-304",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            183.0,
            448.0,
            132.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            183.0,
            448.0,
            132.0,
            28.0
          ],
          "varname": "x_a_grain_reverse",
          "items": [
            "Forward",
            ",",
            "Reverse"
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
          "id": "obj-305",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1750.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_grain_reverse"
        }
      },
      {
        "box": {
          "id": "obj-306",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            328.0,
            422.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            328.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "x_a_grain_jitter",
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
              "parameter_longname": "x_a_grain_jitter",
              "parameter_shortname": "Position scatter",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.1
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
          "id": "obj-307",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            328.0,
            422.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            328.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_grain_jitter",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-308",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            329.0,
            483.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            329.0,
            483.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_grain_jitter",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_grain_jitter"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-309",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1805.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_grain_jitter x_a_grain_jitter 0.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-310",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1805.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_grain_jitter"
        }
      },
      {
        "box": {
          "id": "obj-311",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            473.0,
            422.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            473.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "x_a_grain_pitchrand",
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
              "parameter_longname": "x_a_grain_pitchrand",
              "parameter_shortname": "Pitch scatter st",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 24.0,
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
          "id": "obj-312",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            473.0,
            422.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            473.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_grain_pitchrand",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-313",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            474.0,
            483.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            474.0,
            483.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_grain_pitchrand",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_grain_pitchrand"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-314",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1805.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_grain_pitchrand x_a_grain_pitchrand 0.0 24.0"
        }
      },
      {
        "box": {
          "id": "obj-315",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1805.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_grain_pitchrand"
        }
      },
      {
        "box": {
          "id": "obj-316",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            38.0,
            510.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            510.0,
            110.0,
            72.0
          ],
          "varname": "x_a_grain_width",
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
              "parameter_longname": "x_a_grain_width",
              "parameter_shortname": "Grain stereo",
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
          "id": "obj-317",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            38.0,
            510.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            510.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_a_grain_width",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-318",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            39.0,
            571.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            39.0,
            571.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_a_grain_width",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_a_grain_width"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-319",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1805.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_grain_width x_a_grain_width 0.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-320",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1805.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_grain_width"
        }
      },
      {
        "box": {
          "id": "obj-321",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            668.0,
            334.0,
            132.0,
            24.0
          ],
          "text": "Waveform",
          "presentation": 1,
          "presentation_rect": [
            668.0,
            334.0,
            132.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "model_b_0_obj-321",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-322",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            668.0,
            360.0,
            132.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            360.0,
            132.0,
            28.0
          ],
          "varname": "x_b_wave",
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
          "hidden": 0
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
            1805.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_wave"
        }
      },
      {
        "box": {
          "id": "obj-324",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            813.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            813.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_b_pw",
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
              "parameter_longname": "x_b_pw",
              "parameter_shortname": "Pulse width",
              "parameter_type": 0,
              "parameter_mmin": 0.02,
              "parameter_mmax": 0.98,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.5
              ],
              "parameter_unitstyle": 1,
              "parameter_modmode": 0
            }
          },
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-325",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            813.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            813.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_pw",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-326",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            814.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            814.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_pw",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_pw"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-327",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1860.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_pw x_b_pw 0.02 0.98"
        }
      },
      {
        "box": {
          "id": "obj-328",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1860.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_pw"
        }
      },
      {
        "box": {
          "id": "obj-329",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            668.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_b_position",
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
              "parameter_longname": "x_b_position",
              "parameter_shortname": "Position",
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
          "id": "obj-330",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            668.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_position",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-331",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            669.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            669.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_position",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_position"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-332",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1860.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_position x_b_position 0.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-333",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1860.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_position"
        }
      },
      {
        "box": {
          "id": "obj-334",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            813.0,
            334.0,
            132.0,
            24.0
          ],
          "text": "Navigation",
          "presentation": 1,
          "presentation_rect": [
            813.0,
            334.0,
            132.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "model_b_1_obj-334",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-335",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            813.0,
            360.0,
            132.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            813.0,
            360.0,
            132.0,
            28.0
          ],
          "varname": "x_b_navigation",
          "items": [
            "Linear",
            ",",
            "8 \u00d7 4 grid"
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
          "id": "obj-336",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1860.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_navigation"
        }
      },
      {
        "box": {
          "id": "obj-337",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_b_row",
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
              "parameter_longname": "x_b_row",
              "parameter_shortname": "Row",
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
          "id": "obj-338",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_row",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-339",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            959.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            959.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_row",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_row"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-340",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1860.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_row x_b_row 0.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-341",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1860.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_row"
        }
      },
      {
        "box": {
          "id": "obj-342",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1103.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1103.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_b_column",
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
              "parameter_longname": "x_b_column",
              "parameter_shortname": "Column",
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
          "id": "obj-343",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1103.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1103.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_column",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-344",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1104.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1104.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_column",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_column"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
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
            1915.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_column x_b_column 0.0 1.0"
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
            1915.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_column"
        }
      },
      {
        "box": {
          "id": "obj-347",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            668.0,
            422.0,
            132.0,
            24.0
          ],
          "text": "Frame blend",
          "presentation": 1,
          "presentation_rect": [
            668.0,
            422.0,
            132.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "model_b_1_obj-347",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-348",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            668.0,
            448.0,
            132.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            448.0,
            132.0,
            28.0
          ],
          "varname": "x_b_interp",
          "items": [
            "Stepped",
            ",",
            "Smooth"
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
          "id": "obj-349",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1915.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_interp"
        }
      },
      {
        "box": {
          "id": "obj-350",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            668.0,
            334.0,
            132.0,
            24.0
          ],
          "text": "Partial count",
          "presentation": 1,
          "presentation_rect": [
            668.0,
            334.0,
            132.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "model_b_2_obj-350",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-351",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            668.0,
            360.0,
            120.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            360.0,
            120.0,
            28.0
          ],
          "varname": "x_b_partials",
          "minimum": 1,
          "maximum": 32,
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
          "fontsize": 15,
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-352",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1915.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_partials"
        }
      },
      {
        "box": {
          "id": "obj-353",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            813.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            813.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_b_stretch",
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
              "parameter_longname": "x_b_stretch",
              "parameter_shortname": "Ratio stretch",
              "parameter_type": 0,
              "parameter_mmin": 0.25,
              "parameter_mmax": 3.0,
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
          "id": "obj-354",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            813.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            813.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_stretch",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-355",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            814.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            814.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_stretch",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_stretch"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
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
            1915.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_stretch x_b_stretch 0.25 3.0"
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
            1915.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_stretch"
        }
      },
      {
        "box": {
          "id": "obj-358",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_b_tilt",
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
              "parameter_longname": "x_b_tilt",
              "parameter_shortname": "Spectral tilt",
              "parameter_type": 0,
              "parameter_mmin": -2.0,
              "parameter_mmax": 2.0,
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
          "id": "obj-359",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_tilt",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-360",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            959.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            959.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_tilt",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_tilt"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-361",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1915.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_tilt x_b_tilt -2.0 2.0"
        }
      },
      {
        "box": {
          "id": "obj-362",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1970.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_tilt"
        }
      },
      {
        "box": {
          "id": "obj-363",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1103.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1103.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_b_odd_even",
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
              "parameter_longname": "x_b_odd_even",
              "parameter_shortname": "Odd / even",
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
          "id": "obj-364",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1103.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1103.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_odd_even",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-365",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1104.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1104.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_odd_even",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_odd_even"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-366",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1970.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_odd_even x_b_odd_even -1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-367",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1970.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_odd_even"
        }
      },
      {
        "box": {
          "id": "obj-368",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            668.0,
            334.0,
            132.0,
            24.0
          ],
          "text": "Voice count",
          "presentation": 1,
          "presentation_rect": [
            668.0,
            334.0,
            132.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "model_b_3_obj-368",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-369",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            668.0,
            360.0,
            120.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            360.0,
            120.0,
            28.0
          ],
          "varname": "x_b_voices",
          "minimum": 1,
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
          "fontsize": 15,
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-370",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1970.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_voices"
        }
      },
      {
        "box": {
          "id": "obj-371",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            813.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            813.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_b_ensemble_detune",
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
              "parameter_longname": "x_b_ensemble_detune",
              "parameter_shortname": "Detune cents",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 100.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                12.0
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
          "id": "obj-372",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            813.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            813.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_ensemble_detune",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-373",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            814.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            814.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_ensemble_detune",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_ensemble_detune"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-374",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1970.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_ensemble_detune x_b_ensemble_detune 0.0 100.0"
        }
      },
      {
        "box": {
          "id": "obj-375",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1970.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_ensemble_detune"
        }
      },
      {
        "box": {
          "id": "obj-376",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_b_ensemble_spread",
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
              "parameter_longname": "x_b_ensemble_spread",
              "parameter_shortname": "Stereo spread",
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
          "id": "obj-377",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_ensemble_spread",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-378",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            959.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            959.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_ensemble_spread",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_ensemble_spread"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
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
            1970.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_ensemble_spread x_b_ensemble_spread 0.0 1.0"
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
            2025.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_ensemble_spread"
        }
      },
      {
        "box": {
          "id": "obj-381",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1103.0,
            334.0,
            132.0,
            24.0
          ],
          "text": "Voice waveform",
          "presentation": 1,
          "presentation_rect": [
            1103.0,
            334.0,
            132.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "model_b_3_obj-381",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-382",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            1103.0,
            360.0,
            132.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            1103.0,
            360.0,
            132.0,
            28.0
          ],
          "varname": "x_b_ensemble_wave",
          "items": [
            "Sine",
            ",",
            "Triangle",
            ",",
            "Saw"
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
          "id": "obj-383",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2025.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_ensemble_wave"
        }
      },
      {
        "box": {
          "id": "obj-384",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            668.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_b_pd_bend",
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
              "parameter_longname": "x_b_pd_bend",
              "parameter_shortname": "Phase bend",
              "parameter_type": 0,
              "parameter_mmin": -0.95,
              "parameter_mmax": 0.95,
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
          "id": "obj-385",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            668.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_pd_bend",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-386",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            669.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            669.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_pd_bend",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_pd_bend"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-387",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2025.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_pd_bend x_b_pd_bend -0.95 0.95"
        }
      },
      {
        "box": {
          "id": "obj-388",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2025.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_pd_bend"
        }
      },
      {
        "box": {
          "id": "obj-389",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            813.0,
            334.0,
            132.0,
            24.0
          ],
          "text": "Phase mapping",
          "presentation": 1,
          "presentation_rect": [
            813.0,
            334.0,
            132.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "model_b_4_obj-389",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-390",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            813.0,
            360.0,
            132.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            813.0,
            360.0,
            132.0,
            28.0
          ],
          "varname": "x_b_pd_shape",
          "items": [
            "Breakpoint",
            ",",
            "Sinusoidal",
            ",",
            "Resonant window"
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
          "id": "obj-391",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2025.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_pd_shape"
        }
      },
      {
        "box": {
          "id": "obj-392",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_b_pd_resonance",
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
              "parameter_longname": "x_b_pd_resonance",
              "parameter_shortname": "Resonance ratio",
              "parameter_type": 0,
              "parameter_mmin": 1.0,
              "parameter_mmax": 16.0,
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
          "id": "obj-393",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_pd_resonance",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-394",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            959.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            959.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_pd_resonance",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_pd_resonance"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-395",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2025.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_pd_resonance x_b_pd_resonance 1.0 16.0"
        }
      },
      {
        "box": {
          "id": "obj-396",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2025.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_pd_resonance"
        }
      },
      {
        "box": {
          "id": "obj-397",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            668.0,
            334.0,
            132.0,
            24.0
          ],
          "text": "Surface",
          "presentation": 1,
          "presentation_rect": [
            668.0,
            334.0,
            132.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "model_b_5_obj-397",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-398",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            668.0,
            360.0,
            132.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            360.0,
            132.0,
            28.0
          ],
          "varname": "x_b_terrain_surface",
          "items": [
            "Crossed sines",
            ",",
            "Radial ripples",
            ",",
            "Saddle",
            ",",
            "Sine product"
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
          "id": "obj-399",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2080.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_terrain_surface"
        }
      },
      {
        "box": {
          "id": "obj-400",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            813.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            813.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_b_terrain_x",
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
              "parameter_longname": "x_b_terrain_x",
              "parameter_shortname": "X offset",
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
          "id": "obj-401",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            813.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            813.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_terrain_x",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-402",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            814.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            814.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_terrain_x",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_terrain_x"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-403",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2080.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_terrain_x x_b_terrain_x -1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-404",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2080.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_terrain_x"
        }
      },
      {
        "box": {
          "id": "obj-405",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_b_terrain_y",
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
              "parameter_longname": "x_b_terrain_y",
              "parameter_shortname": "Y offset",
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
          "id": "obj-406",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_terrain_y",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-407",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            959.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            959.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_terrain_y",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_terrain_y"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-408",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2080.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_terrain_y x_b_terrain_y -1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-409",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2080.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_terrain_y"
        }
      },
      {
        "box": {
          "id": "obj-410",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1103.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1103.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_b_terrain_radius",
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
              "parameter_longname": "x_b_terrain_radius",
              "parameter_shortname": "Orbit radius",
              "parameter_type": 0,
              "parameter_mmin": 0.01,
              "parameter_mmax": 2.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.7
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
          "id": "obj-411",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1103.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1103.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_terrain_radius",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-412",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1104.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1104.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_terrain_radius",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_terrain_radius"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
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
            2080.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_terrain_radius x_b_terrain_radius 0.01 2.0"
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
            2080.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_terrain_radius"
        }
      },
      {
        "box": {
          "id": "obj-415",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            668.0,
            422.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "x_b_terrain_ratio",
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
              "parameter_longname": "x_b_terrain_ratio",
              "parameter_shortname": "Y / X ratio",
              "parameter_type": 0,
              "parameter_mmin": 0.125,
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
          "id": "obj-416",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            668.0,
            422.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_terrain_ratio",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-417",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            669.0,
            483.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            669.0,
            483.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_terrain_ratio",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_terrain_ratio"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-418",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2135.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_terrain_ratio x_b_terrain_ratio 0.125 8.0"
        }
      },
      {
        "box": {
          "id": "obj-419",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2135.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_terrain_ratio"
        }
      },
      {
        "box": {
          "id": "obj-420",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            813.0,
            422.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            813.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "x_b_terrain_warp",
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
              "parameter_longname": "x_b_terrain_warp",
              "parameter_shortname": "Surface detail",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.2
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
          "id": "obj-421",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            813.0,
            422.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            813.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_terrain_warp",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-422",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            814.0,
            483.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            814.0,
            483.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_terrain_warp",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_terrain_warp"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-423",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2135.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_terrain_warp x_b_terrain_warp 0.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-424",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2135.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_terrain_warp"
        }
      },
      {
        "box": {
          "id": "obj-425",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            668.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_b_scan_speed",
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
              "parameter_longname": "x_b_scan_speed",
              "parameter_shortname": "Motion speed",
              "parameter_type": 0,
              "parameter_mmin": 0.1,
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
          "id": "obj-426",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            668.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_scan_speed",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-427",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            669.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            669.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_scan_speed",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_scan_speed"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-428",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2135.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_scan_speed x_b_scan_speed 0.1 8.0"
        }
      },
      {
        "box": {
          "id": "obj-429",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2135.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_scan_speed"
        }
      },
      {
        "box": {
          "id": "obj-430",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            813.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            813.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_b_scan_tension",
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
              "parameter_longname": "x_b_scan_tension",
              "parameter_shortname": "Spring tension",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.25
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
          "id": "obj-431",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            813.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            813.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_scan_tension",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-432",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            814.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            814.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_scan_tension",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_scan_tension"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-433",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2135.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_scan_tension x_b_scan_tension 0.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-434",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2190.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_scan_tension"
        }
      },
      {
        "box": {
          "id": "obj-435",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_b_scan_damping",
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
              "parameter_longname": "x_b_scan_damping",
              "parameter_shortname": "Damping",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.08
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
          "id": "obj-436",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_scan_damping",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-437",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            959.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            959.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_scan_damping",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_scan_damping"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-438",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2190.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_scan_damping x_b_scan_damping 0.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-439",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2190.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_scan_damping"
        }
      },
      {
        "box": {
          "id": "obj-440",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1103.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1103.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_b_scan_strike",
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
              "parameter_longname": "x_b_scan_strike",
              "parameter_shortname": "Strike position",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.25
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
          "id": "obj-441",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1103.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1103.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_scan_strike",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-442",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1104.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1104.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_scan_strike",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_scan_strike"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-443",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2190.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_scan_strike x_b_scan_strike 0.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-444",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2190.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_scan_strike"
        }
      },
      {
        "box": {
          "id": "obj-445",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            668.0,
            422.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "x_b_scan_excite",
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
              "parameter_longname": "x_b_scan_excite",
              "parameter_shortname": "Strike energy",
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
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-446",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            668.0,
            422.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_scan_excite",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-447",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            669.0,
            483.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            669.0,
            483.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_scan_excite",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_scan_excite"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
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
            2190.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_scan_excite x_b_scan_excite 0.0 1.0"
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
            2190.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_scan_excite"
        }
      },
      {
        "box": {
          "id": "obj-450",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            813.0,
            422.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            813.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "x_b_scan_input",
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
              "parameter_longname": "x_b_scan_input",
              "parameter_shortname": "Audio excitation",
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
          "id": "obj-451",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            813.0,
            422.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            813.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_scan_input",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-452",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            814.0,
            483.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            814.0,
            483.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_scan_input",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_scan_input"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-453",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2245.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_scan_input x_b_scan_input 0.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-454",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2245.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_scan_input"
        }
      },
      {
        "box": {
          "id": "obj-455",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            668.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_b_analysis_hz",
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
              "parameter_longname": "x_b_analysis_hz",
              "parameter_shortname": "Analysis Hz",
              "parameter_type": 0,
              "parameter_mmin": 20.0,
              "parameter_mmax": 2000.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                220.0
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
          "id": "obj-456",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            668.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_analysis_hz",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-457",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            669.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            669.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_analysis_hz",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_analysis_hz"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-458",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2245.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_analysis_hz x_b_analysis_hz 20.0 2000.0"
        }
      },
      {
        "box": {
          "id": "obj-459",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2245.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_analysis_hz"
        }
      },
      {
        "box": {
          "id": "obj-460",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            813.0,
            334.0,
            132.0,
            24.0
          ],
          "text": "Spectrum source",
          "presentation": 1,
          "presentation_rect": [
            813.0,
            334.0,
            132.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "model_b_7_obj-460",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-461",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            813.0,
            360.0,
            132.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            813.0,
            360.0,
            132.0,
            28.0
          ],
          "varname": "x_b_spectral_mode",
          "items": [
            "Live analysis",
            ",",
            "Hold analysis",
            ",",
            "Stored spectra"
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
          "id": "obj-462",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2245.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_spectral_mode"
        }
      },
      {
        "box": {
          "id": "obj-463",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_b_spectral_time",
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
              "parameter_longname": "x_b_spectral_time",
              "parameter_shortname": "Response ms",
              "parameter_type": 0,
              "parameter_mmin": 5.0,
              "parameter_mmax": 2000.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                80.0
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
          "id": "obj-464",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_spectral_time",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-465",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            959.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            959.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_spectral_time",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_spectral_time"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-466",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2245.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_spectral_time x_b_spectral_time 5.0 2000.0"
        }
      },
      {
        "box": {
          "id": "obj-467",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2245.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_spectral_time"
        }
      },
      {
        "box": {
          "id": "obj-468",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1103.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1103.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_b_spectral_scan",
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
              "parameter_longname": "x_b_spectral_scan",
              "parameter_shortname": "Spectrum frame",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 15.0,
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
          "id": "obj-469",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1103.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1103.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_spectral_scan",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-470",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1104.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1104.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_spectral_scan",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_spectral_scan"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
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
            2300.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_spectral_scan x_b_spectral_scan 0.0 15.0"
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
            2300.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_spectral_scan"
        }
      },
      {
        "box": {
          "id": "obj-473",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            668.0,
            422.0,
            132.0,
            24.0
          ],
          "text": "Store slot",
          "presentation": 1,
          "presentation_rect": [
            668.0,
            422.0,
            132.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "model_b_7_obj-473",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-474",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            668.0,
            448.0,
            120.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            448.0,
            120.0,
            28.0
          ],
          "varname": "x_b_spectral_store",
          "minimum": 0,
          "maximum": 15,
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
          "fontsize": 15,
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-475",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2300.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_spectral_store"
        }
      },
      {
        "box": {
          "id": "obj-476",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            813.0,
            422.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            813.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "x_b_spectral_tilt",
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
              "parameter_longname": "x_b_spectral_tilt",
              "parameter_shortname": "Spectral tilt",
              "parameter_type": 0,
              "parameter_mmin": -2.0,
              "parameter_mmax": 2.0,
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
          "id": "obj-477",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            813.0,
            422.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            813.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_spectral_tilt",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-478",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            814.0,
            483.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            814.0,
            483.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_spectral_tilt",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_spectral_tilt"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-479",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2300.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_spectral_tilt x_b_spectral_tilt -2.0 2.0"
        }
      },
      {
        "box": {
          "id": "obj-480",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2300.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_spectral_tilt"
        }
      },
      {
        "box": {
          "id": "obj-481",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            958.0,
            422.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            958.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "x_b_spectral_blur",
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
              "parameter_longname": "x_b_spectral_blur",
              "parameter_shortname": "Spectral blur",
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
          "id": "obj-482",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            958.0,
            422.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            958.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_spectral_blur",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-483",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            959.0,
            483.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            959.0,
            483.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_spectral_blur",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_spectral_blur"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-484",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2300.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_spectral_blur x_b_spectral_blur 0.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-485",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2300.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_spectral_blur"
        }
      },
      {
        "box": {
          "id": "obj-486",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1103.0,
            422.0,
            132.0,
            24.0
          ],
          "text": "Partial shift",
          "presentation": 1,
          "presentation_rect": [
            1103.0,
            422.0,
            132.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "model_b_7_obj-486",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-487",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1103.0,
            448.0,
            120.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            1103.0,
            448.0,
            120.0,
            28.0
          ],
          "varname": "x_b_spectral_shift",
          "minimum": -16,
          "maximum": 16,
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
          "fontsize": 15,
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-488",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2355.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_spectral_shift"
        }
      },
      {
        "box": {
          "id": "obj-489",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            668.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_b_grain_position",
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
              "parameter_longname": "x_b_grain_position",
              "parameter_shortname": "Source position",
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
          "id": "obj-490",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            668.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_grain_position",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-491",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            669.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            669.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_grain_position",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_grain_position"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-492",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2355.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_grain_position x_b_grain_position 0.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-493",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2355.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_grain_position"
        }
      },
      {
        "box": {
          "id": "obj-494",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            813.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            813.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_b_grain_ms",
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
              "parameter_longname": "x_b_grain_ms",
              "parameter_shortname": "Grain ms",
              "parameter_type": 0,
              "parameter_mmin": 5.0,
              "parameter_mmax": 1000.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                120.0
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
          "id": "obj-495",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            813.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            813.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_grain_ms",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-496",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            814.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            814.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_grain_ms",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_grain_ms"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-497",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2355.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_grain_ms x_b_grain_ms 5.0 1000.0"
        }
      },
      {
        "box": {
          "id": "obj-498",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2355.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_grain_ms"
        }
      },
      {
        "box": {
          "id": "obj-499",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_b_grain_density",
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
              "parameter_longname": "x_b_grain_density",
              "parameter_shortname": "Density / s",
              "parameter_type": 0,
              "parameter_mmin": 0.25,
              "parameter_mmax": 100.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                12.0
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
          "id": "obj-500",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            958.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_grain_density",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-501",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            959.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            959.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_grain_density",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_grain_density"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-502",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2355.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_grain_density x_b_grain_density 0.25 100.0"
        }
      },
      {
        "box": {
          "id": "obj-503",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2355.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_grain_density"
        }
      },
      {
        "box": {
          "id": "obj-504",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1103.0,
            334.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1103.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "x_b_grain_pitch",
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
              "parameter_longname": "x_b_grain_pitch",
              "parameter_shortname": "Transpose st",
              "parameter_type": 0,
              "parameter_mmin": -36.0,
              "parameter_mmax": 36.0,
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
          "id": "obj-505",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1103.0,
            334.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1103.0,
            334.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_grain_pitch",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-506",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1104.0,
            395.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1104.0,
            395.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_grain_pitch",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_grain_pitch"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-507",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2410.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_grain_pitch x_b_grain_pitch -36.0 36.0"
        }
      },
      {
        "box": {
          "id": "obj-508",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2410.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_grain_pitch"
        }
      },
      {
        "box": {
          "id": "obj-509",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            668.0,
            422.0,
            132.0,
            24.0
          ],
          "text": "Source root MIDI",
          "presentation": 1,
          "presentation_rect": [
            668.0,
            422.0,
            132.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "model_b_8_obj-509",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-510",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            668.0,
            448.0,
            120.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            448.0,
            120.0,
            28.0
          ],
          "varname": "x_b_grain_root",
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
          "fontsize": 15,
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-511",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2410.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_grain_root"
        }
      },
      {
        "box": {
          "id": "obj-512",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            813.0,
            422.0,
            132.0,
            24.0
          ],
          "text": "Reverse",
          "presentation": 1,
          "presentation_rect": [
            813.0,
            422.0,
            132.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "model_b_8_obj-512",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-513",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            813.0,
            448.0,
            132.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            813.0,
            448.0,
            132.0,
            28.0
          ],
          "varname": "x_b_grain_reverse",
          "items": [
            "Forward",
            ",",
            "Reverse"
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
          "id": "obj-514",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2410.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_grain_reverse"
        }
      },
      {
        "box": {
          "id": "obj-515",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            958.0,
            422.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            958.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "x_b_grain_jitter",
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
              "parameter_longname": "x_b_grain_jitter",
              "parameter_shortname": "Position scatter",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.1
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
          "id": "obj-516",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            958.0,
            422.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            958.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_grain_jitter",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-517",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            959.0,
            483.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            959.0,
            483.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_grain_jitter",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_grain_jitter"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-518",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2410.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_grain_jitter x_b_grain_jitter 0.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-519",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2410.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_grain_jitter"
        }
      },
      {
        "box": {
          "id": "obj-520",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1103.0,
            422.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1103.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "x_b_grain_pitchrand",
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
              "parameter_longname": "x_b_grain_pitchrand",
              "parameter_shortname": "Pitch scatter st",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 24.0,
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
          "id": "obj-521",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1103.0,
            422.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1103.0,
            422.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_grain_pitchrand",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-522",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1104.0,
            483.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1104.0,
            483.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_grain_pitchrand",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_grain_pitchrand"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-523",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2410.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_grain_pitchrand x_b_grain_pitchrand 0.0 24.0"
        }
      },
      {
        "box": {
          "id": "obj-524",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2465.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_grain_pitchrand"
        }
      },
      {
        "box": {
          "id": "obj-525",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            668.0,
            510.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            510.0,
            110.0,
            72.0
          ],
          "varname": "x_b_grain_width",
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
              "parameter_longname": "x_b_grain_width",
              "parameter_shortname": "Grain stereo",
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
          "id": "obj-526",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            668.0,
            510.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            510.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_b_grain_width",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-527",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            669.0,
            571.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            669.0,
            571.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_b_grain_width",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_b_grain_width"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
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
            2465.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_grain_width x_b_grain_width 0.0 1.0"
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
            2465.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_grain_width"
        }
      },
      {
        "box": {
          "id": "obj-530",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            20.0,
            132.0,
            815.0,
            624.0
          ],
          "presentation": 1,
          "presentation_rect": [
            20.0,
            132.0,
            815.0,
            624.0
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
          "varname": "page1_obj-530",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-531",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            852.0,
            132.0,
            408.0,
            624.0
          ],
          "presentation": 1,
          "presentation_rect": [
            852.0,
            132.0,
            408.0,
            624.0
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
          "varname": "page1_obj-531",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-532",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            42.0,
            150.0,
            750.0,
            28.0
          ],
          "text": "OSCILLATOR INTERACTION",
          "presentation": 1,
          "presentation_rect": [
            42.0,
            150.0,
            750.0,
            28.0
          ],
          "fontsize": 18,
          "fontname": "Arial",
          "textcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "varname": "page1_obj-532",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-533",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            46.0,
            204.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            46.0,
            204.0,
            110.0,
            72.0
          ],
          "varname": "x_ratio",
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
              "parameter_longname": "x_ratio",
              "parameter_shortname": "B / A ratio",
              "parameter_type": 0,
              "parameter_mmin": 0.125,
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
          "id": "obj-534",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            46.0,
            204.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            46.0,
            204.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_ratio",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-535",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            47.0,
            265.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            47.0,
            265.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_ratio",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_ratio"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-536",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2465.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_ratio x_ratio 0.125 8.0"
        }
      },
      {
        "box": {
          "id": "obj-537",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2465.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_ratio"
        }
      },
      {
        "box": {
          "id": "obj-538",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            240.0,
            204.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            240.0,
            204.0,
            110.0,
            72.0
          ],
          "varname": "x_fm_ab",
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
              "parameter_longname": "x_fm_ab",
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
          "id": "obj-539",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            240.0,
            204.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            240.0,
            204.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_fm_ab",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-540",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            241.0,
            265.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            241.0,
            265.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_fm_ab",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_fm_ab"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-541",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2465.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_fm_ab x_fm_ab 0.0 4.0"
        }
      },
      {
        "box": {
          "id": "obj-542",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2465.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_fm_ab"
        }
      },
      {
        "box": {
          "id": "obj-543",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            434.0,
            204.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            434.0,
            204.0,
            110.0,
            72.0
          ],
          "varname": "x_fm_ba",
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
              "parameter_longname": "x_fm_ba",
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
          "id": "obj-544",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            434.0,
            204.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            434.0,
            204.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_fm_ba",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-545",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            435.0,
            265.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            435.0,
            265.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_fm_ba",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_fm_ba"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-546",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2520.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_fm_ba x_fm_ba 0.0 4.0"
        }
      },
      {
        "box": {
          "id": "obj-547",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2520.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_fm_ba"
        }
      },
      {
        "box": {
          "id": "obj-548",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            628.0,
            204.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            628.0,
            204.0,
            110.0,
            72.0
          ],
          "varname": "x_pm_ab",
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
              "parameter_longname": "x_pm_ab",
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
          "id": "obj-549",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            628.0,
            204.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            628.0,
            204.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_pm_ab",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-550",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            629.0,
            265.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            629.0,
            265.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_pm_ab",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_pm_ab"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-551",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2520.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_pm_ab x_pm_ab 0.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-552",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2520.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_pm_ab"
        }
      },
      {
        "box": {
          "id": "obj-553",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            46.0,
            316.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            46.0,
            316.0,
            110.0,
            72.0
          ],
          "varname": "x_pm_ba",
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
              "parameter_longname": "x_pm_ba",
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
          "id": "obj-554",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            46.0,
            316.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            46.0,
            316.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_pm_ba",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-555",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            47.0,
            377.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            47.0,
            377.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_pm_ba",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_pm_ba"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-556",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2520.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_pm_ba x_pm_ba 0.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-557",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2520.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_pm_ba"
        }
      },
      {
        "box": {
          "id": "obj-558",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            240.0,
            316.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            240.0,
            316.0,
            110.0,
            72.0
          ],
          "varname": "x_feedback",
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
              "parameter_longname": "x_feedback",
              "parameter_shortname": "Self PM",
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
          "id": "obj-559",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            240.0,
            316.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            240.0,
            316.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_feedback",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-560",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            241.0,
            377.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            241.0,
            377.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_feedback",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_feedback"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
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
            2520.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_feedback x_feedback 0.0 1.0"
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
            2575.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_feedback"
        }
      },
      {
        "box": {
          "id": "obj-563",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            434.0,
            316.0,
            110.0,
            72.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            434.0,
            316.0,
            110.0,
            72.0
          ],
          "varname": "x_index",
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
              "parameter_longname": "x_index",
              "parameter_shortname": "FM / PM index",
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
          "id": "obj-564",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            434.0,
            316.0,
            110.0,
            72.0
          ],
          "presentation": 1,
          "presentation_rect": [
            434.0,
            316.0,
            110.0,
            72.0
          ],
          "varname": "mod_range_x_index",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-565",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            435.0,
            377.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            435.0,
            377.0,
            9.0,
            9.0
          ],
          "varname": "mod_badge_x_index",
          "filename": "global_motion_badge.js",
          "jsarguments": [
            "#1",
            "x_index"
          ],
          "border": 0,
          "ignoreclick": 1,
          "hint": "Show the global modulation routes assigned to this dial.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-566",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2575.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_index x_index 0.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-567",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2575.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_index"
        }
      },
      {
        "box": {
          "id": "obj-568",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            628.0,
            316.0,
            176.0,
            24.0
          ],
          "text": "Sync",
          "presentation": 1,
          "presentation_rect": [
            628.0,
            316.0,
            176.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page1_obj-568",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-569",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            628.0,
            342.0,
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
            628.0,
            342.0,
            176.0,
            28.0
          ],
          "varname": "x_sync",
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
          "id": "obj-570",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2575.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_sync"
        }
      },
      {
        "box": {
          "id": "obj-571",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            46.0,
            428.0,
            176.0,
            24.0
          ],
          "text": "Phase on trigger",
          "presentation": 1,
          "presentation_rect": [
            46.0,
            428.0,
            176.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page1_obj-571",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-572",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            46.0,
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
            46.0,
            454.0,
            176.0,
            28.0
          ],
          "varname": "x_reset",
          "items": [
            "Free-running",
            ",",
            "Restart phases"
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
          "id": "obj-573",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2575.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_reset"
        }
      },
      {
        "box": {
          "id": "obj-574",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            44.0,
            581.0,
            760.0,
            120.0
          ],
          "text": "FM changes frequency. PM moves the waveform read phase.\nEach direction uses the other source before its audible level control.\nSome source methods interpret phase and sync differently; read the method note.\nThe index scales FM, PM and self-feedback together.",
          "presentation": 1,
          "presentation_rect": [
            44.0,
            581.0,
            760.0,
            120.0
          ],
          "fontsize": 13,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page1_obj-574",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-575",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            875.0,
            150.0,
            360.0,
            28.0
          ],
          "text": "FLUX GESTURES",
          "presentation": 1,
          "presentation_rect": [
            875.0,
            150.0,
            360.0,
            28.0
          ],
          "fontsize": 18,
          "fontname": "Arial",
          "textcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "varname": "page1_obj-575",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-576",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            876.0,
            206.0,
            360.0,
            24.0
          ],
          "text": "Gesture 1",
          "presentation": 1,
          "presentation_rect": [
            876.0,
            206.0,
            360.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page1_obj-576",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-577",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            876.0,
            232.0,
            360.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            876.0,
            232.0,
            360.0,
            28.0
          ],
          "varname": "x_g1_target",
          "items": [
            "Off",
            ",",
            "A position / row",
            ",",
            "B position / row",
            ",",
            "A column / spread",
            ",",
            "B column / spread",
            ",",
            "A shape",
            ",",
            "B shape",
            ",",
            "A+B fold",
            ",",
            "FM / PM index",
            ",",
            "A+B pan",
            ",",
            "B pitch"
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
          "id": "obj-578",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2575.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_g1_target"
        }
      },
      {
        "box": {
          "id": "obj-579",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            876.0,
            308.0,
            360.0,
            24.0
          ],
          "text": "Gesture 2",
          "presentation": 1,
          "presentation_rect": [
            876.0,
            308.0,
            360.0,
            24.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page1_obj-579",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-580",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            876.0,
            334.0,
            360.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            876.0,
            334.0,
            360.0,
            28.0
          ],
          "varname": "x_g2_target",
          "items": [
            "Off",
            ",",
            "A position / row",
            ",",
            "B position / row",
            ",",
            "A column / spread",
            ",",
            "B column / spread",
            ",",
            "A shape",
            ",",
            "B shape",
            ",",
            "A+B fold",
            ",",
            "FM / PM index",
            ",",
            "A+B pan",
            ",",
            "B pitch"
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
          "id": "obj-581",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2575.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_g2_target"
        }
      },
      {
        "box": {
          "id": "obj-582",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            878.0,
            450.0,
            350.0,
            230.0
          ],
          "text": "These destinations belong to Expanded sources.\nInput calibration, gesture amount and slew\nremain in the FLUX / ES-8 window.\n\nSelect Manual / MIDI to play without hardware.\n\nSource levels can be zero while their\nmodulation remains active.",
          "presentation": 1,
          "presentation_rect": [
            878.0,
            450.0,
            350.0,
            230.0
          ],
          "fontsize": 13,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page1_obj-582",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-583",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            20.0,
            132.0,
            790.0,
            704.0
          ],
          "presentation": 1,
          "presentation_rect": [
            20.0,
            132.0,
            790.0,
            704.0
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
          "varname": "page2_obj-583",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-584",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            828.0,
            132.0,
            432.0,
            704.0
          ],
          "presentation": 1,
          "presentation_rect": [
            828.0,
            132.0,
            432.0,
            704.0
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
          "varname": "page2_obj-584",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-585",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            42.0,
            148.0,
            210.0,
            28.0
          ],
          "text": "WAVETABLE \u00b7 A",
          "presentation": 1,
          "presentation_rect": [
            42.0,
            148.0,
            210.0,
            28.0
          ],
          "fontsize": 18,
          "fontname": "Arial",
          "textcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "varname": "table_heading",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-586",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            42.0,
            188.0,
            210.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            42.0,
            188.0,
            210.0,
            28.0
          ],
          "varname": "mat_side",
          "items": [
            "Oscillator A",
            ",",
            "Oscillator B"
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
          "id": "obj-587",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2630.0,
            165.0,
            22.0
          ],
          "text": "prepend select_side"
        }
      },
      {
        "box": {
          "id": "obj-588",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2630.0,
            165.0,
            22.0
          ],
          "text": "prepend editor_side"
        }
      },
      {
        "box": {
          "id": "obj-589",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            276.0,
            164.0,
            138.0,
            20.0
          ],
          "text": "Frame (0\u201331)",
          "presentation": 1,
          "presentation_rect": [
            276.0,
            164.0,
            138.0,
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
          "varname": "page2_obj-589",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-590",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            276.0,
            188.0,
            138.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            276.0,
            188.0,
            138.0,
            28.0
          ],
          "varname": "mat_frame",
          "minimum": 0,
          "maximum": 31,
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
          "fontsize": 15,
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-591",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2630.0,
            165.0,
            22.0
          ],
          "text": "prepend select_frame"
        }
      },
      {
        "box": {
          "id": "obj-592",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2630.0,
            165.0,
            22.0
          ],
          "text": "prepend selection_context"
        }
      },
      {
        "box": {
          "id": "obj-593",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            438.0,
            164.0,
            138.0,
            20.0
          ],
          "text": "Frames in bank",
          "presentation": 1,
          "presentation_rect": [
            438.0,
            164.0,
            138.0,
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
          "varname": "page2_obj-593",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-594",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            438.0,
            188.0,
            138.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            438.0,
            188.0,
            138.0,
            28.0
          ],
          "varname": "mat_count",
          "minimum": 1,
          "maximum": 32,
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
          "fontsize": 15,
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-595",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2630.0,
            165.0,
            22.0
          ],
          "text": "prepend frame_count"
        }
      },
      {
        "box": {
          "id": "obj-596",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            600.0,
            188.0,
            84.0,
            32.0
          ],
          "text": "FRAME \u2190",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            600.0,
            188.0,
            84.0,
            32.0
          ],
          "mode": 0,
          "texton": "FRAME \u2190",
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
          "varname": "action_move_selected_minus_1",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-597",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2630.0,
            165.0,
            22.0
          ],
          "text": "move_selected -1",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-598",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            696.0,
            188.0,
            90.0,
            32.0
          ],
          "text": "FRAME \u2192",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            696.0,
            188.0,
            90.0,
            32.0
          ],
          "mode": 0,
          "texton": "FRAME \u2192",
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
          "varname": "action_move_selected_1",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-599",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2630.0,
            165.0,
            22.0
          ],
          "text": "move_selected 1",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-600",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            42.0,
            226.0,
            180.0,
            32.0
          ],
          "text": "AUDITION FRAME",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            42.0,
            226.0,
            180.0,
            32.0
          ],
          "mode": 0,
          "texton": "AUDITION FRAME",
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
          "varname": "wave_audition",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-601",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2685.0,
            165.0,
            22.0
          ],
          "text": "audition_frame",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-602",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            234.0,
            222.0,
            552.0,
            18.0
          ],
          "text": "Applied",
          "presentation": 1,
          "presentation_rect": [
            234.0,
            222.0,
            552.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "wave_edit_status",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-603",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            234.0,
            240.0,
            552.0,
            18.0
          ],
          "text": "Editing frame 0",
          "presentation": 1,
          "presentation_rect": [
            234.0,
            240.0,
            552.0,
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
          "varname": "wave_scan_context",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-604",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            42.0,
            264.0,
            744.0,
            72.0
          ],
          "outlettype": [
            "int"
          ],
          "presentation": 1,
          "presentation_rect": [
            42.0,
            264.0,
            744.0,
            72.0
          ],
          "varname": "wave_bank_thumbnails",
          "filename": "wave_bank_thumbnails.js",
          "parameter_enable": 0,
          "hint": "Select a waveform thumbnail to edit its frame. The audible Position stays unchanged. A dot marks an unfinished draft. Arrows show the next eight frames.",
          "hidden": 1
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
            2685.0,
            165.0,
            22.0
          ],
          "text": "prepend thumbnail_frame"
        }
      },
      {
        "box": {
          "id": "obj-606",
          "maxclass": "multislider",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            42.0,
            344.0,
            744.0,
            170.0
          ],
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            42.0,
            344.0,
            744.0,
            170.0
          ],
          "varname": "mat_points",
          "size": 128,
          "settype": 1,
          "setminmax": [
            -1.0,
            1.0
          ],
          "setstyle": 1,
          "contdata": 1,
          "bgcolor": [
            0.055,
            0.065,
            0.08,
            1.0
          ],
          "slidercolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-607",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2685.0,
            165.0,
            22.0
          ],
          "text": "prepend draft_points"
        }
      },
      {
        "box": {
          "id": "obj-608",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            42.0,
            526.0,
            110.0,
            32.0
          ],
          "text": "APPLY",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            42.0,
            526.0,
            110.0,
            32.0
          ],
          "mode": 0,
          "texton": "APPLY",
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
          "varname": "wave_apply",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-609",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2685.0,
            165.0,
            22.0
          ],
          "text": "apply_draw",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-610",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            164.0,
            526.0,
            174.0,
            32.0
          ],
          "text": "APPLY & LISTEN",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            164.0,
            526.0,
            174.0,
            32.0
          ],
          "mode": 0,
          "texton": "APPLY & LISTEN",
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
          "varname": "wave_apply_listen",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-611",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2685.0,
            165.0,
            22.0
          ],
          "text": "apply_draw_listen",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-612",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            350.0,
            526.0,
            100.0,
            32.0
          ],
          "text": "PLAY",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            350.0,
            526.0,
            100.0,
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
          "varname": "wave_play",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-613",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2685.0,
            165.0,
            22.0
          ],
          "text": "play_stop",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-614",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            462.0,
            526.0,
            78.0,
            32.0
          ],
          "text": "UNDO",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            462.0,
            526.0,
            78.0,
            32.0
          ],
          "mode": 0,
          "texton": "UNDO",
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
          "varname": "wave_undo",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-615",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2685.0,
            165.0,
            22.0
          ],
          "text": "undo_material",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-616",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            552.0,
            526.0,
            78.0,
            32.0
          ],
          "text": "REDO",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            552.0,
            526.0,
            78.0,
            32.0
          ],
          "mode": 0,
          "texton": "REDO",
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
          "varname": "wave_redo",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-617",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2740.0,
            165.0,
            22.0
          ],
          "text": "redo_material",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-618",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            642.0,
            526.0,
            100.0,
            32.0
          ],
          "text": "REVERT",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            642.0,
            526.0,
            100.0,
            32.0
          ],
          "mode": 0,
          "texton": "REVERT",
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
          "varname": "wave_revert",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-619",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2740.0,
            165.0,
            22.0
          ],
          "text": "revert_wave",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-620",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            42.0,
            563.0,
            744.0,
            20.0
          ],
          "text": "Audition Frame solos this draft for 3 seconds. Apply & Listen starts the mix.",
          "presentation": 1,
          "presentation_rect": [
            42.0,
            563.0,
            744.0,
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
          "varname": "wave_operation_status",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-621",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            42.0,
            616.0,
            154.0,
            32.0
          ],
          "text": "IMPORT TABLE",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            42.0,
            616.0,
            154.0,
            32.0
          ],
          "mode": 0,
          "texton": "IMPORT TABLE",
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
          "varname": "action_open_table",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-622",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2740.0,
            165.0,
            22.0
          ],
          "text": "open_table",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-623",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            218.0,
            592.0,
            164.0,
            20.0
          ],
          "text": "Samples / frame",
          "presentation": 1,
          "presentation_rect": [
            218.0,
            592.0,
            164.0,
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
          "varname": "page2_obj-623",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-624",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            218.0,
            616.0,
            164.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            218.0,
            616.0,
            164.0,
            28.0
          ],
          "varname": "mat_import_size",
          "minimum": 16,
          "maximum": 16384,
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
          "fontsize": 15,
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-625",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            402.0,
            592.0,
            152.0,
            20.0
          ],
          "text": "Frames in file",
          "presentation": 1,
          "presentation_rect": [
            402.0,
            592.0,
            152.0,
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
          "varname": "page2_obj-625",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-626",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            402.0,
            616.0,
            152.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            402.0,
            616.0,
            152.0,
            28.0
          ],
          "varname": "mat_import_frames",
          "minimum": 1,
          "maximum": 32,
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
          "fontsize": 15,
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-627",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            42.0,
            659.0,
            170.0,
            18.0
          ],
          "text": "GENERATE WAVES",
          "presentation": 1,
          "presentation_rect": [
            42.0,
            659.0,
            170.0,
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
          "varname": "page2_obj-627",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-628",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            42.0,
            688.0,
            170.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            42.0,
            688.0,
            170.0,
            28.0
          ],
          "varname": "mat_basis",
          "items": [
            "Fourier",
            ",",
            "Walsh",
            ",",
            "Daubechies D4"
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
          "id": "obj-629",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            228.0,
            664.0,
            100.0,
            20.0
          ],
          "text": "Shape",
          "presentation": 1,
          "presentation_rect": [
            228.0,
            664.0,
            100.0,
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
          "varname": "page2_obj-629",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-630",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            228.0,
            688.0,
            100.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            228.0,
            688.0,
            100.0,
            28.0
          ],
          "varname": "mat_shape",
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
          "fontsize": 15,
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-631",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            342.0,
            664.0,
            100.0,
            20.0
          ],
          "text": "Brightness",
          "presentation": 1,
          "presentation_rect": [
            342.0,
            664.0,
            100.0,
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
          "varname": "page2_obj-631",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-632",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            342.0,
            688.0,
            100.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            342.0,
            688.0,
            100.0,
            28.0
          ],
          "varname": "mat_brightness",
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
          "fontsize": 15,
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-633",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            460.0,
            688.0,
            140.0,
            32.0
          ],
          "text": "REPLACE FRAME",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            460.0,
            688.0,
            140.0,
            32.0
          ],
          "mode": 0,
          "texton": "REPLACE FRAME",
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
          "varname": "action_generate_frame",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-634",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2740.0,
            165.0,
            22.0
          ],
          "text": "generate_frame",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-635",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            614.0,
            688.0,
            172.0,
            32.0
          ],
          "text": "REPLACE BANK",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            614.0,
            688.0,
            172.0,
            32.0
          ],
          "mode": 0,
          "texton": "REPLACE BANK",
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
          "varname": "action_generate_bank",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-636",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2740.0,
            165.0,
            22.0
          ],
          "text": "generate_bank",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-637",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            42.0,
            735.0,
            700.0,
            18.0
          ],
          "text": "CAPTURE A CYCLE FROM SOURCE AUDIO",
          "presentation": 1,
          "presentation_rect": [
            42.0,
            735.0,
            700.0,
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
          "varname": "page2_obj-637",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-638",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            42.0,
            757.0,
            154.0,
            20.0
          ],
          "text": "Start ms",
          "presentation": 1,
          "presentation_rect": [
            42.0,
            757.0,
            154.0,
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
          "varname": "page2_obj-638",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-639",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            42.0,
            781.0,
            154.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            42.0,
            781.0,
            154.0,
            28.0
          ],
          "varname": "mat_capture_start",
          "minimum": 0,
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
          "fontsize": 15,
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-640",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            218.0,
            757.0,
            154.0,
            20.0
          ],
          "text": "Cycle length ms",
          "presentation": 1,
          "presentation_rect": [
            218.0,
            757.0,
            154.0,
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
          "varname": "page2_obj-640",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-641",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            218.0,
            781.0,
            154.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            218.0,
            781.0,
            154.0,
            28.0
          ],
          "varname": "mat_capture_length",
          "minimum": 0.05,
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
          "fontsize": 15,
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-642",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            394.0,
            781.0,
            170.0,
            32.0
          ],
          "text": "CAPTURE FRAME",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            394.0,
            781.0,
            170.0,
            32.0
          ],
          "mode": 0,
          "texton": "CAPTURE FRAME",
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
          "varname": "action_capture_cycle",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-643",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2740.0,
            165.0,
            22.0
          ],
          "text": "capture_cycle",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-644",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            42.0,
            817.0,
            735.0,
            17.0
          ],
          "text": "Drafts stay with each frame. Undo restores committed material.",
          "presentation": 1,
          "presentation_rect": [
            42.0,
            817.0,
            735.0,
            17.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page2_obj-644",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-645",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            850.0,
            148.0,
            385.0,
            28.0
          ],
          "text": "PARTIAL / VOICE BANK \u00b7 A",
          "presentation": 1,
          "presentation_rect": [
            850.0,
            148.0,
            385.0,
            28.0
          ],
          "fontsize": 17,
          "fontname": "Arial",
          "textcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "varname": "partial_heading",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-646",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            852.0,
            188.0,
            250.0,
            20.0
          ],
          "text": "Partial / voice (0\u201331)",
          "presentation": 1,
          "presentation_rect": [
            852.0,
            188.0,
            250.0,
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
          "varname": "page2_obj-646",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-647",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            852.0,
            212.0,
            250.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            852.0,
            212.0,
            250.0,
            28.0
          ],
          "varname": "mat_partial",
          "minimum": 0,
          "maximum": 31,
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
          "fontsize": 15,
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-648",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2740.0,
            165.0,
            22.0
          ],
          "text": "prepend select_partial"
        }
      },
      {
        "box": {
          "id": "obj-649",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            852.0,
            280.0,
            172.0,
            20.0
          ],
          "text": "Frequency ratio",
          "presentation": 1,
          "presentation_rect": [
            852.0,
            280.0,
            172.0,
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
          "varname": "page2_obj-649",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-650",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            852.0,
            304.0,
            172.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            852.0,
            304.0,
            172.0,
            28.0
          ],
          "varname": "mat_ratio",
          "minimum": 0.0625,
          "maximum": 64,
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
          "fontsize": 15,
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-651",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2795.0,
            165.0,
            22.0
          ],
          "text": "prepend draft_partial ratio"
        }
      },
      {
        "box": {
          "id": "obj-652",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1046.0,
            280.0,
            172.0,
            20.0
          ],
          "text": "Amplitude",
          "presentation": 1,
          "presentation_rect": [
            1046.0,
            280.0,
            172.0,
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
          "varname": "page2_obj-652",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-653",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1046.0,
            304.0,
            172.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            1046.0,
            304.0,
            172.0,
            28.0
          ],
          "varname": "mat_amplitude",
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
          "fontsize": 15,
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-654",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2795.0,
            165.0,
            22.0
          ],
          "text": "prepend draft_partial amplitude"
        }
      },
      {
        "box": {
          "id": "obj-655",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            852.0,
            358.0,
            172.0,
            20.0
          ],
          "text": "Phase cycles",
          "presentation": 1,
          "presentation_rect": [
            852.0,
            358.0,
            172.0,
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
          "varname": "page2_obj-655",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-656",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            852.0,
            382.0,
            172.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            852.0,
            382.0,
            172.0,
            28.0
          ],
          "varname": "mat_phase",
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
          "fontsize": 15,
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-657",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2795.0,
            165.0,
            22.0
          ],
          "text": "prepend draft_partial phase"
        }
      },
      {
        "box": {
          "id": "obj-658",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1046.0,
            358.0,
            172.0,
            20.0
          ],
          "text": "Pan",
          "presentation": 1,
          "presentation_rect": [
            1046.0,
            358.0,
            172.0,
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
          "varname": "page2_obj-658",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-659",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1046.0,
            382.0,
            172.0,
            28.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            1046.0,
            382.0,
            172.0,
            28.0
          ],
          "varname": "mat_pan",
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
          "fontsize": 15,
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-660",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2795.0,
            165.0,
            22.0
          ],
          "text": "prepend draft_partial pan"
        }
      },
      {
        "box": {
          "id": "obj-661",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            852.0,
            425.0,
            380.0,
            18.0
          ],
          "text": "Applied",
          "presentation": 1,
          "presentation_rect": [
            852.0,
            425.0,
            380.0,
            18.0
          ],
          "fontsize": 12,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "partial_edit_status",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-662",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            850.0,
            456.0,
            90.0,
            32.0
          ],
          "text": "APPLY",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            850.0,
            456.0,
            90.0,
            32.0
          ],
          "mode": 0,
          "texton": "APPLY",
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
          "varname": "partial_apply",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-663",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2795.0,
            165.0,
            22.0
          ],
          "text": "apply_partial",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-664",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            950.0,
            456.0,
            164.0,
            32.0
          ],
          "text": "APPLY & LISTEN",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            950.0,
            456.0,
            164.0,
            32.0
          ],
          "mode": 0,
          "texton": "APPLY & LISTEN",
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
          "varname": "partial_apply_listen",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-665",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2795.0,
            165.0,
            22.0
          ],
          "text": "apply_partial_listen",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-666",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1124.0,
            456.0,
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
            1124.0,
            456.0,
            110.0,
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
          "varname": "partial_play",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-667",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2795.0,
            165.0,
            22.0
          ],
          "text": "play_stop",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-668",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            850.0,
            500.0,
            90.0,
            32.0
          ],
          "text": "UNDO",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            850.0,
            500.0,
            90.0,
            32.0
          ],
          "mode": 0,
          "texton": "UNDO",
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
          "varname": "partial_undo",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-669",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2850.0,
            165.0,
            22.0
          ],
          "text": "undo_material",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-670",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            950.0,
            500.0,
            90.0,
            32.0
          ],
          "text": "REDO",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            950.0,
            500.0,
            90.0,
            32.0
          ],
          "mode": 0,
          "texton": "REDO",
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
          "varname": "partial_redo",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-671",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2850.0,
            165.0,
            22.0
          ],
          "text": "redo_material",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-672",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1050.0,
            500.0,
            120.0,
            32.0
          ],
          "text": "REVERT",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            1050.0,
            500.0,
            120.0,
            32.0
          ],
          "mode": 0,
          "texton": "REVERT",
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
          "varname": "partial_revert",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-673",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2850.0,
            165.0,
            22.0
          ],
          "text": "revert_partial",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-674",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            850.0,
            550.0,
            384.0,
            32.0
          ],
          "text": "RESET HARMONIC BANK",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            850.0,
            550.0,
            384.0,
            32.0
          ],
          "mode": 0,
          "texton": "RESET HARMONIC BANK",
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
          "varname": "action_harmonic_bank",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-675",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2850.0,
            165.0,
            22.0
          ],
          "text": "harmonic_bank",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-676",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            852.0,
            596.0,
            380.0,
            40.0
          ],
          "text": "Apply keeps playback.\nApply & Listen starts the current mix.",
          "presentation": 1,
          "presentation_rect": [
            852.0,
            596.0,
            380.0,
            40.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "partial_operation_status",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-677",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            852.0,
            665.0,
            380.0,
            70.0
          ],
          "text": "Additive: up to 32 partials. Ensemble: first eight.\nEach partial keeps its unfinished edits.\nSAVE SOUND keeps the applied banks.",
          "presentation": 1,
          "presentation_rect": [
            852.0,
            665.0,
            380.0,
            70.0
          ],
          "fontsize": 12,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page2_obj-677",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-678",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            20.0,
            132.0,
            610.0,
            624.0
          ],
          "presentation": 1,
          "presentation_rect": [
            20.0,
            132.0,
            610.0,
            624.0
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
          "varname": "page3_obj-678",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-679",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            38.0,
            148.0,
            570.0,
            27.0
          ],
          "text": "AUDIO A",
          "presentation": 1,
          "presentation_rect": [
            38.0,
            148.0,
            570.0,
            27.0
          ],
          "fontsize": 18,
          "fontname": "Arial",
          "textcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "varname": "audio_heading_a",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-680",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            38.0,
            186.0,
            330.0,
            36.0
          ],
          "text": "No source loaded",
          "presentation": 1,
          "presentation_rect": [
            38.0,
            186.0,
            330.0,
            36.0
          ],
          "fontsize": 12,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "audio_status_a",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-681",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            38.0,
            242.0,
            144.0,
            32.0
          ],
          "text": "LOAD AUDIO",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            242.0,
            144.0,
            32.0
          ],
          "mode": 0,
          "texton": "LOAD AUDIO",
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
          "varname": "action_open_source_a",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-682",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2850.0,
            165.0,
            22.0
          ],
          "text": "open_source a",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-683",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            194.0,
            242.0,
            172.0,
            32.0
          ],
          "text": "LOAD & LISTEN",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            194.0,
            242.0,
            172.0,
            32.0
          ],
          "mode": 0,
          "texton": "LOAD & LISTEN",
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
          "varname": "action_open_source_listen_a",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-684",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2850.0,
            165.0,
            22.0
          ],
          "text": "open_source_listen a",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-685",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            378.0,
            242.0,
            110.0,
            32.0
          ],
          "text": "RECORD",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            378.0,
            242.0,
            110.0,
            32.0
          ],
          "mode": 0,
          "texton": "RECORD",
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
          "varname": "action_record_request_a",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-686",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2850.0,
            165.0,
            22.0
          ],
          "text": "record_request a",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-687",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            500.0,
            242.0,
            110.0,
            32.0
          ],
          "text": "STOP REC",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            500.0,
            242.0,
            110.0,
            32.0
          ],
          "mode": 0,
          "texton": "STOP REC",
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
          "varname": "action_record_stop_a",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-688",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2905.0,
            165.0,
            22.0
          ],
          "text": "record_stop a",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-689",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            470.0,
            298.0,
            138.0,
            18.0
          ],
          "text": "Record input",
          "presentation": 1,
          "presentation_rect": [
            470.0,
            298.0,
            138.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page3_obj-689",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-690",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            470.0,
            325.0,
            138.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            470.0,
            325.0,
            138.0,
            28.0
          ],
          "varname": "record_input_a",
          "items": [
            "Input 1",
            ",",
            "Input 2"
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
          "hint": "Max logical audio input. With the ES-8, these inputs may currently carry FLUX control voltages.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-691",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2905.0,
            165.0,
            22.0
          ],
          "text": "prepend record_input a"
        }
      },
      {
        "box": {
          "id": "obj-692",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            38.0,
            298.0,
            290.0,
            18.0
          ],
          "text": "Analysis / excitation source",
          "presentation": 1,
          "presentation_rect": [
            38.0,
            298.0,
            290.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page3_obj-692",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-693",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            38.0,
            325.0,
            340.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            325.0,
            340.0,
            28.0
          ],
          "varname": "audio_input_a",
          "items": [
            "Loaded audio loop",
            ",",
            "Live input 1",
            ",",
            "Live input 2"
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
          "hint": "Live input uses Max logical input 1 or 2. Select an input carrying audio; FLUX CV is a different signal.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-694",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2905.0,
            165.0,
            22.0
          ],
          "text": "prepend audio_input a"
        }
      },
      {
        "box": {
          "id": "obj-695",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            388.0,
            186.0,
            220.0,
            36.0
          ],
          "text": "Recording: idle",
          "presentation": 1,
          "presentation_rect": [
            388.0,
            186.0,
            220.0,
            36.0
          ],
          "fontsize": 12,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "record_status_a",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-696",
          "maxclass": "waveform~",
          "numinlets": 5,
          "numoutlets": 6,
          "patching_rect": [
            38.0,
            384.0,
            570.0,
            152.0
          ],
          "outlettype": [
            "float",
            "float",
            "float",
            "float",
            "float",
            "list"
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            384.0,
            570.0,
            152.0
          ],
          "varname": "source_wave_a",
          "buffername": "#1-sourceA",
          "bgcolor": [
            0.055,
            0.065,
            0.08,
            1.0
          ],
          "waveformcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "selectioncolor": [
            0.3,
            0.4,
            0.2,
            0.5
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-697",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            38.0,
            550.0,
            100.0,
            32.0
          ],
          "text": "PLAY",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            550.0,
            100.0,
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
          "varname": "audio_play_a",
          "hidden": 1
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
            2905.0,
            165.0,
            22.0
          ],
          "text": "play_stop",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-699",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            150.0,
            550.0,
            94.0,
            32.0
          ],
          "text": "UNDO",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            150.0,
            550.0,
            94.0,
            32.0
          ],
          "mode": 0,
          "texton": "UNDO",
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
          "varname": "audio_undo_a",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-700",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2905.0,
            165.0,
            22.0
          ],
          "text": "undo_material",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-701",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            256.0,
            550.0,
            94.0,
            32.0
          ],
          "text": "REDO",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            256.0,
            550.0,
            94.0,
            32.0
          ],
          "mode": 0,
          "texton": "REDO",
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
          "varname": "audio_redo_a",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-702",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2905.0,
            165.0,
            22.0
          ],
          "text": "redo_material",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-703",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            364.0,
            550.0,
            244.0,
            32.0
          ],
          "text": "Ready",
          "presentation": 1,
          "presentation_rect": [
            364.0,
            550.0,
            244.0,
            32.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "audio_operation_status_a",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-704",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            38.0,
            602.0,
            570.0,
            24.0
          ],
          "text": "SPECTRAL FRAME CAPTURE",
          "presentation": 1,
          "presentation_rect": [
            38.0,
            602.0,
            570.0,
            24.0
          ],
          "fontsize": 13,
          "fontname": "Arial",
          "textcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "varname": "page3_obj-704",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-705",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            38.0,
            638.0,
            180.0,
            20.0
          ],
          "text": "Store slot (0\u201315)",
          "presentation": 1,
          "presentation_rect": [
            38.0,
            638.0,
            180.0,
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
          "varname": "page3_obj-705",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-706",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            38.0,
            662.0,
            180.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            38.0,
            662.0,
            180.0,
            28.0
          ],
          "varname": "spectrum_slot_a",
          "minimum": 0,
          "maximum": 15,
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
          "fontsize": 15,
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-707",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2905.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_spectral_store"
        }
      },
      {
        "box": {
          "id": "obj-708",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            240.0,
            662.0,
            220.0,
            32.0
          ],
          "text": "CAPTURE SPECTRUM",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            240.0,
            662.0,
            220.0,
            32.0
          ],
          "mode": 0,
          "texton": "CAPTURE SPECTRUM",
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
          "varname": "action_capture_spectrum_a",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-709",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2960.0,
            165.0,
            22.0
          ],
          "text": "capture_spectrum a",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-710",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            38.0,
            716.0,
            570.0,
            36.0
          ],
          "text": "Spectral: match Analysis Hz to the source root, capture, then select Stored.\nRecord up to 10 seconds. Undo restores the preceding source or bank.",
          "presentation": 1,
          "presentation_rect": [
            38.0,
            716.0,
            570.0,
            36.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page3_obj-710",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-711",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            650.0,
            132.0,
            610.0,
            624.0
          ],
          "presentation": 1,
          "presentation_rect": [
            650.0,
            132.0,
            610.0,
            624.0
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
          "varname": "page3_obj-711",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-712",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            668.0,
            148.0,
            570.0,
            27.0
          ],
          "text": "AUDIO B",
          "presentation": 1,
          "presentation_rect": [
            668.0,
            148.0,
            570.0,
            27.0
          ],
          "fontsize": 18,
          "fontname": "Arial",
          "textcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "varname": "audio_heading_b",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-713",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            668.0,
            186.0,
            330.0,
            36.0
          ],
          "text": "No source loaded",
          "presentation": 1,
          "presentation_rect": [
            668.0,
            186.0,
            330.0,
            36.0
          ],
          "fontsize": 12,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "audio_status_b",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-714",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            668.0,
            242.0,
            144.0,
            32.0
          ],
          "text": "LOAD AUDIO",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            242.0,
            144.0,
            32.0
          ],
          "mode": 0,
          "texton": "LOAD AUDIO",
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
          "varname": "action_open_source_b",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-715",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2960.0,
            165.0,
            22.0
          ],
          "text": "open_source b",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-716",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            824.0,
            242.0,
            172.0,
            32.0
          ],
          "text": "LOAD & LISTEN",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            824.0,
            242.0,
            172.0,
            32.0
          ],
          "mode": 0,
          "texton": "LOAD & LISTEN",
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
          "varname": "action_open_source_listen_b",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-717",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2960.0,
            165.0,
            22.0
          ],
          "text": "open_source_listen b",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-718",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1008.0,
            242.0,
            110.0,
            32.0
          ],
          "text": "RECORD",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            1008.0,
            242.0,
            110.0,
            32.0
          ],
          "mode": 0,
          "texton": "RECORD",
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
          "varname": "action_record_request_b",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-719",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2960.0,
            165.0,
            22.0
          ],
          "text": "record_request b",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-720",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1130.0,
            242.0,
            110.0,
            32.0
          ],
          "text": "STOP REC",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            1130.0,
            242.0,
            110.0,
            32.0
          ],
          "mode": 0,
          "texton": "STOP REC",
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
          "varname": "action_record_stop_b",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-721",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2960.0,
            165.0,
            22.0
          ],
          "text": "record_stop b",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-722",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1100.0,
            298.0,
            138.0,
            18.0
          ],
          "text": "Record input",
          "presentation": 1,
          "presentation_rect": [
            1100.0,
            298.0,
            138.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page3_obj-722",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-723",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            1100.0,
            325.0,
            138.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            1100.0,
            325.0,
            138.0,
            28.0
          ],
          "varname": "record_input_b",
          "items": [
            "Input 1",
            ",",
            "Input 2"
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
          "hint": "Max logical audio input. With the ES-8, these inputs may currently carry FLUX control voltages.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-724",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2960.0,
            165.0,
            22.0
          ],
          "text": "prepend record_input b"
        }
      },
      {
        "box": {
          "id": "obj-725",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            668.0,
            298.0,
            290.0,
            18.0
          ],
          "text": "Analysis / excitation source",
          "presentation": 1,
          "presentation_rect": [
            668.0,
            298.0,
            290.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page3_obj-725",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-726",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            668.0,
            325.0,
            340.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            325.0,
            340.0,
            28.0
          ],
          "varname": "audio_input_b",
          "items": [
            "Loaded audio loop",
            ",",
            "Live input 1",
            ",",
            "Live input 2"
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
          "hint": "Live input uses Max logical input 1 or 2. Select an input carrying audio; FLUX CV is a different signal.",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-727",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2960.0,
            165.0,
            22.0
          ],
          "text": "prepend audio_input b"
        }
      },
      {
        "box": {
          "id": "obj-728",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1018.0,
            186.0,
            220.0,
            36.0
          ],
          "text": "Recording: idle",
          "presentation": 1,
          "presentation_rect": [
            1018.0,
            186.0,
            220.0,
            36.0
          ],
          "fontsize": 12,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "record_status_b",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-729",
          "maxclass": "waveform~",
          "numinlets": 5,
          "numoutlets": 6,
          "patching_rect": [
            668.0,
            384.0,
            570.0,
            152.0
          ],
          "outlettype": [
            "float",
            "float",
            "float",
            "float",
            "float",
            "list"
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            384.0,
            570.0,
            152.0
          ],
          "varname": "source_wave_b",
          "buffername": "#1-sourceB",
          "bgcolor": [
            0.055,
            0.065,
            0.08,
            1.0
          ],
          "waveformcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "selectioncolor": [
            0.3,
            0.4,
            0.2,
            0.5
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-730",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            668.0,
            550.0,
            100.0,
            32.0
          ],
          "text": "PLAY",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            550.0,
            100.0,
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
          "varname": "audio_play_b",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-731",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            3015.0,
            165.0,
            22.0
          ],
          "text": "play_stop",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-732",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            780.0,
            550.0,
            94.0,
            32.0
          ],
          "text": "UNDO",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            780.0,
            550.0,
            94.0,
            32.0
          ],
          "mode": 0,
          "texton": "UNDO",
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
          "varname": "audio_undo_b",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-733",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            3015.0,
            165.0,
            22.0
          ],
          "text": "undo_material",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-734",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            886.0,
            550.0,
            94.0,
            32.0
          ],
          "text": "REDO",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            886.0,
            550.0,
            94.0,
            32.0
          ],
          "mode": 0,
          "texton": "REDO",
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
          "varname": "audio_redo_b",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-735",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            3015.0,
            165.0,
            22.0
          ],
          "text": "redo_material",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-736",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            994.0,
            550.0,
            244.0,
            32.0
          ],
          "text": "Ready",
          "presentation": 1,
          "presentation_rect": [
            994.0,
            550.0,
            244.0,
            32.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "audio_operation_status_b",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-737",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            668.0,
            602.0,
            570.0,
            24.0
          ],
          "text": "SPECTRAL FRAME CAPTURE",
          "presentation": 1,
          "presentation_rect": [
            668.0,
            602.0,
            570.0,
            24.0
          ],
          "fontsize": 13,
          "fontname": "Arial",
          "textcolor": [
            0.73,
            0.9,
            0.43,
            1.0
          ],
          "varname": "page3_obj-737",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-738",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            668.0,
            638.0,
            180.0,
            20.0
          ],
          "text": "Store slot (0\u201315)",
          "presentation": 1,
          "presentation_rect": [
            668.0,
            638.0,
            180.0,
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
          "varname": "page3_obj-738",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-739",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            668.0,
            662.0,
            180.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            662.0,
            180.0,
            28.0
          ],
          "varname": "spectrum_slot_b",
          "minimum": 0,
          "maximum": 15,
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
          "fontsize": 15,
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-740",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            3015.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_spectral_store"
        }
      },
      {
        "box": {
          "id": "obj-741",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            870.0,
            662.0,
            220.0,
            32.0
          ],
          "text": "CAPTURE SPECTRUM",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            870.0,
            662.0,
            220.0,
            32.0
          ],
          "mode": 0,
          "texton": "CAPTURE SPECTRUM",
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
          "varname": "action_capture_spectrum_b",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-742",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            3015.0,
            165.0,
            22.0
          ],
          "text": "capture_spectrum b",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-743",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            668.0,
            716.0,
            570.0,
            36.0
          ],
          "text": "Spectral: match Analysis Hz to the source root, capture, then select Stored.\nRecord up to 10 seconds. Undo restores the preceding source or bank.",
          "presentation": 1,
          "presentation_rect": [
            668.0,
            716.0,
            570.0,
            36.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "page3_obj-743",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-744",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            849.0,
            1220.0,
            18.0
          ],
          "text": "No material changes to undo",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            849.0,
            1220.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "history_status"
        }
      },
      {
        "box": {
          "id": "obj-745",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            24.0,
            874.0,
            1220.0,
            30.0
          ],
          "text": "Preparing editable material banks\u2026",
          "presentation": 1,
          "presentation_rect": [
            24.0,
            874.0,
            1220.0,
            30.0
          ],
          "fontsize": 12,
          "fontname": "Arial",
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "varname": "mat_status"
        }
      },
      {
        "box": {
          "id": "obj-746",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            24.0,
            908.0,
            168.0,
            32.0
          ],
          "text": "SAVE WORKSPACE",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            24.0,
            908.0,
            168.0,
            32.0
          ],
          "mode": 0,
          "texton": "SAVE WORKSPACE",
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
          "varname": "workspace_save"
        }
      },
      {
        "box": {
          "id": "obj-747",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            3015.0,
            165.0,
            22.0
          ],
          "text": "save_workspace",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-748",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            204.0,
            908.0,
            184.0,
            32.0
          ],
          "text": "RECOVER WORKSPACE",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            204.0,
            908.0,
            184.0,
            32.0
          ],
          "mode": 0,
          "texton": "RECOVER WORKSPACE",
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
          "varname": "workspace_recover"
        }
      },
      {
        "box": {
          "id": "obj-749",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            3015.0,
            165.0,
            22.0
          ],
          "text": "recover_workspace",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-750",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            402.0,
            912.0,
            842.0,
            22.0
          ],
          "text": "Preparing workspace recovery\u2026",
          "presentation": 1,
          "presentation_rect": [
            402.0,
            912.0,
            842.0,
            22.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.61,
            0.67,
            0.7,
            1.0
          ],
          "varname": "workspace_status"
        }
      },
      {
        "box": {
          "id": "obj-751",
          "maxclass": "newobj",
          "numinlets": 10,
          "numoutlets": 6,
          "patching_rect": [
            20.0,
            3070.0,
            165.0,
            22.0
          ],
          "text": "gen~ expanded_core_v061",
          "outlettype": [
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal"
          ],
          "varname": "expanded_gen"
        }
      },
      {
        "box": {
          "id": "obj-752",
          "maxclass": "inlet",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            920.0,
            30.0,
            30.0
          ],
          "outlettype": [
            "signal"
          ],
          "index": 1
        }
      },
      {
        "box": {
          "id": "obj-753",
          "maxclass": "inlet",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            100.0,
            920.0,
            30.0,
            30.0
          ],
          "outlettype": [
            "signal"
          ],
          "index": 2
        }
      },
      {
        "box": {
          "id": "obj-754",
          "maxclass": "inlet",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            180.0,
            920.0,
            30.0,
            30.0
          ],
          "outlettype": [
            "signal"
          ],
          "index": 3
        }
      },
      {
        "box": {
          "id": "obj-755",
          "maxclass": "inlet",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            260.0,
            920.0,
            30.0,
            30.0
          ],
          "outlettype": [
            "signal"
          ],
          "index": 4
        }
      },
      {
        "box": {
          "id": "obj-756",
          "maxclass": "inlet",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            340.0,
            920.0,
            30.0,
            30.0
          ],
          "outlettype": [
            "signal"
          ],
          "index": 5
        }
      },
      {
        "box": {
          "id": "obj-757",
          "maxclass": "inlet",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            420.0,
            920.0,
            30.0,
            30.0
          ],
          "outlettype": [
            "signal"
          ],
          "index": 6
        }
      },
      {
        "box": {
          "id": "obj-758",
          "maxclass": "inlet",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            500.0,
            920.0,
            30.0,
            30.0
          ],
          "outlettype": [
            "signal"
          ],
          "index": 7
        }
      },
      {
        "box": {
          "id": "obj-759",
          "maxclass": "inlet",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            580.0,
            920.0,
            30.0,
            30.0
          ],
          "outlettype": [
            "signal"
          ],
          "index": 8
        }
      },
      {
        "box": {
          "id": "obj-760",
          "maxclass": "outlet",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            20.0,
            980.0,
            30.0,
            30.0
          ],
          "index": 1
        }
      },
      {
        "box": {
          "id": "obj-761",
          "maxclass": "outlet",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            100.0,
            980.0,
            30.0,
            30.0
          ],
          "index": 2
        }
      },
      {
        "box": {
          "id": "obj-762",
          "maxclass": "outlet",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            180.0,
            980.0,
            30.0,
            30.0
          ],
          "index": 3
        }
      },
      {
        "box": {
          "id": "obj-763",
          "maxclass": "outlet",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            260.0,
            980.0,
            30.0,
            30.0
          ],
          "index": 4
        }
      },
      {
        "box": {
          "id": "obj-764",
          "maxclass": "outlet",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            340.0,
            980.0,
            30.0,
            30.0
          ],
          "index": 5
        }
      },
      {
        "box": {
          "id": "obj-765",
          "maxclass": "outlet",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            420.0,
            980.0,
            30.0,
            30.0
          ],
          "index": 6
        }
      },
      {
        "box": {
          "id": "obj-766",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            3070.0,
            165.0,
            22.0
          ],
          "text": "r #1-expanded-params"
        }
      },
      {
        "box": {
          "id": "obj-767",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            3070.0,
            165.0,
            22.0
          ],
          "text": "prepend reflect"
        }
      },
      {
        "box": {
          "id": "obj-768",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            560.0,
            3070.0,
            165.0,
            22.0
          ],
          "text": "buffer~ #1-wtA 1. 1",
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "buffer_wtA"
        }
      },
      {
        "box": {
          "id": "obj-769",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            3070.0,
            165.0,
            22.0
          ],
          "text": "loadmess wtA #1-wtA"
        }
      },
      {
        "box": {
          "id": "obj-770",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            920.0,
            3070.0,
            165.0,
            22.0
          ],
          "text": "buffer~ #1-wtB 1. 1",
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "buffer_wtB"
        }
      },
      {
        "box": {
          "id": "obj-771",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            3070.0,
            165.0,
            22.0
          ],
          "text": "loadmess wtB #1-wtB"
        }
      },
      {
        "box": {
          "id": "obj-772",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            20.0,
            3125.0,
            165.0,
            22.0
          ],
          "text": "buffer~ #1-auditionWT 1. 1",
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "buffer_auditionWT"
        }
      },
      {
        "box": {
          "id": "obj-773",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            3125.0,
            165.0,
            22.0
          ],
          "text": "loadmess auditionWT #1-auditionWT"
        }
      },
      {
        "box": {
          "id": "obj-774",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            380.0,
            3125.0,
            165.0,
            22.0
          ],
          "text": "buffer~ #1-partialA 1. 4",
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "buffer_partialA"
        }
      },
      {
        "box": {
          "id": "obj-775",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            3125.0,
            165.0,
            22.0
          ],
          "text": "loadmess partialA #1-partialA"
        }
      },
      {
        "box": {
          "id": "obj-776",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            740.0,
            3125.0,
            165.0,
            22.0
          ],
          "text": "buffer~ #1-partialB 1. 4",
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "buffer_partialB"
        }
      },
      {
        "box": {
          "id": "obj-777",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            3125.0,
            165.0,
            22.0
          ],
          "text": "loadmess partialB #1-partialB"
        }
      },
      {
        "box": {
          "id": "obj-778",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1100.0,
            3125.0,
            165.0,
            22.0
          ],
          "text": "buffer~ #1-sourceA 1. 1",
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "buffer_sourceA"
        }
      },
      {
        "box": {
          "id": "obj-779",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            3180.0,
            165.0,
            22.0
          ],
          "text": "loadmess sourceA #1-sourceA"
        }
      },
      {
        "box": {
          "id": "obj-780",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            3180.0,
            165.0,
            22.0
          ],
          "text": "buffer~ #1-sourceB 1. 1",
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "buffer_sourceB"
        }
      },
      {
        "box": {
          "id": "obj-781",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            3180.0,
            165.0,
            22.0
          ],
          "text": "loadmess sourceB #1-sourceB"
        }
      },
      {
        "box": {
          "id": "obj-782",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            560.0,
            3180.0,
            165.0,
            22.0
          ],
          "text": "buffer~ #1-spectralA 1. 1",
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "buffer_spectralA"
        }
      },
      {
        "box": {
          "id": "obj-783",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            3180.0,
            165.0,
            22.0
          ],
          "text": "loadmess spectralA #1-spectralA"
        }
      },
      {
        "box": {
          "id": "obj-784",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            920.0,
            3180.0,
            165.0,
            22.0
          ],
          "text": "buffer~ #1-spectralB 1. 1",
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "buffer_spectralB"
        }
      },
      {
        "box": {
          "id": "obj-785",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            3180.0,
            165.0,
            22.0
          ],
          "text": "loadmess spectralB #1-spectralB"
        }
      },
      {
        "box": {
          "id": "obj-786",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            20.0,
            3235.0,
            165.0,
            22.0
          ],
          "text": "buffer~ #1-tableImport 1. 1",
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "buffer_tableImport"
        }
      },
      {
        "box": {
          "id": "obj-787",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            3235.0,
            165.0,
            22.0
          ],
          "text": "import_ready",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-788",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            380.0,
            3235.0,
            165.0,
            22.0
          ],
          "text": "buffer~ #1-sourceImport 1. 1",
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "buffer_sourceImport"
        }
      },
      {
        "box": {
          "id": "obj-789",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            3235.0,
            165.0,
            22.0
          ],
          "text": "source_import_ready",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-790",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            740.0,
            3235.0,
            165.0,
            22.0
          ],
          "text": "buffer~ #1-recordA 10000. 1",
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "record_buffer_a"
        }
      },
      {
        "box": {
          "id": "obj-791",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            920.0,
            3235.0,
            165.0,
            22.0
          ],
          "text": "buffer~ #1-recordB 10000. 1",
          "outlettype": [
            "float",
            "bang"
          ],
          "varname": "record_buffer_b"
        }
      },
      {
        "box": {
          "id": "obj-792",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1100.0,
            3235.0,
            165.0,
            22.0
          ],
          "text": "adc~ 1 2",
          "outlettype": [
            "signal",
            "signal"
          ],
          "varname": "source_input"
        }
      },
      {
        "box": {
          "id": "obj-793",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 8,
          "patching_rect": [
            20.0,
            3290.0,
            165.0,
            22.0
          ],
          "text": "gen~ recording_counter",
          "outlettype": [
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal"
          ],
          "varname": "recording_counter"
        }
      },
      {
        "box": {
          "id": "obj-794",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 2,
          "patching_rect": [
            200.0,
            3290.0,
            165.0,
            22.0
          ],
          "text": "groove~ #1-sourceA 1 @loop 1",
          "outlettype": [
            "signal",
            "signal"
          ],
          "varname": "source_player_a"
        }
      },
      {
        "box": {
          "id": "obj-795",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            3290.0,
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
          "id": "obj-796",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            3290.0,
            165.0,
            22.0
          ],
          "text": "loadmess startloop"
        }
      },
      {
        "box": {
          "id": "obj-797",
          "maxclass": "newobj",
          "numinlets": 4,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            3290.0,
            165.0,
            22.0
          ],
          "text": "selector~ 3 1",
          "outlettype": [
            "signal"
          ],
          "varname": "analysis_selector_a"
        }
      },
      {
        "box": {
          "id": "obj-798",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            3290.0,
            165.0,
            22.0
          ],
          "text": "selector~ 2 1",
          "outlettype": [
            "signal"
          ],
          "varname": "record_selector_a"
        }
      },
      {
        "box": {
          "id": "obj-799",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            3290.0,
            165.0,
            22.0
          ],
          "text": "record~ #1-recordA 1",
          "outlettype": [
            "signal"
          ],
          "varname": "mat_recorder_a"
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
            3345.0,
            165.0,
            22.0
          ],
          "text": "sig~ 0.",
          "outlettype": [
            "signal"
          ],
          "varname": "record_flag_a"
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
            3345.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 0."
        }
      },
      {
        "box": {
          "id": "obj-802",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            3345.0,
            165.0,
            22.0
          ],
          "text": "prepend record_count a"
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
            3345.0,
            165.0,
            22.0
          ],
          "text": "snapshot~",
          "outlettype": [
            "float"
          ],
          "varname": "record_snapshot_a"
        }
      },
      {
        "box": {
          "id": "obj-804",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 2,
          "patching_rect": [
            740.0,
            3345.0,
            165.0,
            22.0
          ],
          "text": "groove~ #1-sourceB 1 @loop 1",
          "outlettype": [
            "signal",
            "signal"
          ],
          "varname": "source_player_b"
        }
      },
      {
        "box": {
          "id": "obj-805",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            3345.0,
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
          "id": "obj-806",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            3345.0,
            165.0,
            22.0
          ],
          "text": "loadmess startloop"
        }
      },
      {
        "box": {
          "id": "obj-807",
          "maxclass": "newobj",
          "numinlets": 4,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            3400.0,
            165.0,
            22.0
          ],
          "text": "selector~ 3 1",
          "outlettype": [
            "signal"
          ],
          "varname": "analysis_selector_b"
        }
      },
      {
        "box": {
          "id": "obj-808",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            3400.0,
            165.0,
            22.0
          ],
          "text": "selector~ 2 2",
          "outlettype": [
            "signal"
          ],
          "varname": "record_selector_b"
        }
      },
      {
        "box": {
          "id": "obj-809",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            3400.0,
            165.0,
            22.0
          ],
          "text": "record~ #1-recordB 1",
          "outlettype": [
            "signal"
          ],
          "varname": "mat_recorder_b"
        }
      },
      {
        "box": {
          "id": "obj-810",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            3400.0,
            165.0,
            22.0
          ],
          "text": "sig~ 0.",
          "outlettype": [
            "signal"
          ],
          "varname": "record_flag_b"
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
            3400.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 0."
        }
      },
      {
        "box": {
          "id": "obj-812",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            3400.0,
            165.0,
            22.0
          ],
          "text": "prepend record_count b"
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
            3400.0,
            165.0,
            22.0
          ],
          "text": "snapshot~",
          "outlettype": [
            "float"
          ],
          "varname": "record_snapshot_b"
        }
      },
      {
        "box": {
          "id": "obj-814",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            3455.0,
            165.0,
            22.0
          ],
          "text": "pack 0. 0."
        }
      },
      {
        "box": {
          "id": "obj-815",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            3455.0,
            165.0,
            22.0
          ],
          "text": "prepend sample_rate"
        }
      },
      {
        "box": {
          "id": "obj-816",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            3455.0,
            165.0,
            22.0
          ],
          "text": "qmetro 40"
        }
      },
      {
        "box": {
          "id": "obj-817",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            3455.0,
            165.0,
            22.0
          ],
          "text": "loadmess 1"
        }
      },
      {
        "box": {
          "id": "obj-818",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 6,
          "patching_rect": [
            740.0,
            3455.0,
            165.0,
            22.0
          ],
          "text": "t b b b b b b",
          "outlettype": [
            "bang",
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
          "id": "obj-819",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            3455.0,
            165.0,
            22.0
          ],
          "text": "snapshot~",
          "outlettype": [
            "float"
          ]
        }
      },
      {
        "box": {
          "id": "obj-820",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            3455.0,
            165.0,
            22.0
          ],
          "text": "snapshot~",
          "outlettype": [
            "float"
          ]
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
            3510.0,
            165.0,
            22.0
          ],
          "text": "snapshot~",
          "outlettype": [
            "float"
          ]
        }
      },
      {
        "box": {
          "id": "obj-822",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            3510.0,
            165.0,
            22.0
          ],
          "text": "snapshot~",
          "outlettype": [
            "float"
          ]
        }
      },
      {
        "box": {
          "id": "obj-823",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            3510.0,
            165.0,
            22.0
          ],
          "text": "prepend material_event"
        }
      },
      {
        "box": {
          "id": "obj-824",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            3510.0,
            165.0,
            22.0
          ],
          "text": "r #1-material-control"
        }
      },
      {
        "box": {
          "id": "obj-825",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            3510.0,
            165.0,
            22.0
          ],
          "text": "r #1-expanded-editor-command",
          "varname": "editor_command_receive"
        }
      },
      {
        "box": {
          "id": "obj-826",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            3510.0,
            165.0,
            22.0
          ],
          "text": "r #1-frame-audition-state",
          "varname": "frame_audition_state_receive"
        }
      },
      {
        "box": {
          "id": "obj-827",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            3510.0,
            165.0,
            22.0
          ],
          "text": "r #1-workspace-state",
          "varname": "workspace_state_receive"
        }
      },
      {
        "box": {
          "id": "obj-828",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            3565.0,
            165.0,
            22.0
          ],
          "text": "r #1-expanded-cancel-recording",
          "varname": "parent_record_cancel"
        }
      },
      {
        "box": {
          "id": "obj-829",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            3565.0,
            165.0,
            22.0
          ],
          "text": "cancel_recording",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-830",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            380.0,
            3565.0,
            165.0,
            22.0
          ],
          "text": "s #1-expanded-host-command"
        }
      },
      {
        "box": {
          "id": "obj-831",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            560.0,
            3565.0,
            165.0,
            22.0
          ],
          "text": "opendialog",
          "outlettype": [
            "",
            "bang"
          ],
          "varname": "table_dialog"
        }
      },
      {
        "box": {
          "id": "obj-832",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            3565.0,
            165.0,
            22.0
          ],
          "text": "prepend table_selected"
        }
      },
      {
        "box": {
          "id": "obj-833",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            3565.0,
            165.0,
            22.0
          ],
          "text": "dialog_cancel",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-834",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1100.0,
            3565.0,
            165.0,
            22.0
          ],
          "text": "opendialog",
          "outlettype": [
            "",
            "bang"
          ],
          "varname": "source_dialog"
        }
      },
      {
        "box": {
          "id": "obj-835",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            3620.0,
            165.0,
            22.0
          ],
          "text": "prepend source_selected"
        }
      },
      {
        "box": {
          "id": "obj-836",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            3620.0,
            165.0,
            22.0
          ],
          "text": "dialog_cancel",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-837",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            3620.0,
            165.0,
            22.0
          ],
          "text": "loadbang"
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
            3620.0,
            165.0,
            22.0
          ],
          "text": "delay 35"
        }
      },
      {
        "box": {
          "id": "obj-839",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            3620.0,
            165.0,
            22.0
          ],
          "text": "init",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-840",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            3620.0,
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
            "obj-5",
            0
          ],
          "destination": [
            "obj-6",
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
            "obj-1",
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
            "obj-8",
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
            "obj-27",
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
            "obj-28",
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
            "obj-31",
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
            "obj-25",
            0
          ],
          "destination": [
            "obj-32",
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
            "obj-26",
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
            "obj-41",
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
            "obj-38",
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
            "obj-26",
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
            "obj-51",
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
            "obj-48",
            0
          ],
          "destination": [
            "obj-52",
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
            "obj-26",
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
            "obj-75",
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
            "obj-72",
            0
          ],
          "destination": [
            "obj-76",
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
            "obj-26",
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
            "obj-26",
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
            "obj-90",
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
            "obj-87",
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
            "obj-95",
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
            "obj-92",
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
            "obj-100",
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
            "obj-97",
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
            "obj-107",
            0
          ],
          "destination": [
            "obj-108",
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
            "obj-118",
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
            "obj-115",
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
            "obj-123",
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
            "obj-120",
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
            "obj-131",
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
            "obj-128",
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
            "obj-1",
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
            "obj-26",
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
            "obj-142",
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
            "obj-26",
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
            "obj-152",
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
            "obj-149",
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
            "obj-157",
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
            "obj-160",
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
            "obj-26",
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
            "obj-170",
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
            "obj-167",
            0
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
            "obj-171",
            0
          ],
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
            "obj-178",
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
            "obj-175",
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
            "obj-181",
            0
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
            "obj-1",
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
            "obj-26",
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
            "obj-194",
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
            "obj-199",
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
            "obj-196",
            0
          ],
          "destination": [
            "obj-200",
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
            "obj-26",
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
            "obj-209",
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
            "obj-206",
            0
          ],
          "destination": [
            "obj-210",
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
            "obj-1",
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
            "obj-26",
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
            "obj-219",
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
            "obj-216",
            0
          ],
          "destination": [
            "obj-220",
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
            "obj-1",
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
            "obj-26",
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
            "obj-229",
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
            "obj-226",
            0
          ],
          "destination": [
            "obj-230",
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
            "obj-26",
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
            "obj-239",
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
            "obj-236",
            0
          ],
          "destination": [
            "obj-240",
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
            "obj-26",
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
            "obj-249",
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
            "obj-246",
            0
          ],
          "destination": [
            "obj-250",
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
            "obj-257",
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
            "obj-254",
            0
          ],
          "destination": [
            "obj-258",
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
            "obj-26",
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
            "obj-265",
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
            "obj-270",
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
            "obj-267",
            0
          ],
          "destination": [
            "obj-271",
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
            "obj-1",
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
            "obj-26",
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
            "obj-278",
            0
          ],
          "destination": [
            "obj-279",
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
            "obj-1",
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
            "obj-26",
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
            "obj-288",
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
            "obj-285",
            0
          ],
          "destination": [
            "obj-289",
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
            "obj-1",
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
            "obj-26",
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
            "obj-298",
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
            "obj-295",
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
            "obj-299",
            0
          ],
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
            "obj-302",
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
            "obj-1",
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
            "obj-309",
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
            "obj-306",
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
            "obj-1",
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
            "obj-26",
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
            "obj-319",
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
            "obj-316",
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
            "obj-327",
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
            "obj-324",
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
            "obj-26",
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
            "obj-1",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-1",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-1",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-26",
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
            "obj-1",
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
            "obj-1",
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
            "obj-1",
            0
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
            "obj-578",
            0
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
            "obj-1",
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
            "obj-581",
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
            "obj-1",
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
            "obj-587",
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
            "obj-2",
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
            "obj-1",
            0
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
            "obj-591",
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
            "obj-2",
            0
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
            "obj-592",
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
            "obj-1",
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
            "obj-595",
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
            "obj-2",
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
            "obj-597",
            0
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
            "obj-2",
            0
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
            "obj-599",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-599",
            0
          ],
          "destination": [
            "obj-2",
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
            "obj-1",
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
            "obj-1",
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
            "obj-2",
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
            "obj-1",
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
            "obj-1",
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
            "obj-1",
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
            "obj-1",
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
            "obj-1",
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
            "obj-1",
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
            "obj-1",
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
            "obj-1",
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
            "obj-1",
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
            "obj-1",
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
            0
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
            "obj-2",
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
            "obj-2",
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
            0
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
            "obj-2",
            0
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
            "obj-657",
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
            "obj-2",
            0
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
            "obj-660",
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
            "obj-2",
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
            "obj-663",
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
            "obj-1",
            0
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
            "obj-665",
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
            "obj-1",
            0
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
            "obj-667",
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
            "obj-1",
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
            "obj-669",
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
            "obj-1",
            0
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
            "obj-671",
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
            "obj-1",
            0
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
            "obj-673",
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
            "obj-1",
            0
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
            "obj-675",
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
            "obj-1",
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
            "obj-1",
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
            "obj-1",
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
            "obj-1",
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
            "obj-1",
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
            "obj-1",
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
            "obj-1",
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
            "obj-1",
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
            "obj-700",
            0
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
            "obj-1",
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
            "obj-1",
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
            "obj-707",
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
            "obj-1",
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
            "obj-709",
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
            "obj-1",
            0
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
            "obj-1",
            0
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
            "obj-717",
            0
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
            "obj-1",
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
            "obj-1",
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
            "obj-1",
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
            "obj-724",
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
            "obj-1",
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
            "obj-727",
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
            "obj-1",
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
            "obj-731",
            0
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
            "obj-1",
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
            "obj-733",
            0
          ],
          "destination": [
            "obj-1",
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
            "obj-735",
            0
          ],
          "destination": [
            "obj-1",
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
            0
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
            "obj-1",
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
            "obj-1",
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
            "obj-747",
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
            "obj-1",
            0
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
            "obj-749",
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
            "obj-1",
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
            "obj-751",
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
            "obj-751",
            1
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
            "obj-751",
            2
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
            "obj-751",
            3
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
            "obj-751",
            6
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-757",
            0
          ],
          "destination": [
            "obj-751",
            7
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
            "obj-751",
            8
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
            "obj-751",
            9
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
            "obj-760",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-751",
            1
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
            "obj-751",
            2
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
            "obj-751",
            3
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
            "obj-751",
            4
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
            "obj-751",
            5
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
            "obj-766",
            0
          ],
          "destination": [
            "obj-751",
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
            0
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
            "obj-1",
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
            "obj-751",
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
            "obj-751",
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
            "obj-751",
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
            "obj-751",
            0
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
            "obj-751",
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
            "obj-751",
            0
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
            "obj-751",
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
            "obj-751",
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
            "obj-751",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-786",
            1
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
            "obj-2",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-788",
            1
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
            "obj-789",
            0
          ],
          "destination": [
            "obj-2",
            0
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
            "obj-794",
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
            "obj-794",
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
            "obj-797",
            1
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
            "obj-797",
            2
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-792",
            1
          ],
          "destination": [
            "obj-797",
            3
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
            "obj-751",
            4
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
            "obj-798",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-792",
            1
          ],
          "destination": [
            "obj-798",
            2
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
            "obj-793",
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
            "obj-802",
            0
          ],
          "destination": [
            "obj-1",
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
            "obj-803",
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
            "obj-801",
            0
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
            "obj-804",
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
            "obj-804",
            0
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
            "obj-807",
            1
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
            "obj-807",
            2
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-792",
            1
          ],
          "destination": [
            "obj-807",
            3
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
            "obj-751",
            5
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
            "obj-808",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-792",
            1
          ],
          "destination": [
            "obj-808",
            2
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
            "obj-793",
            1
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
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-793",
            1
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
            "obj-811",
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
            0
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
            "obj-1",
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
            "obj-818",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-793",
            5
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
            "obj-819",
            0
          ],
          "destination": [
            "obj-814",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-818",
            5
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
            "obj-793",
            6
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
            "obj-801",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-818",
            4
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
            "obj-793",
            7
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
            "obj-811",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-818",
            3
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
            "obj-793",
            4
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
            "obj-822",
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
            "obj-818",
            2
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
            "obj-818",
            1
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
            "obj-818",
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
            "obj-2",
            2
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
            "obj-823",
            0
          ],
          "destination": [
            "obj-1",
            0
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
            "obj-2",
            0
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
            "obj-1",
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
            "obj-1",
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
            "obj-1",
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
            0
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
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1",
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
            "obj-832",
            0
          ],
          "destination": [
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-831",
            1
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
            "obj-833",
            0
          ],
          "destination": [
            "obj-1",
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
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-834",
            1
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
            "obj-836",
            0
          ],
          "destination": [
            "obj-1",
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
            "obj-838",
            0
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
            "obj-839",
            0
          ],
          "destination": [
            "obj-2",
            0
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
            "obj-1",
            0
          ]
        }
      }
    ],
    "autosave": 0
  }
}
