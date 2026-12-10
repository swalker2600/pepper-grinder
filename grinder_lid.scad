/*

I have this coffee / pepper grinder:  https://www.amazon.com/dp/B0GWV21L49

It works really well.  It will grind enough pepper for an entire plate of food with
just 1/2 to 1 turn of the crank.  A couple turns gets you enough pepper for a whole pot
of food.  It's not like the normal pepper grinders that wear you out just for a tiny
amount of pepper.

It has one major design flaw.  The top doesn't stay on.  Nothing holds the top cover
on and to make matters worse it's so tall it's unstable.  Bump it and it falls over,
the top lid / cover / crank falls off and all your pepper corns fall out.  After
throwing away all the pepper corns several times because they got wet or fell on the
floor, I decided to fix it. The short term fix is this lid.  This lid will keep the
pepper corns inside even if you knock it over and the crank falls off.

I'm also working on an electric gearmotor replacement crank.  But that's a work in
progress.
*/


// =====================================================================
//  Pepper grinder lid (parametric)
//
//  A split clamp ring around the 56 mm cylinder with a flat top.
//  In the middle is a stepped pocket for the crank, sunk BELOW the top
//  plate as a walled cup: 22 mm x 5 mm deep, then 12 mm x 6 mm deep,
//  then a 7 mm hole through the cup floor for the hex shaft.
//  The clamp slit runs through the ring AND across the plate to the
//  centre hole, so the whole lid closes evenly when the M3 screws are
//  tightened.
//
//  Coordinates: Z = 0 is the top face of the cylinder. The lid plate
//  sits on it (Z = 0 .. lid_t) and the band hangs down around it.
//
//  Print it upside-down (top plate on the bed): no supports needed.
//  part = "print" (default) gives that orientation; "lid" shows it
//  right way up.
// =====================================================================

/* [Which part to render] */
part = "print"; // [print, lid]

/* [Print tolerances] */
tol_fit        = 0.30;  // radial clearance between band and cylinder (gap closes when clamped)
tol_hole       = 0.30;  // added to screw clearance hole diameters
tol_nut        = 0.30;  // added to nut trap across-flats size

/* [Edge finishing] */
chamfer        = 1.0;   // 45 deg chamfer on outside edges
hole_chamfer   = 0.5;   // chamfer on the top edge of the shaft hole
ear_round      = 4.0;   // corner radius on the clamp block (plan view)

/* [Cylinder being covered] */
cyl_d          = 56.0;  // cylinder outer diameter
hex_af         = 5.45;  // hex shaft across flats (only used to check the hole size)

/* [Lid and stepped centre hole] */
step1_d        = 22.5;  // top counterbore diameter
step1_h        = 5.0;   // top counterbore depth
step2_d        = 12.0;  // second step diameter
step2_h        = 6.0;   // second step depth
floor_t        = 2.0;   // cup floor under the steps (the 7 mm hole goes through this)
lid_t          = 2.0;   // flat top plate thickness
cup_wall       = 2.0;   // wall thickness around the pocket
shaft_hole_d   = 7.0;   // hole for the hex shaft

/* [Clamp ring] */
ring_h         = 14.0;  // height of the clamp band (below the cylinder top)
ring_wall      = 4.0;   // band wall thickness
split_gap      = 2.0;   // width of the clamp slit
clamp_screw_d  = 3.0;   // M3
clamp_screws   = 2;     // number of M3 clamp screws (stacked vertically)
clamp_nut_af   = 5.5;   // M3 nut across flats
clamp_nut_t    = 2.6;   // M3 nut trap depth
clamp_head_d   = 6.0;   // M3 socket-head diameter (counterbore)
clamp_head_t   = 3.0;   // counterbore depth
ear_t          = 8.0;   // thickness of each clamp ear (each side of the slit)
ear_reach      = 9.0;   // how far the ears stick out past the band

/* [Quality] */
$fn = 96;
ring_fn = 180;          // facets on the band and plate

