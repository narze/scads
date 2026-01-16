use <LEGO.scad>;
include <BOSL2/std.scad>
include <BOSL2/threading.scad>

$fn=64;

// 4x2 Main
union() {
difference() {
    union() {
        block(
            width=2,
            length=4,
            type="round",
            round_radius=0.1,
            height=1/3,
            scale=5,
            stud_matrix_string="-"
        );
            // Fill the existing hole with a cylinder

         cylinder(h=11, r=16.25, center=false);


         translate([40, 0, 0])
                difference() {
                cylinder(h=11, r=16.25, center=false);
                translate([0, 0, 0])
                cylinder(h=11, r=12, center=false);

                }


         translate([-40, 0, 0])
                difference() {
                cylinder(h=11, r=16.25, center=false);
                translate([0, 0, 0])
                cylinder(h=11, r=12, center=false);

                }
    }

    union() {
    // Create threaded hole using BOSL2
      translate([0, 0, 3])
        threaded_rod(
            d=24,           // Outer diameter (matches your 24mm hole)
            l=99,           // Length of thread
            pitch=3,        // Thread spacing (3mm is common for larger screws)
            internal=true,  // IMPORTANT: Makes it a mask for internal threads
            //$fn=64         // Smooth threads
            bevel=true,
            anchor=[0,0,-1]

        );
        //Counter sink hole 3mm
       cylinder(h=3, r=14, center=false);
    }
}
color("Red")
translate([0, 0, 16])
block(
    width=2,
    length=4,
    height=2/3,
    type="round",
    round_radius=0.1,
    scale=5,
    block_bottom_type="open",
    stud_type="closed",
    with_posts=false,
    include_wall_splines=false,
    stud_rescale=1.01,
    stud_top_roundness=0.5
);
}

// 4x2 Top
color("Green")
translate([0, 100, 16])
rotate([180,0,0])
block(
    width=2,
    length=4,
    height=1/3,
    type="round",
    round_radius=0.1,
    scale=5,
    stud_matrix_string="-"
);

// 2x2 Main
translate([-140,0,0])
union() {
union() {
difference() {
    union() {
        block(
            width=2,
            length=2,
            type="round",
            round_radius=0.1,
            height=1/3,
            scale=5,
            stud_matrix_string="-"
        );
            // Fill the existing hole with a cylinder

         cylinder(h=11, r=16.25, center=false);


//         translate([40, 0, 0])
//                difference() {
//                cylinder(h=11, r=16.25, center=false);
//                translate([0, 0, 0])
//                cylinder(h=11, r=12, center=false);
//
//                }
//
//
//         translate([-40, 0, 0])
//                difference() {
//                cylinder(h=11, r=16.25, center=false);
//                translate([0, 0, 0])
//                cylinder(h=11, r=12, center=false);
//
//                }
    }

    union() {
    // Create threaded hole using BOSL2
      translate([0, 0, 3])
        threaded_rod(
            d=24,           // Outer diameter (matches your 24mm hole)
            l=99,           // Length of thread
            pitch=3,        // Thread spacing (3mm is common for larger screws)
            internal=true,  // IMPORTANT: Makes it a mask for internal threads
            //$fn=64         // Smooth threads
            bevel=true,
            anchor=[0,0,-1]

        );
        //Counter sink hole 3mm
       cylinder(h=3, r=14, center=false);
    }
}
color("Red")
translate([0, 0, 16])
block(
    width=2,
    length=2,
    height=2/3,
    type="round",
    round_radius=0.1,
    scale=5,
    block_bottom_type="open",
    stud_type="closed",
    with_posts=false,
    include_wall_splines=false,
    stud_rescale=1.01,
    stud_top_roundness=0.5
);
}


// 2x2 Top
color("Green")
translate([0, 100, 16])
rotate([180,0,0])
block(
    width=2,
    length=2,
    height=1/3,
    type="round",
    round_radius=0.1,
    scale=5,
    stud_matrix_string="-"
);
}


