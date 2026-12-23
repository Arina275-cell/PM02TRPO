$fn = 96;

s = 1.5;  // коэффициент увеличения

w       = 11.0 * s;
t       = 6.0 * s;
body_h  = 14 * s;
bowl_r  = 4.0 * s;      // полуширина/глубина ответного паза
fit     = 0.25 * s;

pair_clear = 0.25 * s;  // зазор между аденином и тимином
notch_w    = bowl_r + pair_clear;
notch_h    = bowl_r + pair_clear;

// параметры магнитов
mag_d    = 4.9 * s;
mag_h    = 4.6 * s;
clear_m  = 0.1 * s;
hole_m_d = mag_d + clear_m;
hole_m_h = mag_h + clear_m;
r_h      = hole_m_d / 2;

// магниты отодвинуты дальше от края (как в последней версии аденина)
gap_arc  = 5.0 * s;
mag_y    = r_h + gap_arc;
mag_z    = t / 2;

// параметры для буквы "А" (русская, U+0410)

letter       = "А";   // кириллическая А (CYRILLIC CAPITAL LETTER A), не латинская A
letter_h     = 5.0 * s;
letter_font  = "Arial:style=Bold";
letter_fit   = 0.0;
letter_x     = w / 2;
letter_y     = body_h / 2 + 1.5 * s;
letter_depth = 1.5 * s;
insert_gap   = 3.0 * s;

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
    // Буква рядом закомментирована:
    // translate([w + insert_gap, letter_y, 0])
    //     letter_insert();
}

print_layout();