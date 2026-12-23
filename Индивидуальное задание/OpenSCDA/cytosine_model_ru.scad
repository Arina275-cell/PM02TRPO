$fn = 96;

s = 1.5;  // коэффициент увеличения

w       = 11.0 * s;
t       = 6.0 * s;
body_h  = 14.0 * s;
bowl_r  = 4.0 * s;
fit     = 0.25 * s;
cut_r   = bowl_r + fit;

mag_d    = 4.9 * s;
mag_h    = 4.6 * s;
clear_m  = 0.1 * s;
hole_m_d = mag_d + clear_m;
hole_m_h = mag_h + clear_m;
r_h      = hole_m_d / 2;

// magnet position below the cut
y_low_cut = body_h - cut_r;
gap_arc   = 0.25 * s;
mag_y     = y_low_cut - r_h - gap_arc;
mag_z     = t / 2;

// параметры для буквы "Ц" (русская, U+0426)
letter       = "Ц";   // кириллическая Ц (CYRILLIC CAPITAL LETTER TSE)
letter_h     = 4.0 * s;
letter_font  = "Arial:style=Bold";
letter_fit   = 0.0;
letter_x     = w / 2;
letter_y     = 2.2 * s;
letter_depth = 1.5 * s;

insert_gap   = 3.0 * s;

module cytosine_2d() {
    difference() {
        square([w, body_h]);
        translate([w/2, body_h]) circle(r = cut_r);
    }
}

module cytosine_body() {
    linear_extrude(height = t) cytosine_2d();
}

module magnet_holes() {
    translate([-0.1 * s, mag_y, mag_z])
        rotate([0, 90, 0])
            cylinder(d = hole_m_d, h = hole_m_h + 0.1 * s);

    translate([w - hole_m_h, mag_y, mag_z])
        rotate([0, 90, 0])
            cylinder(d = hole_m_d, h = hole_m_h + 0.1 * s);
}

module letter_2d() {
    text(letter, size = letter_h, font = letter_font,
         halign = "center", valign = "center");
}

module letter_recess() {
    translate([letter_x, letter_y, t - letter_depth])
        linear_extrude(height = letter_depth + 0.1 * s)
            letter_2d();
}

module cytosine_body_with_recess() {
    difference() {
        cytosine_body();
        letter_recess();
    }
}

module cytosine() {
    difference() {
        cytosine_body_with_recess();
        magnet_holes();
    }
}

module letter_insert() {
    linear_extrude(height = letter_depth)
        offset(delta = letter_fit) letter_2d();
}

module print_layout() {
    cytosine();
    // Буква рядом закомментирована:
    // translate([w + insert_gap, letter_y, 0])
    //     letter_insert();
}

print_layout();