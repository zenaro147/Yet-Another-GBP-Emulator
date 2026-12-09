// NeoGB Printer - compact snap-fit case for the NeoGB PCB (rev 1.2, USB-C)
// Build: ESP32 DevKit 38 pins with USB-C on female headers, 0.91" OLED 128x32,
//        standard SD module (bottom side), AGB link port, no battery.
//
// Coordinates: origin = PCB front-left corner (top view),
//   X -> right, Y -> back. Front (Y=0) = AGB port, back = ESP32 USB + SD slot.
//   Z = 0 at the outside bottom of the case.
//
// The lid is stepped: the left part (OLED, button, LED) sits low, right on
// top of the OLED glass; the right part clears the ESP32.
//
// part = "tray" | "lid" | "assembly"
part = "assembly";

$fn = 48;

/* ---------- measured on the build (caliper, mm) ---------- */
// heights above the main PCB top surface
oled_h  = 5.3;     // OLED glass top
btn_h   = 4.75;    // tactile button top, not pressed
led_h   = 7.8;     // LED dome top
esp_max = 15.3;    // highest point of the ESP32 (EN/BOOT, shield, USB)
usb_z12 = [12.6, 15.9];     // ESP32 USB-C metal, bottom / top
agb_z12 = [1.68, 1.68 + 7.39]; // AGB port, bottom / top above the PCB
agb_wt  = 5;                // AGB shell width at the top (chamfered top corners)
sd_slot_z = [3.15, 5.84];   // SD card opening, below the PCB underside (top / bottom); card reader on longer pins, checked on the print
sd_depth = 7.5;    // PCB underside to card reader underside (longer pins)
sd_pins  = 1.7;    // card reader pins stick out below its underside

// positions: X from the left PCB edge, Y from the front (AGB) edge
btn_pos  = [5.9, 11.3];
led_pos  = [14.3, 11.4];
oled_x   = [4.8, 15.9];      // OLED glass
oled_y   = [21.4, 51.44];
oled_cut = 3.14;             // window shortened at the back end (checked on the print)
esp_x    = [21.03, 47.4];    // ESP32 board
esp_y1   = 60.67;            // ESP32 back end, overhangs the main PCB
usb_x    = [28.7, 28.7 + 8.95];  // ESP32 USB-C metal: left edge rechecked + measured width
usb_y1   = 61.66;           // USB-C front face, sticks out past the ESP32 board
usbc_wh  = [8.94, 3.26];     // USB-C receptacle spec, the opening is never smaller (the plug must pass)
plug_wh  = [12.5, 7.0];      // recess for the cable overmold outside the back wall
agb_x    = [36.51, 46.79];   // AGB port metal shell, sticks 2.5 out of the front edge
sd_slot_x = [19.08, 51.53 - 4.2];  // SD card opening (right edge measured from the right PCB edge)
port_g   = 0.15;             // clearance around port openings
usb_recess = 1.4;            // overmold recess depth into the 2 mm back wall
plug_g   = 0.5;              // clearance between the lid plug and the AGB port top
agb_bot_g = 0.3;             // gap between the AGB port bottom and the tray bar under it
sd_top_g = 1.5;              // extra room above the SD card opening (+1 mm after the print, easier to insert)
sd_x     = [18.84, 47.6];    // SD module (bottom side)
/* --------------------------------------------------------- */

// PCB (from Gerber_BoardOutlineLayer / Drill_NPTH)
pcb_w = 51.53;    // measured; the Gerber says 51.56
pcb_h = 57.16;    // measured; the Gerber says 58.93
pcb_t = 1.6;
// mounting holes measured on the real board; the Gerber says 48.51 x 55.88
hole_dx = 50.44 - 2.18;          // outer edges of the holes minus the measured hole diameter
hole_dy = 55.87 - 2.18;          // outer edges of the holes minus the measured hole diameter
hy0     = (pcb_h - hole_dy) / 2;
hx0 = (pcb_w - hole_dx) / 2;
holes = [[hx0, hy0], [hx0 + hole_dx, hy0], [hx0, hy0 + hole_dy], [hx0 + hole_dx, hy0 + hole_dy]];

