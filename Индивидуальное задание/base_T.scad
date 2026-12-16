// ============================================================
// Модель 3. ТИМИН (T) — пазл-нуклеотид с лунками под магниты
// Треугольный выступ снизу, ровный верх.
// Пара: аденин (base_A.scad)
// ============================================================

w = 15;
h = 15;
t = 5;
notch_w = 22;     // ширина выступа снизу
notch_d = 9;
clearance = 0.4;
show_letter = true;

// Параметры магнита
magnet_d = 4.9;    // диаметр магнита
magnet_h = 4.6;    // высота магнита
magnet_hole_d = magnet_d + 0.2; // диаметр отверстия (зазор 0.1 мм с каждой стороны)
magnet_offset_y = 4; // смещение магнитов от центра по вертикали

module base_t() {
    difference() {
        union() {
            color("Gray")
            linear_extrude(height = t)
                union() {
                    square([w, h]);
                    // треугольный выступ снизу
                    polygon([
                        [w/2 - notch_w/2 + clearance, 0],
                        [w/2 + notch_w/2 - clearance, 0],
                        [w/2, -(notch_d - clearance)]
                    ]);
                }
            
            if (show_letter)
                color("Black")
                translate([w/2 - 4, h/2 - 6, t])
                    linear_extrude(height = 1)
                        text("T", size = 9, font = "Liberation Sans:style=Bold"); // Исправлено letter на "T"
        }

        // Лунки для магнитов
        // Симметрично центру детали (центр Y = h/2 = 7.5)
        
        translate([w/2, h/2 - magnet_offset_y, 0]) 
            cylinder(h = magnet_h, d = magnet_hole_d, $fn = 32);
            
        translate([w/2, h/2 + magnet_offset_y, 0]) 
            cylinder(h = magnet_h, d = magnet_hole_d, $fn = 32);
    }
}

base_t();

// Пара: раскомментируйте в base_A.scad либо здесь:
/*
use <base_A.scad>
base_t();
translate([0, h + notch_d + 2, 0]) rotate([0, 180, 0]) base_a();
*/

