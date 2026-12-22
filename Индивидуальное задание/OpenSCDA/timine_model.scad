$fn = 96;

s = 1.5;  // коэффициент увеличения

w       = 11.0 * s;
t       = 6.0 * s;
body_h  = 14 * s;
bowl_r  = 4.0 * s;   // теперь это полуширина и глубина угла
fit     = 0.25 * s;

// параметры магнитов
mag_d    = 4.9 * s;
mag_h    = 4.6 * s;
clear_m  = 0.1 * s;
hole_m_d = mag_d + clear_m;   // 5.1 * s
hole_m_h = mag_h + clear_m;   // 4.8 * s
r_h      = hole_m_d / 2;

// как и у аденина — магниты отодвинуты дальше от края
gap_arc  = 5.0 * s;
mag_y    = r_h + gap_arc;
mag_z    = t / 2;

// параметры для буквы "T"
letter       = "T";
letter_h     = 5.0 * s;
letter_font  = "Arial:style=Bold";
letter_fit   = 0.0;
letter_x     = w / 2;
letter_y     = body_h / 2 + 1.5 * s;
letter_depth = 1.5 * s;
insert_gap   = 3.0 * s;

module thymine_2d() {
    polygon(points = [
        [0,                 0],
        [w/2 - bowl_r,      0],
        [w/2,              -bowl_r],   // острый угол вниз
        [w/2 + bowl_r,      0],
        [w,                 0],
        [w,          body_h],
        [0,          body_h]
    ]);
}

module thymine_body() {
    linear_extrude(height = t) thymine_2d();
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

module thymine_body_with_recess() {
    difference() {
        thymine_body();
        letter_recess();
    }
}

module thymine() {
    difference() {
        thymine_body_with_recess();
        magnet_holes();
    }
}

module letter_insert() {
    linear_extrude(height = letter_depth)
        offset(delta = letter_fit) letter_2d();
}

module print_layout() {
    thymine();
    // translate([w + insert_gap, letter_y, 0])
    //     letter_insert();
}

print_layout();