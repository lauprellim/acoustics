/*
 PHYS 170 — Raspberry Pi Zero 2 W + Raspberry Pi Codec Zero field recorder
 Open-top protective tray, version 2 (December 2026)

 Official board geometry:
   Pi Zero 2 W: 65 x 30 mm PCB
   Codec Zero: ~65 x 31 mm PCB (front connectors protrude further)
   Four M2.5 PCB holes: 58 x 23 mm centers, 3.5 mm inset.

 Design intentions:
   - Print lying flat; NO support material required.
   - Left-side access for microSD; broad front access for Pi USB power,
     HDMI, and Codec Zero protruding audio connectors.
   - Codec Zero microphone, recording button and LEDs remain exposed.
   - Four through holes for M2.5 screws, with underside head recesses;
     use suitable M2.5 standoffs / spacers through the existing PCB holes.
   - NO lid: enclosing the microphone could affect audio measurements.

 IMPORTANT: Stacked board height depends on your actual 2x20 header bridge.
 This case does not rely on a precise stack height; adjust guard_height
 after a trial fit. Check all cables and parts before tightening screws.

 Coordinates:
   x=0..65 along long edge of PCB.
   y=0 is Pi USB/HDMI & Codec Zero audio connector edge.
   y=30 is GPIO header side.
   z=0 bottom of case.
*/

$fn = 48;

// ---- Main parameters (mm) ----
board_width       = 65;
board_depth       = 30;
mount_inset        = 3.5;
mount_pitch_x     = 58;
mount_pitch_y     = 23;

floor_thickness    = 3.4;
stand_height       = 3.8;    // gap between floor top and underside of Pi PCB
stand_diameter     = 7.2;
mount_hole_d       = 2.85;   // M2.5 clearance (not a tapped hole)
head_recess_d      = 5.8;    // underside recess for typical M2.5 screw heads
head_recess_depth  = 1.9;

wall_thickness     = 2.2;
board_side_gap     = 1.4;
guard_height       = 22.0;   // case wall height measured from underside
front_overhang     = 12.0;   // empty floor protects protruding Codec connectors
back_gap           = 1.5;
corner_radius      = 3.2;

// Cutout in left wall leaves the microSD edge unencumbered.
left_wall_start_y  = 20.0;
right_wall_start_y = 3.0;

// Optional lightening / cooling slots in the floor
bottom_vents       = true;

// Set true to see approximate PCB locations in OpenSCAD preview.
// Reference solids are ghosted and excluded from exported STL.
show_reference     = false;
mock_codec_gap     = 11.5;  // approximate space between Pi and Codec PCBs

// ---- Derived geometry ----
case_left   = -(board_side_gap + wall_thickness);
case_right  = board_width + board_side_gap + wall_thickness;
case_front  = -front_overhang;
case_back   = board_depth + back_gap + wall_thickness;
case_width  = case_right - case_left;
case_depth  = case_back - case_front;

module rounded_rect_2d(w, h, r) {
    offset(r=r)
        square([w - 2*r, h - 2*r], center=true);
}

// Outline of the U guard. Trim a rounded rectangular wall ring to retain
// the closed back, the right side, and only the rear portion of the left side.
module rounded_guard_profile_2d() {
    difference() {
        intersection() {
            translate([(case_left+case_right)/2,
                       (case_front+case_back)/2])
                rounded_rect_2d(case_width, case_depth, corner_radius);
            union() {
                // Left-side strip, leaving the microSD access opening.
                translate([case_left-0.1, left_wall_start_y])
                    square([wall_thickness+0.2,
                            case_back-left_wall_start_y+0.1]);
                // Right-side strip, ending before the open front.
                translate([case_right-wall_thickness-0.1,
                           right_wall_start_y])
                    square([wall_thickness+0.2,
                            case_back-right_wall_start_y+0.1]);
                // Back strip joins the side walls around the rounded corners.
                translate([case_left-0.1, case_back-wall_thickness-0.1])
                    square([case_width+0.2, wall_thickness+0.2]);
            }
        }
        // Inner corner follows the outer fillet with constant wall width.
        translate([(case_left+case_right)/2,
                   (case_front+case_back)/2])
            rounded_rect_2d(case_width-2*wall_thickness,
                            case_depth-2*wall_thickness,
                            max(0.01,corner_radius-wall_thickness));
    }
}

module mounting_positions() {
    for (px=[mount_inset, mount_inset + mount_pitch_x])
        for (py=[mount_inset, mount_inset + mount_pitch_y])
            translate([px,py,0]) children();
}

module tray_positive() {
    // Flat floor, extended toward front for Codec Zero audio connector protection.
    translate([(case_left+case_right)/2, (case_front+case_back)/2, 0])
        linear_extrude(floor_thickness)
            rounded_rect_2d(case_width, case_depth, corner_radius);

    // Four reinforced pillars hold the Pi clear of the case floor.
    mounting_positions()
        translate([0,0,floor_thickness])
            cylinder(h=stand_height, d=stand_diameter);

    // U-shaped protective wall, swept from a single rounded 2D ring.
    // Its OUTER perimeter uses the same corner_radius as the bottom slab;
    // the INNER perimeter is inset by wall_thickness and has a correspondingly
    // smaller radius. Thus the closed end has matching rounded corners at
    // every height rather than square cube corners above a rounded floor.
    // The front and part of the left side stay open for connectors/microSD.
    translate([0, 0, floor_thickness])
        linear_extrude(height=guard_height-floor_thickness)
            rounded_guard_profile_2d();
}

module case_body() {
    difference() {
        tray_positive();

        // M2.5 through-holes at exact Pi / Codec hole pattern.
        mounting_positions()
            translate([0,0,-0.15])
                cylinder(h=floor_thickness + stand_height + 0.3, d=mount_hole_d);

        // Recess screw heads from underside so the case sits flat.
        mounting_positions()
            translate([0,0,-0.15])
                cylinder(h=head_recess_depth + 0.15, d=head_recess_d);

        // Four underside vents, away from mounting bosses.
        if (bottom_vents)
            for (x=[17,28,39,50])
                translate([x-3, 10.5, -0.1])
                    cube([6, 10, floor_thickness+0.2]);
    }
}

module reference_boards() {
    pi_z = floor_thickness+stand_height;
    codec_z = pi_z + 1.6 + mock_codec_gap;

    // Reference only: approximate PCBs and common connector outlines.
    %translate([0,0,pi_z]) color([0.1,0.6,0.25,0.5])
        cube([board_width,board_depth,1.6]);
    %translate([0,0,codec_z]) color([0.1,0.7,0.4,0.5])
        cube([board_width,31,1.6]);
    %translate([8,-8,codec_z]) color([0.3,0.3,0.3,0.5])
        cube([10,10,4]);
    %translate([39,-1,codec_z]) color([0.45,0.45,0.45,0.5])
        cube([5,6,5]);
    %translate([52,-2,codec_z]) color([0.2,0.45,0.8,0.5])
        cube([11,9,7]);
}

case_body();
if (show_reference) reference_boards();
