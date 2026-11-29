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
          "text": "js synth_perform_ui.js #1",
          "varname": "synth_perform_ui"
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
            398.0,
            440.0
          ],
          "presentation": 1,
          "presentation_rect": [
            0.0,
            0.0,
            398.0,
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
          "ignoreclick": 1,
          "varname": "perform_source_a"
        }
      },
      {
        "box": {
          "id": "obj-3",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            16.0,
            12.0,
            366.0,
            27.0
          ],
          "text": "SOURCE A",
          "presentation": 1,
          "presentation_rect": [
            16.0,
            12.0,
            366.0,
            27.0
          ],
          "fontsize": 18,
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
          "id": "obj-4",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            16.0,
            46.0,
            366.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            16.0,
            46.0,
            366.0,
            28.0
          ],
          "varname": "perform_model_a",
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
          "text": "prepend model a"
        }
      },
      {
        "box": {
          "id": "obj-6",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            16.0,
            82.0,
            366.0,
            18.0
          ],
          "text": "Accepted host values \u00b7 direct entry below each dial",
          "presentation": 1,
          "presentation_rect": [
            16.0,
            82.0,
            366.0,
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
          "varname": "perform_material_a"
        }
      },
      {
        "box": {
          "id": "obj-7",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            18.0,
            130.0,
            112.0,
            76.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            18.0,
            130.0,
            112.0,
            76.0
          ],
          "varname": "perform_a_0",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 0,
          "shownumber": 0,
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
              "parameter_longname": "perform_a_0",
              "parameter_shortname": "",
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
          "id": "obj-8",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "prepend knob a 0"
        }
      },
      {
        "box": {
          "id": "obj-9",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            15.0,
            108.0,
            118.0,
            20.0
          ],
          "text": "",
          "presentation": 1,
          "presentation_rect": [
            15.0,
            108.0,
            118.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "varname": "perform_a_0_label",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-10",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            26.0,
            208.0,
            96.0,
            24.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            26.0,
            208.0,
            96.0,
            24.0
          ],
          "varname": "perform_a_0_value",
          "format": 6,
          "parameter_enable": 0,
          "fontsize": 12,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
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
          "id": "obj-11",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "prepend value a 0"
        }
      },
      {
        "box": {
          "id": "obj-12",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            140.0,
            130.0,
            112.0,
            76.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            140.0,
            130.0,
            112.0,
            76.0
          ],
          "varname": "perform_a_1",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 0,
          "shownumber": 0,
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
              "parameter_longname": "perform_a_1",
              "parameter_shortname": "",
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
          "text": "prepend knob a 1"
        }
      },
      {
        "box": {
          "id": "obj-14",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            137.0,
            108.0,
            118.0,
            20.0
          ],
          "text": "",
          "presentation": 1,
          "presentation_rect": [
            137.0,
            108.0,
            118.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "varname": "perform_a_1_label",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-15",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            148.0,
            208.0,
            96.0,
            24.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            148.0,
            208.0,
            96.0,
            24.0
          ],
          "varname": "perform_a_1_value",
          "format": 6,
          "parameter_enable": 0,
          "fontsize": 12,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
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
          "text": "prepend value a 1"
        }
      },
      {
        "box": {
          "id": "obj-17",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            262.0,
            130.0,
            112.0,
            76.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            262.0,
            130.0,
            112.0,
            76.0
          ],
          "varname": "perform_a_2",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 0,
          "shownumber": 0,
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
              "parameter_longname": "perform_a_2",
              "parameter_shortname": "",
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
          "id": "obj-18",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "prepend knob a 2"
        }
      },
      {
        "box": {
          "id": "obj-19",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            259.0,
            108.0,
            118.0,
            20.0
          ],
          "text": "",
          "presentation": 1,
          "presentation_rect": [
            259.0,
            108.0,
            118.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "varname": "perform_a_2_label",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-20",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            270.0,
            208.0,
            96.0,
            24.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            270.0,
            208.0,
            96.0,
            24.0
          ],
          "varname": "perform_a_2_value",
          "format": 6,
          "parameter_enable": 0,
          "fontsize": 12,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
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
          "id": "obj-21",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend value a 2"
        }
      },
      {
        "box": {
          "id": "obj-22",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            18.0,
            260.0,
            112.0,
            76.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            18.0,
            260.0,
            112.0,
            76.0
          ],
          "varname": "perform_a_3",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 0,
          "shownumber": 0,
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
              "parameter_longname": "perform_a_3",
              "parameter_shortname": "",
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
          "id": "obj-23",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend knob a 3"
        }
      },
      {
        "box": {
          "id": "obj-24",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            15.0,
            238.0,
            118.0,
            20.0
          ],
          "text": "",
          "presentation": 1,
          "presentation_rect": [
            15.0,
            238.0,
            118.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "varname": "perform_a_3_label",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-25",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            26.0,
            338.0,
            96.0,
            24.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            26.0,
            338.0,
            96.0,
            24.0
          ],
          "varname": "perform_a_3_value",
          "format": 6,
          "parameter_enable": 0,
          "fontsize": 12,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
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
          "id": "obj-26",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend value a 3"
        }
      },
      {
        "box": {
          "id": "obj-27",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            140.0,
            260.0,
            112.0,
            76.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            140.0,
            260.0,
            112.0,
            76.0
          ],
          "varname": "perform_a_4",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 0,
          "shownumber": 0,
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
              "parameter_longname": "perform_a_4",
              "parameter_shortname": "",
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
          "id": "obj-28",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend knob a 4"
        }
      },
      {
        "box": {
          "id": "obj-29",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            137.0,
            238.0,
            118.0,
            20.0
          ],
          "text": "",
          "presentation": 1,
          "presentation_rect": [
            137.0,
            238.0,
            118.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "varname": "perform_a_4_label",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-30",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            148.0,
            338.0,
            96.0,
            24.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            148.0,
            338.0,
            96.0,
            24.0
          ],
          "varname": "perform_a_4_value",
          "format": 6,
          "parameter_enable": 0,
          "fontsize": 12,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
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
          "id": "obj-31",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend value a 4"
        }
      },
      {
        "box": {
          "id": "obj-32",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            262.0,
            260.0,
            112.0,
            76.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            262.0,
            260.0,
            112.0,
            76.0
          ],
          "varname": "perform_a_5",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 0,
          "shownumber": 0,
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
              "parameter_longname": "perform_a_5",
              "parameter_shortname": "",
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
          "id": "obj-33",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend knob a 5"
        }
      },
      {
        "box": {
          "id": "obj-34",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            259.0,
            238.0,
            118.0,
            20.0
          ],
          "text": "",
          "presentation": 1,
          "presentation_rect": [
            259.0,
            238.0,
            118.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "varname": "perform_a_5_label",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-35",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            270.0,
            338.0,
            96.0,
            24.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            270.0,
            338.0,
            96.0,
            24.0
          ],
          "varname": "perform_a_5_value",
          "format": 6,
          "parameter_enable": 0,
          "fontsize": 12,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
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
          "id": "obj-36",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            925.0,
            165.0,
            22.0
          ],
          "text": "prepend value a 5"
        }
      },
      {
        "box": {
          "id": "obj-37",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            16.0,
            372.0,
            366.0,
            18.0
          ],
          "text": "",
          "presentation": 1,
          "presentation_rect": [
            16.0,
            372.0,
            366.0,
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
          "varname": "perform_motion_a"
        }
      },
      {
        "box": {
          "id": "obj-38",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            16.0,
            395.0,
            170.0,
            32.0
          ],
          "text": "FULL CONTROLS",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            16.0,
            395.0,
            170.0,
            32.0
          ],
          "mode": 0,
          "texton": "FULL CONTROLS",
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
          "varname": "perform_panel_a"
        }
      },
      {
        "box": {
          "id": "obj-39",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "command panel",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-40",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            202.0,
            395.0,
            180.0,
            32.0
          ],
          "text": "SOURCE EDITOR",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            202.0,
            395.0,
            180.0,
            32.0
          ],
          "mode": 0,
          "texton": "SOURCE EDITOR",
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
          "varname": "perform_editor_a"
        }
      },
      {
        "box": {
          "id": "obj-41",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            980.0,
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
          "id": "obj-42",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            842.0,
            0.0,
            398.0,
            440.0
          ],
          "presentation": 1,
          "presentation_rect": [
            842.0,
            0.0,
            398.0,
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
          "ignoreclick": 1,
          "varname": "perform_source_b"
        }
      },
      {
        "box": {
          "id": "obj-43",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            858.0,
            12.0,
            366.0,
            27.0
          ],
          "text": "SOURCE B",
          "presentation": 1,
          "presentation_rect": [
            858.0,
            12.0,
            366.0,
            27.0
          ],
          "fontsize": 18,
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
          "id": "obj-44",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            858.0,
            46.0,
            366.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            858.0,
            46.0,
            366.0,
            28.0
          ],
          "varname": "perform_model_b",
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
          "id": "obj-45",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend model b"
        }
      },
      {
        "box": {
          "id": "obj-46",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            858.0,
            82.0,
            366.0,
            18.0
          ],
          "text": "Accepted host values \u00b7 direct entry below each dial",
          "presentation": 1,
          "presentation_rect": [
            858.0,
            82.0,
            366.0,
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
          "varname": "perform_material_b"
        }
      },
      {
        "box": {
          "id": "obj-47",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            860.0,
            130.0,
            112.0,
            76.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            860.0,
            130.0,
            112.0,
            76.0
          ],
          "varname": "perform_b_0",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 0,
          "shownumber": 0,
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
              "parameter_longname": "perform_b_0",
              "parameter_shortname": "",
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
          "id": "obj-48",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend knob b 0"
        }
      },
      {
        "box": {
          "id": "obj-49",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            857.0,
            108.0,
            118.0,
            20.0
          ],
          "text": "",
          "presentation": 1,
          "presentation_rect": [
            857.0,
            108.0,
            118.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "varname": "perform_b_0_label",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-50",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            868.0,
            208.0,
            96.0,
            24.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            868.0,
            208.0,
            96.0,
            24.0
          ],
          "varname": "perform_b_0_value",
          "format": 6,
          "parameter_enable": 0,
          "fontsize": 12,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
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
          "id": "obj-51",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend value b 0"
        }
      },
      {
        "box": {
          "id": "obj-52",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            982.0,
            130.0,
            112.0,
            76.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            982.0,
            130.0,
            112.0,
            76.0
          ],
          "varname": "perform_b_1",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 0,
          "shownumber": 0,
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
              "parameter_longname": "perform_b_1",
              "parameter_shortname": "",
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
          "id": "obj-53",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend knob b 1"
        }
      },
      {
        "box": {
          "id": "obj-54",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            979.0,
            108.0,
            118.0,
            20.0
          ],
          "text": "",
          "presentation": 1,
          "presentation_rect": [
            979.0,
            108.0,
            118.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "varname": "perform_b_1_label",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-55",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            990.0,
            208.0,
            96.0,
            24.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            990.0,
            208.0,
            96.0,
            24.0
          ],
          "varname": "perform_b_1_value",
          "format": 6,
          "parameter_enable": 0,
          "fontsize": 12,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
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
          "id": "obj-56",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            980.0,
            165.0,
            22.0
          ],
          "text": "prepend value b 1"
        }
      },
      {
        "box": {
          "id": "obj-57",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1104.0,
            130.0,
            112.0,
            76.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1104.0,
            130.0,
            112.0,
            76.0
          ],
          "varname": "perform_b_2",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 0,
          "shownumber": 0,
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
              "parameter_longname": "perform_b_2",
              "parameter_shortname": "",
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
          "id": "obj-58",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend knob b 2"
        }
      },
      {
        "box": {
          "id": "obj-59",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1101.0,
            108.0,
            118.0,
            20.0
          ],
          "text": "",
          "presentation": 1,
          "presentation_rect": [
            1101.0,
            108.0,
            118.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "varname": "perform_b_2_label",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-60",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1112.0,
            208.0,
            96.0,
            24.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            1112.0,
            208.0,
            96.0,
            24.0
          ],
          "varname": "perform_b_2_value",
          "format": 6,
          "parameter_enable": 0,
          "fontsize": 12,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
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
          "id": "obj-61",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend value b 2"
        }
      },
      {
        "box": {
          "id": "obj-62",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            860.0,
            260.0,
            112.0,
            76.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            860.0,
            260.0,
            112.0,
            76.0
          ],
          "varname": "perform_b_3",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 0,
          "shownumber": 0,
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
              "parameter_longname": "perform_b_3",
              "parameter_shortname": "",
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
          "id": "obj-63",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend knob b 3"
        }
      },
      {
        "box": {
          "id": "obj-64",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            857.0,
            238.0,
            118.0,
            20.0
          ],
          "text": "",
          "presentation": 1,
          "presentation_rect": [
            857.0,
            238.0,
            118.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "varname": "perform_b_3_label",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-65",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            868.0,
            338.0,
            96.0,
            24.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            868.0,
            338.0,
            96.0,
            24.0
          ],
          "varname": "perform_b_3_value",
          "format": 6,
          "parameter_enable": 0,
          "fontsize": 12,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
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
          "id": "obj-66",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend value b 3"
        }
      },
      {
        "box": {
          "id": "obj-67",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            982.0,
            260.0,
            112.0,
            76.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            982.0,
            260.0,
            112.0,
            76.0
          ],
          "varname": "perform_b_4",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 0,
          "shownumber": 0,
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
              "parameter_longname": "perform_b_4",
              "parameter_shortname": "",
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
          "id": "obj-68",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend knob b 4"
        }
      },
      {
        "box": {
          "id": "obj-69",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            979.0,
            238.0,
            118.0,
            20.0
          ],
          "text": "",
          "presentation": 1,
          "presentation_rect": [
            979.0,
            238.0,
            118.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "varname": "perform_b_4_label",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-70",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            990.0,
            338.0,
            96.0,
            24.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            990.0,
            338.0,
            96.0,
            24.0
          ],
          "varname": "perform_b_4_value",
          "format": 6,
          "parameter_enable": 0,
          "fontsize": 12,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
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
          "id": "obj-71",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend value b 4"
        }
      },
      {
        "box": {
          "id": "obj-72",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1104.0,
            260.0,
            112.0,
            76.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            1104.0,
            260.0,
            112.0,
            76.0
          ],
          "varname": "perform_b_5",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 0,
          "shownumber": 0,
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
              "parameter_longname": "perform_b_5",
              "parameter_shortname": "",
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
          "id": "obj-73",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1035.0,
            165.0,
            22.0
          ],
          "text": "prepend knob b 5"
        }
      },
      {
        "box": {
          "id": "obj-74",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1101.0,
            238.0,
            118.0,
            20.0
          ],
          "text": "",
          "presentation": 1,
          "presentation_rect": [
            1101.0,
            238.0,
            118.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "varname": "perform_b_5_label",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-75",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1112.0,
            338.0,
            96.0,
            24.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            1112.0,
            338.0,
            96.0,
            24.0
          ],
          "varname": "perform_b_5_value",
          "format": 6,
          "parameter_enable": 0,
          "fontsize": 12,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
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
          "id": "obj-76",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend value b 5"
        }
      },
      {
        "box": {
          "id": "obj-77",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            858.0,
            372.0,
            366.0,
            18.0
          ],
          "text": "",
          "presentation": 1,
          "presentation_rect": [
            858.0,
            372.0,
            366.0,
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
          "varname": "perform_motion_b"
        }
      },
      {
        "box": {
          "id": "obj-78",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            858.0,
            395.0,
            170.0,
            32.0
          ],
          "text": "FULL CONTROLS",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            858.0,
            395.0,
            170.0,
            32.0
          ],
          "mode": 0,
          "texton": "FULL CONTROLS",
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
          "varname": "perform_panel_b"
        }
      },
      {
        "box": {
          "id": "obj-79",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "command panel",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-80",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1044.0,
            395.0,
            180.0,
            32.0
          ],
          "text": "SOURCE EDITOR",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            1044.0,
            395.0,
            180.0,
            32.0
          ],
          "mode": 0,
          "texton": "SOURCE EDITOR",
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
          "varname": "perform_editor_b"
        }
      },
      {
        "box": {
          "id": "obj-81",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1090.0,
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
          "id": "obj-82",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            410.0,
            0.0,
            420.0,
            440.0
          ],
          "presentation": 1,
          "presentation_rect": [
            410.0,
            0.0,
            420.0,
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
          "ignoreclick": 1,
          "varname": "perform_interaction_panel"
        }
      },
      {
        "box": {
          "id": "obj-83",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            426.0,
            12.0,
            388.0,
            27.0
          ],
          "text": "INTERACTION",
          "presentation": 1,
          "presentation_rect": [
            426.0,
            12.0,
            388.0,
            27.0
          ],
          "fontsize": 18,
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
          "id": "obj-84",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            426.0,
            50.0,
            388.0,
            22.0
          ],
          "text": "A \u2192 interaction \u2190 B \u2192 amplitude \u2192 output",
          "presentation": 1,
          "presentation_rect": [
            426.0,
            50.0,
            388.0,
            22.0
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
          "id": "obj-85",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            426.0,
            76.0,
            388.0,
            20.0
          ],
          "text": "The engine family belongs to the A/B pair.",
          "presentation": 1,
          "presentation_rect": [
            426.0,
            76.0,
            388.0,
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
          "varname": "perform_pair_note"
        }
      },
      {
        "box": {
          "id": "obj-86",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            454.0,
            136.0,
            132.0,
            76.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            454.0,
            136.0,
            132.0,
            76.0
          ],
          "varname": "perform_mix_0",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 0,
          "shownumber": 0,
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
              "parameter_longname": "perform_mix_0",
              "parameter_shortname": "",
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
          "id": "obj-87",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend knob mix 0"
        }
      },
      {
        "box": {
          "id": "obj-88",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            451.0,
            114.0,
            138.0,
            20.0
          ],
          "text": "",
          "presentation": 1,
          "presentation_rect": [
            451.0,
            114.0,
            138.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "varname": "perform_mix_0_label",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-89",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            462.0,
            214.0,
            116.0,
            24.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            462.0,
            214.0,
            116.0,
            24.0
          ],
          "varname": "perform_mix_0_value",
          "format": 6,
          "parameter_enable": 0,
          "fontsize": 12,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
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
          "id": "obj-90",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend value mix 0"
        }
      },
      {
        "box": {
          "id": "obj-91",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            632.0,
            136.0,
            132.0,
            76.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            632.0,
            136.0,
            132.0,
            76.0
          ],
          "varname": "perform_mix_1",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 0,
          "shownumber": 0,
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
              "parameter_longname": "perform_mix_1",
              "parameter_shortname": "",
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
          "id": "obj-92",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend knob mix 1"
        }
      },
      {
        "box": {
          "id": "obj-93",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            629.0,
            114.0,
            138.0,
            20.0
          ],
          "text": "",
          "presentation": 1,
          "presentation_rect": [
            629.0,
            114.0,
            138.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "varname": "perform_mix_1_label",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-94",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            640.0,
            214.0,
            116.0,
            24.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            640.0,
            214.0,
            116.0,
            24.0
          ],
          "varname": "perform_mix_1_value",
          "format": 6,
          "parameter_enable": 0,
          "fontsize": 12,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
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
          "id": "obj-95",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1090.0,
            165.0,
            22.0
          ],
          "text": "prepend value mix 1"
        }
      },
      {
        "box": {
          "id": "obj-96",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            454.0,
            266.0,
            132.0,
            76.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            454.0,
            266.0,
            132.0,
            76.0
          ],
          "varname": "perform_mix_2",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 0,
          "shownumber": 0,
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
              "parameter_longname": "perform_mix_2",
              "parameter_shortname": "",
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
          "id": "obj-97",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend knob mix 2"
        }
      },
      {
        "box": {
          "id": "obj-98",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            451.0,
            244.0,
            138.0,
            20.0
          ],
          "text": "",
          "presentation": 1,
          "presentation_rect": [
            451.0,
            244.0,
            138.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "varname": "perform_mix_2_label",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-99",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            462.0,
            344.0,
            116.0,
            24.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            462.0,
            344.0,
            116.0,
            24.0
          ],
          "varname": "perform_mix_2_value",
          "format": 6,
          "parameter_enable": 0,
          "fontsize": 12,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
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
          "id": "obj-100",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend value mix 2"
        }
      },
      {
        "box": {
          "id": "obj-101",
          "maxclass": "live.dial",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            632.0,
            266.0,
            132.0,
            76.0
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            632.0,
            266.0,
            132.0,
            76.0
          ],
          "varname": "perform_mix_3",
          "parameter_enable": 1,
          "appearance": 0,
          "showname": 0,
          "shownumber": 0,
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
              "parameter_longname": "perform_mix_3",
              "parameter_shortname": "",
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
          "id": "obj-102",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend knob mix 3"
        }
      },
      {
        "box": {
          "id": "obj-103",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            629.0,
            244.0,
            138.0,
            20.0
          ],
          "text": "",
          "presentation": 1,
          "presentation_rect": [
            629.0,
            244.0,
            138.0,
            20.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.95,
            0.93,
            0.875,
            1.0
          ],
          "varname": "perform_mix_3_label",
          "textjustification": 1
        }
      },
      {
        "box": {
          "id": "obj-104",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            640.0,
            344.0,
            116.0,
            24.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            640.0,
            344.0,
            116.0,
            24.0
          ],
          "varname": "perform_mix_3_value",
          "format": 6,
          "parameter_enable": 0,
          "fontsize": 12,
          "bgcolor": [
            0.055,
            0.06,
            0.066,
            1.0
          ],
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
          "id": "obj-105",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "prepend value mix 3"
        }
      },
      {
        "box": {
          "id": "obj-106",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            426.0,
            372.0,
            388.0,
            18.0
          ],
          "text": "",
          "presentation": 1,
          "presentation_rect": [
            426.0,
            372.0,
            388.0,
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
          "varname": "perform_motion_mix"
        }
      },
      {
        "box": {
          "id": "obj-107",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            426.0,
            395.0,
            180.0,
            32.0
          ],
          "text": "SEQUENCE",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            426.0,
            395.0,
            180.0,
            32.0
          ],
          "mode": 0,
          "texton": "SEQUENCE",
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
          "varname": "perform_sequence"
        }
      },
      {
        "box": {
          "id": "obj-108",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "command sequence",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-109",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            618.0,
            395.0,
            196.0,
            32.0
          ],
          "text": "GLOBAL MOTION",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            618.0,
            395.0,
            196.0,
            32.0
          ],
          "mode": 0,
          "texton": "GLOBAL MOTION",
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
          "varname": "perform_motion"
        }
      },
      {
        "box": {
          "id": "obj-110",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            920.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "command motion",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-111",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            1145.0,
            165.0,
            22.0
          ],
          "text": "r #1-panel-state",
          "varname": "perform_accepted_state"
        }
      },
      {
        "box": {
          "id": "obj-112",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "r #1-expanded-performance-context",
          "varname": "perform_material_context"
        }
      },
      {
        "box": {
          "id": "obj-113",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "r #1-sequencer-ui",
          "varname": "perform_sequence_context"
        }
      },
      {
        "box": {
          "id": "obj-114",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            380.0,
            1200.0,
            165.0,
            22.0
          ],
          "text": "route state"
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
          "text": "prepend sequence_state"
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
            "obj-10",
            0
          ],
          "destination": [
            "obj-11",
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
            "obj-22",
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
            "obj-38",
            0
          ],
          "destination": [
            "obj-39",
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
            "obj-55",
            0
          ],
          "destination": [
            "obj-56",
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
            "obj-1",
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
            "obj-58",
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
            "obj-62",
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
            "obj-75",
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
            "obj-86",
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
            "obj-89",
            0
          ],
          "destination": [
            "obj-90",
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
            "obj-116",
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
        "name": "synth_perform_ui.js",
        "type": "TEXT",
        "implicit": 1
      }
    ]
  }
}
