$fn = 96;

letter       = "T";   
letter_h     = 5.0;
letter_font  = "Arial:style=Bold";
letter_fit   = 0.0;
letter_depth = 1.5;

module letter_2d() {
    text(letter, size = letter_h, font = letter_font,
         halign = "center", valign = "center");
}

module letter_insert() {
    linear_extrude(height = letter_depth)
        offset(delta = letter_fit) letter_2d();
}

letter_insert();