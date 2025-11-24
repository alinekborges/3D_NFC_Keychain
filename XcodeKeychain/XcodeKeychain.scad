include <BOSL2/std.scad>;

keychain_size = 30;
design_size = 22;
Thickness = 4;
Target_Size_Direction = "WIDTH"; // [WIDTH, HEIGHT]
$fn=100;
Shape = "Hammer2.stl";
Sticker_Diameter = 26.5;

COLOR_BLUE = "#007AFF";
COLOR_LIGHT_BLUE = "#5AC8FA";
COLOR_BLACK = "#000000";
COLOR_GRAY = "#8E8E93";

color(COLOR_BLUE)
body();

color(COLOR_LIGHT_BLUE)
lines();

color(COLOR_LIGHT_BLUE)
zrot(90)
lines();

color(COLOR_BLACK)
hammer();

color(COLOR_LIGHT_BLUE)
down(0.002)
xflip()
linear_extrude(0.2)
nfc_indicator();

module body() {
    difference() {
        linear_extrude(Thickness)
        rect([keychain_size, keychain_size], rounding=5);

        up(0.2+1.2)
        linear_extrude(0.6)
        circle(d=Sticker_Diameter);
    }

    linear_extrude(2)
    left(keychain_size/2-1.5)
    back(keychain_size/2-1.5)
    ring(r=1.8, ring_width=1.4);

    path = rect([keychain_size, keychain_size], rounding=5);
    offset_path = offset(path, r=-0.4);
    up(Thickness)
    linear_extrude(1.1)
    stroke(offset_path, width=0.8, closed=true);
}

module lines() {
    for (i = [0:2]) {
        up(Thickness)
        left(keychain_size/4 - i * keychain_size/4)
        rotate([0,0,90])
        linear_extrude(0.3)
        rect([keychain_size-1.6, 0.6], anchor=CENTER);
    }
}

module nfc_indicator() {
	fwd(5)
	text("NFC", 
        size= 6, 
        font="Arial", valign="center", halign="center");

		path1 = arc(d=30/2, start=45, angle=90);
		stroke(path1, anchor=CENTER);

		path2 = arc(d=10, start=45, angle=90);
		stroke(path2, anchor=CENTER);

		path3 = arc(d=5, start=45, angle=90);
		stroke(path3, anchor=CENTER);
}

module hammer() {

    difference() {
        up(Thickness+0.5)
        zrot(-45)
        yrot(10)
        zrot(40)
        Design(Shape, size=design_size);

        linear_extrude(Thickness)
        rect([keychain_size, keychain_size], rounding=5);
    }
}


module Design(filename, size=target_size) {
    if (Target_Size_Direction == "WIDTH") {
        resize([size,0,0], auto=[true, true, true])
        import(filename, center=true);    
    }
}
