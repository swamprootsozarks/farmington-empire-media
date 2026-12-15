// Farmington Empire visor v1 - parametric, mm. Print PETG/ASA, 0.2 layer, 4 walls.
// Owned: LilyGO T-Beam (100x33x20) in right temple pod, T-Deck talks LoRa/BLE.
// Buy: Waveshare ESP32-S3-Touch-AMOLED-1.43 (D46), ESP32-C5-DevKitC-1 (53.6x25.4),
//      Waveshare 2.9in e-Paper Module B/W (89.5x38), 915MHz SMA whip, 40mm lens.
$fn=72;
head_circ=580;          // adjust 520-640 via strap, frame fixed
strap_w=25; slot_w=27; slot_t=4;
amoled_d=46; bezel_od=54; bezel_id=47; bezel_depth=10;
eye_relief=58;          // lens/display ~58mm from eye, glance-down monocle
hinge_pin=3.2;          // M3 screw/pin
part="all";             // brow|bezel|hinge_arm|tbeam_pod|c5_pod|epaper_frame|rear_pod|slider|camera_mount|bone_pad

module box_at(x,y,z,sx,sy,sz){translate([x,y,z])cube([sx,sy,sz],center=true);}
module slot_cut(x,y,z){box_at(x,y,z,slot_w,slot_t,10);} // through strap tab (rotate part as needed)

module brow(){
  // curved brow bar: arc radius 98, 170 wide, 28 tall, 4 thick, strap tabs both ends
  difference(){
    union(){
      for(a=[-50:5:50]) rotate([0,0,a]) translate([0,98,0]) cube([16,4,28],center=true);
      for(s=[-1,1]) translate([s*82,-8,0]) rotate([0,0,s*-38]) cube([34,5,30],center=true);
      // e-paper front mount bosses (89.5x38 module, window in epaper_frame)
      for(x=[-40,40]) translate([x,101,0]) cube([8,6,34],center=true);
      // hinge knuckles center-left for AMOLED arm, M3 pin horizontal
      for(z=[-10,0,10]) translate([-34,100,z]) rotate([0,90,0]) cylinder(h=8,d=10,center=true);
    }
    for(s=[-1,1]) for(dy=[-6,6]) translate([s*86,-10+dy,0]) rotate([0,0,s*-38]) cube([slot_w,slot_t,34],center=true);
    translate([-34,100,0]) rotate([0,90,0]) cylinder(h=40,d=hinge_pin,center=true);
    // detent notches 0/45/90 deg are in hinge_arm; foam channel inside
    for(a=[-45:5:45]) rotate([0,0,a]) translate([0,95.5,0]) cube([16,2,20],center=true);
  }
}
module bezel(){
  difference(){
    cylinder(h=bezel_depth,d=bezel_od,center=true);
    cylinder(h=bezel_depth+2,d=bezel_id,center=true);          // AMOLED D46 slip fit
    translate([0,0,bezel_depth/2-1]) cylinder(h=3,d=38,center=true); // view window D38
  }
  // eye cup lip + lens ring seat (40mm acrylic lens, focal slide in arm slots)
  difference(){translate([0,0,-8])cylinder(h=6,d=52,center=true);
               translate([0,0,-8])cylinder(h=8,d=44,center=true);}
  for(a=[45,135,225,315]) rotate([0,0,a]) translate([24,0,0]) cube([6,6,8],center=true); // M2 ears
}
module hinge_arm(){
  // arm from brow hinge down/forward to bezel; flip 0=up stowed, 100deg=down over eye
  difference(){
    union(){
      for(z=[-5,5]) translate([0,0,z]) rotate([0,90,0]) cylinder(h=7,d=10,center=true);
      translate([0,26,0]) cube([10,52,16],center=true);
      translate([0,54,0]) rotate([90,0,0]) cylinder(h=8,d=18,center=true); // bezel boss
    }
    rotate([0,90,0]) cylinder(h=30,d=hinge_pin,center=true);
    translate([0,26,0]) cube([4,36,18],center=true); // eye-relief slide slot 36 long
    for(a=[0,45,90]) rotate([a,0,0]) translate([0,7,0]) cube([12,3,3],center=true); // detents
  }
}
module pod(sx,sy,sz,wall=2.4){ // open-top box, print lid separately (flat plate sx x sy x 2)
  difference(){cube([sx,sy,sz],center=true);
    translate([0,0,wall])cube([sx-2*wall,sy-2*wall,sz],center=true);}
}
module tbeam_pod(){ // cavity 103x36x20 for T-Beam 100x33x20 + 18650 holder
  difference(){pod(108,41,25);
    translate([54,0,4])rotate([0,90,0])cylinder(h=8,d=6.5,center=true); // SMA bulkhead
    translate([-54,0,-4])cube([8,14,7],center=true);                    // USB-C slot
    for(x=[-40,-20,0,20,40]) translate([x,20,6])cube([10,4,3],center=true); // vents
    for(dy=[-10,10]) translate([-30,dy,-12])cube([slot_w,slot_t,6],center=true); // strap slots base
  }
}
module c5_pod(){ // cavity 57x29x13 for ESP32-C5-DevKitC-1 53.6x25.4, antenna end keep-out: plastic only
  difference(){pod(62,34,18);
    translate([-31,0,-3])cube([8,16,7],center=true); // dual USB-C end
    for(x=[-20,0,20]) translate([x,17,4])cube([10,4,3],center=true);
    for(dy=[-8,8]) translate([14,dy,-9])cube([slot_w,slot_t,6],center=true);
  }
}
module epaper_frame(){ // Waveshare 2.9 B/W 89.5x38, active 66.89x29.05, outward avatar/status
  difference(){cube([96,8,45],center=true);
    translate([0,1,0])cube([90.5,7,39],center=true);   // module cavity
    translate([0,4,0])cube([68,4,30],center=true);     // window
    translate([44,0,-14])cube([10,9,8],center=true);   // cable exit
  }
}
module rear_pod(){ // HYBRID v2: Pi Zero 2W upper shelf 70x36, 4x18650 vertical 2x2 lower, divider+vents, strap slots
  difference(){pod(104,42,88);
    for(s=[-1,1]) translate([s*36,0,-44])cube([slot_w,slot_t,8],center=true);
    translate([0,21,28])cube([16,4,8],center=true); // USB-C charge rear
    for(x=[-36,-18,0,18,36]) translate([x,0,44])cube([8,24,6],center=true); // top vents
  }
  translate([0,0,18])cube([96,34,2.4],center=true); // divider shelf Pi above cells
}
module slider(){ // adjustable strap slider/buckle, 25mm webbing, head 520-640
  difference(){cube([64,36,6],center=true);
    for(x=[-18,18]) translate([x,0,0])cube([slot_w,slot_t+22,8],center=true);
    cube([8,26,8],center=true);
  }
}

