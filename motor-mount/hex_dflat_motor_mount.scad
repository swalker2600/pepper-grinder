/*
NOTES-
    I was going to use a small gearmotor to grind, but the first gearmotor I tried wasn't
    strong enough. I have another gearmotor to try, but for now this is a work in progress.

    The manual hand crank cover will keep it from spilling all the pepper corns every time you
    knock it over.  Use that for now.

*/

// =====================================================================
//  Hex -> D-flat motor mount + coupler (parametric, support-free)
//
//  Three printed parts, none of which need supports:
//    1. BODY    - split clamp ring around the 56 mm cylinder (M3 clamp
//                 screws), a 45 deg seat that sits on the cylinder's top
//                 edge, and a closed wall up to the motor plate (the only
//                 opening is the clamp slit, so nothing spills out).
//                 Print ring-end down.
//    2. PLATE   - flat motor plate (M2.5 holes on 18 x 22, collar hole),
//                 held to bosses inside the wall with M3 screws. Print flat.
//    3. COUPLER - D-bore on top for the 6 mm motor shaft (5 mm across the
//                 flat), hex bore underneath for the 5.45 mm hex shaft. An
//                 M2.5 screw goes up through the hex bore, through a thin
//                 web, into the tapped end of the motor shaft.
//                 Print hex-end down.
//
//  Coordinates: Z = 0 is the top face of the 56 mm cylinder.
//               The motor sits on top, shaft pointing DOWN.
//
//  Assembly order:
//    a) Screw the motor to the plate (M2.5 from underneath).
//    b) Push the coupler onto the motor shaft, drop an M2.5 x 6 screw into
//       the hex bore and tighten it into the shaft end.
//    c) Put the body on the cylinder and tighten the M3 clamp screws.
//    d) Lower the motor + plate onto the wall, turning until the hex
//       engages, and screw the plate down with M3 screws.
// =====================================================================

/* [Which part to render] */
part = "assembly"; // [assembly, body, plate, coupler, print_layout]

/* [Print tolerances] */
tol_fit        = 0.30;  // radial clearance between clamp ring and cylinder (gap closes when clamped)
tol_hole       = 0.30;  // added to screw clearance hole diameters
tol_dshaft     = 0.5;  // added to D-shaft diameter and across-flat size
tol_hex        = 0.5;  // added to hex across-flats size
tol_nut        = 0.30;  // added to nut trap across-flats size
tol_collar     = 1.00;  // added to motor collar diameter for the plate hole

/* [Edge finishing] */
chamfer        = 1.0;   // 45 deg chamfer on outside edges
ear_round      = 4.0;   // corner radius on the clamp block (plan view)

/* [Cylinder being clamped] */
cyl_d          = 56.0;  // cylinder outer diameter
hex_af         = 5.45;  // hex shaft size ACROSS FLATS
hex_len        = 10.0;  // hex shaft length sticking out of the cylinder

/* [Motor] */
motor_d        = 35.5;  // motor body diameter (only used for the preview)
motor_len      = 30.0;  // motor body length (only used for the preview)
motor_hole_x   = 22.0;  // mounting hole spacing, X
motor_hole_y   = 18.0;  // mounting hole spacing, Y
motor_screw_d  = 2.5;   // M2.5
collar_d       = 13.0;  // collar diameter (spec: less than 13 mm)
collar_h       = 3.0;   // collar height below the motor face (assumed; check yours)
shaft_d        = 6.0;   // shaft diameter
shaft_flat     = 5.0;   // distance from the flat to the far side of the shaft
shaft_len      = 16.0;  // shaft length from the motor face (collar is included in this)

/* [Clamp ring] */
ring_h         = 14.0;  // height of the clamp band (below the cylinder top)
ring_wall      = 4.0;   // clamp band wall thickness
seat_w         = 3.0;   // 45 deg seat that rests on the cylinder's top edge (also sets the bore above it)
band_top       = 2.0;   // solid band above the seat before the wall thins (keep > chamfer + 0.5)
split_gap      = 2.0;   // width of the clamp slit
clamp_screw_d  = 3.0;   // M3
clamp_screws   = 2;     // number of M3 clamp screws (stacked vertically)
clamp_nut_af   = 5.5;   // M3 nut across flats
clamp_nut_t    = 2.6;   // M3 nut trap depth
clamp_head_d   = 6.0;   // M3 socket-head diameter (counterbore)
clamp_head_t   = 3.0;   // counterbore depth
ear_t          = 8.0;   // thickness of each clamp ear (each side of the slit)
ear_reach      = 9.0;   // how far the ears stick out past the ring

