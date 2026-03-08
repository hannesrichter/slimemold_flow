CHAMBER_WIDTH = 20;
CHAMBER_LENGTH = 45;
CHAMBER_HEIGHT = 3;
WALL_THICKNESS = 1.2;

BRIDGE_WIDTH = 10;
BRIDGE_LENGTH = 15;
BRIDGE_HEIGHT = 2.5;


module bridge(bh=BRIDGE_HEIGHT, bl=BRIDGE_LENGTH, bw=BRIDGE_WIDTH, wt=WALL_THICKNESS, cw=CHAMBER_WIDTH, ch=CHAMBER_HEIGHT) {
    bridge_radius = bh / 2 + (bl * bl / (8*bh));
    difference(){
        // make a circle segment for the bridge
        translate([0, 0, -bridge_radius+bh]) {
            rotate([90, 0, 0]) {
                cylinder(h=bw, r=bridge_radius, center=true, $fa=1);
            }
        }
        translate([ 0, 0, -bridge_radius]) {
            cube([bridge_radius * 2.1, bw*1.1, bridge_radius * 2], center=true);
        }
        translate([0, 0, -bridge_radius+bh])
        rotate([90,0,0])
        rotate_extrude(angle=360, $fa=1)
        translate([bridge_radius, 0])
        square([wt, (bw - 2*wt)], center=true);
        
    }
    intersection(){
        for (j=[-1,1]){
            for (i = [-1:1]){
                translate([i*bl/3, j*((cw-bw)/4+bw/2), bh/2])
                cube([wt, (cw-bw)/2 +1, bh], center=true);
            }
        }
        translate([0, 0, -bridge_radius+bh]) {
            rotate([90, 0, 0]) {
                cylinder(h=cw+1, r=bridge_radius, center=true, $fa=1);
            }
        }
    }
    
}

module base_body(cw=CHAMBER_WIDTH, cl=CHAMBER_LENGTH, ch=CHAMBER_HEIGHT, wt=WALL_THICKNESS) {
    translate([0,0, ch/2])
    difference(){
        cube([cw + 2*wt, cl + 2*wt, ch], center=true);
        cube([cw , cl, ch +2], center=true);
    }
}

union(){
    base_body();
    rotate([0, 0, 90])
    bridge();
}