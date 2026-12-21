// ====================================================
// Модель 4. АДЕНИН (A) — Лунки под магниты в торцевых гранях
// ====================================================
// --- Габаритные параметры ---
w = 30;            // Ширина основания (X)
h = 30;            // Высота основания (Y)
t = 7;             // Толщина детали (Z)
notch_w = 28.4;    // Ширина V-выемки по верху
notch_d = 12.2;    // Глубина V-выемки
show_letter = true;

// --- Параметры магнитов ---
magnet_d = 4.9;    // Диаметр магнита
magnet_h = 4.6;    // Глубина лунки в торце
magnet_hole_d = magnet_d + 0.3; // Диаметр отверстия с зазором

// --- Отступы ---
edge_margin = 5.5; // Отступ центра бокового магнита от края (стенка ~3 мм)
magnet_notch_dist_from_tip = 8.5; // Отступ верхнего магнита от кончика V-выемки

module base_a() {
    difference() {
        // --- Основная деталь ---
        union() {
            color("Gray")
            linear_extrude(height = t)
                difference() {
                    square([w, h]);
                    // V-образная выемка сверху
                    polygon([
                        [w/2 - notch_w/2, h + 1],
                        [w/2 + notch_w/2, h + 1],
                        [w/2, h - notch_d]
                    ]);
                }

            if (show_letter) {
                color("Black")
                translate([w/2, h/2, t + 0.01])
                    linear_extrude(height = 1.5)
                        text("A", size = 16, font = "Liberation Sans:style=Bold",
                             halign = "center", valign = "center");
            }
        }

        // --- Лунки под магниты (сбоку, в торцах) ---

        // 1. Магнит слева (грань X=0), лунка вдоль оси X
        translate([-1, h/2, t/2])
            rotate([0, 90, 0])
                cylinder(h = magnet_h, d = magnet_hole_d, $fn = 32);

        // 2. Магнит справа (грань X=w), лунка вдоль оси X в обратную сторону
        translate([w + 1, h/2, t/2])
            rotate([0, -90, 0])
                cylinder(h = magnet_h, d = magnet_hole_d, $fn = 32);

        // 3. Магнит сверху (грань Y=h), лунка вдоль оси Y
        translate([w/2, h + 1, t/2])
            rotate([90, 0, 0])
                cylinder(h = magnet_h, d = magnet_hole_d, $fn = 32);
    }
}

base_a();
