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
      1240.0,
      440.0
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
          "text": "js performance_ui.js #1",
          "varname": "performance_ui"
        }
      },
      {
        "box": {
          "id": "obj-2",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            0.0,
            0.0,
            462.0,
            440.0
          ],
          "presentation": 1,
          "presentation_rect": [
            0.0,
            0.0,
            462.0,
            440.0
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
          "id": "obj-3",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            12.0,
            8.0,
            438.0,
            22.0
          ],
          "text": "OSCILLATOR A",
          "presentation": 1,
          "presentation_rect": [
            12.0,
            8.0,
            438.0,
            22.0
          ],
          "fontsize": 16,
          "fontname": "Arial",
          "textcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "varname": "source_title_a"
        }
      },
      {
        "box": {
          "id": "obj-4",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            12.0,
            34.0,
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
            12.0,
            34.0,
            438.0,
            28.0
          ],
          "varname": "ui_x_a_model",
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
          "id": "obj-5",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_model"
        }
      },
      {
        "box": {
          "id": "obj-6",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            12.0,
            70.0,
            69.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            12.0,
            70.0,
            69.0,
            54.0
          ],
          "varname": "ui_x_a_semitones",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 10,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_semitones",
              "parameter_shortname": "Pair st",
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
          "hint": "Transposes the whole A/B pair in semitones."
        }
      },
      {
        "box": {
          "id": "obj-7",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            380.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "js global_motion_indicators.js #1",
          "varname": "motion_indicators"
        }
      },
      {
        "box": {
          "id": "obj-8",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "r #1-global-motion-state",
          "varname": "accepted_motion_indicators"
        }
      },
      {
        "box": {
          "id": "obj-9",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "loadmess init"
        }
      },
      {
        "box": {
          "id": "obj-10",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            12.0,
            70.0,
            69.0,
            54.0
          ],
          "presentation": 1,
          "presentation_rect": [
            12.0,
            70.0,
            69.0,
            54.0
          ],
          "varname": "mod_range_x_a_semitones",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable."
        }
      },
      {
        "box": {
          "id": "obj-11",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            13.0,
            113.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            13.0,
            113.0,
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
          "hint": "Show the global modulation routes assigned to this dial."
        }
      },
      {
        "box": {
          "id": "obj-12",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_semitones x_a_semitones -48.0 48.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-13",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_semitones"
        }
      },
      {
        "box": {
          "id": "obj-14",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            85.0,
            70.0,
            69.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            85.0,
            70.0,
            69.0,
            54.0
          ],
          "varname": "ui_x_a_cents",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 10,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_cents",
              "parameter_shortname": "Pair cents",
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
          "hint": "Fine tuning of the A/B pair in cents."
        }
      },
      {
        "box": {
          "id": "obj-15",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            85.0,
            70.0,
            69.0,
            54.0
          ],
          "presentation": 1,
          "presentation_rect": [
            85.0,
            70.0,
            69.0,
            54.0
          ],
          "varname": "mod_range_x_a_cents",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable."
        }
      },
      {
        "box": {
          "id": "obj-16",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            86.0,
            113.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            86.0,
            113.0,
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
          "hint": "Show the global modulation routes assigned to this dial."
        }
      },
      {
        "box": {
          "id": "obj-17",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_cents x_a_cents -100.0 100.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-18",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_cents"
        }
      },
      {
        "box": {
          "id": "obj-19",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            158.0,
            70.0,
            69.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            158.0,
            70.0,
            69.0,
            54.0
          ],
          "varname": "ui_x_a_level",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 10,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_level",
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
          }
        }
      },
      {
        "box": {
          "id": "obj-20",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            158.0,
            70.0,
            69.0,
            54.0
          ],
          "presentation": 1,
          "presentation_rect": [
            158.0,
            70.0,
            69.0,
            54.0
          ],
          "varname": "mod_range_x_a_level",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable."
        }
      },
      {
        "box": {
          "id": "obj-21",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            159.0,
            113.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            159.0,
            113.0,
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
          "hint": "Show the global modulation routes assigned to this dial."
        }
      },
      {
        "box": {
          "id": "obj-22",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_level x_a_level 0.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-23",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_level"
        }
      },
      {
        "box": {
          "id": "obj-24",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            231.0,
            70.0,
            69.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            231.0,
            70.0,
            69.0,
            54.0
          ],
          "varname": "ui_x_a_pan",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 10,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_pan",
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
          }
        }
      },
      {
        "box": {
          "id": "obj-25",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            231.0,
            70.0,
            69.0,
            54.0
          ],
          "presentation": 1,
          "presentation_rect": [
            231.0,
            70.0,
            69.0,
            54.0
          ],
          "varname": "mod_range_x_a_pan",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable."
        }
      },
      {
        "box": {
          "id": "obj-26",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            232.0,
            113.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            232.0,
            113.0,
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
          "hint": "Show the global modulation routes assigned to this dial."
        }
      },
      {
        "box": {
          "id": "obj-27",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_pan x_a_pan -1.0 1.0 1.0"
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
          "text": "prepend param x_a_pan"
        }
      },
      {
        "box": {
          "id": "obj-29",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            304.0,
            70.0,
            69.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            304.0,
            70.0,
            69.0,
            54.0
          ],
          "varname": "ui_x_a_fold",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 10,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_fold",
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
          }
        }
      },
      {
        "box": {
          "id": "obj-30",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            304.0,
            70.0,
            69.0,
            54.0
          ],
          "presentation": 1,
          "presentation_rect": [
            304.0,
            70.0,
            69.0,
            54.0
          ],
          "varname": "mod_range_x_a_fold",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable."
        }
      },
      {
        "box": {
          "id": "obj-31",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            305.0,
            113.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            305.0,
            113.0,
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
          "hint": "Show the global modulation routes assigned to this dial."
        }
      },
      {
        "box": {
          "id": "obj-32",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_fold x_a_fold 0.0 4.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-33",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_fold"
        }
      },
      {
        "box": {
          "id": "obj-34",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            377.0,
            70.0,
            69.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            377.0,
            70.0,
            69.0,
            54.0
          ],
          "varname": "ui_x_a_bias",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 10,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_bias",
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
          }
        }
      },
      {
        "box": {
          "id": "obj-35",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            377.0,
            70.0,
            69.0,
            54.0
          ],
          "presentation": 1,
          "presentation_rect": [
            377.0,
            70.0,
            69.0,
            54.0
          ],
          "varname": "mod_range_x_a_bias",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable."
        }
      },
      {
        "box": {
          "id": "obj-36",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            378.0,
            113.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            378.0,
            113.0,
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
          "hint": "Show the global modulation routes assigned to this dial."
        }
      },
      {
        "box": {
          "id": "obj-37",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_bias x_a_bias -0.8 0.8 1.0"
        }
      },
      {
        "box": {
          "id": "obj-38",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_bias"
        }
      },
      {
        "box": {
          "id": "obj-39",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            12.0,
            132.0,
            438.0,
            14.0
          ],
          "text": "METHOD CONTROLS",
          "presentation": 1,
          "presentation_rect": [
            12.0,
            132.0,
            438.0,
            14.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "method_heading_a"
        }
      },
      {
        "box": {
          "id": "obj-40",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            12.0,
            150.0,
            142.0,
            18.0
          ],
          "text": "Waveform",
          "presentation": 1,
          "presentation_rect": [
            12.0,
            150.0,
            142.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_a_wave",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-41",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            12.0,
            172.0,
            142.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            12.0,
            172.0,
            142.0,
            28.0
          ],
          "varname": "ui_x_a_wave",
          "items": [
            "Sine",
            ",",
            "Triangle",
            ",",
            "Saw",
            ",",
            "Pulse"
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
          "id": "obj-42",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_wave"
        }
      },
      {
        "box": {
          "id": "obj-43",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            174.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            174.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_pw",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_pw",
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
          "id": "obj-44",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            174.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            174.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-45",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            175.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            175.0,
            195.0,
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
          "id": "obj-46",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_pw x_a_pw 0.02 0.98 1.0"
        }
      },
      {
        "box": {
          "id": "obj-47",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_pw"
        }
      },
      {
        "box": {
          "id": "obj-48",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            28.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            28.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_position",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_position",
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
          "id": "obj-49",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            28.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            28.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-50",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            29.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            29.0,
            195.0,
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
          "id": "obj-51",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_position x_a_position 0.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-52",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_position"
        }
      },
      {
        "box": {
          "id": "obj-53",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            158.0,
            150.0,
            142.0,
            18.0
          ],
          "text": "Navigation",
          "presentation": 1,
          "presentation_rect": [
            158.0,
            150.0,
            142.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_a_navigation",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-54",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            158.0,
            172.0,
            142.0,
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
            172.0,
            142.0,
            28.0
          ],
          "varname": "ui_x_a_navigation",
          "items": [
            "Linear",
            ",",
            "8 \u00d7 4 grid"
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
          "id": "obj-55",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_navigation"
        }
      },
      {
        "box": {
          "id": "obj-56",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            320.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            320.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_row",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_row",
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
          "id": "obj-57",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            320.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            320.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-58",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            321.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            321.0,
            195.0,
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
          "id": "obj-59",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_row x_a_row 0.0 1.0 1.0"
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
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_row"
        }
      },
      {
        "box": {
          "id": "obj-61",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            28.0,
            212.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            28.0,
            212.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_column",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_column",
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
          "id": "obj-62",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            28.0,
            212.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            28.0,
            212.0,
            110.0,
            56.0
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
          "id": "obj-63",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            29.0,
            257.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            29.0,
            257.0,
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
          "id": "obj-64",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_column x_a_column 0.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-65",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_column"
        }
      },
      {
        "box": {
          "id": "obj-66",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            158.0,
            212.0,
            142.0,
            18.0
          ],
          "text": "Frame blend",
          "presentation": 1,
          "presentation_rect": [
            158.0,
            212.0,
            142.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_a_interp",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-67",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            158.0,
            234.0,
            142.0,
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
            234.0,
            142.0,
            28.0
          ],
          "varname": "ui_x_a_interp",
          "items": [
            "Stepped",
            ",",
            "Smooth"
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
          "id": "obj-68",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_interp"
        }
      },
      {
        "box": {
          "id": "obj-69",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            12.0,
            150.0,
            142.0,
            18.0
          ],
          "text": "Partial count",
          "presentation": 1,
          "presentation_rect": [
            12.0,
            150.0,
            142.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_a_partials",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-70",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            12.0,
            172.0,
            142.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            12.0,
            172.0,
            142.0,
            28.0
          ],
          "varname": "ui_x_a_partials",
          "minimum": 1,
          "maximum": 32,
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
          "parameter_enable": 0,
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
            20.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_partials"
        }
      },
      {
        "box": {
          "id": "obj-72",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            174.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            174.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_stretch",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_stretch",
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
          "id": "obj-73",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            174.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            174.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-74",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            175.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            175.0,
            195.0,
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
          "text": "loadmess register x_a_stretch x_a_stretch 0.25 3.0 1.0"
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
          "text": "prepend param x_a_stretch"
        }
      },
      {
        "box": {
          "id": "obj-77",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            320.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            320.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_tilt",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_tilt",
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
          "id": "obj-78",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            320.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            320.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-79",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            321.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            321.0,
            195.0,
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
          "text": "loadmess register x_a_tilt x_a_tilt -2.0 2.0 1.0"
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
          "text": "prepend param x_a_tilt"
        }
      },
      {
        "box": {
          "id": "obj-82",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            28.0,
            212.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            28.0,
            212.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_odd_even",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_odd_even",
              "parameter_shortname": "Odd / even rows",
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
          "id": "obj-83",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            28.0,
            212.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            28.0,
            212.0,
            110.0,
            56.0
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
          "id": "obj-84",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            29.0,
            257.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            29.0,
            257.0,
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
          "text": "loadmess register x_a_odd_even x_a_odd_even -1.0 1.0 1.0"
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
          "text": "prepend param x_a_odd_even"
        }
      },
      {
        "box": {
          "id": "obj-87",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            12.0,
            150.0,
            142.0,
            18.0
          ],
          "text": "Voice count",
          "presentation": 1,
          "presentation_rect": [
            12.0,
            150.0,
            142.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_a_voices",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-88",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            12.0,
            172.0,
            142.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            12.0,
            172.0,
            142.0,
            28.0
          ],
          "varname": "ui_x_a_voices",
          "minimum": 1,
          "maximum": 8,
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
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-89",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_voices"
        }
      },
      {
        "box": {
          "id": "obj-90",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            174.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            174.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_ensemble_detune",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_ensemble_detune",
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
          "id": "obj-91",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            174.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            174.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-92",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            175.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            175.0,
            195.0,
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
          "id": "obj-93",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_ensemble_detune x_a_ensemble_detune 0.0 100.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-94",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_ensemble_detune"
        }
      },
      {
        "box": {
          "id": "obj-95",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            320.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            320.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_ensemble_spread",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_ensemble_spread",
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
          "id": "obj-96",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            320.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            320.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-97",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            321.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            321.0,
            195.0,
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
          "id": "obj-98",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_ensemble_spread x_a_ensemble_spread 0.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-99",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_ensemble_spread"
        }
      },
      {
        "box": {
          "id": "obj-100",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            12.0,
            212.0,
            142.0,
            18.0
          ],
          "text": "Voice waveform",
          "presentation": 1,
          "presentation_rect": [
            12.0,
            212.0,
            142.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_a_ensemble_wave",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-101",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            12.0,
            234.0,
            142.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            12.0,
            234.0,
            142.0,
            28.0
          ],
          "varname": "ui_x_a_ensemble_wave",
          "items": [
            "Sine",
            ",",
            "Triangle",
            ",",
            "Saw"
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
          "id": "obj-102",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_ensemble_wave"
        }
      },
      {
        "box": {
          "id": "obj-103",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            28.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            28.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_pd_bend",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_pd_bend",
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
          "id": "obj-104",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            28.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            28.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-105",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            29.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            29.0,
            195.0,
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
          "text": "loadmess register x_a_pd_bend x_a_pd_bend -0.95 0.95 1.0"
        }
      },
      {
        "box": {
          "id": "obj-107",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_pd_bend"
        }
      },
      {
        "box": {
          "id": "obj-108",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            158.0,
            150.0,
            142.0,
            18.0
          ],
          "text": "Phase mapping",
          "presentation": 1,
          "presentation_rect": [
            158.0,
            150.0,
            142.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_a_pd_shape",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-109",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            158.0,
            172.0,
            142.0,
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
            172.0,
            142.0,
            28.0
          ],
          "varname": "ui_x_a_pd_shape",
          "items": [
            "Breakpoint",
            ",",
            "Sinusoidal",
            ",",
            "Resonant window"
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
          "id": "obj-110",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_pd_shape"
        }
      },
      {
        "box": {
          "id": "obj-111",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            320.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            320.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_pd_resonance",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_pd_resonance",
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
          "id": "obj-112",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            320.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            320.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-113",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            321.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            321.0,
            195.0,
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
          "text": "loadmess register x_a_pd_resonance x_a_pd_resonance 1.0 16.0 1.0"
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
            1200.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_pd_resonance"
        }
      },
      {
        "box": {
          "id": "obj-116",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            12.0,
            150.0,
            142.0,
            18.0
          ],
          "text": "Surface",
          "presentation": 1,
          "presentation_rect": [
            12.0,
            150.0,
            142.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_a_terrain_surface",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-117",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            12.0,
            172.0,
            142.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            12.0,
            172.0,
            142.0,
            28.0
          ],
          "varname": "ui_x_a_terrain_surface",
          "items": [
            "Crossed sines",
            ",",
            "Radial ripples",
            ",",
            "Saddle",
            ",",
            "Sine product"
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
          "id": "obj-118",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_terrain_surface"
        }
      },
      {
        "box": {
          "id": "obj-119",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            174.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            174.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_terrain_x",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_terrain_x",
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
          "id": "obj-120",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            174.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            174.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-121",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            175.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            175.0,
            195.0,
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
          "id": "obj-122",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_terrain_x x_a_terrain_x -1.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-123",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_terrain_x"
        }
      },
      {
        "box": {
          "id": "obj-124",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            320.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            320.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_terrain_y",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_terrain_y",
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
          "id": "obj-125",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            320.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            320.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-126",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            321.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            321.0,
            195.0,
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
          "text": "loadmess register x_a_terrain_y x_a_terrain_y -1.0 1.0 1.0"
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
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_terrain_y"
        }
      },
      {
        "box": {
          "id": "obj-129",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            28.0,
            212.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            28.0,
            212.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_terrain_radius",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_terrain_radius",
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
          "id": "obj-130",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            28.0,
            212.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            28.0,
            212.0,
            110.0,
            56.0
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
          "id": "obj-131",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            29.0,
            257.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            29.0,
            257.0,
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
          "text": "loadmess register x_a_terrain_radius x_a_terrain_radius 0.01 2.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-133",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_terrain_radius"
        }
      },
      {
        "box": {
          "id": "obj-134",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            174.0,
            212.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            174.0,
            212.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_terrain_ratio",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_terrain_ratio",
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
          "id": "obj-135",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            174.0,
            212.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            174.0,
            212.0,
            110.0,
            56.0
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
          "id": "obj-136",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            175.0,
            257.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            175.0,
            257.0,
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
          "text": "loadmess register x_a_terrain_ratio x_a_terrain_ratio 0.125 8.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-138",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_terrain_ratio"
        }
      },
      {
        "box": {
          "id": "obj-139",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            320.0,
            212.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            320.0,
            212.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_terrain_warp",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_terrain_warp",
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
          "id": "obj-140",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            320.0,
            212.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            320.0,
            212.0,
            110.0,
            56.0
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
          "id": "obj-141",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            321.0,
            257.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            321.0,
            257.0,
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
          "id": "obj-142",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1255.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_terrain_warp x_a_terrain_warp 0.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-143",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_terrain_warp"
        }
      },
      {
        "box": {
          "id": "obj-144",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            28.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            28.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_scan_speed",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_scan_speed",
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
          "id": "obj-145",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            28.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            28.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-146",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            29.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            29.0,
            195.0,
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
          "id": "obj-147",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_scan_speed x_a_scan_speed 0.1 8.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-148",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_scan_speed"
        }
      },
      {
        "box": {
          "id": "obj-149",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            174.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            174.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_scan_tension",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_scan_tension",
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
          "id": "obj-150",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            174.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            174.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-151",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            175.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            175.0,
            195.0,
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
          "id": "obj-152",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_scan_tension x_a_scan_tension 0.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-153",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_scan_tension"
        }
      },
      {
        "box": {
          "id": "obj-154",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            320.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            320.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_scan_damping",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_scan_damping",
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
          "id": "obj-155",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            320.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            320.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-156",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            321.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            321.0,
            195.0,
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
          "id": "obj-157",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_scan_damping x_a_scan_damping 0.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-158",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1310.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_scan_damping"
        }
      },
      {
        "box": {
          "id": "obj-159",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            28.0,
            212.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            28.0,
            212.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_scan_strike",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_scan_strike",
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
          "id": "obj-160",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            28.0,
            212.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            28.0,
            212.0,
            110.0,
            56.0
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
          "id": "obj-161",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            29.0,
            257.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            29.0,
            257.0,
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
          "id": "obj-162",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_scan_strike x_a_scan_strike 0.0 1.0 1.0"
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
            1365.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_scan_strike"
        }
      },
      {
        "box": {
          "id": "obj-164",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            174.0,
            212.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            174.0,
            212.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_scan_excite",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_scan_excite",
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
          "id": "obj-165",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            174.0,
            212.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            174.0,
            212.0,
            110.0,
            56.0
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
          "id": "obj-166",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            175.0,
            257.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            175.0,
            257.0,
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
          "id": "obj-167",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_scan_excite x_a_scan_excite 0.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-168",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_scan_excite"
        }
      },
      {
        "box": {
          "id": "obj-169",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            320.0,
            212.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            320.0,
            212.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_scan_input",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_scan_input",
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
          "id": "obj-170",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            320.0,
            212.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            320.0,
            212.0,
            110.0,
            56.0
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
          "id": "obj-171",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            321.0,
            257.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            321.0,
            257.0,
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
          "id": "obj-172",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_scan_input x_a_scan_input 0.0 1.0 1.0"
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
            1365.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_scan_input"
        }
      },
      {
        "box": {
          "id": "obj-174",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            28.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            28.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_analysis_hz",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_analysis_hz",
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
          "id": "obj-175",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            28.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            28.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-176",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            29.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            29.0,
            195.0,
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
          "id": "obj-177",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1365.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_analysis_hz x_a_analysis_hz 20.0 2000.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-178",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_analysis_hz"
        }
      },
      {
        "box": {
          "id": "obj-179",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            158.0,
            150.0,
            142.0,
            18.0
          ],
          "text": "Spectrum source",
          "presentation": 1,
          "presentation_rect": [
            158.0,
            150.0,
            142.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_a_spectral_mode",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-180",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            158.0,
            172.0,
            142.0,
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
            172.0,
            142.0,
            28.0
          ],
          "varname": "ui_x_a_spectral_mode",
          "items": [
            "Live analysis",
            ",",
            "Hold analysis",
            ",",
            "Stored spectra"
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
          "id": "obj-181",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_spectral_mode"
        }
      },
      {
        "box": {
          "id": "obj-182",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            320.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            320.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_spectral_time",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_spectral_time",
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
          "id": "obj-183",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            320.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            320.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-184",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            321.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            321.0,
            195.0,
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
          "id": "obj-185",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_spectral_time x_a_spectral_time 5.0 2000.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-186",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_spectral_time"
        }
      },
      {
        "box": {
          "id": "obj-187",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            28.0,
            212.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            28.0,
            212.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_spectral_scan",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_spectral_scan",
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
          "id": "obj-188",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            28.0,
            212.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            28.0,
            212.0,
            110.0,
            56.0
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
          "id": "obj-189",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            29.0,
            257.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            29.0,
            257.0,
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
          "id": "obj-190",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_spectral_scan x_a_spectral_scan 0.0 15.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-191",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_spectral_scan"
        }
      },
      {
        "box": {
          "id": "obj-192",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            158.0,
            212.0,
            142.0,
            18.0
          ],
          "text": "Store slot",
          "presentation": 1,
          "presentation_rect": [
            158.0,
            212.0,
            142.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_a_spectral_store",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-193",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            158.0,
            234.0,
            142.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            158.0,
            234.0,
            142.0,
            28.0
          ],
          "varname": "ui_x_a_spectral_store",
          "minimum": 0,
          "maximum": 15,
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
          "parameter_enable": 0,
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
            1100.0,
            1420.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_spectral_store"
        }
      },
      {
        "box": {
          "id": "obj-195",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            320.0,
            212.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            320.0,
            212.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_spectral_tilt",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_spectral_tilt",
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
          "id": "obj-196",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            320.0,
            212.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            320.0,
            212.0,
            110.0,
            56.0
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
          "id": "obj-197",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            321.0,
            257.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            321.0,
            257.0,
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
          "id": "obj-198",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1475.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_spectral_tilt x_a_spectral_tilt -2.0 2.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-199",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1475.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_spectral_tilt"
        }
      },
      {
        "box": {
          "id": "obj-200",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            28.0,
            274.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            28.0,
            274.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_spectral_blur",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_spectral_blur",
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
          "id": "obj-201",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            28.0,
            274.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            28.0,
            274.0,
            110.0,
            56.0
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
          "id": "obj-202",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            29.0,
            319.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            29.0,
            319.0,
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
          "id": "obj-203",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1475.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_spectral_blur x_a_spectral_blur 0.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-204",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1475.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_spectral_blur"
        }
      },
      {
        "box": {
          "id": "obj-205",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            158.0,
            274.0,
            142.0,
            18.0
          ],
          "text": "Partial shift",
          "presentation": 1,
          "presentation_rect": [
            158.0,
            274.0,
            142.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_a_spectral_shift",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-206",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            158.0,
            296.0,
            142.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            158.0,
            296.0,
            142.0,
            28.0
          ],
          "varname": "ui_x_a_spectral_shift",
          "minimum": -16,
          "maximum": 16,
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
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-207",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1475.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_spectral_shift"
        }
      },
      {
        "box": {
          "id": "obj-208",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            28.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            28.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_grain_position",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_grain_position",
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
          "id": "obj-209",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            28.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            28.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-210",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            29.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            29.0,
            195.0,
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
          "id": "obj-211",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1475.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_grain_position x_a_grain_position 0.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-212",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1475.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_grain_position"
        }
      },
      {
        "box": {
          "id": "obj-213",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            174.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            174.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_grain_ms",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_grain_ms",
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
          "id": "obj-214",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            174.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            174.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-215",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            175.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            175.0,
            195.0,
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
          "id": "obj-216",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1530.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_grain_ms x_a_grain_ms 5.0 1000.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-217",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1530.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_grain_ms"
        }
      },
      {
        "box": {
          "id": "obj-218",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            320.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            320.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_grain_density",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_grain_density",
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
          "id": "obj-219",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            320.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            320.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-220",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            321.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            321.0,
            195.0,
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
          "id": "obj-221",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1530.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_grain_density x_a_grain_density 0.25 100.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-222",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1530.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_grain_density"
        }
      },
      {
        "box": {
          "id": "obj-223",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            28.0,
            212.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            28.0,
            212.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_grain_pitch",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_grain_pitch",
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
          "id": "obj-224",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            28.0,
            212.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            28.0,
            212.0,
            110.0,
            56.0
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
          "id": "obj-225",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            29.0,
            257.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            29.0,
            257.0,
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
          "id": "obj-226",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1530.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_grain_pitch x_a_grain_pitch -36.0 36.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-227",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1530.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_grain_pitch"
        }
      },
      {
        "box": {
          "id": "obj-228",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            158.0,
            212.0,
            142.0,
            18.0
          ],
          "text": "Source root MIDI",
          "presentation": 1,
          "presentation_rect": [
            158.0,
            212.0,
            142.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_a_grain_root",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-229",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            158.0,
            234.0,
            142.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            158.0,
            234.0,
            142.0,
            28.0
          ],
          "varname": "ui_x_a_grain_root",
          "minimum": 12,
          "maximum": 108,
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
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-230",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1530.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_grain_root"
        }
      },
      {
        "box": {
          "id": "obj-231",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            304.0,
            212.0,
            142.0,
            18.0
          ],
          "text": "Reverse",
          "presentation": 1,
          "presentation_rect": [
            304.0,
            212.0,
            142.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_a_grain_reverse",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-232",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            304.0,
            234.0,
            142.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            304.0,
            234.0,
            142.0,
            28.0
          ],
          "varname": "ui_x_a_grain_reverse",
          "items": [
            "Forward",
            ",",
            "Reverse"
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
          "id": "obj-233",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1585.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_grain_reverse"
        }
      },
      {
        "box": {
          "id": "obj-234",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            28.0,
            274.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            28.0,
            274.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_grain_jitter",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_grain_jitter",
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
          "id": "obj-235",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            28.0,
            274.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            28.0,
            274.0,
            110.0,
            56.0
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
          "id": "obj-236",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            29.0,
            319.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            29.0,
            319.0,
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
          "id": "obj-237",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1585.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_grain_jitter x_a_grain_jitter 0.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-238",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1585.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_grain_jitter"
        }
      },
      {
        "box": {
          "id": "obj-239",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            174.0,
            274.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            174.0,
            274.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_grain_pitchrand",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_grain_pitchrand",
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
          "id": "obj-240",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            174.0,
            274.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            174.0,
            274.0,
            110.0,
            56.0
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
          "id": "obj-241",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            175.0,
            319.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            175.0,
            319.0,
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
          "id": "obj-242",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1585.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_grain_pitchrand x_a_grain_pitchrand 0.0 24.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-243",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1585.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_grain_pitchrand"
        }
      },
      {
        "box": {
          "id": "obj-244",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            320.0,
            274.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            320.0,
            274.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_a_grain_width",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_grain_width",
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
          "id": "obj-245",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            320.0,
            274.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            320.0,
            274.0,
            110.0,
            56.0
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
          "id": "obj-246",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            321.0,
            319.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            321.0,
            319.0,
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
          "id": "obj-247",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1585.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_a_grain_width x_a_grain_width 0.0 1.0 1.0"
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
            1585.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_grain_width"
        }
      },
      {
        "box": {
          "id": "obj-249",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            28.0,
            338.0,
            110.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            28.0,
            338.0,
            110.0,
            54.0
          ],
          "varname": "ui_x_a_lfo_rate",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_lfo_rate",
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
          }
        }
      },
      {
        "box": {
          "id": "obj-250",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1640.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_lfo_rate"
        }
      },
      {
        "box": {
          "id": "obj-251",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            174.0,
            338.0,
            110.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            174.0,
            338.0,
            110.0,
            54.0
          ],
          "varname": "ui_x_a_lfo_depth",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_a_lfo_depth",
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
          }
        }
      },
      {
        "box": {
          "id": "obj-252",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1640.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_lfo_depth"
        }
      },
      {
        "box": {
          "id": "obj-253",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            304.0,
            338.0,
            142.0,
            18.0
          ],
          "text": "LFO destination",
          "presentation": 1,
          "presentation_rect": [
            304.0,
            338.0,
            142.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_a_lfo_target"
        }
      },
      {
        "box": {
          "id": "obj-254",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            304.0,
            360.0,
            142.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            304.0,
            360.0,
            142.0,
            28.0
          ],
          "varname": "ui_x_a_lfo_target",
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
            "Pair pitch",
            ",",
            "Level"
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
          "id": "obj-255",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1640.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_a_lfo_target"
        }
      },
      {
        "box": {
          "id": "obj-256",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            12.0,
            402.0,
            180.0,
            28.0
          ],
          "text": "EDIT WAVES",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            12.0,
            402.0,
            180.0,
            28.0
          ],
          "mode": 0,
          "texton": "EDIT WAVES",
          "rounded": 6,
          "fontsize": 11,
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
          "varname": "editor_a"
        }
      },
      {
        "box": {
          "id": "obj-257",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1640.0,
            165.0,
            22.0
          ],
          "text": "edit a",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-258",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            204.0,
            402.0,
            246.0,
            28.0
          ],
          "text": "",
          "presentation": 1,
          "presentation_rect": [
            204.0,
            402.0,
            246.0,
            28.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "editor_note_a"
        }
      },
      {
        "box": {
          "id": "obj-259",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            778.0,
            0.0,
            462.0,
            440.0
          ],
          "presentation": 1,
          "presentation_rect": [
            778.0,
            0.0,
            462.0,
            440.0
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
          "id": "obj-260",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            790.0,
            8.0,
            438.0,
            22.0
          ],
          "text": "OSCILLATOR B",
          "presentation": 1,
          "presentation_rect": [
            790.0,
            8.0,
            438.0,
            22.0
          ],
          "fontsize": 16,
          "fontname": "Arial",
          "textcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "varname": "source_title_b"
        }
      },
      {
        "box": {
          "id": "obj-261",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            790.0,
            34.0,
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
            790.0,
            34.0,
            438.0,
            28.0
          ],
          "varname": "ui_x_b_model",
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
          "id": "obj-262",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1640.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_model"
        }
      },
      {
        "box": {
          "id": "obj-263",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            790.0,
            70.0,
            69.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            790.0,
            70.0,
            69.0,
            54.0
          ],
          "varname": "ui_x_b_semitones",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 10,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_semitones",
              "parameter_shortname": "B interval st",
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
          "hint": "B semitones relative to A multiplied by the B/A ratio."
        }
      },
      {
        "box": {
          "id": "obj-264",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            790.0,
            70.0,
            69.0,
            54.0
          ],
          "presentation": 1,
          "presentation_rect": [
            790.0,
            70.0,
            69.0,
            54.0
          ],
          "varname": "mod_range_x_b_semitones",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable."
        }
      },
      {
        "box": {
          "id": "obj-265",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            791.0,
            113.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            791.0,
            113.0,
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
          "hint": "Show the global modulation routes assigned to this dial."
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
          "text": "loadmess register x_b_semitones x_b_semitones -48.0 48.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-267",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1640.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_semitones"
        }
      },
      {
        "box": {
          "id": "obj-268",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            863.0,
            70.0,
            69.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            863.0,
            70.0,
            69.0,
            54.0
          ],
          "varname": "ui_x_b_cents",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 10,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_cents",
              "parameter_shortname": "B cents",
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
          "hint": "Additional B fine tuning in cents."
        }
      },
      {
        "box": {
          "id": "obj-269",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            863.0,
            70.0,
            69.0,
            54.0
          ],
          "presentation": 1,
          "presentation_rect": [
            863.0,
            70.0,
            69.0,
            54.0
          ],
          "varname": "mod_range_x_b_cents",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable."
        }
      },
      {
        "box": {
          "id": "obj-270",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            864.0,
            113.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            864.0,
            113.0,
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
          "hint": "Show the global modulation routes assigned to this dial."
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
          "text": "loadmess register x_b_cents x_b_cents -100.0 100.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-272",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1695.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_cents"
        }
      },
      {
        "box": {
          "id": "obj-273",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            936.0,
            70.0,
            69.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            936.0,
            70.0,
            69.0,
            54.0
          ],
          "varname": "ui_x_b_level",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 10,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_level",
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
          }
        }
      },
      {
        "box": {
          "id": "obj-274",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            936.0,
            70.0,
            69.0,
            54.0
          ],
          "presentation": 1,
          "presentation_rect": [
            936.0,
            70.0,
            69.0,
            54.0
          ],
          "varname": "mod_range_x_b_level",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable."
        }
      },
      {
        "box": {
          "id": "obj-275",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            937.0,
            113.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            937.0,
            113.0,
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
          "hint": "Show the global modulation routes assigned to this dial."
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
          "text": "loadmess register x_b_level x_b_level 0.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-277",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1695.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_level"
        }
      },
      {
        "box": {
          "id": "obj-278",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1009.0,
            70.0,
            69.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1009.0,
            70.0,
            69.0,
            54.0
          ],
          "varname": "ui_x_b_pan",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 10,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_pan",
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
          }
        }
      },
      {
        "box": {
          "id": "obj-279",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1009.0,
            70.0,
            69.0,
            54.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1009.0,
            70.0,
            69.0,
            54.0
          ],
          "varname": "mod_range_x_b_pan",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable."
        }
      },
      {
        "box": {
          "id": "obj-280",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1010.0,
            113.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1010.0,
            113.0,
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
          "hint": "Show the global modulation routes assigned to this dial."
        }
      },
      {
        "box": {
          "id": "obj-281",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1695.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_pan x_b_pan -1.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-282",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1695.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_pan"
        }
      },
      {
        "box": {
          "id": "obj-283",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1082.0,
            70.0,
            69.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1082.0,
            70.0,
            69.0,
            54.0
          ],
          "varname": "ui_x_b_fold",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 10,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_fold",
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
          }
        }
      },
      {
        "box": {
          "id": "obj-284",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1082.0,
            70.0,
            69.0,
            54.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1082.0,
            70.0,
            69.0,
            54.0
          ],
          "varname": "mod_range_x_b_fold",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable."
        }
      },
      {
        "box": {
          "id": "obj-285",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1083.0,
            113.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1083.0,
            113.0,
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
          "hint": "Show the global modulation routes assigned to this dial."
        }
      },
      {
        "box": {
          "id": "obj-286",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1695.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_fold x_b_fold 0.0 4.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-287",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1750.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_fold"
        }
      },
      {
        "box": {
          "id": "obj-288",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1155.0,
            70.0,
            69.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1155.0,
            70.0,
            69.0,
            54.0
          ],
          "varname": "ui_x_b_bias",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 10,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_bias",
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
          }
        }
      },
      {
        "box": {
          "id": "obj-289",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1155.0,
            70.0,
            69.0,
            54.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1155.0,
            70.0,
            69.0,
            54.0
          ],
          "varname": "mod_range_x_b_bias",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable."
        }
      },
      {
        "box": {
          "id": "obj-290",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1156.0,
            113.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1156.0,
            113.0,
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
          "hint": "Show the global modulation routes assigned to this dial."
        }
      },
      {
        "box": {
          "id": "obj-291",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1750.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_bias x_b_bias -0.8 0.8 1.0"
        }
      },
      {
        "box": {
          "id": "obj-292",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1750.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_bias"
        }
      },
      {
        "box": {
          "id": "obj-293",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            790.0,
            132.0,
            438.0,
            14.0
          ],
          "text": "METHOD CONTROLS",
          "presentation": 1,
          "presentation_rect": [
            790.0,
            132.0,
            438.0,
            14.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "method_heading_b"
        }
      },
      {
        "box": {
          "id": "obj-294",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            790.0,
            150.0,
            142.0,
            18.0
          ],
          "text": "Waveform",
          "presentation": 1,
          "presentation_rect": [
            790.0,
            150.0,
            142.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_b_wave",
          "hidden": 0
        }
      },
      {
        "box": {
          "id": "obj-295",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            790.0,
            172.0,
            142.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            790.0,
            172.0,
            142.0,
            28.0
          ],
          "varname": "ui_x_b_wave",
          "items": [
            "Sine",
            ",",
            "Triangle",
            ",",
            "Saw",
            ",",
            "Pulse"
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
          "id": "obj-296",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1750.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_wave"
        }
      },
      {
        "box": {
          "id": "obj-297",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            952.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            952.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_pw",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_pw",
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
          "id": "obj-298",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            952.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            952.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-299",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            953.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            953.0,
            195.0,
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
          "id": "obj-300",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1750.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_pw x_b_pw 0.02 0.98 1.0"
        }
      },
      {
        "box": {
          "id": "obj-301",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1750.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_pw"
        }
      },
      {
        "box": {
          "id": "obj-302",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            806.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_position",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_position",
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
          "id": "obj-303",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            806.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-304",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            807.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            807.0,
            195.0,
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
          "text": "loadmess register x_b_position x_b_position 0.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-306",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1805.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_position"
        }
      },
      {
        "box": {
          "id": "obj-307",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            936.0,
            150.0,
            142.0,
            18.0
          ],
          "text": "Navigation",
          "presentation": 1,
          "presentation_rect": [
            936.0,
            150.0,
            142.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_b_navigation",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-308",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            936.0,
            172.0,
            142.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            936.0,
            172.0,
            142.0,
            28.0
          ],
          "varname": "ui_x_b_navigation",
          "items": [
            "Linear",
            ",",
            "8 \u00d7 4 grid"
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
          "id": "obj-309",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1805.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_navigation"
        }
      },
      {
        "box": {
          "id": "obj-310",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_row",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_row",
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
          "id": "obj-311",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-312",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1099.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1099.0,
            195.0,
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
          "id": "obj-313",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1805.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_row x_b_row 0.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-314",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1805.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_row"
        }
      },
      {
        "box": {
          "id": "obj-315",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            806.0,
            212.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            212.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_column",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_column",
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
          "id": "obj-316",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            806.0,
            212.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            212.0,
            110.0,
            56.0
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
          "id": "obj-317",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            807.0,
            257.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            807.0,
            257.0,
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
          "id": "obj-318",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1805.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_column x_b_column 0.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-319",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1805.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_column"
        }
      },
      {
        "box": {
          "id": "obj-320",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            936.0,
            212.0,
            142.0,
            18.0
          ],
          "text": "Frame blend",
          "presentation": 1,
          "presentation_rect": [
            936.0,
            212.0,
            142.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_b_interp",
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
            936.0,
            234.0,
            142.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            936.0,
            234.0,
            142.0,
            28.0
          ],
          "varname": "ui_x_b_interp",
          "items": [
            "Stepped",
            ",",
            "Smooth"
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
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1805.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_interp"
        }
      },
      {
        "box": {
          "id": "obj-323",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            790.0,
            150.0,
            142.0,
            18.0
          ],
          "text": "Partial count",
          "presentation": 1,
          "presentation_rect": [
            790.0,
            150.0,
            142.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_b_partials",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-324",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            790.0,
            172.0,
            142.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            790.0,
            172.0,
            142.0,
            28.0
          ],
          "varname": "ui_x_b_partials",
          "minimum": 1,
          "maximum": 32,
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
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-325",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1860.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_partials"
        }
      },
      {
        "box": {
          "id": "obj-326",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            952.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            952.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_stretch",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_stretch",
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
          "id": "obj-327",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            952.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            952.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-328",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            953.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            953.0,
            195.0,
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
          "id": "obj-329",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1860.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_stretch x_b_stretch 0.25 3.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-330",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1860.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_stretch"
        }
      },
      {
        "box": {
          "id": "obj-331",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_tilt",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_tilt",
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
          "id": "obj-332",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-333",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1099.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1099.0,
            195.0,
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
          "id": "obj-334",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1860.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_tilt x_b_tilt -2.0 2.0 1.0"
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
            1860.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_tilt"
        }
      },
      {
        "box": {
          "id": "obj-336",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            806.0,
            212.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            212.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_odd_even",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_odd_even",
              "parameter_shortname": "Odd / even rows",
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
          "id": "obj-337",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            806.0,
            212.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            212.0,
            110.0,
            56.0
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
          "id": "obj-338",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            807.0,
            257.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            807.0,
            257.0,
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
          "id": "obj-339",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1860.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_odd_even x_b_odd_even -1.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-340",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1860.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_odd_even"
        }
      },
      {
        "box": {
          "id": "obj-341",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            790.0,
            150.0,
            142.0,
            18.0
          ],
          "text": "Voice count",
          "presentation": 1,
          "presentation_rect": [
            790.0,
            150.0,
            142.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_b_voices",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-342",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            790.0,
            172.0,
            142.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            790.0,
            172.0,
            142.0,
            28.0
          ],
          "varname": "ui_x_b_voices",
          "minimum": 1,
          "maximum": 8,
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
          "parameter_enable": 0,
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-343",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1915.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_voices"
        }
      },
      {
        "box": {
          "id": "obj-344",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            952.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            952.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_ensemble_detune",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_ensemble_detune",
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
          "id": "obj-345",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            952.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            952.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-346",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            953.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            953.0,
            195.0,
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
          "id": "obj-347",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1915.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_ensemble_detune x_b_ensemble_detune 0.0 100.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-348",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1915.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_ensemble_detune"
        }
      },
      {
        "box": {
          "id": "obj-349",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_ensemble_spread",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_ensemble_spread",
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
          "id": "obj-350",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-351",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1099.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1099.0,
            195.0,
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
          "text": "loadmess register x_b_ensemble_spread x_b_ensemble_spread 0.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-353",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1915.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_ensemble_spread"
        }
      },
      {
        "box": {
          "id": "obj-354",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            790.0,
            212.0,
            142.0,
            18.0
          ],
          "text": "Voice waveform",
          "presentation": 1,
          "presentation_rect": [
            790.0,
            212.0,
            142.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_b_ensemble_wave",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-355",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            790.0,
            234.0,
            142.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            790.0,
            234.0,
            142.0,
            28.0
          ],
          "varname": "ui_x_b_ensemble_wave",
          "items": [
            "Sine",
            ",",
            "Triangle",
            ",",
            "Saw"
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
          "id": "obj-356",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1915.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_ensemble_wave"
        }
      },
      {
        "box": {
          "id": "obj-357",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            806.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_pd_bend",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_pd_bend",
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
          "id": "obj-358",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            806.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-359",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            807.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            807.0,
            195.0,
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
          "id": "obj-360",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1915.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_pd_bend x_b_pd_bend -0.95 0.95 1.0"
        }
      },
      {
        "box": {
          "id": "obj-361",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1970.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_pd_bend"
        }
      },
      {
        "box": {
          "id": "obj-362",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            936.0,
            150.0,
            142.0,
            18.0
          ],
          "text": "Phase mapping",
          "presentation": 1,
          "presentation_rect": [
            936.0,
            150.0,
            142.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_b_pd_shape",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-363",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            936.0,
            172.0,
            142.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            936.0,
            172.0,
            142.0,
            28.0
          ],
          "varname": "ui_x_b_pd_shape",
          "items": [
            "Breakpoint",
            ",",
            "Sinusoidal",
            ",",
            "Resonant window"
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
          "id": "obj-364",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1970.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_pd_shape"
        }
      },
      {
        "box": {
          "id": "obj-365",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_pd_resonance",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_pd_resonance",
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
          "id": "obj-366",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-367",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1099.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1099.0,
            195.0,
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
          "id": "obj-368",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1970.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_pd_resonance x_b_pd_resonance 1.0 16.0 1.0"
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
            1970.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_pd_resonance"
        }
      },
      {
        "box": {
          "id": "obj-370",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            790.0,
            150.0,
            142.0,
            18.0
          ],
          "text": "Surface",
          "presentation": 1,
          "presentation_rect": [
            790.0,
            150.0,
            142.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_b_terrain_surface",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-371",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            790.0,
            172.0,
            142.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            790.0,
            172.0,
            142.0,
            28.0
          ],
          "varname": "ui_x_b_terrain_surface",
          "items": [
            "Crossed sines",
            ",",
            "Radial ripples",
            ",",
            "Saddle",
            ",",
            "Sine product"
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
          "id": "obj-372",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1970.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_terrain_surface"
        }
      },
      {
        "box": {
          "id": "obj-373",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            952.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            952.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_terrain_x",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_terrain_x",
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
          "id": "obj-374",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            952.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            952.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-375",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            953.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            953.0,
            195.0,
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
          "id": "obj-376",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1970.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_terrain_x x_b_terrain_x -1.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-377",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1970.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_terrain_x"
        }
      },
      {
        "box": {
          "id": "obj-378",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_terrain_y",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_terrain_y",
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
          "id": "obj-379",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-380",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1099.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1099.0,
            195.0,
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
          "id": "obj-381",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2025.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_terrain_y x_b_terrain_y -1.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-382",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2025.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_terrain_y"
        }
      },
      {
        "box": {
          "id": "obj-383",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            806.0,
            212.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            212.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_terrain_radius",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_terrain_radius",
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
          "id": "obj-384",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            806.0,
            212.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            212.0,
            110.0,
            56.0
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
          "id": "obj-385",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            807.0,
            257.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            807.0,
            257.0,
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
          "id": "obj-386",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2025.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_terrain_radius x_b_terrain_radius 0.01 2.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-387",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2025.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_terrain_radius"
        }
      },
      {
        "box": {
          "id": "obj-388",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            952.0,
            212.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            952.0,
            212.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_terrain_ratio",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_terrain_ratio",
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
          "id": "obj-389",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            952.0,
            212.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            952.0,
            212.0,
            110.0,
            56.0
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
          "id": "obj-390",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            953.0,
            257.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            953.0,
            257.0,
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
          "text": "loadmess register x_b_terrain_ratio x_b_terrain_ratio 0.125 8.0 1.0"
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
            2025.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_terrain_ratio"
        }
      },
      {
        "box": {
          "id": "obj-393",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1098.0,
            212.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1098.0,
            212.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_terrain_warp",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_terrain_warp",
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
          "id": "obj-394",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1098.0,
            212.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1098.0,
            212.0,
            110.0,
            56.0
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
          "id": "obj-395",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1099.0,
            257.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1099.0,
            257.0,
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
          "text": "loadmess register x_b_terrain_warp x_b_terrain_warp 0.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-397",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2080.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_terrain_warp"
        }
      },
      {
        "box": {
          "id": "obj-398",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            806.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_scan_speed",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_scan_speed",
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
          "id": "obj-399",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            806.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-400",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            807.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            807.0,
            195.0,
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
          "id": "obj-401",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2080.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_scan_speed x_b_scan_speed 0.1 8.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-402",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2080.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_scan_speed"
        }
      },
      {
        "box": {
          "id": "obj-403",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            952.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            952.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_scan_tension",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_scan_tension",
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
          "id": "obj-404",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            952.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            952.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-405",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            953.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            953.0,
            195.0,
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
          "id": "obj-406",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2080.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_scan_tension x_b_scan_tension 0.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-407",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2080.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_scan_tension"
        }
      },
      {
        "box": {
          "id": "obj-408",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_scan_damping",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_scan_damping",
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
          "id": "obj-409",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-410",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1099.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1099.0,
            195.0,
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
          "id": "obj-411",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2080.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_scan_damping x_b_scan_damping 0.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-412",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2080.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_scan_damping"
        }
      },
      {
        "box": {
          "id": "obj-413",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            806.0,
            212.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            212.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_scan_strike",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_scan_strike",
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
          "id": "obj-414",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            806.0,
            212.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            212.0,
            110.0,
            56.0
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
          "id": "obj-415",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            807.0,
            257.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            807.0,
            257.0,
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
          "id": "obj-416",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2135.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_scan_strike x_b_scan_strike 0.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-417",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2135.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_scan_strike"
        }
      },
      {
        "box": {
          "id": "obj-418",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            952.0,
            212.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            952.0,
            212.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_scan_excite",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_scan_excite",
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
          "id": "obj-419",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            952.0,
            212.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            952.0,
            212.0,
            110.0,
            56.0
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
          "id": "obj-420",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            953.0,
            257.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            953.0,
            257.0,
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
          "id": "obj-421",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2135.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_scan_excite x_b_scan_excite 0.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-422",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2135.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_scan_excite"
        }
      },
      {
        "box": {
          "id": "obj-423",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1098.0,
            212.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1098.0,
            212.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_scan_input",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_scan_input",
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
          "id": "obj-424",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1098.0,
            212.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1098.0,
            212.0,
            110.0,
            56.0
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
          "id": "obj-425",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1099.0,
            257.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1099.0,
            257.0,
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
          "id": "obj-426",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2135.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_scan_input x_b_scan_input 0.0 1.0 1.0"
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
            2135.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_scan_input"
        }
      },
      {
        "box": {
          "id": "obj-428",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            806.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_analysis_hz",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_analysis_hz",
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
          "id": "obj-429",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            806.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-430",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            807.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            807.0,
            195.0,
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
          "id": "obj-431",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2135.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_analysis_hz x_b_analysis_hz 20.0 2000.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-432",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2190.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_analysis_hz"
        }
      },
      {
        "box": {
          "id": "obj-433",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            936.0,
            150.0,
            142.0,
            18.0
          ],
          "text": "Spectrum source",
          "presentation": 1,
          "presentation_rect": [
            936.0,
            150.0,
            142.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_b_spectral_mode",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-434",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            936.0,
            172.0,
            142.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            936.0,
            172.0,
            142.0,
            28.0
          ],
          "varname": "ui_x_b_spectral_mode",
          "items": [
            "Live analysis",
            ",",
            "Hold analysis",
            ",",
            "Stored spectra"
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
          "id": "obj-435",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2190.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_spectral_mode"
        }
      },
      {
        "box": {
          "id": "obj-436",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_spectral_time",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_spectral_time",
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
          "id": "obj-437",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-438",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1099.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1099.0,
            195.0,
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
          "text": "loadmess register x_b_spectral_time x_b_spectral_time 5.0 2000.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-440",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2190.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_spectral_time"
        }
      },
      {
        "box": {
          "id": "obj-441",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            806.0,
            212.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            212.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_spectral_scan",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_spectral_scan",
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
          "id": "obj-442",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            806.0,
            212.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            212.0,
            110.0,
            56.0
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
          "id": "obj-443",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            807.0,
            257.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            807.0,
            257.0,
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
          "text": "loadmess register x_b_spectral_scan x_b_spectral_scan 0.0 15.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-445",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2190.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_spectral_scan"
        }
      },
      {
        "box": {
          "id": "obj-446",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            936.0,
            212.0,
            142.0,
            18.0
          ],
          "text": "Store slot",
          "presentation": 1,
          "presentation_rect": [
            936.0,
            212.0,
            142.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_b_spectral_store",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-447",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            936.0,
            234.0,
            142.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            936.0,
            234.0,
            142.0,
            28.0
          ],
          "varname": "ui_x_b_spectral_store",
          "minimum": 0,
          "maximum": 15,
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
          "parameter_enable": 0,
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
            1100.0,
            2190.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_spectral_store"
        }
      },
      {
        "box": {
          "id": "obj-449",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1098.0,
            212.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1098.0,
            212.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_spectral_tilt",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_spectral_tilt",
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
          "id": "obj-450",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1098.0,
            212.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1098.0,
            212.0,
            110.0,
            56.0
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
          "id": "obj-451",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1099.0,
            257.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1099.0,
            257.0,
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
          "id": "obj-452",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2245.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_spectral_tilt x_b_spectral_tilt -2.0 2.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-453",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2245.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_spectral_tilt"
        }
      },
      {
        "box": {
          "id": "obj-454",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            806.0,
            274.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            274.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_spectral_blur",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_spectral_blur",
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
          "id": "obj-455",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            806.0,
            274.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            274.0,
            110.0,
            56.0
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
          "id": "obj-456",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            807.0,
            319.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            807.0,
            319.0,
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
          "id": "obj-457",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2245.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_spectral_blur x_b_spectral_blur 0.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-458",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2245.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_spectral_blur"
        }
      },
      {
        "box": {
          "id": "obj-459",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            936.0,
            274.0,
            142.0,
            18.0
          ],
          "text": "Partial shift",
          "presentation": 1,
          "presentation_rect": [
            936.0,
            274.0,
            142.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_b_spectral_shift",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-460",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            936.0,
            296.0,
            142.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            936.0,
            296.0,
            142.0,
            28.0
          ],
          "varname": "ui_x_b_spectral_shift",
          "minimum": -16,
          "maximum": 16,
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
          "parameter_enable": 0,
          "hidden": 1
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
            2245.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_spectral_shift"
        }
      },
      {
        "box": {
          "id": "obj-462",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            806.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_grain_position",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_grain_position",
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
          "id": "obj-463",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            806.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-464",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            807.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            807.0,
            195.0,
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
          "id": "obj-465",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2245.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_grain_position x_b_grain_position 0.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-466",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2245.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_grain_position"
        }
      },
      {
        "box": {
          "id": "obj-467",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            952.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            952.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_grain_ms",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_grain_ms",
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
          "id": "obj-468",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            952.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            952.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-469",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            953.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            953.0,
            195.0,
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
          "id": "obj-470",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2300.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_grain_ms x_b_grain_ms 5.0 1000.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-471",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2300.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_grain_ms"
        }
      },
      {
        "box": {
          "id": "obj-472",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_grain_density",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_grain_density",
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
          "id": "obj-473",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1098.0,
            150.0,
            110.0,
            56.0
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
          "id": "obj-474",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1099.0,
            195.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1099.0,
            195.0,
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
          "text": "loadmess register x_b_grain_density x_b_grain_density 0.25 100.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-476",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2300.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_grain_density"
        }
      },
      {
        "box": {
          "id": "obj-477",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            806.0,
            212.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            212.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_grain_pitch",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_grain_pitch",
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
          "id": "obj-478",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            806.0,
            212.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            212.0,
            110.0,
            56.0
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
          "id": "obj-479",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            807.0,
            257.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            807.0,
            257.0,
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
          "text": "loadmess register x_b_grain_pitch x_b_grain_pitch -36.0 36.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-481",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2300.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_grain_pitch"
        }
      },
      {
        "box": {
          "id": "obj-482",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            936.0,
            212.0,
            142.0,
            18.0
          ],
          "text": "Source root MIDI",
          "presentation": 1,
          "presentation_rect": [
            936.0,
            212.0,
            142.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_b_grain_root",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-483",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            936.0,
            234.0,
            142.0,
            28.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            936.0,
            234.0,
            142.0,
            28.0
          ],
          "varname": "ui_x_b_grain_root",
          "minimum": 12,
          "maximum": 108,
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
          "parameter_enable": 0,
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
            1100.0,
            2300.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_grain_root"
        }
      },
      {
        "box": {
          "id": "obj-485",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1082.0,
            212.0,
            142.0,
            18.0
          ],
          "text": "Reverse",
          "presentation": 1,
          "presentation_rect": [
            1082.0,
            212.0,
            142.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_b_grain_reverse",
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-486",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            1082.0,
            234.0,
            142.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            1082.0,
            234.0,
            142.0,
            28.0
          ],
          "varname": "ui_x_b_grain_reverse",
          "items": [
            "Forward",
            ",",
            "Reverse"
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
          "id": "obj-487",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2355.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_grain_reverse"
        }
      },
      {
        "box": {
          "id": "obj-488",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            806.0,
            274.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            274.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_grain_jitter",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_grain_jitter",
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
          "id": "obj-489",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            806.0,
            274.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            274.0,
            110.0,
            56.0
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
          "id": "obj-490",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            807.0,
            319.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            807.0,
            319.0,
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
          "id": "obj-491",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2355.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_grain_jitter x_b_grain_jitter 0.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-492",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2355.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_grain_jitter"
        }
      },
      {
        "box": {
          "id": "obj-493",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            952.0,
            274.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            952.0,
            274.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_grain_pitchrand",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_grain_pitchrand",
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
          "id": "obj-494",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            952.0,
            274.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            952.0,
            274.0,
            110.0,
            56.0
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
          "id": "obj-495",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            953.0,
            319.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            953.0,
            319.0,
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
          "id": "obj-496",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2355.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_grain_pitchrand x_b_grain_pitchrand 0.0 24.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-497",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2355.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_grain_pitchrand"
        }
      },
      {
        "box": {
          "id": "obj-498",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1098.0,
            274.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1098.0,
            274.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_b_grain_width",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_grain_width",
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
          "id": "obj-499",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1098.0,
            274.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1098.0,
            274.0,
            110.0,
            56.0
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
          "id": "obj-500",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1099.0,
            319.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            1099.0,
            319.0,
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
          "id": "obj-501",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2355.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_b_grain_width x_b_grain_width 0.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-502",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2355.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_grain_width"
        }
      },
      {
        "box": {
          "id": "obj-503",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            806.0,
            338.0,
            110.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            806.0,
            338.0,
            110.0,
            54.0
          ],
          "varname": "ui_x_b_lfo_rate",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_lfo_rate",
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
          }
        }
      },
      {
        "box": {
          "id": "obj-504",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2410.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_lfo_rate"
        }
      },
      {
        "box": {
          "id": "obj-505",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            952.0,
            338.0,
            110.0,
            54.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            952.0,
            338.0,
            110.0,
            54.0
          ],
          "varname": "ui_x_b_lfo_depth",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_b_lfo_depth",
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
          }
        }
      },
      {
        "box": {
          "id": "obj-506",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2410.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_lfo_depth"
        }
      },
      {
        "box": {
          "id": "obj-507",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1082.0,
            338.0,
            142.0,
            18.0
          ],
          "text": "LFO destination",
          "presentation": 1,
          "presentation_rect": [
            1082.0,
            338.0,
            142.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_b_lfo_target"
        }
      },
      {
        "box": {
          "id": "obj-508",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            1082.0,
            360.0,
            142.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            1082.0,
            360.0,
            142.0,
            28.0
          ],
          "varname": "ui_x_b_lfo_target",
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
            "B pitch",
            ",",
            "Level"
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
          "id": "obj-509",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2410.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_b_lfo_target"
        }
      },
      {
        "box": {
          "id": "obj-510",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            790.0,
            402.0,
            180.0,
            28.0
          ],
          "text": "EDIT WAVES",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            790.0,
            402.0,
            180.0,
            28.0
          ],
          "mode": 0,
          "texton": "EDIT WAVES",
          "rounded": 6,
          "fontsize": 11,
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
          "varname": "editor_b"
        }
      },
      {
        "box": {
          "id": "obj-511",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2410.0,
            165.0,
            22.0
          ],
          "text": "edit b",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-512",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            982.0,
            402.0,
            246.0,
            28.0
          ],
          "text": "",
          "presentation": 1,
          "presentation_rect": [
            982.0,
            402.0,
            246.0,
            28.0
          ],
          "fontsize": 10,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "editor_note_b"
        }
      },
      {
        "box": {
          "id": "obj-513",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            474.0,
            0.0,
            292.0,
            440.0
          ],
          "presentation": 1,
          "presentation_rect": [
            474.0,
            0.0,
            292.0,
            440.0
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
          "id": "obj-514",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            486.0,
            8.0,
            268.0,
            22.0
          ],
          "text": "INTERACTION",
          "presentation": 1,
          "presentation_rect": [
            486.0,
            8.0,
            268.0,
            22.0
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
          "id": "obj-515",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            486.0,
            44.0,
            86.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            486.0,
            44.0,
            86.0,
            56.0
          ],
          "varname": "ui_x_ratio",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 10,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_ratio",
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
          }
        }
      },
      {
        "box": {
          "id": "obj-516",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            486.0,
            44.0,
            86.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            486.0,
            44.0,
            86.0,
            56.0
          ],
          "varname": "mod_range_x_ratio",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable."
        }
      },
      {
        "box": {
          "id": "obj-517",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            487.0,
            89.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            487.0,
            89.0,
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
          "hint": "Show the global modulation routes assigned to this dial."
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
          "text": "loadmess register x_ratio x_ratio 0.125 8.0 1.0"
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
          "text": "prepend param x_ratio"
        }
      },
      {
        "box": {
          "id": "obj-520",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            577.0,
            44.0,
            86.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            577.0,
            44.0,
            86.0,
            56.0
          ],
          "varname": "ui_x_index",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 10,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_index",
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
          }
        }
      },
      {
        "box": {
          "id": "obj-521",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            577.0,
            44.0,
            86.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            577.0,
            44.0,
            86.0,
            56.0
          ],
          "varname": "mod_range_x_index",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable."
        }
      },
      {
        "box": {
          "id": "obj-522",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            578.0,
            89.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            578.0,
            89.0,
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
          "hint": "Show the global modulation routes assigned to this dial."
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
          "text": "loadmess register x_index x_index 0.0 1.0 1.0"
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
          "text": "prepend param x_index"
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
            44.0,
            86.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            44.0,
            86.0,
            56.0
          ],
          "varname": "ui_x_feedback",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 10,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_feedback",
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
          }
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
            44.0,
            86.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            668.0,
            44.0,
            86.0,
            56.0
          ],
          "varname": "mod_range_x_feedback",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable."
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
            89.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            669.0,
            89.0,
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
          "hint": "Show the global modulation routes assigned to this dial."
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
          "text": "loadmess register x_feedback x_feedback 0.0 1.0 1.0"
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
          "text": "prepend param x_feedback"
        }
      },
      {
        "box": {
          "id": "obj-530",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            494.0,
            110.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            494.0,
            110.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_fm_ab",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_fm_ab",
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
          }
        }
      },
      {
        "box": {
          "id": "obj-531",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            494.0,
            110.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            494.0,
            110.0,
            110.0,
            56.0
          ],
          "varname": "mod_range_x_fm_ab",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable."
        }
      },
      {
        "box": {
          "id": "obj-532",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            495.0,
            155.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            495.0,
            155.0,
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
          "hint": "Show the global modulation routes assigned to this dial."
        }
      },
      {
        "box": {
          "id": "obj-533",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2465.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_fm_ab x_fm_ab 0.0 4.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-534",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2465.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_fm_ab"
        }
      },
      {
        "box": {
          "id": "obj-535",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            636.0,
            110.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            636.0,
            110.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_fm_ba",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_fm_ba",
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
          }
        }
      },
      {
        "box": {
          "id": "obj-536",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            636.0,
            110.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            636.0,
            110.0,
            110.0,
            56.0
          ],
          "varname": "mod_range_x_fm_ba",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable."
        }
      },
      {
        "box": {
          "id": "obj-537",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            637.0,
            155.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            637.0,
            155.0,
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
          "hint": "Show the global modulation routes assigned to this dial."
        }
      },
      {
        "box": {
          "id": "obj-538",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2465.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_fm_ba x_fm_ba 0.0 4.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-539",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2465.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_fm_ba"
        }
      },
      {
        "box": {
          "id": "obj-540",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            494.0,
            172.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            494.0,
            172.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_pm_ab",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_pm_ab",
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
          }
        }
      },
      {
        "box": {
          "id": "obj-541",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            494.0,
            172.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            494.0,
            172.0,
            110.0,
            56.0
          ],
          "varname": "mod_range_x_pm_ab",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable."
        }
      },
      {
        "box": {
          "id": "obj-542",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            495.0,
            217.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            495.0,
            217.0,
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
          "hint": "Show the global modulation routes assigned to this dial."
        }
      },
      {
        "box": {
          "id": "obj-543",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2520.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_pm_ab x_pm_ab 0.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-544",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2520.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_pm_ab"
        }
      },
      {
        "box": {
          "id": "obj-545",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            636.0,
            172.0,
            110.0,
            56.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            636.0,
            172.0,
            110.0,
            56.0
          ],
          "varname": "ui_x_pm_ba",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 1,
          "shownumber": 1,
          "fontsize": 11,
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "activedialcolor": [
            0.245,
            0.265,
            0.28,
            1.0
          ],
          "activefgdialcolor": [
            1.0,
            0.69,
            0.3,
            1.0
          ],
          "activeneedlecolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "dialcolor": [
            0.16,
            0.17,
            0.18,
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
              "parameter_longname": "ui_x_pm_ba",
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
          }
        }
      },
      {
        "box": {
          "id": "obj-546",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            636.0,
            172.0,
            110.0,
            56.0
          ],
          "presentation": 1,
          "presentation_rect": [
            636.0,
            172.0,
            110.0,
            56.0
          ],
          "varname": "mod_range_x_pm_ba",
          "filename": "global_motion_range.js",
          "jsarguments": [],
          "border": 0,
          "ignoreclick": 1,
          "background": 0,
          "hint": "Assigned global modulation range. The base dial remains editable."
        }
      },
      {
        "box": {
          "id": "obj-547",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            637.0,
            217.0,
            9.0,
            9.0
          ],
          "presentation": 1,
          "presentation_rect": [
            637.0,
            217.0,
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
          "hint": "Show the global modulation routes assigned to this dial."
        }
      },
      {
        "box": {
          "id": "obj-548",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            2520.0,
            165.0,
            22.0
          ],
          "text": "loadmess register x_pm_ba x_pm_ba 0.0 1.0 1.0"
        }
      },
      {
        "box": {
          "id": "obj-549",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2520.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_pm_ba"
        }
      },
      {
        "box": {
          "id": "obj-550",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            486.0,
            238.0,
            268.0,
            18.0
          ],
          "text": "Sync",
          "presentation": 1,
          "presentation_rect": [
            486.0,
            238.0,
            268.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_sync"
        }
      },
      {
        "box": {
          "id": "obj-551",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            486.0,
            260.0,
            268.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            486.0,
            260.0,
            268.0,
            28.0
          ],
          "varname": "ui_x_sync",
          "items": [
            "Free-running",
            ",",
            "A resets B carrier",
            ",",
            "A reverses B"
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
          "id": "obj-552",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            2520.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_sync"
        }
      },
      {
        "box": {
          "id": "obj-553",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            486.0,
            294.0,
            268.0,
            18.0
          ],
          "text": "Phase on trigger",
          "presentation": 1,
          "presentation_rect": [
            486.0,
            294.0,
            268.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_reset"
        }
      },
      {
        "box": {
          "id": "obj-554",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            486.0,
            316.0,
            268.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            486.0,
            316.0,
            268.0,
            28.0
          ],
          "varname": "ui_x_reset",
          "items": [
            "Free-running",
            ",",
            "Restart phases"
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
          "id": "obj-555",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            2520.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_reset"
        }
      },
      {
        "box": {
          "id": "obj-556",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            486.0,
            350.0,
            126.0,
            18.0
          ],
          "text": "Gesture 1",
          "presentation": 1,
          "presentation_rect": [
            486.0,
            350.0,
            126.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_g1_target"
        }
      },
      {
        "box": {
          "id": "obj-557",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            486.0,
            372.0,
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
            486.0,
            372.0,
            126.0,
            28.0
          ],
          "varname": "ui_x_g1_target",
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
          "id": "obj-558",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            2520.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_g1_target"
        }
      },
      {
        "box": {
          "id": "obj-559",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            628.0,
            350.0,
            126.0,
            18.0
          ],
          "text": "Gesture 2",
          "presentation": 1,
          "presentation_rect": [
            628.0,
            350.0,
            126.0,
            18.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.66,
            0.69,
            0.7,
            1.0
          ],
          "varname": "label_x_g2_target"
        }
      },
      {
        "box": {
          "id": "obj-560",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            628.0,
            372.0,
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
            628.0,
            372.0,
            126.0,
            28.0
          ],
          "varname": "ui_x_g2_target",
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
          "id": "obj-561",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            2575.0,
            165.0,
            22.0
          ],
          "text": "prepend param x_g2_target"
        }
      },
      {
        "box": {
          "id": "obj-562",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            486.0,
            408.0,
            268.0,
            20.0
          ],
          "text": "Source levels do not reduce modulation.",
          "presentation": 1,
          "presentation_rect": [
            486.0,
            408.0,
            268.0,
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
          "id": "obj-563",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            2575.0,
            165.0,
            22.0
          ],
          "text": "r #1-expanded-params",
          "varname": "accepted_parameters"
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
            2575.0,
            165.0,
            22.0
          ],
          "text": "prepend reflect"
        }
      },
      {
        "box": {
          "id": "obj-565",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            2575.0,
            165.0,
            22.0
          ],
          "text": "r #1-expanded-performance-context",
          "varname": "expanded_context_receive"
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
            2575.0,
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
            "obj-8",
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
            "obj-9",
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
            "obj-12",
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
            "obj-6",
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
            "obj-17",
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
            "obj-14",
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
            "obj-22",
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
            "obj-19",
            0
          ],
          "destination": [
            "obj-23",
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
            "obj-7",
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
            "obj-32",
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
            "obj-29",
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
            "obj-37",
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
            "obj-34",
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
            "obj-7",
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
            "obj-7",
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
            "obj-7",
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
            "obj-64",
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
            "obj-61",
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
            "obj-75",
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
            "obj-7",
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
            "obj-7",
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
            "obj-93",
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
            "obj-90",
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
            "obj-7",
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
            "obj-101",
            0
          ],
          "destination": [
            "obj-102",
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
            "obj-7",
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
            "obj-109",
            0
          ],
          "destination": [
            "obj-110",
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
            "obj-7",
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
            "obj-122",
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
            "obj-119",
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
            "obj-127",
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
            "obj-132",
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
            "obj-129",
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
            "obj-7",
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
            "obj-142",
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
            "obj-139",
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
            "obj-7",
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
            "obj-7",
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
            "obj-7",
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
            "obj-162",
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
            "obj-159",
            0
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
            "obj-1",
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
            "obj-7",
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
            "obj-172",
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
            "obj-177",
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
            "obj-180",
            0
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
            "obj-1",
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
            "obj-7",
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
            "obj-190",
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
            "obj-187",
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
            "obj-191",
            0
          ],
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
            "obj-198",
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
            "obj-195",
            0
          ],
          "destination": [
            "obj-199",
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
            "obj-1",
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
            "obj-7",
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
            "obj-206",
            0
          ],
          "destination": [
            "obj-207",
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
            "obj-7",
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
            "obj-212",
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
            "obj-1",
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
            "obj-7",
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
            "obj-217",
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
            "obj-7",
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
            "obj-226",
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
            "obj-223",
            0
          ],
          "destination": [
            "obj-227",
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
            "obj-232",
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
            "obj-237",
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
            "obj-234",
            0
          ],
          "destination": [
            "obj-238",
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
            "obj-7",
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
            "obj-247",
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
            "obj-244",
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
            "obj-249",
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
            "obj-251",
            0
          ],
          "destination": [
            "obj-252",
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
            "obj-1",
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
            "obj-256",
            0
          ],
          "destination": [
            "obj-257",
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
            "obj-262",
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
            "obj-266",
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
            "obj-263",
            0
          ],
          "destination": [
            "obj-267",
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
            "obj-7",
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
            "obj-272",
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
            "obj-1",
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
            "obj-7",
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
            "obj-277",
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
            "obj-7",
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
            "obj-282",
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
            "obj-1",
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
            "obj-7",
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
            "obj-287",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-287",
            0
          ],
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
            "obj-7",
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
            "obj-292",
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
            "obj-1",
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
            "obj-300",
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
            "obj-297",
            0
          ],
          "destination": [
            "obj-301",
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
            "obj-1",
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
            "obj-7",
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
            "obj-308",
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
            "obj-1",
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
            "obj-7",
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
            "obj-318",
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
            "obj-315",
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
            "obj-1",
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
            "obj-329",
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
            "obj-326",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-1",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-1",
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
            "obj-1",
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
            "obj-518",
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
            "obj-7",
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
            "obj-7",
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
            "obj-533",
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
            "obj-530",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-7",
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
            "obj-1",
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
            "obj-7",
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
            "obj-554",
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
            "obj-1",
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
            "obj-1",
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
            "obj-1",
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
            "obj-1",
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
            "obj-1",
            0
          ]
        }
      }
    ],
    "autosave": 0,
    "dependency_cache": [
      {
        "name": "performance_ui.js",
        "type": "TEXT",
        "implicit": 1
      },
      {
        "name": "global_motion_indicators.js",
        "type": "TEXT",
        "implicit": 1
      },
      {
        "name": "global_motion_range.js",
        "type": "TEXT",
        "implicit": 1
      },
      {
        "name": "global_motion_badge.js",
        "type": "TEXT",
        "implicit": 1
      }
    ]
  }
}
