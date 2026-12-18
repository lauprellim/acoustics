#!/usr/bin/env python3
"""PHYS 170 — interactive vibrating-string calculator.

Run:
    python3 phys170-string-calculator.py
    python3 phys170-string-calculator.py --self-test

Model: ideal uniform circular string, small transverse vibrations,
fixed vibrating length and prescribed longitudinal tension.
"""

import math
import sys
from dataclasses import dataclass

GUT_DENSITY = 1300.0  # kg/m³ — illustrative value, not measured
DEFAULT_LENGTH = 328.0  # mm
DEFAULT_GAUGE = 0.70   # mm
DEFAULT_TENSION = 37.1 # N


@dataclass(frozen=True)
class StringProperties:
    area_m2: float
    mass_per_length: float  # kg/m
    wave_speed: float       # m/s
    frequency: float        # Hz


def calculate(length_mm, gauge_mm, tension_n, rho=GUT_DENSITY):
    """Calculate the ideal string properties from physical parameters."""
    if min(length_mm, gauge_mm, tension_n, rho) <= 0:
        raise ValueError("All parameters must be positive.")

    # Convert input dimensions to SI units.
    length = length_mm / 1000.0
    diameter = gauge_mm / 1000.0

    # A = πr², μ = ρA, v = √(T/μ), f = v/(2L).
    area = math.pi * (diameter / 2.0) ** 2
    mu = rho * area
    v = math.sqrt(tension_n / mu)
    f = v / (2.0 * length)

    return StringProperties(area, mu, v, f)


def self_test():
    """Check numerical results and the expected proportional relations."""
    base = calculate(DEFAULT_LENGTH, DEFAULT_GAUGE, DEFAULT_TENSION)
    assert math.isclose(base.frequency, 415.1, abs_tol=0.1)
    assert math.isclose(base.mass_per_length * 1000, 0.5003, abs_tol=0.0001)

    # At constant tension and gauge, double L -> half f.
    assert math.isclose(calculate(656, .70, 37.1).frequency,
                        base.frequency / 2)

    # At constant length and tension, double d -> half f.
    assert math.isclose(calculate(328, 1.40, 37.1).frequency,
                        base.frequency / 2)

    # At constant length and gauge, quadruple T -> double f.
    assert math.isclose(calculate(328, .70, 148.4).frequency,
                        base.frequency * 2)

    # Double the volume density -> divide f by sqrt(2).
    assert math.isclose(calculate(328, .70, 37.1, 2600).frequency,
                        base.frequency / math.sqrt(2))

    print(f"All model tests passed. Default frequency: {base.frequency:.3f} Hz")


