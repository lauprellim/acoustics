{
    "patcher": {
        "fileversion": 1,
        "appversion": {
            "major": 9,
            "minor": 1,
            "revision": 4,
            "architecture": "x64",
            "modernui": 1
        },
        "classnamespace": "box",
        "rect": [ 376.0, 95.0, 1110.0, 801.0 ],
        "boxes": [
            {
                "box": {
                    "disabled": [ 0, 0, 0 ],
                    "id": "obj-2",
                    "itemtype": 0,
                    "maxclass": "radiogroup",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 160.0, 486.0, 18.0, 50.0 ],
                    "size": 3,
                    "value": 0
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "obj-9",
                    "maxclass": "flonum",
                    "maximum": 10.0,
                    "minimum": 0.0,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 660.2150828838348, 385.44087624549866, 50.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-7",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 660.2150828838348, 412.9032440185547, 32.0, 22.0 ],
                    "text": "a $1"
                }
            },
            {
                "box": {
                    "id": "obj-5",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "signal", "signal" ],
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 4,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "dsp.gen",
                        "rect": [ 806.0, 446.0, 600.0, 450.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-2",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 282.0, 340.0, 35.0, 22.0 ],
                                    "text": "out 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-20",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 50.0, 213.0, 122.0, 22.0 ],
                                    "text": "+"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-19",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 50.0, 151.0, 91.0, 22.0 ],
                                    "text": "*"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-17",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 50.0, 98.0, 73.0, 22.0 ],
                                    "text": "*"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-13",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 119.0, 14.0, 53.0, 22.0 ],
                                    "text": "param a"
                                }
                            },
                            {
                                "box": {
                                    "code": "x=in1;\r\n\r\n// third order distortion products\r\n// very similar to cochlea\r\n\r\nout1 = x + a * x * x * x;",
                                    "fontface": 0,
                                    "fontname": "<Monospaced>",
                                    "fontsize": 12.0,
                                    "id": "obj-12",
                                    "maxclass": "codebox",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 276.0, 126.0, 288.0, 151.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-1",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 50.0, 14.0, 28.0, 22.0 ],
                                    "text": "in 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-4",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 50.0, 340.0, 35.0, 22.0 ],
                                    "text": "out 1"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-12", 0 ],
                                    "order": 0,
                                    "source": [ "obj-1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-17", 1 ],
                                    "order": 2,
                                    "source": [ "obj-1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-17", 0 ],
                                    "order": 3,
                                    "source": [ "obj-1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-20", 1 ],
                                    "order": 1,
                                    "source": [ "obj-1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-2", 0 ],
                                    "source": [ "obj-12", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-19", 1 ],
                                    "source": [ "obj-13", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-19", 0 ],
                                    "source": [ "obj-17", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-20", 0 ],
                                    "source": [ "obj-19", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-4", 0 ],
                                    "source": [ "obj-20", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 639.7849744558334, 443.01077222824097, 36.0, 22.0 ],
                    "text": "gen~",
                    "varname": "gen~_AA"
                }
            },
            {
                "box": {
                    "id": "obj-4",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 989.0, 734.0, 81.0, 22.0 ],
                    "text": "loadmess -90"
                }
            },
            {
                "box": {
                    "id": "obj-1",
                    "lastchannelcount": 0,
                    "maxclass": "live.gain~",
                    "numinlets": 2,
                    "numoutlets": 5,
                    "orientation": 1,
                    "outlettype": [ "signal", "signal", "", "float", "list" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 843.0107898712158, 743.0107854604721, 136.0, 47.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "live.gain~",
                            "parameter_mmax": 6.0,
                            "parameter_mmin": -70.0,
                            "parameter_modmode": 3,
                            "parameter_shortname": "live.gain~",
                            "parameter_type": 0,
                            "parameter_unitstyle": 4
                        }
                    },
                    "varname": "live.gain~"
                }
            },
            {
                "box": {
                    "fontsize": 19.0,
                    "id": "title",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 48.0, 20.0, 900.0, 28.0 ],
                    "text": "LAB 6   |   LINEAR vs. NONLINEAR SIGNAL SYSTEMS"
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "subtitle",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 48.0, 58.0, 1000.0, 21.0 ],
                    "text": "Two sinusoids -> linear superposition, or the same signal passed through y = x + a*x*x"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "f1label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 99.0, 83.0, 220.0, 20.0 ],
                    "text": "FIRST FREQUENCY (Hz)"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "f2label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 593.0, 83.0, 220.0, 20.0 ],
                    "text": "SECOND FREQUENCY (Hz)"
                }
            },
            {
                "box": {
                    "id": "preset1",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 150.0, 104.0, 100.0, 22.0 ],
                    "text": "loadmess 700"
                }
            },
            {
                "box": {
                    "id": "preset2",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 648.0, 104.0, 100.0, 22.0 ],
                    "text": "loadmess 900"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "freq1",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 150.0, 135.0, 95.0, 22.0 ]
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "freq2",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 648.0, 135.0, 95.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "osc1",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 150.0, 187.0, 110.0, 22.0 ],
                    "text": "cycle~ 700"
                }
            },
            {
                "box": {
                    "id": "osc2",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 648.0, 187.0, 110.0, 22.0 ],
                    "text": "cycle~ 900"
                }
            },
            {
                "box": {
                    "id": "scale1",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 150.0, 233.0, 100.0, 22.0 ],
                    "text": "*~ 0.25"
                }
            },
            {
                "box": {
                    "id": "scale2",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 648.0, 233.0, 100.0, 22.0 ],
                    "text": "*~ 0.25"
                }
            },
            {
                "box": {
                    "id": "sum",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 390.0, 301.0, 90.0, 22.0 ],
                    "text": "+~"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "sumlabel",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 448.0, 330.1075414419174, 232.0, 20.0 ],
                    "text": "x(t) = 0.25 sin(2 pi f1 t) + 0.25 sin(2 pi f2 t)"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "linlabel",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 130.0, 404.0, 240.0, 20.0 ],
                    "text": "PATH 1: LINEAR (unchanged)"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "nonlabel",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 636.5591678619385, 363.44087624549866, 370.0, 20.0 ],
                    "text": "PATH 2: NONLINEAR (quadratic)"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "nonlin_form",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 745.0, 520.0, 310.0, 20.0 ],
                    "text": "y(t) = x(t) + a*x(t)^2"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "swlabel",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 106.0, 452.0, 260.0, 20.0 ],
                    "text": "OFF: linear     ON: nonlinear"
                }
            },
            {
                "box": {
                    "id": "index",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "patching_rect": [ 160.0, 541.0, 60.0, 22.0 ],
                    "text": "+ 1"
                }
            },
            {
                "box": {
                    "id": "select",
                    "maxclass": "newobj",
                    "numinlets": 4,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 399.0, 585.0, 163.0, 22.0 ],
                    "text": "selector~ 3 1 @ramptime 30."
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "selhelp",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 655.0, 590.0, 390.0, 20.0 ],
                    "text": "selector~: input 1 = x; input 2 = x + a*x^2"
                }
            },
            {
                "box": {
                    "id": "hp",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 4,
                    "outlettype": [ "signal", "signal", "signal", "signal" ],
                    "patching_rect": [ 400.0, 629.0, 111.0, 22.0 ],
                    "text": "svf~ 20."
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "hpnote",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 520.0, 633.0, 450.0, 20.0 ],
                    "text": "DC-blocking highpass (does not create new frequencies)"
                }
            },
            {
                "box": {
                    "domain": [ 0.0, 4000.0 ],
                    "id": "spectrum",
                    "maxclass": "spectroscope~",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 70.0, 706.0, 750.0, 190.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "spectrum_title",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 70.0, 676.0, 590.0, 20.0 ],
                    "text": "SPECTRUM: 0 to 2000 Hz (linear frequency axis)"
                }
            },
            {
                "box": {
                    "id": "outgain",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 847.0, 709.0, 88.0, 22.0 ],
                    "text": "*~ 0.2"
                }
            },
            {
                "box": {
                    "id": "dac",
                    "maxclass": "ezdac~",
                    "numinlets": 2,
                    "numoutlets": 0,
                    "patching_rect": [ 847.0, 804.0, 50.0, 50.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "outnote",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 834.0, 856.0, 352.0, 20.0 ],
                    "text": "Click to enable/disable audio. Begin with your system output low."
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "instruction",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 70.0, 921.0, 975.0, 21.0 ],
                    "text": "Predict: linear = 700, 900 Hz only. Nonlinear adds 200, 1400, 1600, 1800 Hz."
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "safety",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 70.0, 950.0, 1000.0, 20.0 ],
                    "text": "IMPORTANT: Analyze the internal signal in spectroscope~; a speaker/headphone may have its own distortion."
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "osc1", 0 ],
                    "source": [ "freq1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "osc2", 0 ],
                    "source": [ "freq2", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "outgain", 0 ],
                    "order": 0,
                    "source": [ "hp", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "spectrum", 0 ],
                    "order": 1,
                    "source": [ "hp", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "select", 0 ],
                    "source": [ "index", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "dac", 1 ],
                    "source": [ "obj-1", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "dac", 0 ],
                    "source": [ "obj-1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "index", 0 ],
                    "source": [ "obj-2", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 0 ],
                    "source": [ "obj-4", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "select", 3 ],
                    "source": [ "obj-5", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "select", 2 ],
                    "source": [ "obj-5", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-5", 0 ],
                    "source": [ "obj-7", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-7", 0 ],
                    "source": [ "obj-9", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "scale1", 0 ],
                    "source": [ "osc1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "scale2", 0 ],
                    "source": [ "osc2", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 1 ],
                    "order": 0,
                    "source": [ "outgain", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 0 ],
                    "order": 1,
                    "source": [ "outgain", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "freq1", 0 ],
                    "source": [ "preset1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "freq2", 0 ],
                    "source": [ "preset2", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "sum", 0 ],
                    "source": [ "scale1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "sum", 1 ],
                    "source": [ "scale2", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "hp", 0 ],
                    "source": [ "select", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-5", 0 ],
                    "order": 0,
                    "source": [ "sum", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "select", 1 ],
                    "order": 1,
                    "source": [ "sum", 0 ]
                }
            }
        ],
        "parameters": {
            "obj-1": [ "live.gain~", "live.gain~", 0 ],
            "parameterbanks": {
                "0": {
                    "index": 0,
                    "name": "",
                    "parameters": [ "-", "-", "-", "-", "-", "-", "-", "-" ],
                    "buttons": [ "-", "-", "-", "-", "-", "-", "-", "-" ]
                }
            },
            "inherited_shortname": 1
        },
        "autosave": 0
    }
}