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
        "rect": [ 119.0, 95.0, 1110.0, 801.0 ],
        "boxes": [
            {
                "box": {
                    "id": "obj-10",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 527.0, 298.0, 111.0, 20.0 ],
                    "text": "coefficient (0. - 10.)"
                }
            },
            {
                "box": {
                    "id": "obj-6",
                    "linecount": 3,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 322.0, 307.0, 61.0, 47.0 ],
                    "text": "Linear\nQuadratic\nCubic"
                }
            },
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
                    "patching_rect": [ 298.0, 306.0, 18.0, 50.0 ],
                    "size": 3,
                    "value": 2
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
                    "patching_rect": [ 470.0, 295.0, 50.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-7",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 470.0, 331.0, 32.0, 22.0 ],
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
                        "rect": [ 775.0, 218.0, 600.0, 450.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "fontsize": 12.0,
                                    "hidden": 1,
                                    "id": "nonlin_form",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 61.0, 198.0, 111.0, 20.0 ],
                                    "text": "y(t) = x(t) + a*x(t)^2"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-7",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 201.0, 304.0, 37.0, 20.0 ],
                                    "text": "cubic"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-5",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 46.0, 304.0, 58.0, 20.0 ],
                                    "text": "quadratic"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-2",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 202.0, 273.0, 35.0, 22.0 ],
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
                                    "patching_rect": [ 50.0, 168.0, 122.0, 22.0 ],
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
                                    "patching_rect": [ 50.0, 134.0, 91.0, 22.0 ],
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
                                    "patching_rect": [ 202.0, 98.0, 288.0, 151.0 ]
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
                                    "patching_rect": [ 50.0, 273.0, 35.0, 22.0 ],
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
                    "patching_rect": [ 470.0, 368.0, 105.0, 22.0 ],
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
                    "patching_rect": [ 163.0, 494.0, 81.0, 22.0 ],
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
                    "patching_rect": [ 59.0, 528.0, 136.0, 47.0 ],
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
                    "patching_rect": [ 48.0, 20.0, 482.0, 28.0 ],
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
                    "patching_rect": [ 48.0, 58.0, 505.0, 21.0 ],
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
                    "patching_rect": [ 385.0, 90.0, 147.0, 20.0 ],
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
                    "patching_rect": [ 603.2150828838348, 94.0, 164.0, 20.0 ],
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
                    "patching_rect": [ 385.0, 115.0, 100.0, 22.0 ],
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
                    "patching_rect": [ 602.0, 115.0, 100.0, 22.0 ],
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
                    "patching_rect": [ 385.0, 146.0, 95.0, 22.0 ]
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
                    "patching_rect": [ 602.0, 146.0, 95.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "osc1",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 385.0, 175.0, 110.0, 22.0 ],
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
                    "patching_rect": [ 602.0, 175.0, 110.0, 22.0 ],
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
                    "patching_rect": [ 384.0, 207.0, 100.0, 22.0 ],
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
                    "patching_rect": [ 602.0, 207.0, 100.0, 22.0 ],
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
                    "patching_rect": [ 384.0, 244.0, 237.0, 22.0 ],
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
                    "patching_rect": [ 623.0, 245.0, 232.0, 20.0 ],
                    "text": "x(t) = 0.25 sin(2 pi f1 t) + 0.25 sin(2 pi f2 t)"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "nonlabel",
                    "linecount": 2,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 592.2150828838348, 368.0, 186.0, 33.0 ],
                    "presentation_linecount": 2,
                    "text": "Paths 2 and 3: quadratic and cubic nonlinear transformations"
                }
            },
            {
                "box": {
                    "id": "index",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "patching_rect": [ 298.0, 361.0, 60.0, 22.0 ],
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
                    "patching_rect": [ 298.0, 403.0, 277.0, 22.0 ],
                    "text": "selector~ 3 1 @ramptime 30."
                }
            },
            {
                "box": {
                    "id": "hp",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 4,
                    "outlettype": [ "signal", "signal", "signal", "signal" ],
                    "patching_rect": [ 298.0, 439.0, 111.0, 22.0 ],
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
                    "patching_rect": [ 417.0, 440.0, 310.0, 20.0 ],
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
                    "patching_rect": [ 328.6666666666667, 475.0, 750.0, 190.0 ]
                }
            },
            {
                "box": {
                    "id": "outgain",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 66.0, 494.0, 88.0, 22.0 ],
                    "text": "*~ 0.2"
                }
            },
            {
                "box": {
                    "id": "dac",
                    "maxclass": "ezdac~",
                    "numinlets": 2,
                    "numoutlets": 0,
                    "patching_rect": [ 57.0, 589.0, 50.0, 50.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "instruction",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 297.0, 676.0, 452.0, 21.0 ],
                    "text": "Predict: linear = 700, 900 Hz only. Quadratic adds 200, 1400, 1600, 1800 Hz."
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
                    "order": 1,
                    "source": [ "hp", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "spectrum", 0 ],
                    "order": 0,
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