// case
clr     = 0.4;   // PCB to wall gap
wall    = 2.0;
floor_t = 2.0;
lid_t   = 2.0;
step_t  = 2.0;   // vertical wall of the lid step
step_f  = 1.6;   // 45 degree fillets on both corners of the step
rad     = 2.5;   // outer corner radius
fit     = 0.2;   // lid lip to wall gap
lip_t   = 1.2;
lip_h   = 4.0;
back_ext = 2.0;  // whole back pocket is this much longer, so the SD card sits deeper; the USB gets a matching recess

pcb_z   = floor_t + sd_depth + sd_pins + 0.3;  // PCB underside
pcb_top = pcb_z + pcb_t;
in_top  = pcb_top + esp_max + 2.0;   // high lid underside (over ESP32)
low_top = pcb_top + oled_h + 0.2;    // low lid underside, just above the OLED glass
total_h = in_top + lid_t;

x_in   = 18.7;                 // inner face of the step, clears the ESP32 header
x_step = x_in - step_t;

cx0 = -clr;          cx1 = pcb_w + clr;   // cavity
cy0 = -clr;          cy1 = pcb_h + clr;   // cavity follows the main PCB
cy_esp = max(esp_y1, usb_y1) + 0.5 + back_ext;                    // back pocket for the ESP32 overhang (right part)
ox0 = cx0 - wall;    ox1 = cx1 + wall;    // outside
oy0 = cy0 - wall;    oy1 = cy_esp + wall;
lx0 = cx0 + fit;     lx1 = cx1 - fit;     // lid lip outline
ly0 = cy0 + fit;     ly1 = cy1 - fit;

// case footprint: main PCB plus the ESP32 pocket at the back of the right part
module cav2d() {
    translate([cx0, cy0]) square([cx1 - cx0, cy1 - cy0]);
    translate([x_in, cy0]) square([cx1 - x_in, cy_esp - cy0]);
}
module fp(z0, h, d) { translate([0, 0, z0]) linear_extrude(h) offset(delta = d) cav2d(); }
module fp_outer(z0, h) { translate([0, 0, z0]) linear_extrude(h) offset(r = rad) offset(delta = wall - rad) cav2d(); }

oled_m  = 1.0;                             // window inset from the glass edge

// button: flexure tab cut into the low lid, hinge at the back end
tab_x   = [btn_pos[0] - 2.5, btn_pos[0] + 2.5];
tab_y   = [btn_pos[1] - 3.4, 19.0];
tab_gap = 0.7;
tab_t   = 1.2;                             // thinned from below to flex

// left (low) and right (high) zones
module zone_low(z0, z1)  { translate([ox0 - 1, oy0 - 1, z0]) cube([x_in - ox0 + 1, oy1 - oy0 + 2, z1 - z0]); }
module zone_high(z0, z1) { translate([x_in, oy0 - 1, z0]) cube([ox1 - x_in + 1, oy1 - oy0 + 2, z1 - z0]); }

module outer() {
    difference() {
        fp_outer(0, total_h);
        translate([ox0 - 1, oy0 - 1, low_top + lid_t]) cube([x_step - ox0 + 1, oy1 - oy0 + 2, total_h]);
    }
}

module cavity() {
    difference() {
        fp(floor_t, in_top - floor_t, 0);
        zone_low(low_top, total_h + 1);
    }
}

module lid_region() {
    zone_low(low_top, total_h + 1);
    zone_high(in_top, total_h + 1);
}

// AGB port sticks out through the front wall: open-top slot in the tray
// AGB port: flat bottom, top corners chamfered at 45 degrees down from agb_wt.
// The tray gets a full-width slot open upwards so the port can drop in;
// the lid plug closes it and wraps the chamfered top.
module agb_profile(g) {
    xc = (agb_x[0] + agb_x[1]) / 2;
    ch = (agb_x[1] - agb_x[0] - agb_wt) / 2;
    z0 = pcb_top + agb_z12[0];  z1 = pcb_top + agb_z12[1];
    polygon([[agb_x[0] - g, z0 - g], [agb_x[1] + g, z0 - g], [agb_x[1] + g, z1 - ch],
             [xc + agb_wt / 2 + g, z1 + g], [xc - agb_wt / 2 - g, z1 + g], [agb_x[0] - g, z1 - ch]]);
}
module in_front_wall() { translate([0, cy0 + 0.01, 0]) rotate([90, 0, 0]) linear_extrude(wall + 1.01) children(); }
module agb_slot(g) {
    in_front_wall() translate([agb_x[0] - g, pcb_top + agb_z12[0] - agb_bot_g])
        square([agb_x[1] - agb_x[0] + 2 * g, total_h]);
}
module agb_plug() {
    difference() {
        intersection() {
            agb_slot(0);
            translate([0, oy0, pcb_top + agb_z12[0]]) cube([100, cy0 - oy0, in_top - pcb_top - agb_z12[0] + 0.01]);
        }
        in_front_wall() agb_profile(plug_g);
    }
}

