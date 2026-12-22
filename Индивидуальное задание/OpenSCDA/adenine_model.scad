$fn = 96;

w       = 11.0;
t       = 6.0;
body_h  = 14;
bowl_r  = 4.0;      // полуширина/глубина ответного паза
fit     = 0.25;

pair_clear = 0.25;  // зазор между аденином и тимином
notch_w    = bowl_r + pair_clear;
notch_h    = bowl_r + pair_clear;

// параметры магнитов
mag_d    = 4.9;
mag_h    = 4.6;
clear_m  = 0.1;
hole_m_d = mag_d + clear_m;   // 5.1
hole_m_h = mag_h + clear_m;   // 4.8
r_h      = hole_m_d / 2;      // 2.55

gap_arc  = 0.2;
mag_y    = r_h + gap_arc;     // 2.75
mag_z    = t / 2;             // 3.0

// параметры для буквы "A"
letter       = "A";
letter_h     = 5.0;
letter_font  = "Arial:style=Bold";
letter_fit   = 0.0;
letter_x     = w / 2;
letter_y     = body_h / 2 + 1.5;
letter_depth = 1.5;
insert_gap   = 3.0;

module adenine_2d() {
    difference() {
        square([w, body_h]);

        // V-образный паз снизу — ответная форма к выступу тимина
        polygon(points = [
            [w/2 - notch_w, 0],
            [w/2,           notch_h],
            [w/2 + notch_w, 0]
        ]);
    }
}

module adenine_body() {
    linear_extrude(height = t) adenine_2d();
}

module magnet_holes() {
    translate([-0.1, mag_y, mag_z])
        rotate([0, 90, 0]) cylinder(d = hole_m_d, h = hole_m_h + 0.1);

    translate([w - hole_m_h, mag_y, mag_z])
        rotate([0, 90, 0]) cylinder(d = hole_m_d, h = hole_m_h + 0.1);
}

module letter_2d() {
    text(letter, size = letter_h, font = letter_font,
         halign = "center", valign = "center");
}

module letter_recess() {
    translate([letter_x, letter_y, t - letter_depth])
        linear_extrude(height = letter_depth + 0.1)
            letter_2d();
}

module adenine_body_with_recess() {
    difference() {
        adenine_body();
        letter_recess();
    }
}

module adenine() {
    difference() {
        adenine_body_with_recess();
        magnet_holes();
    }
}

module letter_insert() {
    linear_extrude(height = letter_depth)
        offset(delta = letter_fit) letter_2d();
}

module print_layout() {
    adenine();
    // translate([w + insert_gap, letter_y, 0])
    //     letter_insert();
}

print_layout();