// =====================================================================
//  CHORD MOJO 2 — UNDER-DESK HANGING DOCK
//
//  *** THIS IS THE AS-PRINTED CONFIGURATION. ***
//  Restored verbatim to the version that was actually printed and held
//  in hand.  Every attempt to improve the button cutout after this point
//  made it worse and has been thrown away.  If you are changing this
//  file, change ONE thing at a time.
//
//  !! IF YOU HAVE THIS FILE OPEN IN THE OPENSCAD GUI !!
//     OpenSCAD's editor keeps its own copy in memory and writes it back
//     to disk when you press F6 / F5.  If an agent edits the file while
//     a stale copy is open in the editor, the next F6 silently overwrites
//     the agent's work with what is on your screen.  This has happened
//     three times in this project.  After any external edit, do
//     File > Reload, or turn on Design > "Automatic Reload and Preview".
//
//  Card-edge / drawer-slide rails.  NOT a friction fit — the DAC rests
//  on two ledges ("lips") by gravity and slides in/out along its long
//  axis.  Nothing ever squeezes or grips the case.
//
//  HOW IT MOUNTS
//    Flat backplate on TOP  -> 3M Command strips -> desk underside.
//    Two rails hang DOWN from the plate, one along each long edge.
//    Mojo 2 goes in UPSIDE DOWN, so its volume balls face the floor
//    and you can reach up under the desk and thumb them.
//
//  KNOWN ISSUE WITH THIS EXACT FILE
//    It did not fit the DAC.  The cause is NOT the geometry — it is the
//    three dac_* numbers below, which were measured with mis-calibrated
//    calipers and are 3.5-5 mm undersized.  Fixing it is a three-line edit
//    and changes nothing about the shapes.  It is left wrong here on
//    purpose so that this file is a faithful record of what was printed.
//
//    Proof, so nobody re-litigates it:
//      recalibrated DAC .......... 83.0 x 61.9 x 21.5
//      Chord's published spec .... 83   x 62   x 22
//      reference case cavity ..... ~63 wide x 23 tall  (sane 1-1.5 mm
//                                  around the NEW numbers; under the old
//                                  ones it looked absurdly oversized,
//                                  which was the missed warning sign)
//      printed pocket vs new DAC . length -3.0, width -0.9, height -3.3
//    The print reproduced its design to 0.2-0.8 mm.  The print was fine.
//    The numbers it was built from were not.
//
//  IDENTIFYING A BAD REVERT AT A GLANCE (this has bitten three times)
//    as-printed: lip_depth 13.5 | button_open_h 7.0 | button_open_margin
//    7.0 | plate_notch_depth 12.5 | plate_corner_r 4.0
//    outer 84.82 x 64.21 x 23.88 mm, pocket 58.21 x 18.38
//    485 vertices / 970 facets, manifold, genus 1
//    A file showing lip_depth 5.0, or a full-height ball cutout, or
//    plate_notch_depth 5.0, is NOT this version.
//
//  CUTOUT SHAPES BORROWED FROM THE REFERENCE CASE
//    Measured off the downloaded Mojo 2 case (mojo2保护壳.stl):
//      * volume balls -> ONE wide but SHALLOW scallop spanning both balls,
//        cut in from the exposed bottom edge, r4 corners.  The reference
//        removes only ~30% of its wall height, keeping a solid skirt
//        around the device.  (Reference: 52.4 mm wide, 6.3 mm deep.)
//      * port cluster -> a wide rounded window pushed OFF-CENTRE away
//        from the button side, because that is where the USB-C / coax /
//        micro-USB connectors sit.  (Reference: 44 x 15 mm, r3 corners.)
//        It also wraps the corner and bites into the adjacent face; after
//        our flip that face is the BACKPLATE, hence plate_notch_*.
//
//  OUTSTANDING REQUEST, NOT YET IMPLEMENTED
//    The scallop's rounded ends run off the rail's bottom edge, and the
//    user wants that loop closed.  Two blind attempts failed (one added a
//    strip along the vertical wall; one moved the window into the ledge
//    and filled the wall solid — a straight regression).  DO NOT attempt
//    a third time without a picture or sketch in hand.
//
//  PRINTING
//    Backplate FLAT ON THE BED, rails pointing up.  The desk-contact face
//    is then the smooth first layer, which is what Command strips want.
//    SUPPORTS: ON.  The 13.5 mm ledges cannot bridge.  They sit in the
//    open channel so they break out easily — but scrape the ledge top
//    faces flat afterwards, that is the surface the DAC slides on.
//    PETG or PLA, 0.2 mm layers, 3 perimeters, >=25% infill.
// =====================================================================


