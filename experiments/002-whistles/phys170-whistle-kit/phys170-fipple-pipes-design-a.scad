// PHYS 170 — parametric modular fipple pipes, Design A v2
// All dimensions in millimetres. Original design for the acoustics lab.
// Open this file in OpenSCAD, select part, press F6, export STL.
// The sound-producing head is shared by all tube bodies.
// No supports should be placed inside the windway or resonating bore.

/* [Output] */
part = "head"; // [head,tube,tube_set,fit_test,assembly,section]

/* [Acoustic tube] */
// Nominal distance from labium edge to distal internal end.
sounding_length = 100; // [50:1:174]
tube_lengths = [80, 100, 120, 160];
stopped = true;
tube_bore = 12; // [8:0.5:16]
wall = 2;
end_wall = 2;

/* [Fipple prototype] */
// Slot height measured perpendicular to the jet.
windway_height = 0.90; // [0.60:0.05:1.20]
windway_width = 6.5;
mouth_length = 6.0; // [4:0.5:8]
mouth_width = 8.4;
edge_offset = 0.0; // [-0.40:0.05:0.40] This is the labium offset!
// Positive edge_offset moves the edge toward the outside of the pipe.

/* [Head identification] */
// Single letter or digit; use "" for an unmarked head.
head_label = "E";
label_size = 8; // [4:0.5:10]
engraving_depth = 0.40; // [0.3:0.1:1.0]

/* [Slip fit] */
// Actual male diameter. Tune independently of the tube socket.
spigot_diameter = 16.4; // [15.80:0.05:16.50] // originally 16.15 -- enlarged
// Nominal diametral socket allowance over the original 16 mm reference.
// Actual clearance = 16 + fit_clearance - spigot_diameter.
fit_clearance = 0.35; // [0.15:0.05:0.70]

/* [Hidden] */
$fn = 96;
eps = 0.02;
max_assembly = 200;
head_shoulder = 36;
jet_z = 18;
edge_z = jet_z + mouth_length;
jet_y = 5.25;
head_bore = 12;
head_width = 20;
head_depth = 19;
label_z = 22;
socket_reference_d = 16;
spigot_length = 8;
socket_depth = 8.4;
collar_d = 20;
taper_len = 5;
head_to_shoulder = head_shoulder - edge_z;

function body_height(L,closed) =
    L - head_to_shoulder + (closed ? end_wall : 0);
function total_length(L,closed) =
    head_shoulder + body_height(L,closed);
function barrel_d(d) = max(14, d + 2*wall);
function socket_d(clearance) = socket_reference_d + clearance;
function effective_clearance(clearance) = socket_d(clearance) - spigot_diameter;

assert(windway_height > 0 && windway_width > 0);
assert(mouth_width > windway_width);
assert(mouth_length >= 4 && mouth_length <= 8);
assert(tube_bore >= 8 && tube_bore <= 16);
assert(wall >= 1.6 && end_wall >= 1.6);
assert(collar_d > socket_d(fit_clearance) + 2*1.5);
assert(spigot_diameter > head_bore + 2*1.5);
assert(spigot_diameter < collar_d);
assert(len(head_label) <= 1, "Use a single character or an empty string");
assert(engraving_depth >= 0.3 && engraving_depth <= 1.0);
assert(label_size >= 4 && label_size <= 10);

echo(str("Spigot OD=",spigot_diameter," mm; socket ID=",
         socket_d(fit_clearance)," mm; effective diametral clearance=",
         effective_clearance(fit_clearance)," mm"));
if (effective_clearance(fit_clearance) <= 0)
    echo("WARNING: nominal zero or negative joint clearance; check fit before printing");

// Centered rounded rectangle, used for the mouthpiece exterior.
module rounded_rect(w, d, r) {
    hull()
        for (x = [-1,1], y = [-1,1])
            translate([x*(w/2-r), y*(d/2-r)]) circle(r=r, $fn=32);
}
module rounded_slice(w,d,r,z,h=eps) {
    translate([0,0,z]) linear_extrude(height=h) rounded_rect(w,d,r);
}
module rect_slice(w,d,cy,z,h=eps) {
    translate([-w/2,cy-d/2,z]) cube([w,d,h]);
}

module male_spigot() {
    // Cylindrical sealing area followed by a lead-in chamfer.
    translate([0,0,head_shoulder-eps])
        cylinder(d=spigot_diameter,h=spigot_length-0.8+eps);
    translate([0,0,head_shoulder+spigot_length-0.8-eps])
        cylinder(d1=spigot_diameter,d2=spigot_diameter-0.8,h=0.8+eps);
}

module head_shell() {
    hull() {
        rounded_slice(18,16,2,0);
        rounded_slice(head_width,head_depth,2,8);
    }
    rounded_slice(head_width,head_depth,2,8-eps,head_shoulder-8+eps);
    male_spigot();
}

// The windway is directed along +Z. Its centerline is aligned with the
// labium tip by default; only edge_offset changes that relationship.
module inlet_and_windway() {
    hull() {
        rect_slice(10,2.8,4.0,-eps);
        rect_slice(windway_width,windway_height,jet_y,8);
    }
    rect_slice(windway_width,windway_height,jet_y,
               8-eps,jet_z-8+2*eps);
}

