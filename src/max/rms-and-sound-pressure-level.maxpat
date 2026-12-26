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
        "rect": [ 134.0, 106.0, 1034.0, 790.0 ],
        "boxes": [
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 19.0,
                    "id": "title",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 154.0, 16.0, 700.0, 28.0 ],
                    "text": "RMS PRESSURE  →  SOUND PRESSURE LEVEL"
                }
            },
            {
                "box": {
                    "fontsize": 11.0,
                    "id": "intro",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 154.0, 49.0, 930.0, 19.0 ],
                    "text": "Virtual acoustic-pressure simulator | values are pascals, not digital full scale or actual microphone measurements"
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 13.0,
                    "id": "section1",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 159.0, 93.0, 270.0, 21.0 ],
                    "text": "1. Choose a pressure and frequency"
                }
            },
            {
                "box": {
                    "fontsize": 11.0,
                    "id": "target_label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 160.0, 264.0, 200.0, 19.0 ],
                    "text": "Target RMS pressure (Pa)"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "target",
                    "maxclass": "flonum",
                    "maximum": 0.4,
                    "minimum": 1e-06,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 160.0, 290.0, 130.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "load_target",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 92.0, 240.0, 124.0, 22.0 ],
                    "text": "loadmess 0.02"
                }
            },
            {
                "box": {
                    "fontsize": 11.0,
                    "id": "freq_label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 636.0, 116.0, 84.0, 19.0 ],
                    "text": "Frequency (Hz)"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "freq",
                    "maxclass": "flonum",
                    "maximum": 4000.0,
                    "minimum": 50.0,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 697.0, 125.0, 130.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "load_freq",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 697.0, 92.5, 124.0, 22.0 ],
                    "text": "loadmess 1000."
                }
            },
            {
                "box": {
                    "fontsize": 11.0,
                    "id": "presets_label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 159.0, 121.0, 290.0, 19.0 ],
                    "text": "Presets: click to set RMS pressure"
                }
            },
            {
                "box": {
                    "id": "pre0",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 159.0, 147.0, 76.0, 22.0 ],
                    "text": "0.00002"
                }
            },
            {
                "box": {
                    "fontsize": 10.0,
                    "id": "pre0lbl",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 159.0, 171.0, 76.0, 18.0 ],
                    "text": "0 dB SPL"
                }
            },
            {
                "box": {
                    "id": "pre40",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 244.0, 147.0, 76.0, 22.0 ],
                    "text": "0.002"
                }
            },
            {
                "box": {
                    "fontsize": 10.0,
                    "id": "pre40lbl",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 244.0, 171.0, 76.0, 18.0 ],
                    "text": "40 dB"
                }
            },
            {
                "box": {
                    "id": "pre60",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 329.0, 147.0, 76.0, 22.0 ],
                    "text": "0.02"
                }
            },
            {
                "box": {
                    "fontsize": 10.0,
                    "id": "pre60lbl",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 329.0, 171.0, 76.0, 18.0 ],
                    "text": "60 dB"
                }
            },
            {
                "box": {
                    "id": "pre66",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 159.0, 196.0, 76.0, 22.0 ],
                    "text": "0.04"
                }
            },
            {
                "box": {
                    "fontsize": 10.0,
                    "id": "pre66lbl",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 159.0, 220.0, 76.0, 18.0 ],
                    "text": "66 dB"
                }
            },
            {
                "box": {
                    "id": "pre80",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 244.0, 196.0, 76.0, 22.0 ],
                    "text": "0.2"
                }
            },
            {
                "box": {
                    "fontsize": 10.0,
                    "id": "pre80lbl",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 244.0, 220.0, 76.0, 18.0 ],
                    "text": "80 dB"
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 13.0,
                    "id": "section2",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 479.0, 93.0, 295.0, 21.0 ],
                    "text": "2. Generate the pressure waveform"
                }
            },
            {
                "box": {
                    "id": "peak_formula",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 479.0, 155.0, 195.0, 22.0 ],
                    "text": "expr $f1 * sqrt(2.)"
                }
            },
            {
                "box": {
                    "fontsize": 11.0,
                    "id": "peak_label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 479.0, 186.0, 230.0, 19.0 ],
                    "text": "Sine peak pressure A (Pa)"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "peak",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 479.0, 208.0, 135.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "wave",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 697.0, 155.0, 120.0, 22.0 ],
                    "text": "cycle~ 1000."
                }
            },
            {
                "box": {
                    "id": "wave_gain",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 697.0, 191.0, 95.0, 22.0 ],
                    "text": "*~"
                }
            },
            {
                "box": {
                    "fontsize": 11.0,
                    "id": "scope_label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 479.0, 252.0, 310.0, 19.0 ],
                    "text": "Simulated pressure waveform (Pa)"
                }
            },
            {
                "box": {
                    "calccount": 4,
                    "id": "scope",
                    "maxclass": "scope~",
                    "numinlets": 2,
                    "numoutlets": 0,
                    "patching_rect": [ 479.0, 276.0, 310.0, 133.0 ],
                    "range": [ -0.35, 0.35 ]
                }
            },
            {
                "box": {
                    "fontsize": 10.0,
                    "id": "scope_note",
                    "linecount": 2,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 297.0, 413.0, 330.0, 29.0 ],
                    "text": "Scope range fixed at ±0.35 Pa; tiny signals may appear flat.\nScope shows instantaneous pressure; RMS is measured below."
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 13.0,
                    "id": "section3",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 844.0, 98.0, 251.0, 21.0 ],
                    "text": "3. Measure RMS and convert to dB SPL"
                }
            },
            {
                "box": {
                    "id": "avg",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 844.0, 155.0, 185.0, 22.0 ],
                    "text": "average~ 8192 rms"
                }
            },
            {
                "box": {
                    "id": "sample",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "float" ],
                    "patching_rect": [ 844.0, 191.0, 138.0, 22.0 ],
                    "text": "snapshot~ 250"
                }
            },
            {
                "box": {
                    "fontsize": 11.0,
                    "id": "rms_label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 844.0, 236.0, 240.0, 19.0 ],
                    "text": "Measured RMS pressure (Pa)"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "rms",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 869.0, 262.0, 160.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "mpa_expr",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 869.0, 299.0, 150.0, 22.0 ],
                    "text": "expr $f1 * 1000."
                }
            },
            {
                "box": {
                    "fontsize": 11.0,
                    "id": "mpa_label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 885.0, 331.5, 250.0, 19.0 ],
                    "text": "Same RMS pressure (mPa)"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "mpa",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 869.0, 354.0, 160.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "spl_expr",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 844.0, 399.0, 171.0, 22.0 ],
                    "text": "expr 20. * log10($f1 / 0.00002)"
                }
            },
            {
                "box": {
                    "fontsize": 11.0,
                    "id": "spl_label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 844.0, 436.0, 270.0, 19.0 ],
                    "text": "Sound pressure level (dB SPL)"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "spl",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 844.0, 462.0, 165.0, 22.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 11.0,
                    "id": "eq",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 844.0, 497.0, 315.0, 19.0 ],
                    "text": "L = 20 log10(p_rms / 0.000020 Pa)"
                }
            },
            {
                "box": {
                    "fontsize": 11.0,
                    "id": "reference",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 844.0, 521.0, 305.0, 19.0 ],
                    "text": "Reference: 20 µPa RMS = 0 dB SPL"
                }
            },
            {
                "box": {
                    "id": "silence",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 697.0, 228.0, 94.0, 22.0 ],
                    "text": "*~ 0."
                }
            },
            {
                "box": {
                    "id": "dac",
                    "maxclass": "ezdac~",
                    "numinlets": 2,
                    "numoutlets": 0,
                    "patching_rect": [ 479.0, 616.0, 45.0, 45.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 11.0,
                    "id": "footer",
                    "linecount": 2,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 158.0, 690.0, 960.0, 31.0 ],
                    "text": "TRY: select 0.02 Pa (60 dB), then 0.04 Pa (~66 dB). Double RMS pressure → +6.02 dB.\nThe dB SPL result is valid only because we deliberately interpret the simulated signal as pressure in Pa."
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "sample", 0 ],
                    "source": [ "avg", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "wave", 0 ],
                    "source": [ "freq", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "freq", 0 ],
                    "source": [ "load_freq", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "target", 0 ],
                    "source": [ "load_target", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "mpa", 0 ],
                    "source": [ "mpa_expr", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "peak", 0 ],
                    "order": 1,
                    "source": [ "peak_formula", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "wave_gain", 1 ],
                    "order": 0,
                    "source": [ "peak_formula", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "target", 0 ],
                    "source": [ "pre0", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "target", 0 ],
                    "source": [ "pre40", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "target", 0 ],
                    "source": [ "pre60", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "target", 0 ],
                    "source": [ "pre66", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "target", 0 ],
                    "source": [ "pre80", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "mpa_expr", 0 ],
                    "order": 0,
                    "source": [ "sample", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "rms", 0 ],
                    "order": 1,
                    "source": [ "sample", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "spl_expr", 0 ],
                    "order": 2,
                    "source": [ "sample", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "spl", 0 ],
                    "source": [ "spl_expr", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "peak_formula", 0 ],
                    "source": [ "target", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "wave_gain", 0 ],
                    "source": [ "wave", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "avg", 0 ],
                    "order": 0,
                    "source": [ "wave_gain", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "scope", 0 ],
                    "order": 2,
                    "source": [ "wave_gain", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "silence", 0 ],
                    "order": 1,
                    "source": [ "wave_gain", 0 ]
                }
            }
        ],
        "autosave": 0
    }
}