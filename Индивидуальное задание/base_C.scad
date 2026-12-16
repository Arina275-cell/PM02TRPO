// ============================================================
// Модель 2. ЦИТОЗИН (Ц) — пазл-нуклеотид с лунками под магниты
// Полукруглая выемка сверху, ровный низ.
// Пара: гуанин (base_G.scad)
// ============================================================

w = 15;
h = 15;
t = 5;
bulge_r = 8;       // радиус выемки (равен выступу у Г)
clearance = 0.35;
show_letter = true;

// Параметры магнита
magnet_d = 4.9;    // диаметр магнита
magnet_h = 4.6;    // высота магнита
magnet_hole_d = magnet_d + 0.2; // диаметр отверстия (зазор 0.1 мм с каждой стороны)
magnet_offset_y = 4; // смещение магнитов от центра по вертикали (симметрично Гуанину)

module base_c() {
    difference() {
        union() {
            color("Gray")
            linear_extrude(height = t)
                difference() {
                    square([w, h]);
                    // полукруглая выемка сверху
                    // clearance добавлен к радиусу, чтобы выступ Г входил свободно
                    translate([w/2, h, 0])
                        circle(r = bulge_r + clearance, $fn = 64);
                }
            
            if (show_letter)
                color("Black")
                translate([w/2 - 4, h/2 - 6, t])
                    linear_extrude(height = 1)
                        text("C", size = 9, font = "Liberation Sans:style=Bold"); // Исправлено letter на "C"
        }

        // Лунки для магнитов
        // Симметрично центру детали (центр Y = h/2 = 7.5)
        // Координаты Y будут 3.5 и 11.5
        
        translate([w/2, h/2 - magnet_offset_y, 0]) 
            cylinder(h = magnet_h, d = magnet_hole_d, $fn = 32);
            
        translate([w/2, h/2 + magnet_offset_y, 0]) 
            cylinder(h = magnet_h, d = magnet_hole_d, $fn = 32);
    }
}

base_c();

// Пример сборки с Гуанином:
/*
use <base_G.scad>
translate([0, 0, 0]) base_c();
// Гуанин переворачивается и вставляется выступом в выемку Цитозина
translate([0, h + bulge_r + 1, 0]) rotate([0, 180, 0]) base_g();
*/

