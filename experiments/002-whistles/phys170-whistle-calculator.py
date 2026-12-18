#!/usr/bin/env python3
"""PHYS 170 — interactive ideal air-column frequency calculator.

Run:
    python3 phys170-whistle-calculator.py
    python3 phys170-whistle-calculator.py --self-test

The length is the nominal acoustically sounding length, not the overall
physical length of a whistle including its mouthpiece. End corrections
and blowing-pressure effects are not included.
"""

import math
import sys
from dataclasses import dataclass

SPEED_OF_SOUND = 343.0  # m/s, approximately room temperature
DEFAULT_LENGTH = 80.0   # mm
DEFAULT_PIPE = "stopped"


@dataclass(frozen=True)
class PipeProperties:
    wavelength: float   # m
    frequency: float    # Hz


def calculate(length_mm, pipe_type, c=SPEED_OF_SOUND):
    """Return the ideal fundamental wavelength and frequency."""
    if not math.isfinite(length_mm) or length_mm <= 0:
        raise ValueError("Length must be positive and finite.")
    if not math.isfinite(c) or c <= 0:
        raise ValueError("Speed of sound must be positive and finite.")

    length = length_mm / 1000.0

    # Open-open: a half wavelength fits inside the pipe.
    # Open-closed: a quarter wavelength fits inside the pipe.
    if pipe_type == "open":
        wavelength = 2.0 * length
    elif pipe_type == "stopped":
        wavelength = 4.0 * length
    else:
        raise ValueError("Pipe type must be 'open' or 'stopped'.")

    frequency = c / wavelength
    return PipeProperties(wavelength, frequency)


def self_test():
    """Verify the numerical example and proportional relationships."""
    stopped = calculate(80, "stopped")
    opened = calculate(80, "open")

    assert math.isclose(stopped.frequency, 1071.875)
    assert math.isclose(stopped.wavelength, .32)
    assert math.isclose(opened.frequency, 2143.75)
    assert math.isclose(opened.wavelength, .16)
    assert math.isclose(opened.frequency, 2 * stopped.frequency)
    for pipe_type in ("open", "stopped"):
        assert math.isclose(calculate(160, pipe_type).frequency,
                            calculate(80, pipe_type).frequency / 2)

    for invalid in (0, -80, float("nan"), float("inf")):
        try:
            calculate(invalid, "open")
        except ValueError:
            pass
        else:
            raise AssertionError("Invalid length accepted")

    print(f"All model tests passed. Default frequency: {stopped.frequency:.3f} Hz")


