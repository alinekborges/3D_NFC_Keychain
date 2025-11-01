include <BOSL2/std.scad>;


module body() {
    attachable() {
        linear_extrude(20)
        rect([50,50], rounding=5);

        children();
    }
}

path = rect([50,50], rounding=5);

//body()
//cuboid([50,50,40], rounding=5, anchor=CENTER)
//body()
body()

attach(LEFT+TOP)
color("lightblue")
linear_extrude(40)
rect([50,50], rounding=5, anchor=CENTER);