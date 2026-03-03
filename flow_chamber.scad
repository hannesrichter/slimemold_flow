CHAMBER_WIDTH = 100;
CHAMBER_LENGTH = 200;
CHAMBER_HEIGHT = 7;
WALL_THICKNESS = 5;

BRIDGE_WIDTH = 20;
BRIDGE_LENGTH = 50;
BRIDGE_HEIGHT = 7;


bridge_radius = BRIDGE_HEIGHT / 2 + (BRIDGE_LENGTH * BRIDGE_LENGTH / (8*BRIDGE_HEIGHT));


module bridge() {
    difference(){
        // make a circle segment for the bridge
        translate([0, 0, -bridge_radius+BRIDGE_HEIGHT]) {
            rotate([90, 0, 0]) {
                cylinder(h=BRIDGE_WIDTH, r=bridge_radius, center=true, $fa=1);
            }
        }
        translate([ 0, 0, -bridge_radius]) {
            cube([bridge_radius * 2.1, BRIDGE_WIDTH*1.1, bridge_radius * 2], center=true);
        }
        translate([0, 0, -bridge_radius+BRIDGE_HEIGHT])
        rotate([90,0,0])
        rotate_extrude(angle=360, $fa=1)
        translate([bridge_radius, 0])
        square([WALL_THICKNESS, BRIDGE_WIDTH - 2*WALL_THICKNESS], center=true);  
    }

    
}

bridge();