module camera_mount(){ // Pi Camera Module 3 Wide 25x24 board, center brow, down tilt, LED hole
  difference(){cube([34,10,34],center=true);
    translate([0,2,0])cube([26,8,26],center=true);
    translate([0,5,0])rotate([90,0,0])cylinder(h=6,d=14,center=true);
    translate([12,5,12])rotate([90,0,0])cylinder(h=6,d=3,center=true);
    translate([0,-5,-18])cube([16,4,8],center=true);} // CSI cable exit
}
module bone_pad(){ // bone transducer cup D30, temple arm spring mount, print 2 mirror
  difference(){cylinder(h=10,d=36,center=true);
    translate([0,0,2])cylinder(h=8,d=30,center=true);
    translate([0,0,-5])cube([27,4,4],center=true);} // strap slot
  translate([24,0,0])cube([18,8,6],center=true); // arm tab
}
if(part=="brow")brow(); else if(part=="bezel")bezel();
else if(part=="hinge_arm")hinge_arm(); else if(part=="tbeam_pod")tbeam_pod();
else if(part=="c5_pod")c5_pod(); else if(part=="epaper_frame")epaper_frame();
else if(part=="rear_pod")rear_pod(); else if(part=="slider")slider();
else if(part=="camera_mount")camera_mount(); else if(part=="bone_pad")bone_pad();
else { brow(); translate([0,150,0])bezel(); translate([-80,150,0])hinge_arm();
  translate([0,-90,0])tbeam_pod(); translate([0,-150,0])c5_pod();
  translate([130,40,0])epaper_frame(); translate([130,-60,0])rear_pod();
  translate([-130,-60,0])slider(); translate([130,110,0])camera_mount(); translate([-130,110,0])bone_pad(); }
