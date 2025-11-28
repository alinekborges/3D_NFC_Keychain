include <BOSL2/std.scad>;
include <BOSL2/beziers.scad>;

/* [Keychain] */
// Width of the keychain
Width = 30; // [20:1:50]
// Height of the keychain
Height = 30; // [20:1:50]
// Thickness of the keychain
Thickness = 4;  
// SVG file for the design
SVG_File = "default.svg";
// Shape of the keychain
Shape = "Square"; // [Circle, Square, Heart, Hexagon, Star, 12-side]
// Rounding of the corners of the keychain
Rounding = 5;

/* [Ring Hole] */

Ring_Position_X = 13.4;
Ring_Position_y = 13.4;
Ring_Thickness = 2;
Ring_Radius = 1.8;

/* [Border] */
// Add a border around the keychain, great for epoxy casting
Has_Border = true; // [true, false]
// Width of the border around the keychain
Border_Stroke_Thickness = 1; // [0:0.1:4]
// Thickness of the border above the keychain
Border_Thickness = 0.8; // [0:0.1:4]

/* [SVG Design] */
Design_Size = 18;
// Thickness of the design above the keychain
Design_Thickness = 1; // [0:0.2:2]
// Direction of the design size
Target_Size_Direction = "WIDTH"; // [WIDTH, HEIGHT]
// Make the lines of the design thicker (+) or thinner (-) on the keychain
SVG_Thickness = 0; // [-0.5:0.05:0.5]

/* [Bottom] */
// Put a indicator on the bottom of the keychain
NFC_Indicator_Bottom = true;
// Custom SVG for the bottom of the keychain
Bottom_SVG_File = "default.svg";
// Bottom design size
Bottom_Design_Size = 22;
// Rotation of the bottom SVG
Bottom_SVG_Rotation = 0; // [0:360]

/* [NFC Sticker] */
// Put a hole for the NFC tag inside the keychain
NFC_Tag = true; // [true, false]
// Diameter of the NFC tag
NFC_Tag_Diameter = 25;
// Thickness of the NFC tag
NFC_Thickness = 0.6;

/* [Colors] */
Base_Color = "#FFA500"; // color
Border_Color = "#FFFFFF"; // color
Design_Color = "#FFFFFF"; // color
NFC_Indicator_Color = "#FFFFFF"; // color

/* [Hidden] */
$fn=100;
path = get_shape_path(Shape, Width, Height, Rounding);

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

if (Bottom_SVG_File != "default.svg") {
	color(NFC_Indicator_Color)
    down(0.001)
    zrot(Bottom_SVG_Rotation)
    linear_extrude(0.2)
	xflip()
    Design(Bottom_SVG_File, size=Bottom_Design_Size);
} else if (NFC_Indicator_Bottom) {
	down(0.002)
	xflip()
	color(NFC_Indicator_Color)
	linear_extrude(0.05)
	nfc_indicator();
}

module border() {
    offset_path = offset(path, r=-Border_Stroke_Thickness/2);
    up(Thickness)
    linear_extrude(Border_Thickness)
    stroke(offset_path, width=Border_Stroke_Thickness, closed=true);
}

module body() {

    main_body();

	difference() {
		right(Ring_Position_X)
		back(Ring_Position_y)
		linear_extrude(Ring_Thickness)
		ring(r=Ring_Radius, ring_width=1.4);
		
		main_body();
	}
    
}

module main_body() {
    difference() {
        linear_extrude(Thickness)
        polygon(path);

        if (NFC_Tag) {
            up(Thickness/4+0.4)
            linear_extrude(NFC_Thickness)
            circle(d=NFC_Tag_Diameter+1);
        }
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

module svg_design() {
	offset(delta=SVG_Thickness)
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

// Returns a 2D path (list of points) for the given shape
function get_shape_path(shape, width, height, rounding=0) =
	shape == "Square" ? rect([width, height], rounding=rounding) :
	shape == "Circle" ? regular_ngon(n=100, id=min(width, height)) :
	shape == "Heart" ? heart_path_scaled(width, height) :
	shape == "Hexagon" ? hexagon(id=min(width, height)) :
	shape == "12-side" ? regular_ngon(n=12, id=min(width, height), rounding=4) :
	shape == "Star" ? star(n=5, r=min(width, height)/2, ir=min(width, height)/4) :
	rect([width, height], rounding=rounding);

// Scales a 2D path by sx, sy
function scale_path2d(path, sx, sy) = [for (p = path) [p[0]*sx, p[1]*sy]];

// Heart path sourced from HeartToothpickBowl (bezier-based), scaled to width/height
function heart_path_scaled(width, height) =
	let(
		base = heart_base_path(),
		min_x = min([for (p = base) p[0]]),
		max_x = max([for (p = base) p[0]]),
		min_y = min([for (p = base) p[1]]),
		max_y = max([for (p = base) p[1]]),
		w0 = max_x - min_x,
		h0 = max_y - min_y,
		sx = width / w0,
		sy = height / h0
	) scale_path2d(base, sx, sy);

// Base heart path using the same control points as HeartToothpickBowl
function heart_base_path(splinesteps = 64) =
	let(
		top_point = 50,
		bottom_point = -50,
		control_point_y = 80,
		control_point_x = 40,
		control_point_2 = 150,
		control_point_3 = 30,
		bez = flatten([
			bez_begin([0, top_point], control_point_x, control_point_y),
			bez_joint([0, bottom_point], control_point_3, control_point_2, control_point_2, control_point_2),
			bez_end([0, top_point], top_point - bottom_point + control_point_x, control_point_y)
		])
	) bezpath_curve(bez, splinesteps = splinesteps);

// Bounding box of a 2D path: [[min_x,min_y],[max_x,max_y]]
function path_bbox(p) = [
	[min([for (pt = p) pt[0]]), min([for (pt = p) pt[1]])],
	[max([for (pt = p) pt[0]]), max([for (pt = p) pt[1]])]
];