// ======================= USER PARAMETERS =============================

/* ---- The device itself ----
   !! THESE THREE ARE KNOWN WRONG — see the header.
      As printed: 77.82 / 57.21 / 17.98
      Correct:    83.0  / 61.9  / 21.5
      Left at the as-printed values so this file matches the physical
      part.  Change all three together when you are ready to reprint. */
dac_x            = 77.82;  // long axis  (aux port end  ->  power/data end)
dac_y            = 57.21;  // width / depth
dac_z            = 17.98;  // height at thickest point (incl. rubber feet)

/* ---- Fit clearances.  Bigger = looser.  Do NOT go below ~0.3. ---- */
clr_y            = 0.50;   // gap on EACH side, width-wise (total 1.0 mm)
clr_z            = 0.40;   // gap above the DAC, under the backplate

/* ---- Rail structure ---- */
wall_t           = 3.0;    // thickness of each vertical rail wall
lip_depth        = 13.5;   // how far the ledge reaches in under the DAC.
                           // THIS IS THE AS-PRINTED DEPTH.  Deep ledge =
                           // confident support.  Needs supports to print.
                           // Clear finger channel between the two ledges
                           // is echoed on load — keep it above ~25 mm.
lip_t            = 2.5;    // thickness of that ledge (its load-bearing web)

/* ---- Backplate (the Command-strip surface) ---- */
plate_t          = 3.0;    // backplate thickness
plate_extra_y    = 0.0;    // extra flat width beyond the rails, each side
plate_corner_r   = 4.0;    // as-printed value.  (User later asked for 0 =
                           // square corners, to match the rest of the part.
                           // Left at 4.0 here to stay faithful.)

/* ---- Volume-ball scallop (cut into the button-side rail) ---- */
// X positions measured from the AUX / headphone end of the DAC.
// !! These came off the same mis-calibrated calipers as the body dims.
ball_1_x           = 21.00; // ~21 mm in from the aux end
ball_2_x           = 60.32; // = 77.82 - 17.5, i.e. 17.5 mm in from the far end
button_open_margin = 7.0;   // opening runs this far past each ball centre.
                            // 7.0 gives a 53.3 mm opening; reference = 52.4.
button_open_h      = 7.0;   // HOW FAR UP THE RAIL it reaches, from the
                            // exposed bottom edge.  This is the shielding
                            // control: 7.0 = the 2.5 mm ledge plus 4.5 mm of
                            // finger relief, leaving ~14 mm (2/3) of rail
                            // wall intact as a skirt.
button_open_r      = 4.0;   // corner radius, in side view and in plan
button_center_post = 0;     // 0 = one continuous opening.  Set e.g. 8 to
                            // leave a support post in the middle.

/* ---- End stopper (defines the repeatable "home" position) ---- */
stopper_at_power_end = true;  // true = stop at the USB/power end (confirmed
                              //        by the user as the "home" end)
stop_t            = 4.0;   // stopper thickness along X
stop_sill_h       = 6.5;   // height of the solid sill across the bottom of
                           // that end.  The reference case shows connectors
                           // keep ~4.5 mm clear of this face, so a low sill
                           // is a full-width stop no plug can reach.
stop_margin_button = 10.0; // solid width measured in from the BUTTON rail
stop_margin_far    = 2.5;  // solid width measured in from the PLAIN rail.
                           // Deliberately lopsided — connector cluster sits
                           // hard against the non-button side.