module cutouts() {
    // ESP32 USB-C (back): opening for the plug shell, and a recess outside so the
    // overmold gets close enough to the receptacle for a full insertion
    let (uc = [(usb_x[0] + usb_x[1]) / 2, pcb_top + (usb_z12[0] + usb_z12[1]) / 2],
         uw = max(usb_x[1] - usb_x[0], usbc_wh[0]) + 2 * port_g,
         uh = max(usb_z12[1] - usb_z12[0], usbc_wh[1]) + 2 * port_g) {
        translate([uc[0] - uw / 2, cy_esp - back_ext - 1, uc[1] - uh / 2]) cube([uw, wall + back_ext + 2, uh]);
        translate([uc[0], oy1 - back_ext - usb_recess, uc[1]]) rotate([-90, 0, 0]) linear_extrude(back_ext + usb_recess + 1)
            offset(r = 2) square([plug_wh[0] - 4, plug_wh[1] - 4], center = true);
    }
    // SD card slot (back, under PCB)
    translate([sd_slot_x[0] - port_g, cy1 - 1, pcb_z - sd_slot_z[1] - port_g])
        cube([sd_slot_x[1] - sd_slot_x[0] + 2 * port_g, cy_esp - cy1 + wall + 2, sd_slot_z[1] - sd_slot_z[0] + 2 * port_g + sd_top_g]);
    // finger notch under the card, open at the bottom
    translate([(sd_slot_x[0] + sd_slot_x[1]) / 2 - 8, cy1 - 2, -1])
        cube([16, cy_esp - cy1 + wall + 3, pcb_z - sd_slot_z[1] + 1]);
    // pry notch (front, high part)
    translate([24, oy0 - 1, in_top - 1.5]) cube([6, wall + 2, 2]);
}

// snap hooks: cantilever tabs on the lid, catching in windows in the tray walls.
// The tab's outer face touches the tray wall (no lip clearance there), so the whole
// hook depth is engagement. Tab length/thickness keep PLA bending strain under ~2.5%
// (strain = 1.5 * t * depth / L^2).
// [side (-1 left, 1 right), y, tab length, hook depth, tab thickness, lead-in height]
hook_w   = 10;
hook_gap = 0.6;     // slit on each side of a tab
hook_flat = 0.8;    // catch face height above the lead-in
low_tab  = low_top - pcb_top - 0.5;   // left tabs end just above the PCB
hooks = [[-1, 15, low_tab, 0.5, 0.8, 1.0], [-1, 42, low_tab, 0.5, 0.8, 1.0],
         [ 1, 15, 10,      0.8, 1.2, 1.5], [ 1, 42, 10,      0.8, 1.2, 1.5]];
function hook_top(k) = k[0] < 0 ? low_top : in_top;
function hook_z0(k)  = hook_top(k) - k[2];       // tab bottom
function hook_h(k)   = k[5] + hook_flat;
function hook_xw(k)  = k[0] < 0 ? cx0 : cx1;     // tray wall inner face

