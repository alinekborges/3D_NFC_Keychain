include <BOSL2/std.scad>;

Width = 30; // [20:1:50]
Height = 30; // [20:1:50]
Thickness = 4;  

Shape = "Square"; // [Circle, Square, Heart, Hexagon, Star, 12-side]
Rounding = 5;

Has_Border = true; // [true, false]
Border_Stroke_Thickness = 1;
Border_Thickness = 0.8;

SVG_File = "default.svg";
Design_Size = 22;
Design_Thickness = 1;

Target_Size_Direction = "WIDTH"; // [WIDTH, HEIGHT]

// Put a hole for the NFC tag inside the keychain
NFC_Tag = true; // [true, false]
NFC_Tag_Diameter = 25;

/* [Colors] */
Base_Color = "orange"; // color
Border_Color = "white"; // color
Design_Color = "white"; // color

/* [Hidden] */
$fn=100;
path  = rect([Width, Height], rounding=Rounding);

color(Base_Color)
body();

color(Design_Color)
up(Thickness)
linear_extrude(Design_Thickness)
svg_design();

if (Has_Border) {
    color(Border_Color)
    border();
}

module border() {
    offset_path = offset(path, r=-Border_Stroke_Thickness/2);
    up(Thickness)
    linear_extrude(Border_Thickness)
    stroke(offset_path, width=Border_Stroke_Thickness, closed=true);
}

module body() {
    difference() {
        linear_extrude(Thickness)
        polygon(path);

        if (NFC_Tag) {
            up(Thickness/4+0.4)
            linear_extrude(0.6)
            circle(d=NFC_Tag_Diameter+1);
        }
    }

    linear_extrude(2)
    left(Width/2-1.5)
    back(Height/2-1.5)
    ring(r=1.8, ring_width=1.4);
    
}

module svg_design() {
    Design(SVG_File, size=Design_Size);
}

module Design(filename, size=target_size) {
    if (Target_Size_Direction == "WIDTH") {
        resize([size,0,0], auto=[true, true, false])
        import(filename, center=true);    
    } else {
        resize([0,size,0], auto=[true, true, false])
        import(filename, center=true);    
    }
}


