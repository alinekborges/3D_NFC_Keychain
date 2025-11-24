include <BOSL2/std.scad>; 

Largura = 60;
Altura = 30;
Espessura = 3;

/* [Hidden] */
$fn=100;



difference() {
    linear_extrude(Espessura)
    keyhole(l=30, r1=10, r2=30);


    linear_extrude(20)
    circle(d=10);
}