/* [Posts and motor plate] */
wall_t         = 3.0;   // enclosure wall thickness above the clamp band
screw_angles   = [90, 180, 270]; // where the plate screws/bosses are (slit is at 0 deg / +X)
boss_d         = 6.5;   // screw boss diameter inside the wall
plate_t        = 4.0;   // motor plate thickness
plate_d        = cyl_d + 2*ring_wall; // plate diameter
plate_screw_d  = 3.0;   // M3 screws holding the plate to the bosses
post_pilot_d   = 2.6;   // hole in the bosses: 2.6 for self-tapping M3, ~4.0 for M3 heat-set inserts
post_pilot_h   = 10.0;  // depth of that hole
motor_rot      = 0;     // rotate the motor hole pattern about Z

/* [Coupler] */
coupler_d      = 13.0;  // coupler outer diameter
coupler_cham   = 0.6;   // chamfer on coupler edges and bore entries
coupler_gap    = 1.0;   // gap between coupler bottom and cylinder top
web_t          = 2.0;   // web between the two bores
top_clear      = 1.0;   // gap between coupler top and plate underside
axial_screw_d  = 2.5;   // M2.5 screw into the shaft end
axial_head_d   = 4.5;   // M2.5 head diameter (must fit inside the hex bore)
axial_head_h   = 2.5;   // M2.5 head height
use_set_screw  = false; // optional radial M3 set screw onto the D flat
set_screw_d    = 3.0;
set_nut_af     = 5.5;
set_nut_t      = 2.6;

/* [Quality] */
$fn = 96;
ring_fn = 180;   // facets on the ring and wall

// ---------------------------------------------------------------------
// Derived values
// ---------------------------------------------------------------------
ring_ri    = cyl_d/2 + tol_fit;
ring_ro    = ring_ri + ring_wall;
post_ri    = ring_ri - seat_w;
ring_top_z = seat_w + band_top;                  // top of the full band
hex_engage = hex_len - coupler_gap;
hex_bore_h = hex_engage + axial_head_h + 0.5;
d_engage   = shaft_len - plate_t - top_clear;
web_top_z  = coupler_gap + hex_bore_h + web_t;   // motor shaft tip rests here
motor_face_z = web_top_z + shaft_len;            // = top of plate
plate_bot_z  = motor_face_z - plate_t;           // = top of wall
coupler_len  = hex_bore_h + web_t + d_engage;
wall_ri      = ring_ro - wall_t;
post_screw_r = post_ri + boss_d/2 + 0.25;        // boss sits just inside the bore above the seat
boss_base_z  = ring_top_z - 0.5;

assert(collar_h <= plate_t + top_clear,
       "Motor collar is taller than plate + clearance: raise plate_t or top_clear");
assert(axial_head_d < hex_af,
       "M2.5 head will not pass through the hex bore");
assert(d_engage >= 5, "Too little D-shaft engagement");
assert(band_top > chamfer + 0.5, "band_top must exceed chamfer + 0.5");
assert(post_pilot_h < plate_bot_z - ring_top_z, "Pilot hole deeper than boss");
assert(wall_ri > post_ri + 0.5, "wall_t too thick: wall would overhang the seat");
assert(post_screw_r + boss_d/2 < ring_ro - 0.2, "boss pokes through the outer wall");

echo(str("Coupler length = ", coupler_len, " mm"));
echo(str("D-shaft engagement = ", d_engage, " mm, hex engagement = ", hex_engage, " mm"));
echo(str("Motor face height above cylinder top = ", motor_face_z, " mm"));
echo(str("Axial screw: M2.5 x ", ceil(web_t + 4), " (or longer if the shaft thread is deep)"));
echo(str("Plate screws: M3 x ", ceil(plate_t + post_pilot_h - 2)));

// ---------------------------------------------------------------------
// Helpers
// ---------------------------------------------------------------------
module hex2d(af) { circle(d = af / cos(30), $fn = 6); }

module dshape2d(d, flat) {
    intersection() {
        circle(d = d);
        translate([flat - d/2 - d, -d]) square([d, 2*d]); // keep x <= flat - d/2
    }
}

// Extrude a CONVEX 2D shape with 45 deg chamfers on top and bottom edges
module cham_extrude(h, c) {
    hull() {
        translate([0,0,c]) linear_extrude(h - 2*c) children();
        linear_extrude(h) offset(delta = -c) children();
    }
}

