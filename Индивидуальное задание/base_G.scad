// ============================================================
// Модель 1. ГУАНИН (Г) — пазл-нуклеотид с лунками под магниты
// Полукруглый выступ снизу ("капля"), ровный верх.
// Пара: цитозин (base_C.scad)
// ============================================================

w = 15;
h = 15;
t = 5;
bulge_r = 8;       // радиус полукруга снизу
clearance = 0.35;
show_letter = true;

// Параметры магнита
magnet_d = 4.9;    // диаметр магнита
magnet_h = 4.6;    // высота магнита
magnet_hole_d = magnet_d + 0.2; // диаметр отверстия (зазор 0.1 мм с каждой стороны)
magnet_offset_y = 4; // смещение магнитов от центра по вертикали (чтобы не мешать выступу и были симметричны)

module base_g() {
    difference() {
        union() {
            color("Gray")
            linear_extrude(height = t)
                union() {
                    square([w, h]);
                    // полукруглый выступ снизу
                    translate([w/2, 0, 0])
                        circle(r = bulge_r, $fn = 64);
                }
            
            if (show_letter)
                color("Black")
                translate([w/2 - 4, h/2 - 6, t])
                    linear_extrude(height = 1)
                        text("G", size = 9, font = "Liberation Sans:style=Bold"); // Исправлено letter на "G"
        }

        // Лунки для магнитов
        // Делаем два отверстия, симметричных относительно центра детали
        // Центр детали по Y находится на h/2 = 7.5
        translate([w/2, h/2 - magnet_offset_y, 0]) 
            cylinder(h = magnet_h, d = magnet_hole_d, $fn = 32);
            
        translate([w/2, h/2 + magnet_offset_y, 0]) 
            cylinder(h = magnet_h, d = magnet_hole_d, $fn = 32);
    }
}

base_g();

// Пример сборки с Цитозином (если файл base_C.scad существует):
/*
use <base_C.scad>
translate([0, 0, 0]) base_g();
// Цитозин должен иметь выемку сверху и магниты в соответствующих местах
translate([0, h + bulge_r + 1, 0]) rotate([0, 180, 0]) base_c();
*/