def launch():
    import tkinter as tk
    from tkinter import ttk

    root = tk.Tk()
    root.title("PHYS 170 | Vibrating Strings")
    root.geometry("740x665")
    root.minsize(570, 635)

    # A restrained, classroom-friendly light palette.
    bg = "#f6f4ef"
    ink = "#203b3d"
    muted = "#53666a"
    accent = "#216965"
    gold = "#a98348"
    white = "#ffffff"

    root.configure(bg=bg)
    style = ttk.Style(root)
    style.theme_use("clam")
    style.configure("TFrame", background=bg)
    style.configure("TLabel", background=bg, foreground=ink,
                    font=("Helvetica", 11))
    style.configure("Heading.TLabel", font=("Helvetica", 23, "bold"))
    style.configure("Muted.TLabel", foreground=muted,
                    font=("Helvetica", 10))
    style.configure("Value.TLabel", foreground=ink,
                    font=("Helvetica", 12, "bold"))

    main = ttk.Frame(root, padding=24)
    main.pack(fill="both", expand=True)
    main.columnconfigure(0, weight=1)

    ttk.Label(main, text="Vibrating strings", style="Heading.TLabel").grid(
        row=0, column=0, sticky="w")
    ttk.Label(main, text="PHYS 170: Acoustics  •  Ideal plain gut string",
              style="Muted.TLabel").grid(row=1, column=0, sticky="w")
    ttk.Label(main, text="f = (1 / 2L) √(T / μ)       μ = ρπ(d / 2)²",
              font=("Helvetica", 15)).grid(
                  row=2, column=0, sticky="w", pady=(12, 12))

    controls = ttk.Frame(main)
    controls.grid(row=3, column=0, sticky="ew")
    controls.columnconfigure(0, weight=1)

    length = tk.DoubleVar(value=DEFAULT_LENGTH)
    gauge = tk.DoubleVar(value=DEFAULT_GAUGE)
    tension = tk.DoubleVar(value=DEFAULT_TENSION)

    # Displayed values, updated whenever a slider changes.
    length_text = tk.StringVar()
    gauge_text = tk.StringVar()
    tension_text = tk.StringVar()

    def add_slider(row, name, var, value_text, low, high, resolution):
        ttk.Label(controls, text=name).grid(
            row=row, column=0, sticky="w", pady=(5, 0))
        ttk.Label(controls, textvariable=value_text, style="Value.TLabel").grid(
            row=row, column=1, sticky="e", pady=(5, 0))
        tk.Scale(
            controls, from_=low, to=high, resolution=resolution,
            orient="horizontal", variable=var, showvalue=False,
            highlightthickness=0, bd=0, bg=bg,
            activebackground=accent, troughcolor="#d6e2df",
            sliderlength=22, width=13, command=lambda _: update(),
        ).grid(row=row + 1, column=0, columnspan=2, sticky="ew")

    # The callbacks are executed after Tk's main loop starts.
    add_slider(0, "Vibrating length (L)", length, length_text, 250, 450, 1)
    add_slider(2, "String diameter (d)", gauge, gauge_text, .40, 1.20, .01)
    add_slider(4, "String tension (T)", tension, tension_text, 10, 80, .1)

    canvas = tk.Canvas(main, height=104, bg=white,
                       highlightthickness=1, highlightbackground="#d8ddd8")
    canvas.grid(row=4, column=0, sticky="ew", pady=(14, 10))

    measures = ttk.Frame(main)
    measures.grid(row=5, column=0, sticky="ew", pady=(0, 8))
    for col in range(3):
        measures.columnconfigure(col, weight=1, uniform="measurement")

    area_text = tk.StringVar()
    mu_text = tk.StringVar()
    speed_text = tk.StringVar()

    for col, (label, val) in enumerate([
        ("Cross-sectional area", area_text),
        ("Linear mass density (μ)", mu_text),
        ("Wave speed (v)", speed_text),
    ]):
        ttk.Label(measures, text=label, style="Muted.TLabel").grid(
            row=0, column=col, sticky="w", padx=(0, 5))
        ttk.Label(measures, textvariable=val, style="Value.TLabel").grid(
            row=1, column=col, sticky="w", padx=(0, 5), pady=(3, 0))

    output = tk.Frame(main, bg=accent, padx=15, pady=10)
    output.grid(row=6, column=0, sticky="ew", pady=(4, 12))
    tk.Label(output, text="FUNDAMENTAL FREQUENCY", bg=accent,
             fg="#d9eeeb", font=("Helvetica", 10, "bold")).pack(anchor="w")
    frequency_text = tk.StringVar()
    tk.Label(output, textvariable=frequency_text, bg=accent,
             fg=white, font=("Helvetica", 30, "bold")).pack(anchor="w")

    bottom = ttk.Frame(main)
    bottom.grid(row=7, column=0, sticky="ew")
    bottom.columnconfigure(0, weight=1)
    ttk.Label(bottom, text="Assumed material density (ρ): 1,300 kg/m³",
              style="Muted.TLabel").grid(row=0, column=0, sticky="w")

    def reset():
        length.set(DEFAULT_LENGTH)
        gauge.set(DEFAULT_GAUGE)
        tension.set(DEFAULT_TENSION)
        update()

    ttk.Button(bottom, text="Reset to original string", command=reset).grid(
        row=0, column=1, sticky="e")
    ttk.Label(main, text="Idealized model • schematic not to scale",
              style="Muted.TLabel").grid(row=8, column=0, sticky="w", pady=(5, 0))

    def draw_string():
        canvas.delete("all")
        width = canvas.winfo_width()
        if width < 100:
            return
        span = (width - 65) * length.get() / 450.0
        x0, x1 = (width - span) / 2, (width + span) / 2
        center = (x0 + x1) / 2
        y = 45

        # The dashed curves indicate the shape of the fundamental mode;
        # their amplitude is illustrative rather than computed.
        for sign in (-1, 1):
            points = []
            for i in range(61):
                u = i / 60
                points.extend((x0 + span * u,
                               y + sign * 20 * math.sin(math.pi * u)))
            canvas.create_line(*points, dash=(4, 3), fill=gold, width=1)

        canvas.create_rectangle(x0-9, 13, x0, 68, fill="#a5a6a0", outline="")
        canvas.create_rectangle(x1, 13, x1+9, 68, fill="#a5a6a0", outline="")
        canvas.create_line(x0, y, x1, y, fill=gold, width=gauge.get()*6)
        canvas.create_line(x0, 77, x1, 77, fill=muted, arrow="both")
        canvas.create_text(center, 91, text=f"{length.get():.0f} mm",
                           fill=muted, font=("Helvetica", 10))

    def update():
        result = calculate(length.get(), gauge.get(), tension.get())
        length_text.set(f"{length.get():.0f} mm")
        gauge_text.set(f"{gauge.get():.2f} mm")
        tension_text.set(f"{tension.get():.1f} N")
        area_text.set(f"{result.area_m2 * 1e6:.4f} mm²")
        mu_text.set(f"{result.mass_per_length * 1000:.4f} g/m")
        speed_text.set(f"{result.wave_speed:.2f} m/s")
        frequency_text.set(f"{result.frequency:.2f} Hz")
        draw_string()

    canvas.bind("<Configure>", lambda event: draw_string())
    update()
    root.mainloop()


if __name__ == "__main__":
    if "--self-test" in sys.argv:
        self_test()
    else:
        launch()