module hook_tab(k) {
    s = k[0]; xo = hook_xw(k); t = k[4];
    translate([min(xo, xo - s * t), k[1] - hook_w / 2, hook_z0(k)]) cube([t, hook_w, k[2]]);
    // root fillet on the inner side
    translate([0, k[1] + hook_w / 2, 0]) rotate([90, 0, 0]) linear_extrude(hook_w)
        polygon([[xo - s * t, hook_top(k)], [xo - s * (t + 1), hook_top(k)], [xo - s * t, hook_top(k) - 1]]);
    // hook: lead-in ramp at the bottom, square catch on top
    translate([0, k[1] + hook_w / 2, 0]) rotate([90, 0, 0]) linear_extrude(hook_w)
        polygon([[xo + s * 0.01, hook_z0(k)], [xo + s * k[3], hook_z0(k) + k[5]],
                 [xo + s * k[3], hook_z0(k) + hook_h(k)], [xo - s * 0.01, hook_z0(k) + hook_h(k)]]);
}
// lip removed along the tab and its slits
module hook_span(k) {
    translate([hook_xw(k) - 3, k[1] - hook_w / 2 - hook_gap, -1]) cube([6, hook_w + 2 * hook_gap, total_h + 2]);
}
module hook_window(k) {
    x0 = k[0] < 0 ? ox0 - 1 : cx1 - 0.01;
    translate([x0, k[1] - hook_w / 2 - 0.3, hook_z0(k) - 0.3]) cube([wall + 1.01, hook_w + 0.6, hook_h(k) + 0.5]);
}

// sleeve around the USB recess: keeps the wall at the port where it was before back_ext
usb_c = [(usb_x[0] + usb_x[1]) / 2, pcb_top + (usb_z12[0] + usb_z12[1]) / 2];
module usb_sleeve() {
    translate([usb_c[0] - plug_wh[0] / 2 - 1.2, cy_esp - back_ext, usb_c[1] - plug_wh[1] / 2 - 1.2])
        cube([plug_wh[0] + 2.4, back_ext + 0.01, plug_wh[1] + 2.4]);
}

module shell() { difference() { outer(); cavity(); } usb_sleeve(); }

module tray() {
    difference() {
        union() {
            difference() { shell(); lid_region(); }
            // PCB ledges: right side full length, left side clear of the button legs
            translate([cx1 - clr - 1.2, cy0, 0]) cube([clr + 1.2, pcb_h + clr, pcb_z]);
            translate([cx0, 16, 0]) cube([clr + 1.2, pcb_h - 16 + clr, pcb_z]);
        }
        cutouts();
        agb_slot(port_g);
        for (k = hooks) hook_window(k);
    }
}

// triangular fillet along Y at the step face x0, growing towards dir (-1 left, 1 right)
module step_fillet(x0, dir, f = step_f) {
    translate([x0, oy0 - 1, 0]) rotate([-90, 0, 0]) linear_extrude(oy1 - oy0 + 2)
        polygon([[0, 0], [dir * f, 0], [0, -f]]);
}

