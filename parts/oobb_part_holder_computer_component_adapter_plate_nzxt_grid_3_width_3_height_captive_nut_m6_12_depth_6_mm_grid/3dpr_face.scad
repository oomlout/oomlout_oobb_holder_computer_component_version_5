$fn = 50;

use <../scad_reference/oobb_rounded_rectangle_edges.scad>;

difference() {
	union() {
		translate(v = [0, 0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						oobb_rounded_rectangle_edges(radius = 5, radius_bottom = 0, radius_top = 1.5, size = [44, 44, 3.0]);
					}
					union();
				}
			}
		}
	}
	union() {
		translate(v = [-15.0, -15.0, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.0);
						}
						translate(v = [0, 0, -2.5]) {
							cylinder(h = 2.5, r1 = 2.25, r2 = 4.7);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.25);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.0);
						}
					}
					union();
				}
			}
		}
		translate(v = [-15.0, 15.0, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.0);
						}
						translate(v = [0, 0, -2.5]) {
							cylinder(h = 2.5, r1 = 2.25, r2 = 4.7);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.25);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.0);
						}
					}
					union();
				}
			}
		}
		translate(v = [15.0, -15.0, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.0);
						}
						translate(v = [0, 0, -2.5]) {
							cylinder(h = 2.5, r1 = 2.25, r2 = 4.7);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.25);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.0);
						}
					}
					union();
				}
			}
		}
		translate(v = [15.0, 15.0, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.0);
						}
						translate(v = [0, 0, -2.5]) {
							cylinder(h = 2.5, r1 = 2.25, r2 = 4.7);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.25);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.0);
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, -7.5, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, 7.5, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, -7.5, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, 7.5, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [-15.0, 0.0, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [0.0, -15.0, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [0.0, 0.0, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [0.0, 15.0, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [15.0, 0.0, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
	}
}
