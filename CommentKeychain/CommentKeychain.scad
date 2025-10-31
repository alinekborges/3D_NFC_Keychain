include <BOSL2/std.scad>
include <BOSL2/beziers.scad>

/* [License Plate] */ 
// Separate by commas if you want to make multiple plaques
Comment = "/* Programming Art */";

// Translucent Blue - Set to true if you want the blue band to be go through the white band
Translucent_Blue = true;

/* [Font] */
Font = "Menlo";

Font_Size = 2.8;

Base_Color = "#000000"; // color

Text_Color = "#98FF98"; // color

Text_thickness = 0.6;

Border_thickness = 0.8;

thickness = 3;

padding_horizontal = 3;
padding_vertical = 6;

$fn=100;

line_thickness = 0.6;


color(Base_Color)
base();

color(Text_Color)
foreground();

module base() {
    metrics = textmetrics(text=Comment, size=Font_Size, font=Font);
    width = metrics.size.x + padding_horizontal;
    height = metrics.size.y + padding_vertical;
    keychain_base(width, height);
}

module foreground() {
    metrics = textmetrics(text=Comment, size=Font_Size, font=Font);
    width = metrics.size.x + padding_horizontal;
    height = metrics.size.y + padding_vertical;
    keychain_text(Comment, width, height);
}

module keychain_base(width, height) {
    base_band(width, height);
}

module keychain_text(comment, width, height) {
    up(thickness)
    linear_extrude(Text_thickness)
    text(comment, size=Font_Size, font=Font, halign="center", valign="center");

    path = rect([width, height], rounding=2, anchor=CENTER);
    inset_path = offset(path, r=-line_thickness/2);
    up(thickness)
    linear_extrude(Border_thickness)
    stroke(inset_path, width=line_thickness, closed=true);
}

module base_band(width, height) {
    cuboid([width, height, thickness], rounding=2, edges="Z", anchor=CENTER+BOTTOM);

    linear_extrude(thickness)
    left(width/2-0.6)
    ring(r=1.8, ring_width=1.4);
}