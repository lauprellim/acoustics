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
        "rect": [ 399.0, 115.0, 1006.0, 780.0 ],
        "boxes": [
            {
                "box": {
                    "format": 6,
                    "id": "obj-3",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 625.0, 652.0, 50.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-1",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 625.0, 623.0, 39.0, 22.0 ],
                    "text": "atodb"
                }
            },
            {
                "box": {
                    "id": "obj-10",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 7.0, 551.0, 81.0, 22.0 ],
                    "text": "loadmess -90"
                }
            },
            {
                "box": {
                    "channels": 1,
                    "id": "obj-9",
                    "lastchannelcount": 0,
                    "maxclass": "live.gain~",
                    "numinlets": 1,
                    "numoutlets": 4,
                    "orientation": 1,
                    "outlettype": [ "signal", "", "float", "list" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 30.0, 583.0, 136.0, 41.0 ],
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
                    "id": "rms-header",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 687.0, 521.0, 315.0, 20.0 ],
                    "text": "Pressure RMS at virtual microphone"
                }
            },
            {
                "box": {
                    "id": "rms-average",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 687.0, 553.0, 176.0, 22.0 ],
                    "text": "average~ 8192 rms"
                }
            },
            {
                "box": {
                    "id": "rms-snapshot",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "float" ],
                    "patching_rect": [ 687.0, 588.0, 145.0, 22.0 ],
                    "text": "snapshot~ 200"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "rms-value",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 687.0, 623.0, 105.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "rms-caption",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 803.0, 623.0, 250.0, 20.0 ],
                    "text": "normalized units (not acoustic power)"
                }
            },
            {
                "box": {
                    "id": "rms-help",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 707.0, 653.0, 346.0, 20.0 ],
                    "text": "Connect RMS before listening gain (*~ 0.1)."
                }
            },
            {
                "box": {
                    "id": "obj-8",
                    "linecount": 2,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 549.0, 109.0, 83.0, 33.0 ],
                    "text": "should be log scale"
                }
            },
            {
                "box": {
                    "id": "obj-6",
                    "linecount": 2,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 747.0, 109.0, 150.0, 33.0 ],
                    "text": "as this gets higher, more of the wave is reflected"
                }
            },
            {
                "box": {
                    "id": "obj-4",
                    "linecount": 4,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 514.0, 562.0, 150.0, 60.0 ],
                    "text": "as you move the microphone, the reflected wave interferes with the incident wave."
                }
            },
            {
                "box": {
                    "id": "title",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 35.0, 16.0, 247.0, 20.0 ],
                    "text": "Acoustic impedance tube: virtual microphone"
                }
            },
            {
                "box": {
                    "id": "explain",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 35.0, 40.0, 381.0, 20.0 ],
                    "text": "Model: p = cos(phase + d) + R cos(phase - d), where d = f*x/c (cycles)"
                }
            },
            {
                "box": {
                    "id": "freq-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 48.0, 83.0, 140.0, 20.0 ],
                    "text": "Frequency (Hz)"
                }
            },
            {
                "box": {
                    "id": "pos-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 285.0, 83.0, 150.0, 20.0 ],
                    "text": "Mic position (cm)"
                }
            },
            {
                "box": {
                    "id": "z-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 640.0, 83.0, 227.0, 20.0 ],
                    "text": "Normalized load impedance z (use z > 0)"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "freq",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 48.0, 114.0, 94.0, 22.0 ]
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "pos",
                    "maxclass": "flonum",
                    "maximum": 100.0,
                    "minimum": 0.0,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 285.0, 114.0, 94.0, 22.0 ]
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "z",
                    "maxclass": "flonum",
                    "maximum": 100.0,
                    "minimum": 1.0,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 640.0, 109.0, 94.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "lf",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 48.0, 62.0, 114.0, 22.0 ],
                    "text": "loadmess 1000."
                }
            },
            {
                "box": {
                    "id": "lp",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 285.0, 55.0, 112.0, 22.0 ],
                    "text": "loadmess 8.6"
                }
            },
            {
                "box": {
                    "id": "lz",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 640.0, 55.0, 110.0, 22.0 ],
                    "text": "loadmess 5."
                }
            },
            {
                "box": {
                    "id": "phase-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 294.0, 194.0, 213.0, 20.0 ],
                    "text": "Compute spatial phase offset in cycles"
                }
            },
            {
                "box": {
                    "id": "pak",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 285.0, 216.0, 41.0, 22.0 ],
                    "text": "pak f f"
                }
            },
            {
                "box": {
                    "id": "phase",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 285.0, 247.0, 244.0, 22.0 ],
                    "text": "expr ($f1 * $f2) / 34300."
                }
            },
            {
                "box": {
                    "id": "d-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 352.0, 277.0, 198.0, 20.0 ],
                    "text": "d = f * x(cm) / (343 m/s * 100 cm/m)"
                }
            },
            {
                "box": {
                    "id": "refl-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 639.0, 194.0, 235.0, 20.0 ],
                    "text": "Convert impedance to reflection coefficient"
                }
            },
            {
                "box": {
                    "id": "refl",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 639.0, 217.0, 263.0, 22.0 ],
                    "text": "expr ($f1 - 1.) / ($f1 + 1.)"
                }
            },
            {
                "box": {
                    "id": "r-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 639.0, 254.0, 126.0, 20.0 ],
                    "text": "Reflection R"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "rnum",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 639.0, 276.0, 94.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "phasor",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 48.0, 252.0, 122.0, 22.0 ],
                    "text": "phasor~ 1000."
                }
            },
            {
                "box": {
                    "id": "phasor-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 57.0, 224.0, 186.0, 20.0 ],
                    "text": "Shared phase ramp (0 to 1 cycle)"
                }
            },
            {
                "box": {
                    "id": "incident-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 36.0, 349.0, 116.0, 20.0 ],
                    "text": "Incident wave"
                }
            },
            {
                "box": {
                    "id": "reflected-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 221.0, 336.0, 116.0, 20.0 ],
                    "text": "Reflected wave"
                }
            },
            {
                "box": {
                    "id": "plus",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 48.0, 376.0, 95.0, 22.0 ],
                    "text": "+~"
                }
            },
            {
                "box": {
                    "id": "minus",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 216.0, 376.0, 95.0, 22.0 ],
                    "text": "-~"
                }
            },
            {
                "box": {
                    "id": "cos1",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 48.0, 418.0, 95.0, 22.0 ],
                    "text": "cos~"
                }
            },
            {
                "box": {
                    "id": "cos2",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 216.0, 418.0, 95.0, 22.0 ],
                    "text": "cos~"
                }
            },
            {
                "box": {
                    "id": "scale",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 216.0, 472.0, 95.0, 22.0 ],
                    "text": "*~"
                }
            },
            {
                "box": {
                    "id": "sum",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 48.0, 507.0, 187.0, 22.0 ],
                    "text": "+~"
                }
            },
            {
                "box": {
                    "id": "sum-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 330.0, 514.0, 290.0, 20.0 ],
                    "text": "Total pressure at virtual microphone"
                }
            },
            {
                "box": {
                    "id": "dac",
                    "maxclass": "ezdac~",
                    "numinlets": 2,
                    "numoutlets": 0,
                    "patching_rect": [ 43.0, 645.0, 45.0, 45.0 ]
                }
            },
            {
                "box": {
                    "bufsize": 64,
                    "calccount": 4,
                    "id": "scope",
                    "maxclass": "scope~",
                    "numinlets": 2,
                    "numoutlets": 0,
                    "patching_rect": [ 181.0, 551.0, 312.0, 115.0 ],
                    "range": [ -2.0, 2.0 ]
                }
            },
            {
                "box": {
                    "id": "scope-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 334.0, 492.0, 270.0, 20.0 ],
                    "text": "Pressure waveform at microphone"
                }
            },
            {
                "box": {
                    "id": "note1",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 35.0, 692.0, 650.0, 20.0 ],
                    "text": "Test 1: z = 1 gives R = 0 (traveling wave; no reflection)."
                }
            },
            {
                "box": {
                    "id": "note2",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 35.0, 715.0, 725.0, 20.0 ],
                    "text": "Test 2: z = 100 approximates a rigid cap; z = 0.01 an open end."
                }
            },
            {
                "box": {
                    "id": "note3",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 35.0, 738.0, 750.0, 20.0 ],
                    "text": "At 1000 Hz, pressure minimum for a rigid cap is about 8.6 cm from the cap."
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "sum", 0 ],
                    "source": [ "cos1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "scale", 0 ],
                    "source": [ "cos2", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "pak", 1 ],
                    "order": 0,
                    "source": [ "freq", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "phasor", 0 ],
                    "order": 1,
                    "source": [ "freq", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "freq", 0 ],
                    "source": [ "lf", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "pos", 0 ],
                    "source": [ "lp", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "z", 0 ],
                    "source": [ "lz", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "cos2", 0 ],
                    "source": [ "minus", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-3", 0 ],
                    "source": [ "obj-1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-9", 0 ],
                    "source": [ "obj-10", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "dac", 1 ],
                    "order": 0,
                    "source": [ "obj-9", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "dac", 0 ],
                    "order": 1,
                    "source": [ "obj-9", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "phase", 0 ],
                    "source": [ "pak", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "minus", 1 ],
                    "order": 0,
                    "source": [ "phase", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "plus", 1 ],
                    "order": 1,
                    "source": [ "phase", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "minus", 0 ],
                    "order": 0,
                    "source": [ "phasor", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "plus", 0 ],
                    "order": 1,
                    "source": [ "phasor", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "cos1", 0 ],
                    "source": [ "plus", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "pak", 0 ],
                    "source": [ "pos", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "rnum", 0 ],
                    "source": [ "refl", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "rms-snapshot", 0 ],
                    "source": [ "rms-average", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 0 ],
                    "order": 1,
                    "source": [ "rms-snapshot", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "rms-value", 0 ],
                    "order": 0,
                    "source": [ "rms-snapshot", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "scale", 1 ],
                    "source": [ "rnum", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "sum", 1 ],
                    "source": [ "scale", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-9", 0 ],
                    "order": 2,
                    "source": [ "sum", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "rms-average", 0 ],
                    "order": 0,
                    "source": [ "sum", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "scope", 0 ],
                    "order": 1,
                    "source": [ "sum", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "refl", 0 ],
                    "source": [ "z", 0 ]
                }
            }
        ],
        "parameters": {
            "obj-9": [ "live.gain~", "live.gain~", 0 ],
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