// ---------------------------------------------------------------------
// BODY  (clamp ring + seat + closed wall)
// ---------------------------------------------------------------------
module ring_band() {
    c = chamfer;
    // r/z profile: clamp band, 45 deg seat, then a closed wall up to the plate
    rotate_extrude($fn = ring_fn) polygon([
        [ring_ri + c, -ring_h],
        [ring_ro - c, -ring_h],
        [ring_ro,     -ring_h + c],
        [ring_ro,      plate_bot_z - c],
        [ring_ro - c,  plate_bot_z],
        [wall_ri + c,  plate_bot_z],
        [wall_ri,      plate_bot_z - c],
        [wall_ri,      ring_top_z],
        [post_ri,      ring_top_z],
        [post_ri,      seat_w],
        [ring_ri,      0],
        [ring_ri,     -ring_h + c]
    ]);
}

module ear2d() {
    ear_w = split_gap + 2*ear_t;
    x0 = ring_ri + ring_wall/2;
    x1 = ring_ro + ear_reach;
    hull() {
        translate([x0, -ear_w/2]) square([1, ear_w]);
        for (s = [-1,1])
            translate([x1 - ear_round, s*(ear_w/2 - ear_round)]) circle(r = ear_round);
    }
}

module clamp_ears() {
    translate([0,0,-ring_h]) cham_extrude(ring_h + ring_top_z, chamfer) ear2d();
}

module clamp_screw_holes() {
    sx = ring_ro + ear_reach/2 - ear_round/4;   // screw axis distance from centre
    ear_w = split_gap + 2*ear_t;
    pitch = (ring_h + ring_top_z) / clamp_screws;
    for (i = [0 : clamp_screws-1]) {
        z = -ring_h + pitch*(i + 0.5);
        translate([sx, 0, z]) rotate([90,0,0]) {
            cylinder(d = clamp_screw_d + tol_hole, h = ear_w + 2, center = true);
            // head counterbore on -Y side
            translate([0,0, ear_w/2 - clamp_head_t])
                cylinder(d = clamp_head_d + tol_hole, h = clamp_head_t + 1);
            // nut trap on +Y side, point up so it prints without support
            translate([0,0, -ear_w/2 - 1])
                rotate([0,0,30]) linear_extrude(clamp_nut_t + 1) hex2d(clamp_nut_af + tol_nut);
        }
    }
}

module bosses() {
    // Vertical screw bosses on the inside of the wall. They start inside the
    // solid band, so they print on top of it with no overhang.
    for (a = screw_angles)
        difference() {
            translate([post_screw_r*cos(a), post_screw_r*sin(a), boss_base_z])
                cylinder(d = boss_d, h = plate_bot_z - boss_base_z);
            translate([post_screw_r*cos(a), post_screw_r*sin(a), plate_bot_z - post_pilot_h]) {
                cylinder(d = post_pilot_d, h = post_pilot_h + 1);
                translate([0,0,post_pilot_h - 0.5]) cylinder(d1 = post_pilot_d, d2 = post_pilot_d + 1.5, h = 0.75);
            }
        }
}

module body() {
    difference() {
        union() {
            ring_band();
            clamp_ears();
            bosses();
        }
        // clamp slit (full height: band, seat, wall and ears)
        translate([0, -split_gap/2, -ring_h - 1])
            cube([ring_ro + ear_reach + 1, split_gap, ring_h + plate_bot_z + 2]);
        clamp_screw_holes();
    }
}

// ---------------------------------------------------------------------
// PLATE  (modelled in place: bottom at plate_bot_z)
// ---------------------------------------------------------------------
module plate() {
    c = chamfer;
    translate([0,0,plate_bot_z]) difference() {
        rotate_extrude($fn = ring_fn) polygon([
            [0, 0], [plate_d/2 - c, 0], [plate_d/2, c],
            [plate_d/2, plate_t - c], [plate_d/2 - c, plate_t], [0, plate_t]]);
        // collar hole, chamfered both sides
        // (cones share the hole's facet angles and meet it exactly at depth c)
        translate([0,0,-1]) cylinder(d = collar_d + tol_collar, h = plate_t + 2);
        translate([0,0,-0.01]) cylinder(d1 = collar_d + tol_collar + 2*c + 0.02, d2 = collar_d + tol_collar, h = c + 0.01);
        translate([0,0,plate_t - c]) cylinder(d1 = collar_d + tol_collar, d2 = collar_d + tol_collar + 2*c + 0.02, h = c + 0.01);
        // motor screw holes
        rotate([0,0,motor_rot])
        for (sx = [-1,1], sy = [-1,1])
            translate([sx*motor_hole_x/2, sy*motor_hole_y/2, -1])
                cylinder(d = motor_screw_d + tol_hole, h = plate_t + 2);
        // M3 holes down into the bosses
        for (a = screw_angles)
            translate([post_screw_r*cos(a), post_screw_r*sin(a), -1])
                cylinder(d = plate_screw_d + tol_hole, h = plate_t + 2);
    }
}