// Rectangular chamber at the window, then a smooth transition to the bore.
// Its upper wall forms the inside surface of the labium.
module resonator_in_head() {
    ceiling = jet_y + edge_offset;
    floor = -6;
    chamber_d = ceiling-floor;
    chamber_y = (ceiling+floor)/2;
    rect_slice(12,chamber_d,chamber_y,jet_z-eps,
               29.5-jet_z+2*eps);
    hull() {
        rect_slice(12,chamber_d,chamber_y,29.5-eps);
        translate([0,0,35.5]) cylinder(d=head_bore,h=eps);
    }
    translate([0,0,35.5-eps])
        cylinder(d=head_bore,h=head_shoulder+spigot_length-35.5+2*eps);
}

// Cut open the window between jet exit and labium.
module window_cut() {
    translate([-mouth_width/2,4,jet_z-eps])
        cube([mouth_width,head_depth/2+2-4,mouth_length+eps]);
}

// Cut the exterior bevel. Local (u,v) map to (Y,Z).
// The bevel intersects the interior ceiling at the labium edge.
module labium_bevel() {
    tip_y = jet_y + edge_offset;
    translate([-mouth_width/2,0,0])
        rotate([90,0,90])
            linear_extrude(height=mouth_width)
                polygon([[tip_y,edge_z],
                         [head_depth/2+2,edge_z],
                         [head_depth/2+2,edge_z+7.5]]);
}

// Recessed character on the flat back face (negative Y), opposite the window.
// Extrusion points outward; start inside the wall by engraving_depth.
// Rear wall at the chamber is 3.5 mm thick before engraving.
module head_engraving() {
    if (head_label != "")
        translate([0,-head_depth/2+engraving_depth,label_z])
            rotate([90,0,0])
                linear_extrude(height=engraving_depth+eps)
                    text(head_label,size=label_size,
                         font="Liberation Sans:style=Bold",
                         halign="center",valign="center");
}

module head() {
    difference() {
        union() { head_shell(); }
        inlet_and_windway();
        resonator_in_head();
        window_cut();
        labium_bevel();
        head_engraving();
    }
}

module tube(L=sounding_length,closed=stopped,d=tube_bore,
            clearance=fit_clearance) {
    h = body_height(L,closed);
    floor_z = closed ? end_wall : -eps;
    collar_start = h-socket_depth;
    taper_start = collar_start-taper_len;
    od = barrel_d(d);
    assert(total_length(L,closed) <= max_assembly,
           str("Assembled whistle > ",max_assembly," mm: ",total_length(L,closed)));
    assert(taper_start > floor_z + 5,"Tube is too short for this joint");
    assert(od <= collar_d,"Bore/wall combination exceeds collar OD");
    echo(str("L=",L," mm; bore=",d," mm; ",
             closed ? "stopped" : "open",
             "; body=",h," mm; assembled=",total_length(L,closed),
             " mm; ideal f=",343000/((closed?4:2)*L)," Hz"));
    difference() {
        union() {
            cylinder(d=od,h=taper_start+eps);
            translate([0,0,taper_start-eps])
                cylinder(d1=od,d2=collar_d,h=taper_len+2*eps);
            translate([0,0,collar_start-eps])
                cylinder(d=collar_d,h=socket_depth+eps);
        }
        // Main air column and conical transition to fixed head bore.
        translate([0,0,floor_z])
            cylinder(d=d,h=taper_start-floor_z+eps);
        translate([0,0,taper_start-eps])
            cylinder(d1=d,d2=head_bore,h=taper_len+2*eps);
        // The socket is independent of male diameter.
        translate([0,0,collar_start])
            cylinder(d=socket_d(clearance),h=socket_depth+eps);
        // Small entry chamfer helps avoid first contact with a burr.
        translate([0,0,h-0.6])
            cylinder(d1=socket_d(clearance),
                     d2=socket_d(clearance)+0.8,h=0.6+eps);
    }
}

module tube_set() {
    for(i=[0:len(tube_lengths)-1])
        translate([i*(collar_d+8),0,0])
            tube(tube_lengths[i]);
}

module fit_male() {
    difference() {
        union() {
            cylinder(d=collar_d,h=3);
            translate([0,0,3-head_shoulder]) male_spigot();
        }
        translate([0,0,-eps])
            cylinder(d=head_bore,h=3+spigot_length+2*eps);
    }
}

module fit_socket(clearance) {
    difference() {
        cylinder(d=collar_d,h=socket_depth+3);
        translate([0,0,-eps])
            cylinder(d=head_bore,h=3+2*eps);
        translate([0,0,3])
            cylinder(d=socket_d(clearance),h=socket_depth+eps);
        translate([0,0,3+socket_depth-0.6])
            cylinder(d1=socket_d(clearance),
                     d2=socket_d(clearance)+0.8,h=0.6+eps);
    }
}

module fit_test() {
    // Left to right: adjustable male plug, then three unchanged sockets
    // (16.20, 16.35, 16.50 mm IDs).
    fit_male();
    for(i=[0:2]) translate([(i+1)*(collar_d+8),0,0])
        fit_socket([0.20,0.35,0.50][i]);
}

module assembled() {
    color("LightSlateGray") head();
    color("SteelBlue")
        translate([0,0,total_length(sounding_length,stopped)])
            rotate([180,0,0]) tube(sounding_length);
}
module section_view() {
    // Inspection only: retain one half of the assembled whistle.
    intersection() {
        assembled();
        translate([0,-25,-eps]) cube([30,50,max_assembly+2]);
    }
}

if (part=="head") head();
else if (part=="tube") tube();
else if (part=="tube_set") tube_set();
else if (part=="fit_test") fit_test();
else if (part=="assembly") assembled();
else if (part=="section") section_view();
else assert(false,str("Unknown part: ",part));
