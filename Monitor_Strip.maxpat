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
      730.0,
      90.0
    ],
    "openinpresentation": 1,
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
    "default_fontname": "Arial",
    "default_fontsize": 12.0,
    "enablehscroll": 0,
    "enablevscroll": 0,
    "boxes": [
      {
        "box": {
          "id": "obj-1",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            0.0,
            0.0,
            730.0,
            90.0
          ],
          "presentation": 1,
          "presentation_rect": [
            0.0,
            0.0,
            730.0,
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
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-2",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            8.0,
            5.0,
            172.0,
            16.0
          ],
          "text": "MEASURED PITCH",
          "presentation": 1,
          "presentation_rect": [
            8.0,
            5.0,
            172.0,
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
          "id": "obj-3",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            8.0,
            28.0,
            172.0,
            28.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            8.0,
            28.0,
            172.0,
            28.0
          ],
          "varname": "tuner_source",
          "items": [
            "Output L",
            ",",
            "Output R",
            ",",
            "Source A",
            ",",
            "Source B",
            ",",
            "Expanded carrier A",
            ",",
            "Expanded carrier B"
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
          "id": "obj-4",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            8.0,
            64.0,
            172.0,
            18.0
          ],
          "text": "A4 = 440.0 Hz",
          "presentation": 1,
          "presentation_rect": [
            8.0,
            64.0,
            172.0,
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
          "varname": "reference_label"
        }
      },
      {
        "box": {
          "id": "obj-5",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            192.0,
            24.0,
            60.0,
            36.0
          ],
          "text": "\u2014",
          "presentation": 1,
          "presentation_rect": [
            192.0,
            24.0,
            60.0,
            36.0
          ],
          "fontsize": 28,
          "fontname": "Arial",
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "varname": "tuner_note"
        }
      },
      {
        "box": {
          "id": "obj-6",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            260.0,
            21.0,
            120.0,
            23.0
          ],
          "text": "No estimate",
          "presentation": 1,
          "presentation_rect": [
            260.0,
            21.0,
            120.0,
            23.0
          ],
          "fontsize": 15,
          "fontname": "Arial",
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "varname": "tuner_frequency"
        }
      },
      {
        "box": {
          "id": "obj-7",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            260.0,
            45.0,
            120.0,
            23.0
          ],
          "text": "\u2014 cents",
          "presentation": 1,
          "presentation_rect": [
            260.0,
            45.0,
            120.0,
            23.0
          ],
          "fontsize": 14,
          "fontname": "Arial",
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "varname": "tuner_cents"
        }
      },
      {
        "box": {
          "id": "obj-8",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            192.0,
            73.0,
            194.0,
            14.0
          ],
          "text": "Waiting for audio",
          "presentation": 1,
          "presentation_rect": [
            192.0,
            73.0,
            194.0,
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
          "varname": "tuner_status"
        }
      },
      {
        "box": {
          "id": "obj-9",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            396.0,
            5.0,
            214.0,
            16.0
          ],
          "text": "OUTPUT PEAK / RMS",
          "presentation": 1,
          "presentation_rect": [
            396.0,
            5.0,
            214.0,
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
          "id": "obj-10",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            396.0,
            21.0,
            12.0,
            20.0
          ],
          "text": "L",
          "presentation": 1,
          "presentation_rect": [
            396.0,
            21.0,
            12.0,
            20.0
          ],
          "fontsize": 11,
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
          "id": "obj-11",
          "maxclass": "meter~",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            412.0,
            25.0,
            86.0,
            13.0
          ],
          "outlettype": [
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            412.0,
            25.0,
            86.0,
            13.0
          ],
          "varname": "output_meter_l",
          "orientation": 1,
          "numleds": 20,
          "interval": 50,
          "bgcolor": [
            0.095,
            0.11,
            0.13,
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
            506.0,
            22.0,
            104.0,
            21.0
          ],
          "text": "\u2212\u221e dBFS",
          "presentation": 1,
          "presentation_rect": [
            506.0,
            22.0,
            104.0,
            21.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "varname": "output_rms_l"
        }
      },
      {
        "box": {
          "id": "obj-13",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            396.0,
            46.0,
            12.0,
            20.0
          ],
          "text": "R",
          "presentation": 1,
          "presentation_rect": [
            396.0,
            46.0,
            12.0,
            20.0
          ],
          "fontsize": 11,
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
          "id": "obj-14",
          "maxclass": "meter~",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            412.0,
            50.0,
            86.0,
            13.0
          ],
          "outlettype": [
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            412.0,
            50.0,
            86.0,
            13.0
          ],
          "varname": "output_meter_r",
          "orientation": 1,
          "numleds": 20,
          "interval": 50,
          "bgcolor": [
            0.095,
            0.11,
            0.13,
            1.0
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
            506.0,
            47.0,
            104.0,
            21.0
          ],
          "text": "\u2212\u221e dBFS",
          "presentation": 1,
          "presentation_rect": [
            506.0,
            47.0,
            104.0,
            21.0
          ],
          "fontsize": 11,
          "fontname": "Arial",
          "textcolor": [
            0.93,
            0.95,
            0.95,
            1.0
          ],
          "varname": "output_rms_r"
        }
      },
      {
        "box": {
          "id": "obj-16",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            396.0,
            73.0,
            214.0,
            14.0
          ],
          "text": "Guard clear",
          "presentation": 1,
          "presentation_rect": [
            396.0,
            73.0,
            214.0,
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
          "varname": "guard_status"
        }
      },
      {
        "box": {
          "id": "obj-17",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            626.0,
            8.0,
            96.0,
            32.0
          ],
          "text": "DETAILS",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            626.0,
            8.0,
            96.0,
            32.0
          ],
          "mode": 0,
          "texton": "DETAILS",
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
          "varname": "monitor_details"
        }
      },
      {
        "box": {
          "id": "obj-18",
          "maxclass": "live.text",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            626.0,
            43.0,
            96.0,
            32.0
          ],
          "text": "RESET",
          "outlettype": [
            "",
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            626.0,
            43.0,
            96.0,
            32.0
          ],
          "mode": 0,
          "texton": "RESET",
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
          "varname": "monitor_reset"
        }
      },
      {
        "box": {
          "id": "obj-19",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            20.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "js monitor_strip.js #1",
          "varname": "monitor_strip_controller"
        }
      },
      {
        "box": {
          "id": "obj-20",
          "maxclass": "inlet",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            140.0,
            25.0,
            25.0
          ],
          "outlettype": [
            "signal"
          ],
          "index": 1,
          "comment": "Final output L"
        }
      },
      {
        "box": {
          "id": "obj-21",
          "maxclass": "inlet",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            120.0,
            140.0,
            25.0,
            25.0
          ],
          "outlettype": [
            "signal"
          ],
          "index": 2,
          "comment": "Final output R"
        }
      },
      {
        "box": {
          "id": "obj-22",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            200.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "r #1-monitor-display"
        }
      },
      {
        "box": {
          "id": "obj-23",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "prepend source"
        }
      },
      {
        "box": {
          "id": "obj-24",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "details",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-25",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            740.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "reset",
          "outlettype": [
            ""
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
            920.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "loadbang"
        }
      },
      {
        "box": {
          "id": "obj-27",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1100.0,
            870.0,
            165.0,
            22.0
          ],
          "text": "deferlow"
        }
      },
      {
        "box": {
          "id": "obj-28",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20.0,
            925.0,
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
            "obj-20",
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
            "obj-21",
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
            "obj-22",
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
            "obj-3",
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
            "obj-19",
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
            "obj-19",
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
            "obj-19",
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
            "obj-19",
            0
          ]
        }
      }
    ],
    "dependency_cache": [
      {
        "name": "monitor_strip.js",
        "type": "TEXT",
        "implicit": 1
      }
    ]
  }
}
