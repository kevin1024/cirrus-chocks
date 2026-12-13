// Low-profile wheel chocks for Cirrus SR22 G7+  N929W
// Simple 2x4 design suggested by COPA forum members:
//   Cut a 36" piece of 2x4 into three 12" lengths. Lay each flat and rip it
//   lengthwise with the blade tilted to 45 degrees, offset so both pieces come out
//   identical. Each length makes 2 chocks -> 6 chocks = 3 pairs (2 mains + nose).
// Open in OpenSCAD (free, openscad.org), press F6, then File > Export > STL.
// All dimensions in inches; the model is scaled to millimetres for export.

/* ---------- Parameters (inches) ---------- */
height      = 1.5;    // 2x4 thickness. MAX height to clear the wheel fairings.
board_width = 3.5;    // 2x4 width
length      = 12;     // every chock the same length
rope_hole_d = 0.375;  // 3/8" rope
rope_hole_in = 1.0;   // hole centre from one end
rope_length = 22;     // between the two chocks of each pair (same for all pairs)

/* ---------- Derived ---------- */
// 45-degree rip: the cut runs `height` horizontally, so each piece has
// base = (board_width + height) / 2 and top = (board_width - height) / 2.
base = (board_width + height) / 2;   // 2.5"
top  = (board_width - height) / 2;   // 1.0"
mm = 25.4;
echo(str("Each chock: ", base, "\" base, ", top, "\" top, ", height, "\" tall, ", length, "\" long"));

module profile() {
    // y: square back face at 0, 45-degree face (goes against the tire) on the right
    polygon([[0, 0], [base, 0], [top, height], [0, height]]);
}

module chock() {
    difference() {
        rotate([90, 0, 90]) linear_extrude(length) profile();
        translate([length - rope_hole_in, -1, height / 2])
            rotate([-90, 0, 0]) cylinder(d = rope_hole_d, h = base + 2, $fn = 32);
    }
}

// Show the six chocks laid out as three pairs
scale(mm) for (i = [0:5]) translate([0, i * (base + 0.75), 0]) chock();

// Tail number N929W: paint or stencil it on the square back face or the top.
