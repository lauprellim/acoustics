# PHYS 170 — Modular fipple whistle prototype

This original OpenSCAD model is a starting point for a small acoustics lab, not
a physically proven or tuned whistle. It is designed to make the first
prototype inexpensive: one reusable head, a removable tube, and a straightforward
slip fit. No screw threads, glue, moving parts or additional hardware are needed.

## Getting started

Open `phys170-whistles.scad` in OpenSCAD and choose the part in the Customizer
(or change the `part` variable near the top of the source). Render with F6 and
export to STL.

| part | Output |
|---|---|
| head | Reusable fipple head, with inlet on build plate |
| tube | One tube, using sounding_length, stopped and tube_bore |
| tube_set | All four tubes in tube_lengths, arranged side by side |
| fit_test | Male connector and three socket-clearance coupons |
| assembly | Assembled visual preview (do not print as one part) |
| section | Half-section through the assembly for inspection only |

The file `whistle-section.png` illustrates the windway, labium, connector and
assembled 80 mm stopped pipe directly from the exported CAD mesh.

The STL directory contains ready-to-slice exports for the default head, the
four individual stopped tubes, the same four tubes on one plate, a 160 mm
open tube and fit coupons. An alternate head has a +0.20 mm labium offset
relative to the jet centerline; try this only if the first head does not speak
reliably after checking its windway and fit. Both heads have the same nominal
axial geometry.

For the first trial print **whistle-head.stl and tube-stopped-80mm.stl** only.
If the fit is uncertain, print fit-test.stl first. From left to right: one male
connector, then sockets with 0.20, 0.35 and 0.50 mm *diametral* clearance.
The standard is 0.35 mm. If a different sample fits better, use that
fit_clearance value and export replacement tube(s). Do not force a tight fit.

## Dimensions and predictions

The length parameter is the nominal distance from the labium edge to the
inside of the stopped end (or the open distal end), not the entire printed
tube height. The head contributes part of that length. The 8 mm spigot
nests inside the tube socket. The 44 mm head is counted in the assembled
dimension only once, accounting for insertion.

Assuming c = 343 m/s and an ideal uniform stopped air column:

| Nominal sounding length | Printed tube height | Assembled overall length | Ideal f |
| ---: | ---: | ---: | ---: |
| 80 mm | 70 mm | 106 mm | 1071.9 Hz |
| 100 mm | 90 mm | 126 mm | 857.5 Hz |
| 120 mm | 110 mm | 146 mm | 714.6 Hz |
| 160 mm | 150 mm | 186 mm | 535.9 Hz |

For the default geometry, the physical maximum stopped sounding length
is 174 mm (200 mm overall); the model asserts the overall limit when producing
a tube or assembly. The default bore is 12 mm. The optional 160 mm open
pipe has a 148 mm body, 184 mm assembled length and ideal fundamental
1071.9 Hz, useful for comparing it with the 80 mm stopped pipe.

These are idealized frequencies, not a calibration or tuning guarantee.
The fipple window, bore transition, air temperature and blowing pressure
change the effective acoustic length. The small mouthpiece coupling cavity
and end corrections are not represented by the ideal equation.
The lab should compare prediction with actual measured fundamentals.
The fixed head bore is 12 mm; if altering tube_bore, the body tapers near
the coupling. Diameter trials are exploratory, not strict uniform-pipe
comparisons, because the head and transition contribute to the acoustics.

## Suggested first print (FDM)

- PLA is a convenient prototype material; ordinary 0.4 mm nozzle.
- Use 0.16–0.20 mm layer height, 3–4 walls and 4–5 bottom/top layers.
- The STLs are already oriented vertically. Use a brim if necessary,
  particularly on the 120 and 160 mm tubes.
- Start with supports OFF; the windway, window and bore must remain clear.
  Inspect the slicer's layer preview before printing.
- The nominal windway slot is 0.90 mm high and 6.5 mm wide. Check it is
  open and free of strings or burrs. Inspect the labium edge without
  rounding it off. The side window is 8.4 mm wide and 6 mm long.
- Seat the head shoulder against the tube rim. If the slip fit is loose,
  a small strip of tape around the exterior seam can temporarily seal it.
  Avoid tape in the bore or over the whistle window.
- The parts have not been physically printed or acoustically tested here.
  The STLs have been rendered and checked digitally.

## Bench test before class

1. Print one head and the 80 mm stopped tube, then check assembly and air
   path. The opening on the side of the head is intentional: it is the
   acoustic window, not a leak.
2. Blow gently and steadily through the inlet with the window unobstructed.
   Try a few pressures; overblowing can excite another mode.
3. If there is no clean tone, inspect for blockage and leaking joints first;
   try the alternate offset head or vary windway_height between 0.75 and
   1.10 mm (one design parameter at a time). A clean fipple edge and a
   continuous windway matter much more than perfect cosmetic finish.
4. Record the fundamental using a tuner or audio analyzer, distinguishing
   the fundamental from larger overtones. Take repeated measurements;
   keep the blowing strength and head as consistent as possible.
5. After a reference prototype is successful, print the remaining tubes.
   Label them with their nominal sounding lengths using a marker.

Do not share mouth-contact parts between students; use a single operator,
personal heads, or a separate clean air source. Keep tests brief and avoid
sounding the whistles near anyone's ears.

## First lab

Students calculate pitches and/or target lengths on Tuesday. For Thursday,
measure the same head with the four tube lengths, compare theoretical and
observed frequencies, and calculate percentage error. Include the actual
measured dimensions and document the test conditions. If using the open
tube, compare its predicted octave shift against the stopped tube of the
same nominal length. Do not assume that real frequencies are exactly an
octave apart.

## Command-line examples

    openscad -o head.stl -D 'part="head"' phys170-whistles.scad
    openscad -o tube-100.stl -D 'part="tube"' -D 'sounding_length=100' phys170-whistles.scad
    openscad -o tubes.stl -D 'part="tube_set"' phys170-whistles.scad
    openscad -o open-160.stl -D 'part="tube"' -D 'stopped=false' -D 'sounding_length=160' phys170-whistles.scad