// 6x2 Main
translate([-320,0,0])
union() {
union() {
difference() {
    union() {
        block(
            width=2,
            length=6,
            type="round",
            round_radius=0.1,
            height=1/3,
            scale=5,
            stud_matrix_string="-"
        );
            // Fill the existing hole with a cylinder

         cylinder(h=11, r=16.25, center=false);


         translate([40, 0, 0])
                difference() {
                cylinder(h=11, r=16.25, center=false);
                translate([0, 0, 0])
                cylinder(h=11, r=12, center=false);

                }


         translate([-40, 0, 0])
                difference() {
                cylinder(h=11, r=16.25, center=false);
                translate([0, 0, 0])
                cylinder(h=11, r=12, center=false);

                }



         translate([80, 0, 0])
                difference() {
                cylinder(h=11, r=16.25, center=false);
                translate([0, 0, 0])
                cylinder(h=11, r=12, center=false);

                }


         translate([-80, 0, 0])
                difference() {
                cylinder(h=11, r=16.25, center=false);
                translate([0, 0, 0])
                cylinder(h=11, r=12, center=false);

                }
    }

    union() {
    // Create threaded hole using BOSL2
      translate([0, 0, 3])
        threaded_rod(
            d=24,           // Outer diameter (matches your 24mm hole)
            l=99,           // Length of thread
            pitch=3,        // Thread spacing (3mm is common for larger screws)
            internal=true,  // IMPORTANT: Makes it a mask for internal threads
            //$fn=64         // Smooth threads
            bevel=true,
            anchor=[0,0,-1]

        );
        //Counter sink hole 3mm
       cylinder(h=3, r=14, center=false);
    }
}
color("Red")
translate([0, 0, 16])
block(
    width=2,
    length=6,
    height=2/3,
    type="round",
    round_radius=0.1,
    scale=5,
    block_bottom_type="open",
    stud_type="closed",
    with_posts=false,
    include_wall_splines=false,
    stud_rescale=1.01,
    stud_top_roundness=0.5
);
}


// 6x2 Top
color("Green")
translate([0, 100, 16])
rotate([180,0,0])
block(
    width=2,
    length=6,
    height=1/3,
    type="round",
    round_radius=0.1,
    scale=5,
    stud_matrix_string="-"
);
}

// Screw with coin slot
color("Silver")
translate([0, -60, 0])
difference() {
    union() {
        // Threaded shaft
        translate([0, 0, 2.5])
        threaded_rod(
            d=23,           // Smaller than the hole for tolerance
            l=20,           // Length of threaded part
            pitch=3,        // Same pitch as the hole
            internal=false, // External threads
            bevel1="reverse",
            bevel2=true,
            anchor=[0,0,-1]
        );

        // Screw head
        translate([0, 0, 0])
            cylinder(h=2.5, d=27, $fn=64);  // Larger head for gripping
    }

    // Coin slot
    translate([0, 0, 0])
        cube([30, 2.5, 2*2], center=true);  // Slot for coin to turn
}


// Build the funnel
// Funnel adapter for LEGO block
larger_OD = 80;        // Wide opening at top (80mm diameter)
larger_length = 10;    // Short rim at top
smaller_OD = 19.5;       // Spout diameter (fits in 20mm hole)
smaller_length = 15;   // Length of spout going into hole
transition_length = 50; // Height of funnel cone
thickness = 1.5;         // Wall thickness

epsilon=0.01;

module larger_segment() {
    linear_extrude(height=larger_length)
        difference() {
            circle(d=larger_OD);
            circle(d=larger_OD-thickness*2);
        }
}

module transition_segment() {
    difference(){
        linear_extrude(height=transition_length, scale=smaller_OD/larger_OD)
            circle(d=larger_OD);
        translate([0, 0, -epsilon])
            linear_extrude(height=transition_length+epsilon*2,
                    scale=(smaller_OD-thickness*2)/(larger_OD-thickness*2))
                circle(d=larger_OD-thickness*2);
    }
}

module smaller_segment() {
    linear_extrude(height=smaller_length)
        difference() {
            circle(d=smaller_OD);
            circle(d=smaller_OD-thickness*2);
        }
}

// Build the funnel - positioned to sit on top of block
color("White")
translate([140, 0, 0]) {
    smaller_segment();  // Spout at bottom
    translate([0, 0, smaller_length])
    rotate([180, 0, 0])  // Flip just the cone
            translate([0, 0, -transition_length])  // Adjust position after flip
        transition_segment();   // Cone
    translate([0, 0, smaller_length + transition_length])
        larger_segment();   // Top rim
}
