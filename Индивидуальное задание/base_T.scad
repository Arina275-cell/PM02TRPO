// ======================================================
// Модель 3. ТИМИН (T) — Увеличенная версия, 3 магнита
// Размеры: 30x30 мм + треугольный выступ снизу
// Магниты: 3 шт. (лунки в торцевых гранях: слева, справа, снизу в выступе)
// Пара: аденин (base_A.scad)
// ======================================================

// --- Габаритные параметры ---
w = 30;            // Ширина основания (X)
h = 30;            // Высота основания (Y)
t = 7;             // Толщина детали (Z)
notch_w = 28;      // Ширина треугольного выступа снизу
notch_d = 12;      // Глубина (длина) треугольного выступа
clearance = 0.2;   // Зазор для свободного входа в паз Аденина
show_letter = true;

// --- Параметры магнитов ---
magnet_d = 4.9;    // Диаметр магнита
magnet_h = 4.6;    // Глубина лунки в торце
magnet_hole_d = magnet_d + 0.3; // Диаметр отверстия с зазором

// --- Отступы ---
edge_margin = 5.5; // Отступ центра бокового магнита от края (стенка ~3 мм)

// Отступ нижнего магнита от кончика треугольного выступа вглубь.
// Согласовано с Аденином (magnet_notch_dist_from_tip = 8.5).
magnet_triangle_dist_from_tip = 8.5;

module base_t() {
    difference() {
        // --- Основная деталь ---
        union() {
            color("Gray")
            linear_extrude(height = t)
                union() {
                    square([w, h]);
                    // Треугольный выступ снизу
                    polygon([
                        [w/2 - notch_w/2 + clearance, 0],
                        [w/2 + notch_w/2 - clearance, 0],
                        [w/2, -(notch_d - clearance)]
                    ]);
                }

            if (show_letter) {
                color("Black")
                translate([w/2, h/2, t + 0.01])
                    linear_extrude(height = 1.5)
                        text("T", size = 16, font = "Liberation Sans:style=Bold",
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

        // 3. Магнит снизу (внутри треугольного выступа), лунка вдоль оси Y.
        // Кончик треугольника на Y = -(notch_d - clearance), магнит утоплен
        // вглубь на magnet_triangle_dist_from_tip от кончика.
        // Лунка вырезается снизу: цилиндр начинается ниже кончика
        // и растет вверх вдоль оси Y на глубину magnet_h.
        translate([w/2, -(notch_d - clearance) - magnet_triangle_dist_from_tip, t/2])
            rotate([90, 0, 0])
                cylinder(h = magnet_h, d = magnet_hole_d, $fn = 32);
    }
}

base_t();