// ---------------------------------------------------------------------
// COUPLER  (modelled standing up, hex bore at the bottom)
// ---------------------------------------------------------------------
module coupler() {
    c = coupler_cham;
    hd = (hex_af + tol_hex) / cos(30);
    difference() {
        rotate_extrude() polygon([
            [0,0], [coupler_d/2 - c, 0], [coupler_d/2, c],
            [coupler_d/2, coupler_len - c], [coupler_d/2 - c, coupler_len], [0, coupler_len]]);
        // hex bore from the bottom, with lead-in
        translate([0,0,-1]) linear_extrude(hex_bore_h + 1) hex2d(hex_af + tol_hex);
        // Lead-ins are hulls of the bore's own 2D shape, so they share its
        // vertices exactly (a round cone here leaves micro-slivers).
        hull() {
            translate([0,0,c])     linear_extrude(0.01) hex2d(hex_af + tol_hex);
            translate([0,0,-0.01]) linear_extrude(0.01) offset(delta = c) hex2d(hex_af + tol_hex);
        }
        // M2.5 clearance through the web
        translate([0,0,hex_bore_h - 1]) cylinder(d = axial_screw_d + tol_hole, h = web_t + 2);
        // D bore from the top, with lead-in
        translate([0,0,hex_bore_h + web_t])
            linear_extrude(d_engage + 1)
                dshape2d(shaft_d + tol_dshaft, shaft_flat + tol_dshaft);
        hull() {
            translate([0,0,coupler_len - c - 0.01]) linear_extrude(0.01)
                dshape2d(shaft_d + tol_dshaft, shaft_flat + tol_dshaft);
            translate([0,0,coupler_len]) linear_extrude(0.01)
                offset(delta = c) dshape2d(shaft_d + tol_dshaft, shaft_flat + tol_dshaft);
        }
        // optional set screw onto the flat (flat faces +X)
        if (use_set_screw) {
            z = hex_bore_h + web_t + d_engage/2;
            translate([0,0,z]) rotate([0,90,0]) cylinder(d = set_screw_d + tol_hole, h = coupler_d);
            // nut slot, open to the top
            translate([shaft_flat - shaft_d/2 + 0.8, -(set_nut_af + tol_nut)/2, z - (set_nut_af+tol_nut)/cos(30)/2])
                cube([set_nut_t + tol_nut, set_nut_af + tol_nut, coupler_len]);
        }
    }
}

// ---------------------------------------------------------------------
// Preview-only stand-ins
// ---------------------------------------------------------------------
module ghost_cylinder() {
    color("SaddleBrown", 0.35) translate([0,0,-40]) cylinder(d = cyl_d, h = 40 - 0.01);
    color("Silver") linear_extrude(hex_len) hex2d(hex_af);
}
module ghost_motor() {
    color("DimGray", 0.5) translate([0,0,motor_face_z]) cylinder(d = motor_d, h = motor_len);
    color("Gray") translate([0,0,motor_face_z - collar_h]) cylinder(d = collar_d, h = collar_h);
    color("Silver") translate([0,0,motor_face_z - shaft_len])
        linear_extrude(shaft_len) dshape2d(shaft_d, shaft_flat);
}

// ---------------------------------------------------------------------
// Output
// ---------------------------------------------------------------------
if (part == "body") {
    body();
} else if (part == "plate") {
    plate();
} else if (part == "coupler") {
    coupler();
} else if (part == "print_layout") {
    // body ring-end down, plate flat, coupler hex-end down
    translate([0,0,ring_h]) body();
    translate([plate_d + ear_reach + 10, 0, -plate_bot_z]) plate();
    translate([0, plate_d/2 + 20, 0]) coupler();
} else if (part == "assembly") {
    // '%' = preview-only: the grinder and motor are drawn but never exported
    %ghost_cylinder();
    %ghost_motor();
    color("SteelBlue") body();
    color("LightSteelBlue") plate();
    color("Orange") translate([0,0,coupler_gap]) coupler();
}
