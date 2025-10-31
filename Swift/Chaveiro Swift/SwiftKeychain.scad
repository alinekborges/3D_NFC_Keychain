include <BOSL2/std.scad>;

WIDTH = 30; // [20:1:50]
HEIGHT = 30; // [20:1:50]

Shape = "default.svg";
Thickness = 4;
Target_Size_Direction = "WIDTH"; // [WIDTH, HEIGHT]
$fn=100;

Weight_Size = 16; 
Weight_Thickness = 4.2;
Sticker_Diameter = 26;


color("orange")
//back_half()
body();


// color("orange")
// linear_extrude(1)
// Design(Shape, size=design_size);

color("white")
up(Thickness)
linear_extrude(1)
bird();


path = rect([WIDTH, HEIGHT], rounding=5);
offset_path = offset(path, r=-0.5);
color("white")
up(Thickness)
linear_extrude(1)
stroke(offset_path, width=1, closed=true);

module body() {
    difference() {
        linear_extrude(Thickness)
        rect([WIDTH, HEIGHT], rounding=5);

        // up(0.2+1.2)
        // linear_extrude(0.6)
        // circle(d=Sticker_Diameter);
    }

    linear_extrude(2)
    left(WIDTH/2-1.5)
    back(HEIGHT/2-1.5)
    ring(r=1.8, ring_width=1.4);
    
}

module bird() {
    Design(Shape, size=design_size);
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


