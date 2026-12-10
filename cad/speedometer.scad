$fn=100;

module gauge()
{
    difference()
    {
        cylinder(h = 2, r = 60);
        translate([-100,-1027,-1])
        {
            cube([1000,1000,1000]);
        }
    }
    linear_extrude(2)
    {
        polygon([[-65,-27],[-60,0],[-50,-27]]);
    }
    //left post
    difference()
    {
        union()
        {
            translate([-58,0,0])
            {
                cube([58,39,2]);
            }
            translate([-54,35,-4])
            {
                cylinder(h=6, d=8);
            }
        }
        translate([-54,35,-8])
        {
            cylinder(h=12,d=3.3);
        }
    }
    //right post
    difference()
    {
        union()
        {
            translate([0,0,0])
            {
                cube([50,50,2]);
            }
            translate([45.25,45.5,-4])
            {
                cylinder(h=6,d=8);
            }
            
            translate([45.75,45.5,-4])
            {
                cylinder(h=6,d=8);
            }
        }
        translate([45.25,45.5,-8])
        {
            cylinder(h=12,d=3.3);
        }
        translate([45.75,45.5,-8])
        {
            cylinder(h=12,d=3.3);
        }
    }
}

module cyd_frame()
{
    translate([0,0,2-(4.2/2)])
    {
        #cube([85,54,4.2],center=true);
    }
}

module stabilizer()
{
    translate([-25,-27,-34.5])
    {
        cube([50, 2, 34.5]);
    }
    translate([0,-27,-37.5])
    {
        cube([25, 2, 3]);
    }
}

module cyd()
{
    union()
    {
        translate([0,0,0])
        {
            cube([70.5,50,20],center=true);
        }
        translate([-77.5/2,-42/2,-9])
        {
            cylinder(h=20,d=3.2);
        }
        
        translate([-77.5/2,42/2,-9])
        {
            cylinder(h=20,d=3.2);
        }
        translate([77.5/2,-42/2,-9])
        {
            cylinder(h=20,d=3.2);
        }
        
        translate([77.5/2,42/2,-9])
        {
            cylinder(h=20,d=3.2);
        }
    }
}

scale([0.08467400508,0.08467400508,0.08467400508])
{
    translate([0,0,-5])
    {
        rotate([0,0,0])
        {
            //#surface("speedo_bw.png", center = true, invert = false);
        }
    }
}

difference()
{
    union()
    {
        gauge();
        translate([0,5,0])
        {
            cyd_frame();
        }
        stabilizer();
    }
    translate([0,5,0])
    {
        cyd();
    }
}