def launch():
    import tkinter as tk
    from tkinter import ttk

    root = tk.Tk()
    root.title("PHYS 170 | Vibrating Air Columns")
    root.geometry("720x565")
    root.minsize(540, 520)

    bg = "#f6f4ef"
    ink = "#203b3d"
    muted = "#53666a"
    accent = "#216965"
    pipe_color = "#619497"
    white = "#ffffff"
    root.configure(bg=bg)

    style = ttk.Style(root)
    style.theme_use("clam")
    style.configure("TFrame", background=bg)
    style.configure("TLabel", background=bg, foreground=ink,
                    font=("Helvetica", 11))
    style.configure("TRadiobutton", background=bg, foreground=ink,
                    font=("Helvetica", 11))
    style.configure("Heading.TLabel", font=("Helvetica", 23, "bold"))
    style.configure("Muted.TLabel", foreground=muted,
                    font=("Helvetica", 10))
    style.configure("Value.TLabel", foreground=ink,
                    font=("Helvetica", 12, "bold"))

    main = ttk.Frame(root, padding=24)
    main.pack(fill="both", expand=True)
    main.columnconfigure(0, weight=1)

    ttk.Label(main, text="Vibrating air columns",
              style="Heading.TLabel").grid(row=0, column=0, sticky="w")
    ttk.Label(main, text="PHYS 170: Acoustics  •  Ideal cylindrical pipe",
              style="Muted.TLabel").grid(row=1, column=0, sticky="w")

    length = tk.DoubleVar(value=DEFAULT_LENGTH)
    pipe_type = tk.StringVar(value=DEFAULT_PIPE)

    formula_text = tk.StringVar()
    ttk.Label(main, textvariable=formula_text,
              font=("Helvetica", 17)).grid(
                  row=2, column=0, sticky="w", pady=(12, 10))

    controls = ttk.Frame(main)
    controls.grid(row=3, column=0, sticky="ew")
    controls.columnconfigure(0, weight=1)

    ttk.Label(controls, text="Pipe termination").grid(
        row=0, column=0, sticky="w", pady=(3, 5))
    options = ttk.Frame(controls)
    options.grid(row=1, column=0, columnspan=2, sticky="w", pady=(0, 10))
    ttk.Radiobutton(options, text="Stopped (one end closed)",
                    variable=pipe_type, value="stopped",
                    command=lambda: update()).pack(side="left", padx=(0, 14))
    ttk.Radiobutton(options, text="Open (both ends open)",
                    variable=pipe_type, value="open",
                    command=lambda: update()).pack(side="left")

    length_text = tk.StringVar()
    ttk.Label(controls, text="Sounding length (L)").grid(
        row=2, column=0, sticky="w")
    ttk.Label(controls, textvariable=length_text, style="Value.TLabel").grid(
        row=2, column=1, sticky="e")
    tk.Scale(controls, from_=50, to=200, resolution=1,
             orient="horizontal", variable=length, showvalue=False,
             highlightthickness=0, bd=0, bg=bg,
             activebackground=accent, troughcolor="#d6e2df",
             sliderlength=22, width=13,
             command=lambda _: update()).grid(
                 row=3, column=0, columnspan=2, sticky="ew")

    canvas = tk.Canvas(main, height=108, bg=white,
                       highlightthickness=1, highlightbackground="#d8ddd8")
    canvas.grid(row=4, column=0, sticky="ew", pady=(14, 12))

    measures = ttk.Frame(main)
    measures.grid(row=5, column=0, sticky="ew", pady=(0, 8))
    measures.columnconfigure(0, weight=1)
    measures.columnconfigure(1, weight=1)

    wavelength_text = tk.StringVar()
    ttk.Label(measures, text="Fundamental wavelength (λ)",
              style="Muted.TLabel").grid(row=0, column=0, sticky="w")
    ttk.Label(measures, textvariable=wavelength_text,
              style="Value.TLabel").grid(row=1, column=0, sticky="w", pady=(3, 0))
    ttk.Label(measures, text="Speed of sound (c)",
              style="Muted.TLabel").grid(row=0, column=1, sticky="w")
    ttk.Label(measures, text=f"{SPEED_OF_SOUND:.0f} m/s",
              style="Value.TLabel").grid(row=1, column=1, sticky="w", pady=(3, 0))

    output = tk.Frame(main, bg=accent, padx=15, pady=10)
    output.grid(row=6, column=0, sticky="ew", pady=(4, 12))
    tk.Label(output, text="FUNDAMENTAL FREQUENCY", bg=accent, fg="#d9eeeb",
             font=("Helvetica", 10, "bold")).pack(anchor="w")
    frequency_text = tk.StringVar()
    tk.Label(output, textvariable=frequency_text, bg=accent, fg=white,
             font=("Helvetica", 30, "bold")).pack(anchor="w")

    bottom = ttk.Frame(main)
    bottom.grid(row=7, column=0, sticky="ew")
    bottom.columnconfigure(0, weight=1)
    ttk.Label(bottom, text="Pressure-mode diagram • no end correction",
              style="Muted.TLabel").grid(row=0, column=0, sticky="w")

    def reset():
        length.set(DEFAULT_LENGTH)
        pipe_type.set(DEFAULT_PIPE)
        update()

    ttk.Button(bottom, text="Reset", command=reset).grid(
        row=0, column=1, sticky="e")
    ttk.Label(main, text="Sounding length excludes non-resonating parts of the mouthpiece.",
              style="Muted.TLabel", wraplength=500).grid(
                  row=8, column=0, sticky="w", pady=(5, 0))

    def draw_pipe():
        canvas.delete("all")
        width = canvas.winfo_width()
        if width < 100:
            return
        span = (width - 72) * length.get() / 200.0
        x0, x1 = (width - span) / 2, (width + span) / 2
        y0, y1 = 25, 67

        # The two parallel walls leave the ends visually open.
        canvas.create_line(x0, y0, x1, y0, fill=pipe_color, width=5)
        canvas.create_line(x0, y1, x1, y1, fill=pipe_color, width=5)
        if pipe_type.get() == "stopped":
            canvas.create_line(x1, y0, x1, y1, fill=pipe_color, width=5)

        # Schematic pressure mode: two pressure nodes for an open pipe;
        # a pressure node and antinode for a stopped pipe.
        center_y = (y0 + y1) / 2
        canvas.create_line(x0, center_y, x1, center_y,
                           fill="#a1b5b6", dash=(3, 3))
        factor = math.pi if pipe_type.get() == "open" else math.pi / 2
        for sign in (-1, 1):
            points = []
            for i in range(61):
                u = i / 60
                points.extend((x0 + span * u,
                               center_y + sign * 15 * math.sin(factor * u)))
            canvas.create_line(*points, fill=accent, width=1.5)

        canvas.create_text(x0, 11, text="Open", fill=muted,
                           font=("Helvetica", 10))
        canvas.create_text(x1, 11,
                           text="Closed" if pipe_type.get() == "stopped" else "Open",
                           fill=muted, font=("Helvetica", 10))
        canvas.create_line(x0, 80, x1, 80, arrow="both", fill=muted)
        canvas.create_text((x0+x1)/2, 95, text=f"{length.get():.0f} mm",
                           fill=muted, font=("Helvetica", 10))

    def update():
        result = calculate(length.get(), pipe_type.get())
        divisor = 4 if pipe_type.get() == "stopped" else 2
        formula_text.set(f"f = c / ({divisor}L)       λ = {divisor}L")
        length_text.set(f"{length.get():.0f} mm")
        wavelength_text.set(f"{result.wavelength:.3f} m")
        frequency_text.set(f"{result.frequency:.2f} Hz")
        draw_pipe()

    canvas.bind("<Configure>", lambda event: draw_pipe())
    update()
    root.mainloop()


if __name__ == "__main__":
    if "--self-test" in sys.argv:
        self_test()
    else:
        launch()
