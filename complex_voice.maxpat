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
    "rect": [
      0.0,
      0.0,
      1050.0,
      480.0
    ],
    "bglocked": 0,
    "openinpresentation": 0,
    "default_fontsize": 12.0,
    "default_fontface": 0,
    "default_fontname": "Arial",
    "gridonopen": 1,
    "gridsize": [
      15.0,
      15.0
    ],
    "boxes": [
      {
        "box": {
          "id": "note",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            35.0,
            20.0,
            970.0,
            22.0
          ],
          "text": "Original coupled oscillator voice. Parent: poly~ complex_voice 1 up 4 @resampling 1 @args #0"
        }
      },
      {
        "box": {
          "id": "in1",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            40.0,
            85.0,
            70.0,
            22.0
          ],
          "text": "in~ 1",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "c-in1",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            115.0,
            150.0,
            22.0
          ],
          "text": "base Hz"
        }
      },
      {
        "box": {
          "id": "in2",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            195.0,
            85.0,
            70.0,
            22.0
          ],
          "text": "in~ 2",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "c-in2",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            195.0,
            115.0,
            150.0,
            22.0
          ],
          "text": "key gate"
        }
      },
      {
        "box": {
          "id": "in3",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            350.0,
            85.0,
            70.0,
            22.0
          ],
          "text": "in~ 3",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "c-in3",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            350.0,
            115.0,
            150.0,
            22.0
          ],
          "text": "retrigger"
        }
      },
      {
        "box": {
          "id": "in4",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            505.0,
            85.0,
            70.0,
            22.0
          ],
          "text": "in~ 4",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "c-in4",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            505.0,
            115.0,
            150.0,
            22.0
          ],
          "text": "velocity"
        }
      },
      {
        "box": {
          "id": "in5",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            660.0,
            85.0,
            70.0,
            22.0
          ],
          "text": "in~ 5",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "c-in5",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            660.0,
            115.0,
            150.0,
            22.0
          ],
          "text": "gesture 1"
        }
      },
      {
        "box": {
          "id": "in6",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            815.0,
            85.0,
            70.0,
            22.0
          ],
          "text": "in~ 6",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "c-in6",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            815.0,
            115.0,
            150.0,
            22.0
          ],
          "text": "gesture 2"
        }
      },
      {
        "box": {
          "id": "in7",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            970.0,
            85.0,
            70.0,
            22.0
          ],
          "text": "in~ 7",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "c-in7",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            970.0,
            115.0,
            150.0,
            22.0
          ],
          "text": "shared LFO 1"
        }
      },
      {
        "box": {
          "id": "in8",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            1125.0,
            85.0,
            70.0,
            22.0
          ],
          "text": "in~ 8",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "c-in8",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1125.0,
            115.0,
            150.0,
            22.0
          ],
          "text": "shared LFO 2"
        }
      },
      {
        "box": {
          "id": "in9",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            1280.0,
            85.0,
            70.0,
            22.0
          ],
          "text": "in~ 9",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "c-in9",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1280.0,
            115.0,
            150.0,
            22.0
          ],
          "text": "shared Envelope 1"
        }
      },
      {
        "box": {
          "id": "in10",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            1435.0,
            85.0,
            70.0,
            22.0
          ],
          "text": "in~ 10",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "c-in10",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1435.0,
            115.0,
            150.0,
            22.0
          ],
          "text": "shared Envelope 2"
        }
      },
      {
        "box": {
          "id": "in11",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            1590.0,
            85.0,
            70.0,
            22.0
          ],
          "text": "in~ 11",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "c-in11",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1590.0,
            115.0,
            150.0,
            22.0
          ],
          "text": "shared LFO 3"
        }
      },
      {
        "box": {
          "id": "in12",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            1745.0,
            85.0,
            70.0,
            22.0
          ],
          "text": "in~ 12",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "c-in12",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1745.0,
            115.0,
            150.0,
            22.0
          ],
          "text": "shared LFO 4"
        }
      },
      {
        "box": {
          "id": "in13",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            1900.0,
            85.0,
            70.0,
            22.0
          ],
          "text": "in~ 13",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "c-in13",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            1900.0,
            115.0,
            150.0,
            22.0
          ],
          "text": "sequencer_lane1"
        }
      },
      {
        "box": {
          "id": "in14",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            2055.0,
            85.0,
            70.0,
            22.0
          ],
          "text": "in~ 14",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "c-in14",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            2055.0,
            115.0,
            150.0,
            22.0
          ],
          "text": "sequencer_lane2"
        }
      },
      {
        "box": {
          "id": "params",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            760.0,
            150.0,
            190.0,
            22.0
          ],
          "text": "r #1-core-params",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "core",
          "maxclass": "newobj",
          "numinlets": 14,
          "numoutlets": 7,
          "patching_rect": [
            40.0,
            195.0,
            900.0,
            22.0
          ],
          "text": "gen~ coupled_core",
          "outlettype": [
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "out1",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            290.0,
            70.0,
            22.0
          ],
          "text": "out~ 1"
        }
      },
      {
        "box": {
          "id": "c-out1",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            40.0,
            325.0,
            130.0,
            22.0
          ],
          "text": "L"
        }
      },
      {
        "box": {
          "id": "out2",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            175.0,
            290.0,
            70.0,
            22.0
          ],
          "text": "out~ 2"
        }
      },
      {
        "box": {
          "id": "c-out2",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            175.0,
            325.0,
            130.0,
            22.0
          ],
          "text": "R"
        }
      },
      {
        "box": {
          "id": "out3",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            310.0,
            290.0,
            70.0,
            22.0
          ],
          "text": "out~ 3"
        }
      },
      {
        "box": {
          "id": "c-out3",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            310.0,
            325.0,
            130.0,
            22.0
          ],
          "text": "A"
        }
      },
      {
        "box": {
          "id": "out4",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            445.0,
            290.0,
            70.0,
            22.0
          ],
          "text": "out~ 4"
        }
      },
      {
        "box": {
          "id": "c-out4",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            445.0,
            325.0,
            130.0,
            22.0
          ],
          "text": "B"
        }
      },
      {
        "box": {
          "id": "out5",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            580.0,
            290.0,
            70.0,
            22.0
          ],
          "text": "out~ 5"
        }
      },
      {
        "box": {
          "id": "c-out5",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            580.0,
            325.0,
            130.0,
            22.0
          ],
          "text": "amp with velocity"
        }
      },
      {
        "box": {
          "id": "out6",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            715.0,
            290.0,
            70.0,
            22.0
          ],
          "text": "out~ 6"
        }
      },
      {
        "box": {
          "id": "c-out6",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            715.0,
            325.0,
            130.0,
            22.0
          ],
          "text": "mod ADSR"
        }
      },
      {
        "box": {
          "id": "out7",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            850.0,
            290.0,
            70.0,
            22.0
          ],
          "text": "out~ 7"
        }
      },
      {
        "box": {
          "id": "c-out7",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            850.0,
            325.0,
            130.0,
            22.0
          ],
          "text": "effective gate"
        }
      }
    ],
    "lines": [
      {
        "patchline": {
          "source": [
            "in1",
            0
          ],
          "destination": [
            "core",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "in2",
            0
          ],
          "destination": [
            "core",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "in3",
            0
          ],
          "destination": [
            "core",
            2
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "in4",
            0
          ],
          "destination": [
            "core",
            3
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "in5",
            0
          ],
          "destination": [
            "core",
            4
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "in6",
            0
          ],
          "destination": [
            "core",
            5
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "in7",
            0
          ],
          "destination": [
            "core",
            6
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "in8",
            0
          ],
          "destination": [
            "core",
            7
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "in9",
            0
          ],
          "destination": [
            "core",
            8
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "in10",
            0
          ],
          "destination": [
            "core",
            9
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "in11",
            0
          ],
          "destination": [
            "core",
            10
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "in12",
            0
          ],
          "destination": [
            "core",
            11
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "in13",
            0
          ],
          "destination": [
            "core",
            12
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "in14",
            0
          ],
          "destination": [
            "core",
            13
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "params",
            0
          ],
          "destination": [
            "core",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "core",
            0
          ],
          "destination": [
            "out1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "core",
            1
          ],
          "destination": [
            "out2",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "core",
            2
          ],
          "destination": [
            "out3",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "core",
            3
          ],
          "destination": [
            "out4",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "core",
            4
          ],
          "destination": [
            "out5",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "core",
            5
          ],
          "destination": [
            "out6",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "core",
            6
          ],
          "destination": [
            "out7",
            0
          ]
        }
      }
    ],
    "dependency_cache": [
      {
        "name": "coupled_core.gendsp",
        "patcherrelativepath": ".",
        "type": "gDSP",
        "implicit": 1
      }
    ]
  }
}
