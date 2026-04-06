$fn = 96;

module motor(side_y) {
    color([0.73, 0.76, 0.79])
    translate([-32, side_y, 14])
    cube([70, 23, 18], center = true);
}

module ir_sensor(side_y) {
    color([1.0, 0.0, 0.0, 0.8]) // red for visibility
    translate([68, side_y, 5])
    cube([12, 22, 10], center = true);
}

module board(position, size, tint) {
    color(tint)
    translate(position)
    cube(size, center = true);
}

color([0.86, 0.88, 0.90])
import("../exports/sumobot_chassis.stl", convexity = 10);

motor(40.5);
motor(-40.5);

ir_sensor(55);
ir_sensor(-55);

board([-45, 0, 15], [70, 40, 20], [0.92, 0.55, 0.18, 0.75]); // Battery
board([32, 45, 12.5], [55, 28, 15], [0.14, 0.58, 0.23, 0.92]); // ESP32
board([32, -45, 12.5], [45, 22, 15], [0.16, 0.48, 0.84, 0.92]); // Buck
board([50, 0, 6.5], [75, 13, 2.5], [0.08, 0.08, 0.08, 0.95]); // Ballast area
board([28, 0, 12], [25, 13, 8], [0.72, 0.18, 0.18, 0.92]); // Ballast area
