H = 100;
W = 70;
BAR = 22;
LEG_B = 18;
LEG_W = 24;
T = 10;
R = 2;

FONT = "Arial:style=Bold";
EMBOSS = 2;
ENGRAVE = 2;
SIZE_TOP = 7.5;
SIZE_LEG = 7;

LEG_TOP = H - BAR;

module digit7_2d() {
    offset(r = R) offset(delta = -R)
        polygon([
            [0, LEG_TOP],
            [W - LEG_W, LEG_TOP],
            [LEG_B, 0],
            [LEG_B + LEG_W, 0],
            [W, LEG_TOP + 4],
            [W, H],
            [0, H]
        ]);
}

LEG_DX = (W - LEG_W / 2) - (LEG_B + LEG_W / 2);
LEG_ANGLE = atan2(LEG_TOP, LEG_DX);
LEG_CY = LEG_TOP * 0.45;
LEG_CX = (LEG_B + LEG_W / 2) + LEG_DX * LEG_CY / LEG_TOP;

module label(txt, size) {
    text(txt, size = size, font = FONT, halign = "center", valign = "center");
}

difference() {
    union() {
        linear_extrude(height = T) digit7_2d();

        translate([W / 2, H - BAR * 0.27, T])
            linear_extrude(height = EMBOSS) label("Микитич", SIZE_TOP);
    }

    translate([W / 2, LEG_TOP + BAR * 0.3, T - ENGRAVE])
        linear_extrude(height = ENGRAVE + 1) label("Михайло", SIZE_TOP);

    translate([LEG_CX, LEG_CY, -1])
        rotate([0, 0, LEG_ANGLE])
            linear_extrude(height = T + 2) label("Васильович", SIZE_LEG);
}
