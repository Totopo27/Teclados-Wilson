{
  "patcher": {
    "fileversion": 1,
    "appversion": {
      "major": 8,
      "minor": 6,
      "revision": 0,
      "architecture": "x64",
      "modernui": 1
    },
    "classnamespace": "box",
    "rect": [80.0, 80.0, 920.0, 620.0],
    "bglocked": 0,
    "openinpresentation": 0,
    "default_fontsize": 12.0,
    "default_fontface": 0,
    "default_fontname": "Arial",
    "gridonopen": 1,
    "gridsize": [15.0, 15.0],
    "gridsnaponopen": 1,
    "toolbarvisible": 1,
    "boxes": [
      {
        "box": {
          "fontface": 1,
          "fontsize": 15.0,
          "id": "obj-title",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [25.0, 18.0, 640.0, 23.0],
          "text": "D'Alessandro CPS Live Demo (Híbrido B + C) -> midiControl -> iPad"
        }
      },
      {
        "box": {
          "id": "obj-port-lbl",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [25.0, 52.0, 260.0, 20.0],
          "text": "1. Puerto MIDI de salida (por defecto IAC Bus 1):"
        }
      },
      {
        "box": {
          "id": "obj-lb",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": ["bang"],
          "patching_rect": [300.0, 52.0, 58.0, 22.0],
          "text": "loadbang"
        }
      },
      {
        "box": {
          "id": "obj-minfo",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [""],
          "patching_rect": [370.0, 52.0, 50.0, 22.0],
          "text": "midiinfo"
        }
      },
      {
        "box": {
          "id": "obj-umenu",
          "items": [],
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "outlettype": ["int", "", ""],
          "parameter_enable": 0,
          "patching_rect": [432.0, 52.0, 220.0, 22.0]
        }
      },
      {
        "box": {
          "id": "obj-prep-port",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [""],
          "patching_rect": [665.0, 52.0, 77.0, 22.0],
          "text": "prepend port"
        }
      },
      {
        "box": {
          "fontface": 1,
          "id": "obj-sec-b",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [25.0, 95.0, 440.0, 20.0],
          "text": "MODO B: Presets completos (CC 0 Bank Select + Program Change en Canal 1)"
        }
      },
      {
        "box": {
          "id": "obj-b1",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [""],
          "patching_rect": [25.0, 125.0, 35.0, 22.0],
          "text": "0 0"
        }
      },
      {
        "box": {
          "id": "obj-c1",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [68.0, 126.0, 230.0, 20.0],
          "text": "3)6 Eikosany Dyany #1 [6, 30]"
        }
      },
      {
        "box": {
          "id": "obj-b2",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [""],
          "patching_rect": [25.0, 155.0, 35.0, 22.0],
          "text": "1 0"
        }
      },
      {
        "box": {
          "id": "obj-c2",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [68.0, 156.0, 230.0, 20.0],
          "text": "3)6 Eikosany Triany #1 [9, 27, 40]"
        }
      },
      {
        "box": {
          "id": "obj-b3",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [""],
          "patching_rect": [25.0, 185.0, 35.0, 22.0],
          "text": "3 0"
        }
      },
      {
        "box": {
          "id": "obj-c3",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [68.0, 186.0, 260.0, 20.0],
          "text": "3)6 Eikosany Hexany #1 (6 notas)"
        }
      },
      {
        "box": {
          "id": "obj-b4",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [""],
          "patching_rect": [25.0, 215.0, 35.0, 22.0],
          "text": "4 0"
        }
      },
      {
        "box": {
          "id": "obj-c4",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [68.0, 216.0, 260.0, 20.0],
          "text": "3)6 Eikosany Dekany #1 (10 notas)"
        }
      },
      {
        "box": {
          "id": "obj-b5",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [""],
          "patching_rect": [25.0, 245.0, 39.0, 22.0],
          "text": "15 0"
        }
      },
      {
        "box": {
          "id": "obj-c5",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [68.0, 246.0, 260.0, 20.0],
          "text": "1)6 Hexany Dyany #1 [7, 21]"
        }
      },
      {
        "box": {
          "id": "obj-b6",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [""],
          "patching_rect": [25.0, 275.0, 39.0, 22.0],
          "text": "19 0"
        }
      },
      {
        "box": {
          "id": "obj-c6",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [68.0, 276.0, 270.0, 20.0],
          "text": "5)6 Hexany Dyany #1 Recíproco [15, 32]"
        }
      },
      {
        "box": {
          "id": "obj-b7",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [""],
          "patching_rect": [25.0, 305.0, 39.0, 22.0],
          "text": "24 0"
        }
      },
      {
        "box": {
          "id": "obj-c7",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [68.0, 306.0, 260.0, 20.0],
          "text": "Escala Pentatónica Otonal #1"
        }
      },
      {
        "box": {
          "id": "obj-b8",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [""],
          "patching_rect": [25.0, 335.0, 39.0, 22.0],
          "text": "26 0"
        }
      },
      {
        "box": {
          "id": "obj-c8",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [68.0, 336.0, 310.0, 20.0],
          "text": "Tetracordio Mayor #1 (auto-conmuta Split Key 3->B)"
        }
      },
      {
        "box": {
          "id": "obj-b9",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [""],
          "patching_rect": [25.0, 365.0, 39.0, 22.0],
          "text": "30 0"
        }
      },
      {
        "box": {
          "id": "obj-c9",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [68.0, 366.0, 260.0, 20.0],
          "text": "Enarmónico de Arquitas #1 (Otonal)"
        }
      },
      {
        "box": {
          "id": "obj-b10",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [""],
          "patching_rect": [25.0, 395.0, 39.0, 22.0],
          "text": "31 0"
        }
      },
      {
        "box": {
          "id": "obj-c10",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [68.0, 396.0, 270.0, 20.0],
          "text": "Enarmónico de Arquitas #1 (Recíproco)"
        }
      },
      {
        "box": {
          "id": "obj-lbl-manual",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [25.0, 434.0, 240.0, 20.0],
          "text": "Manual: Bank (0..49) / Program (0..119)"
        }
      },
      {
        "box": {
          "id": "obj-num-bank",
          "maximum": 49,
          "minimum": 0,
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": ["", "bang"],
          "parameter_enable": 0,
          "patching_rect": [25.0, 458.0, 50.0, 22.0]
        }
      },
      {
        "box": {
          "id": "obj-num-pc",
          "maximum": 119,
          "minimum": 0,
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": ["", "bang"],
          "parameter_enable": 0,
          "patching_rect": [90.0, 458.0, 50.0, 22.0]
        }
      },
      {
        "box": {
          "id": "obj-pak",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [""],
          "patching_rect": [25.0, 490.0, 84.0, 22.0],
          "text": "pak 0 0"
        }
      },
      {
        "box": {
          "id": "obj-unpack",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": ["int", "int"],
          "patching_rect": [25.0, 525.0, 67.0, 22.0],
          "text": "unpack i i"
        }
      },
      {
        "box": {
          "id": "obj-tbi",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": ["bang", "int"],
          "patching_rect": [25.0, 555.0, 35.0, 22.0],
          "text": "t b i"
        }
      },
      {
        "box": {
          "id": "obj-int-pc",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": ["int"],
          "patching_rect": [25.0, 585.0, 29.5, 22.0],
          "text": "i"
        }
      },
      {
        "box": {
          "id": "obj-ctl-bank",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 0,
          "patching_rect": [140.0, 585.0, 155.0, 22.0],
          "text": "ctlout \"IAC Driver Bus 1\" 0 1"
        }
      },
      {
        "box": {
          "id": "obj-pgm",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 0,
          "patching_rect": [25.0, 620.0, 145.0, 22.0],
          "text": "pgmout \"IAC Driver Bus 1\" 1"
        }
      },
      {
        "box": {
          "fontface": 1,
          "id": "obj-sec-c",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [470.0, 95.0, 420.0, 20.0],
          "text": "MODO C: Iluminación libre por Grados Reales 0..41 (Canal 16 aislado)"
        }
      },
      {
        "box": {
          "id": "obj-c-chord1",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [""],
          "patching_rect": [470.0, 125.0, 60.0, 22.0],
          "text": "0 7 14 25"
        }
      },
      {
        "box": {
          "id": "obj-c-lbl1",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [540.0, 126.0, 280.0, 20.0],
          "text": "Acorde libre 1)6 Hexany parcial [0, 7, 14, 25] (2s)"
        }
      },
      {
        "box": {
          "id": "obj-c-chord2",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [""],
          "patching_rect": [470.0, 155.0, 68.0, 22.0],
          "text": "5 11 19 39"
        }
      },
      {
        "box": {
          "id": "obj-c-lbl2",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [545.0, 156.0, 310.0, 20.0],
          "text": "Todos los pigtails B [5, 11, 19, 39] (2s, auto-split)"
        }
      },
      {
        "box": {
          "id": "obj-c-deg-lbl",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [470.0, 195.0, 220.0, 20.0],
          "text": "Grado individual (0..41, duración 2s):"
        }
      },
      {
        "box": {
          "id": "obj-c-num",
          "maximum": 41,
          "minimum": 0,
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": ["", "bang"],
          "parameter_enable": 0,
          "patching_rect": [470.0, 220.0, 50.0, 22.0]
        }
      },
      {
        "box": {
          "id": "obj-iter",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [""],
          "patching_rect": [470.0, 260.0, 27.0, 22.0],
          "text": "iter"
        }
      },
      {
        "box": {
          "id": "obj-makenote",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 2,
          "outlettype": ["float", "float"],
          "patching_rect": [470.0, 295.0, 107.0, 22.0],
          "text": "makenote 100 2000"
        }
      },
      {
        "box": {
          "id": "obj-noteout",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 0,
          "patching_rect": [470.0, 335.0, 165.0, 22.0],
          "text": "noteout \"IAC Driver Bus 1\" 16"
        }
      },
      {
        "box": {
          "id": "obj-c-clear",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [""],
          "patching_rect": [470.0, 385.0, 115.0, 22.0],
          "text": "0"
        }
      },
      {
        "box": {
          "id": "obj-c-clear-lbl",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [595.0, 386.0, 220.0, 20.0],
          "text": "Limpiar todo (CC 123 en Canal 16)"
        }
      },
      {
        "box": {
          "id": "obj-ctl-clear",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 0,
          "patching_rect": [470.0, 420.0, 170.0, 22.0],
          "text": "ctlout \"IAC Driver Bus 1\" 123 16"
        }
      }
    ],
    "lines": [
      { "patchline": { "source": ["obj-lb", 0], "destination": ["obj-minfo", 0] } },
      { "patchline": { "source": ["obj-minfo", 0], "destination": ["obj-umenu", 0] } },
      { "patchline": { "source": ["obj-umenu", 1], "destination": ["obj-prep-port", 0] } },
      { "patchline": { "source": ["obj-prep-port", 0], "destination": ["obj-ctl-bank", 0] } },
      { "patchline": { "source": ["obj-prep-port", 0], "destination": ["obj-pgm", 0] } },
      { "patchline": { "source": ["obj-prep-port", 0], "destination": ["obj-noteout", 0] } },
      { "patchline": { "source": ["obj-prep-port", 0], "destination": ["obj-ctl-clear", 0] } },

      { "patchline": { "source": ["obj-b1", 0], "destination": ["obj-unpack", 0] } },
      { "patchline": { "source": ["obj-b2", 0], "destination": ["obj-unpack", 0] } },
      { "patchline": { "source": ["obj-b3", 0], "destination": ["obj-unpack", 0] } },
      { "patchline": { "source": ["obj-b4", 0], "destination": ["obj-unpack", 0] } },
      { "patchline": { "source": ["obj-b5", 0], "destination": ["obj-unpack", 0] } },
      { "patchline": { "source": ["obj-b6", 0], "destination": ["obj-unpack", 0] } },
      { "patchline": { "source": ["obj-b7", 0], "destination": ["obj-unpack", 0] } },
      { "patchline": { "source": ["obj-b8", 0], "destination": ["obj-unpack", 0] } },
      { "patchline": { "source": ["obj-b9", 0], "destination": ["obj-unpack", 0] } },
      { "patchline": { "source": ["obj-b10", 0], "destination": ["obj-unpack", 0] } },

      { "patchline": { "source": ["obj-num-bank", 0], "destination": ["obj-pak", 0] } },
      { "patchline": { "source": ["obj-num-pc", 0], "destination": ["obj-pak", 1] } },
      { "patchline": { "source": ["obj-pak", 0], "destination": ["obj-unpack", 0] } },

      { "patchline": { "source": ["obj-unpack", 1], "destination": ["obj-int-pc", 1] } },
      { "patchline": { "source": ["obj-unpack", 0], "destination": ["obj-tbi", 0] } },
      { "patchline": { "source": ["obj-tbi", 1], "destination": ["obj-ctl-bank", 0] } },
      { "patchline": { "source": ["obj-tbi", 0], "destination": ["obj-int-pc", 0] } },
      { "patchline": { "source": ["obj-int-pc", 0], "destination": ["obj-pgm", 0] } },

      { "patchline": { "source": ["obj-c-chord1", 0], "destination": ["obj-iter", 0] } },
      { "patchline": { "source": ["obj-c-chord2", 0], "destination": ["obj-iter", 0] } },
      { "patchline": { "source": ["obj-c-num", 0], "destination": ["obj-iter", 0] } },
      { "patchline": { "source": ["obj-iter", 0], "destination": ["obj-makenote", 0] } },
      { "patchline": { "source": ["obj-makenote", 0], "destination": ["obj-noteout", 0] } },
      { "patchline": { "source": ["obj-makenote", 1], "destination": ["obj-noteout", 1] } },
      { "patchline": { "source": ["obj-c-clear", 0], "destination": ["obj-ctl-clear", 0] } }
    ]
  }
}
