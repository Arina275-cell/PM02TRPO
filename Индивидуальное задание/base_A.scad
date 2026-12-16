// ============================================================
// Модель 4. АДЕНИН (A) — пазл-нуклеотид с лунками под магниты
// V-образная выемка сверху, ровный низ.
// Пара: тимин (base_T.scad)
// Все размеры в мм.
// ============================================================

w = 15;           // ширина основания
h = 15;           // высота тела
t = 5;            // толщина (изменено с 2 на 5, чтобы магнит 4.6 мм поместился внутри)
notch_w = 22;     // ширина выемки по верху
notch_d = 9;      // глубина выемки
clearance = 0.4;  // технологический зазор (у парной модели)
show_letter = true;

// Параметры магнита
magnet_d = 4.9;       // диаметр магнита
magnet_h = 4.6;       // высота магнита
magnet_hole_d = 5.1;  // диаметр отверстия (зазор 0.1 мм с каждой стороны для легкой посадки)
magnet_offset_y = 4;  // смещение магнитов от центра по вертикали

module base_a() {
    difference() {
        union() {
            color("Gray")
            linear_extrude(height = t)
                difference() {
                    square([w, h]);
                    // V-выемка сверху
                    polygon([
                        [w/2 - notch_w/2, h + 1],
                        [w/2 + notch_w/2, h + 1],
                        [w/2, h - notch_d]
                    ]);
                }
            
            if (show_letter)
                color("Black")
                translate([w/2 - 4, h/2 - 6, t])
                    linear_extrude(height = 1)
                        text("A", size = 9, font = "Liberation Sans:style=Bold");
        }

        // Лунки для магнитов (сверлятся снизу, z=0)
        // Симметрично центру детали (центр Y = h/2 = 7.5)
        // Координаты Y: 3.5 и 11.5 (безопасно внутри тела, не пересекают V-выемку)
        
        translate([w/2, h/2 - magnet_offset_y, 0]) 
            cylinder(h = magnet_h, d = magnet_hole_d, $fn = 32);
            
        translate([w/2, h/2 + magnet_offset_y, 0]) 
            cylinder(h = magnet_h, d = magnet_hole_d, $fn = 32);
    }
}

base_a();

// Для демонстрации пары раскомментируйте:
/*
use <base_T.scad>
base_a();
translate([0, h + notch_d + 2, 0]) rotate([0, 180, 0]) base_t();
*/