// ---------------------------------------------------------------------
// Derived values
// ---------------------------------------------------------------------
ring_ri = cyl_d/2 + tol_fit;
ring_ro = ring_ri + ring_wall;
cup_bot = lid_t - step1_h - step2_h - floor_t;   // underside of the cup (negative = below cylinder top)
hole_r  = shaft_hole_d/2;
ear_h   = ring_h + lid_t;

assert(lid_t > chamfer, "lid_t must be thicker than the chamfer");
assert(shaft_hole_d > hex_af / cos(30), "Shaft hole is smaller than the hex across corners");
assert(step1_d > step2_d && step2_d > shaft_hole_d, "Steps must get smaller going down");
assert(step1_d/2 + cup_wall < ring_ri - 1, "Pocket wall is wider than the lid");
assert(lid_t - step1_h - cup_wall < 0, "Pocket is shallower than the top plate");
echo(str("Cup floor underside is ", -cup_bot, " mm below the cylinder's top face"));

echo(str("Clamp screws: M3, about ", split_gap + 2*ear_t - clamp_head_t, " mm long (M3 x 14 or 16 with the defaults)"));

// ---------------------------------------------------------------------
// Helpers
// ---------------------------------------------------------------------
module hex2d(af) { circle(d = af / cos(30), $fn = 6); }

// Extrude a CONVEX 2D shape with 45 deg chamfers on top and bottom edges
module cham_extrude(h, c) {
    hull() {
        translate([0,0,c]) linear_extrude(h - 2*c) children();
        linear_extrude(h) offset(delta = -c) children();
    }
}

// ---------------------------------------------------------------------
// Lid
// ---------------------------------------------------------------------
module shell() {
    c = chamfer;
    hc = hole_chamfer;
    // r/z profile: band + flat top + stepped crank pocket, all in one revolve
    rotate_extrude($fn = ring_fn) polygon([
        [ring_ri + c, -ring_h],
        [ring_ro - c, -ring_h],
        [ring_ro,     -ring_h + c],
        [ring_ro,      lid_t - c],
        [ring_ro - c,  lid_t],
        [step1_d/2 + hc, lid_t],
        [step1_d/2,      lid_t - hc],
        [step1_d/2,      lid_t - step1_h],
        [step2_d/2,      lid_t - step1_h],
        [step2_d/2,      cup_bot + floor_t],
        [hole_r,         cup_bot + floor_t],
        [hole_r,         cup_bot],
        [step2_d/2 + cup_wall, cup_bot],
        [step2_d/2 + cup_wall, lid_t - step1_h - cup_wall],
        [step1_d/2 + cup_wall, lid_t - step1_h - cup_wall],
        [step1_d/2 + cup_wall, 0],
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

module clamp_screw_holes() {
    sx = ring_ro + ear_reach/2 - ear_round/4;
    ear_w = split_gap + 2*ear_t;
    pitch = ear_h / clamp_screws;
    for (i = [0 : clamp_screws-1]) {
        z = -ring_h + pitch*(i + 0.5);
        translate([sx, 0, z]) rotate([90,0,0]) {
            cylinder(d = clamp_screw_d + tol_hole, h = ear_w + 2, center = true);
            // head counterbore on -Y side
            translate([0,0, ear_w/2 - clamp_head_t])
                cylinder(d = clamp_head_d + tol_hole, h = clamp_head_t + 1);
            // nut trap on +Y side (corners point up/down: prints either way up)
            translate([0,0, -ear_w/2 - 1])
                rotate([0,0,30]) linear_extrude(clamp_nut_t + 1) hex2d(clamp_nut_af + tol_nut);
        }
    }
}

module lid() {
    difference() {
        union() {
            shell();
            translate([0,0,-ring_h]) cham_extrude(ear_h, chamfer) ear2d();
        }
        // slit: through the band, the ears, and across the plate to the centre hole
        zlo = min(-ring_h, cup_bot) - 1;
        translate([0, -split_gap/2, zlo])
            cube([ring_ro + ear_reach + 1, split_gap, lid_t - zlo + 1]);
        clamp_screw_holes();
    }
}

// ---------------------------------------------------------------------
// Output
// ---------------------------------------------------------------------
if (part == "lid") {
    lid();
} else {
    translate([0,0,lid_t]) rotate([180,0,0]) lid();
}