stop_win_r        = 3.0;   // rounded corners of the cable window
plate_notch_w     = 22.0;  // width of the bite taken out of the backplate
plate_notch_depth = 12.5;  // AS-PRINTED.  Reference case only goes 5.0; this
                           // is 2.5x that, by request, to give the USB-C plug
                           // and cable a proper run-out.
plate_notch_r     = 2.5;   // its rounded inner corners
open_extra        = 3.0;   // rail overhang past the DAC at the open end

/* ---- Slide-in lead-in at the open end ---- */
entry_flare      = 1.5;    // how much the rail mouths splay outward
entry_len        = 8.0;    // over what length of X they splay

/* ---- Preview helpers (renders only — never affects the STL) ---- */
show_dac         = false;  // true = draw a ghost Mojo 2 in place
dac_slide        = 0;      // slide the ghost DAC along X (to picture docking)
section_view     = false;  // true = slice the model to show the rail profile

$fn = 64;


// ===================== ORIENTATION REASONING =========================
//
//  Model coordinates:
//     +X = the DAC's long axis.  x=0 is the AUX / headphone end,
//          x=dac_x is the POWER (micro-USB) + DATA (USB-C) end.
//     +Y = across the DAC's width.
//     +Z = UP, toward the desk.  The backplate is at the TOP.
//
//  WHICH RAIL GETS THE SCALLOP — the flip, worked out explicitly:
//
//  Right-side-up (Chord logo readable), the device reads as:
//     volume balls on the TOP face   -> max Z
//     volume balls near the TOP edge -> max Y
//     aux at min X, power/data at max X
//
//  The DAC is installed UPSIDE DOWN, i.e. rotated 180 deg about the LONG
//  (X) axis.  That maps (x, y, z) -> (x, -y, -z):
//     - X is UNCHANGED -> aux stays at min X, power/data at max X, and the
//                         ball X positions stay valid as-is.
//     - button FACE goes max Z -> MIN Z: it faces the floor, exposed.
//     - button EDGE goes max Y -> MIN Y.
//
//  => THE BUTTON SIDE IS THE  y = 0  RAIL.  It gets the scallop.
//     The y = pocket_y rail keeps a fully continuous ledge.
//
//  The same flip is why the cable window has its solid SILL at low Z: on
//  the reference case the connectors clear the band nearest the device's
//  TOP face, and after the flip that band is nearest the floor.
//
//  The backplate lies against the DAC's original bottom/feet face.  It
//  never faces the buttons and needs no button cutouts.
// =====================================================================


// ---------------------- DERIVED DIMENSIONS ---------------------------
pocket_y   = dac_y + 2 * clr_y;      // clear span between the rail walls
inner_h    = dac_z + clr_z;          // clear height above the ledges
rail_h     = lip_t + inner_h;        // total vertical wall height
finger_gap = pocket_y - 2 * lip_depth;

// Stopper occupies a slab of X just past the DAC's home position.
x_stop_lo  = stopper_at_power_end ? dac_x : -stop_t;

// Full rail extent.  Home position always puts the DAC at x = 0 .. dac_x,
// which is what makes the ball X positions directly usable.
x_min      = stopper_at_power_end ? -open_extra : -stop_t;
x_max      = stopper_at_power_end ?  dac_x + stop_t : dac_x + open_extra;
rail_len   = x_max - x_min;

// Which end you slide the DAC in from.
open_at_min = stopper_at_power_end;
x_open      = open_at_min ? x_min : x_max;
x_flare_in  = open_at_min ? x_min + entry_len : x_max - entry_len;

// Button scallop extent along X.
btn_x0     = ball_1_x - button_open_margin;
btn_x1     = ball_2_x + button_open_margin;
btn_mid    = (btn_x0 + btn_x1) / 2;

plate_y0   = -wall_t - plate_extra_y;
plate_y1   = pocket_y + wall_t + plate_extra_y;

eps = 0.01;

echo(str("Outer size  : ", rail_len, " x ", plate_y1 - plate_y0,
         " x ", rail_h + plate_t, " mm"));
