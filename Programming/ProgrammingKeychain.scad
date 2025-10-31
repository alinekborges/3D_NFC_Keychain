include <BOSL2/std.scad>;

keychain_size = 30;
design_size = 22;
Shape = "Swift.svg";
Thickness = 4;
Target_Size_Direction = "WIDTH"; // [WIDTH, HEIGHT]
$fn=100;

Weight_Size = 16; 
Weight_Thickness = 4.2;
Sticker_Diameter = 26;


color("black")
body();


color("white")
up(Thickness)
linear_extrude(1)
top_design();


path = rect([keychain_size, keychain_size], rounding=5);
offset_path = offset(path, r=-0.5);
color("white")
up(Thickness)
linear_extrude(1)
stroke(offset_path, width=1, closed=true);

module body() {
    difference() {
        linear_extrude(Thickness)
        rect([keychain_size, keychain_size], rounding=5);

        // up(0.2+1.2)
        // linear_extrude(0.6)
        // circle(d=Sticker_Diameter);
    }

    linear_extrude(2)
    left(keychain_size/2-1.5)
    back(keychain_size/2-1.5)
    ring(r=1.8, ring_width=1.4);
    
}

module top_design() {
    text("{}", font="Menlo", size=15, halign="center", valign="center");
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