module lid() {
    difference() {
        union() {
            intersection() { shell(); lid_region(); }
            // lip, following the step
            intersection() {
                difference() {
                    fp(0, total_h, -fit);
                    fp(-1, total_h + 2, -fit - lip_t);
                }
                union() {
                    zone_low(low_top - lip_h, low_top);
                    zone_high(in_top - lip_h, in_top);
                }
                difference() { cube([500, 500, 500], center = true); for (k = hooks) hook_span(k); }
            }
            // step fillets: outside on the low deck, inside under the high top (clear of the ESP32)
            intersection() { translate([0, 0, low_top + lid_t]) step_fillet(x_step, -1); fp_outer(0, total_h); }
            intersection() { translate([0, 0, in_top]) mirror([0, 0, 1]) step_fillet(x_in, 1, 2.2); fp(0, total_h, -fit); }
            // plug closing the tray's AGB slot around the port top
            agb_plug();
            // snap hook tabs
            for (k = hooks) hook_tab(k);
            // button nub on the tab and plunger down to the button
            translate([btn_pos[0], btn_pos[1], low_top + lid_t]) cylinder(d1 = 5, d2 = 4.4, h = 0.6);
            translate([btn_pos[0], btn_pos[1], pcb_top + btn_h + 0.3])
                cylinder(d = 3, h = low_top + lid_t - tab_t - pcb_top - btn_h - 0.3 + 0.01);
            // PCB hold-down posts with locating pins
            intersection() {
                for (h = holes) translate([h[0], h[1], 0]) {
                    translate([0, 0, pcb_top + 0.2])
                        cylinder(d = 3.6, h = (h[0] < x_in ? low_top : in_top) - pcb_top - 0.2);
                    translate([0, 0, pcb_top - 1.2]) cylinder(d = 1.5, h = 1.5);
                }
                fp(0, total_h, -fit);
            }
        }
        cutouts();
        // no lip over the ESP32 back end and its EN/BOOT buttons
        translate([esp_x[0] - 0.8, pcb_h - 8, 0]) cube([esp_x[1] - esp_x[0] + 1.6, 20, in_top + 0.01]);
        // button flexure: U slot and thinned tab
        translate([0, 0, low_top - 0.01]) difference() {
            translate([tab_x[0] - tab_gap, tab_y[0] - tab_gap, 0])
                cube([tab_x[1] - tab_x[0] + 2 * tab_gap, tab_y[1] - tab_y[0] + tab_gap, lid_t + 1]);
            translate([tab_x[0], tab_y[0], -1]) cube([tab_x[1] - tab_x[0], tab_y[1] - tab_y[0] + 1, lid_t + 3]);
        }
        difference() {
            translate([tab_x[0], tab_y[0], low_top - 0.01]) cube([tab_x[1] - tab_x[0], tab_y[1] - tab_y[0], lid_t - tab_t]);
            translate([btn_pos[0], btn_pos[1], 0]) cylinder(d = 3, h = total_h);
        }
        // LED dome through the low lid
        // (stops at the step wall: the hole reaches past the step face)
        difference() {
            translate([led_pos[0], led_pos[1], 0]) cylinder(d = 5.4, h = low_top + lid_t + step_f + 0.01);
            translate([x_step, oy0 - 1, low_top + lid_t]) cube([10, oy1 - oy0 + 2, 10]);
        }
        // OLED window with chamfer
        translate([0, 0, low_top - 0.01]) hull() {
            translate([oled_x[0] + oled_m, oled_y[0] + oled_m, 0])
                cube([oled_x[1] - oled_x[0] - 2 * oled_m, oled_y[1] - oled_y[0] - 2 * oled_m - oled_cut, 0.02]);
            // no chamfer on the step side, so the deck keeps a full strip next to the step
            translate([oled_x[0] + oled_m - lid_t, oled_y[0] + oled_m - lid_t, lid_t + 0.02])
                cube([oled_x[1] - oled_x[0] - 2 * oled_m + lid_t, oled_y[1] - oled_y[0] - 2 * oled_m - oled_cut + 2 * lid_t, 0.02]);
        }
    }
}

// measured parts, for checking the fit in the assembly view
module board() {
    color("green") translate([0, 0, pcb_z]) cube([pcb_w, pcb_h, pcb_t]);
    color("gray") translate([sd_x[0], 0, pcb_z - sd_depth]) cube([sd_x[1] - sd_x[0], pcb_h, sd_depth]);
    color("black") translate([oled_x[0], oled_y[0], pcb_top]) cube([oled_x[1] - oled_x[0], oled_y[1] - oled_y[0], oled_h]);
    color("purple") translate([btn_pos[0] - 2.25, btn_pos[1] - 2.25, pcb_top]) cube([4.5, 4.5, btn_h]);
    color("white") translate([led_pos[0], led_pos[1], pcb_top]) cylinder(d = 5, h = led_h);
    color("navy") translate([esp_x[0], esp_y1 - 55.3, pcb_top + esp_max - 2.8]) cube([esp_x[1] - esp_x[0], 55.3, 1.6]);
    color("silver") translate([0, 7.5, 0]) rotate([90, 0, 0]) linear_extrude(10) agb_profile(0);
    color("silver") translate([usb_x[0], usb_y1 - 7.3, pcb_top + usb_z12[0]]) cube([usb_x[1] - usb_x[0], 7.3, usb_z12[1] - usb_z12[0]]);
}

if (part == "tray") tray();
else if (part == "lid") translate([0, 0, total_h]) rotate([180, 0, 0]) lid();  // print top-down
else if (part == "none") { }
else if (part == "closed") { tray(); lid(); board(); }
else {
    color("SteelBlue") tray();
    color("LightSteelBlue", 0.8) translate([0, 0, 12]) lid();
    board();
}