echo(str("Finger channel between the ledges : ", finger_gap, " mm"));
echo(str("Volume-ball opening : X ", btn_x0, " .. ", btn_x1,
         "  (", btn_x1 - btn_x0, " mm wide x ", button_open_h, " mm deep; ",
         rail_h - button_open_h, " mm of rail wall kept as shielding)"));
echo(str("Cable window : ", pocket_y - stop_margin_far - stop_margin_button,
         " mm wide x ", rail_h - stop_sill_h, " mm tall"));
echo(str("POCKET : ", pocket_y, " mm wide, ", inner_h, " mm clear height"));


// ------------------------- BUILD -------------------------------------

if (section_view) {
    // Cut away half the length so the C-shaped rail profile is visible.
    difference() {
        dock();
        translate([-200, -200, -200]) cube([200 + dac_x/2, 400, 400]);
    }
} else {
    dock();
}

if (show_dac) ghost_dac();


module dock() {
    difference() {
        union() {
            backplate();
            rail_button_side();   // y = 0 side   (scalloped)
            rail_plain_side();    // y = pocket_y side (continuous ledge)
            stopper_end();
        }
        button_opening();
        plate_port_notch();
        entry_lead_in();
    }
}


// The flat plate the Command strips stick to.
module backplate() {
    translate([0, 0, rail_h])
        linear_extrude(height = plate_t)
            rounded_rect(x_min, x_max, plate_y0, plate_y1, plate_corner_r);
}


// BUTTON-SIDE rail (the y = 0 rail — see ORIENTATION REASONING).
module rail_button_side() {
    translate([x_min, -wall_t, 0]) cube([rail_len, wall_t, rail_h]);   // wall
    translate([x_min, 0, 0])       cube([rail_len, lip_depth, lip_t]); // ledge
}


// PLAIN-SIDE rail — continuous ledge along the whole length, so the DAC
// stays supported where the other rail is scalloped.
module rail_plain_side() {
    translate([x_min, pocket_y, 0])             cube([rail_len, wall_t, rail_h]);
    translate([x_min, pocket_y - lip_depth, 0]) cube([rail_len, lip_depth, lip_t]);
}


// ---- Home end ------------------------------------------------------
// A full-width slab, minus a wide rounded cable window.  The slab's
// remaining SILL is the actual stop the DAC butts into — full width, and
// it ties the two rails together.  Nothing is blind-mated: plugs go in
// and out by hand through this window.
module stopper_end() {
    difference() {
        translate([x_stop_lo, -wall_t, 0])
            cube([stop_t, wall_t + pocket_y + wall_t, rail_h]);
        translate([x_stop_lo - 1, 0, 0])
            rotate([90, 0, 90])
                linear_extrude(height = stop_t + 2)
                    open_top_slot(stop_margin_button,
                                  pocket_y - stop_margin_far,
                                  stop_sill_h, rail_h + 2, stop_win_r);
    }
}


// ---- Volume-ball scallop -------------------------------------------
// Removes the vertical wall AND the ledge across the span — leaving the
// ledge would put a 13.5 mm roof under a downward-facing button.
// The cut is the INTERSECTION of two extrusions, which is what gives it
// radiused corners seen from the side AND from below.
module button_opening() {
    if (button_center_post > 0) {
        rail_cut(btn_x0, btn_mid - button_center_post/2);
        rail_cut(btn_mid + button_center_post/2, btn_x1);
    } else {
        rail_cut(btn_x0, btn_x1);
    }
}

module rail_cut(x0, x1) {
    intersection() {
        // side view (X-Z): open along the bottom edge, radiused at the top
        translate([0, lip_depth + eps, 0])
            rotate([90, 0, 0])
                linear_extrude(height = wall_t + lip_depth + 1 + eps)
                    open_bottom_slot(x0, x1, button_open_h, button_open_r);
        // plan view (X-Y): open at the wall, radiused at the ledge's inner edge
        translate([0, 0, -1])
            linear_extrude(height = button_open_h + 2)
                plan_slot(x0, x1, -wall_t - 1, lip_depth, button_open_r);
    }
}


// ---- Backplate bite at the home end --------------------------------
// The other half of the wrap-around port cutout.  Without it the plate
// would cap the cable window flush with the DAC's underside, which is
// exactly where the reference case shows relief is needed.
module plate_port_notch() {
    y1    = pocket_y - stop_margin_far;
    y0    = y1 - plate_notch_w;
    x_end = stopper_at_power_end ? x_max : x_min;
    x_in  = stopper_at_power_end ? x_max - plate_notch_depth
                                 : x_min + plate_notch_depth;
    translate([0, 0, rail_h - 1])
        linear_extrude(height = plate_t + 2)
            plan_slot_x(y0, y1, x_in, x_end + (stopper_at_power_end ? 1 : -1),
                        plate_notch_r);
}


// Splays the rail mouths slightly outward at the open end so the DAC
// self-centres as you push it in.  Only touches the walls above the
// ledges, so the ledges stay full-depth right to the end.
module entry_lead_in() {
    x_o = open_at_min ? x_open - 1 : x_open + 1;
    hull() {
        translate([x_o - eps/2, -entry_flare, lip_t])
            cube([eps, pocket_y + 2*entry_flare, rail_h - lip_t]);
        translate([x_flare_in - eps/2, 0, lip_t])
            cube([eps, pocket_y, rail_h - lip_t]);
    }
}


// ------------------------- HELPERS -----------------------------------

// 2D slot in the X-Y plane, open toward y_open, radiused at y_closed.
module plan_slot(x0, x1, y_open, y_closed, r) {
    union() {
        translate([x0, y_open]) square([x1 - x0, (y_closed - r) - y_open]);
        hull() {
            translate([x0 + r, y_closed - r]) circle(r = r);
            translate([x1 - r, y_closed - r]) circle(r = r);
        }
    }
}

// Same, rotated: open toward x_open, radiused at x_closed.
module plan_slot_x(y0, y1, x_closed, x_open, r) {
    dir = (x_open > x_closed) ? 1 : -1;
    xr  = x_closed + dir * r;
    union() {
        translate([min(xr, x_open), y0]) square([abs(x_open - xr), y1 - y0]);
        hull() {
            translate([xr, y0 + r]) circle(r = r);
            translate([xr, y1 - r]) circle(r = r);
        }
    }
}

// 2D slot open along its BOTTOM edge, radiused at the top.
module open_bottom_slot(u0, u1, v_top, r) {
    union() {
        translate([u0, -2]) square([u1 - u0, v_top + 2 - r]);
        hull() {
            translate([u0 + r, v_top - r]) circle(r = r);
            translate([u1 - r, v_top - r]) circle(r = r);
        }
    }
}

// 2D slot open along its TOP edge, radiused at the bottom.
module open_top_slot(u0, u1, v_bot, v_top, r) {
    union() {
        translate([u0, v_bot + r]) square([u1 - u0, v_top - v_bot - r]);
        hull() {
            translate([u0 + r, v_bot + r]) circle(r = r);
            translate([u1 - r, v_bot + r]) circle(r = r);
        }
    }
}

module rounded_rect(x0, x1, y0, y1, r) {
    rr = min(r, (x1 - x0) / 2, (y1 - y0) / 2);
    if (rr <= 0.001) translate([x0, y0]) square([x1 - x0, y1 - y0]);
    else hull() for (px = [x0 + rr, x1 - rr], py = [y0 + rr, y1 - rr])
        translate([px, py]) circle(r = rr);
}


// Ghost device in its home position, previews only.  Drawn INSTALLED
// (upside-down), with the volume balls marked on the underside.
module ghost_dac() {
    %translate([dac_slide, 0, 0]) union() {
        translate([0, clr_y, lip_t]) cube([dac_x, dac_y, dac_z]);
        for (bx = [ball_1_x, ball_2_x])
            translate([bx, clr_y + 4, lip_t]) sphere(d = 7);
    }
}
