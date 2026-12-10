$fn = 50;

difference() {
	union() {
		hull() {
			translate(v = [-60.0, 67.5, 0]) {
				cylinder(h = 3.0, r = 7);
			}
			translate(v = [60.0, 67.5, 0]) {
				cylinder(h = 3.0, r = 7);
			}
			translate(v = [-60.0, -67.5, 0]) {
				cylinder(h = 3.0, r = 7);
			}
			translate(v = [60.0, -67.5, 0]) {
				cylinder(h = 3.0, r = 7);
			}
		}
		translate(v = [-60.0, 0, 0]) {
			hull() {
				translate(v = [0.0, 67.5, 0]) {
					cylinder(h = 40.11, r = 7);
				}
				translate(v = [0.0, 67.5, 0]) {
					cylinder(h = 40.11, r = 7);
				}
				translate(v = [0.0, -67.5, 0]) {
					cylinder(h = 40.11, r = 7);
				}
				translate(v = [0.0, -67.5, 0]) {
					cylinder(h = 40.11, r = 7);
				}
			}
		}
		translate(v = [-60.2, -74.5, 3.0]) {
			cube(size = [8.275000000000002, 149, 37.11]);
		}
		translate(v = [60.0, 0, 0]) {
			hull() {
				translate(v = [0.0, 67.5, 0]) {
					cylinder(h = 40.11, r = 7);
				}
				translate(v = [0.0, 67.5, 0]) {
					cylinder(h = 40.11, r = 7);
				}
				translate(v = [0.0, -67.5, 0]) {
					cylinder(h = 40.11, r = 7);
				}
				translate(v = [0.0, -67.5, 0]) {
					cylinder(h = 40.11, r = 7);
				}
			}
		}
		translate(v = [51.925, -74.5, 3.0]) {
			cube(size = [8.275000000000002, 149, 37.11]);
		}
		translate(v = [-47.625, -32.22, 3.0]) {
			cylinder(h = 1.0, r = 4.5);
		}
		translate(v = [-47.625, 12.230000000000004, 3.0]) {
			cylinder(h = 1.0, r = 4.5);
		}
		translate(v = [47.625, -32.22, 3.0]) {
			cylinder(h = 1.0, r = 4.5);
		}
		translate(v = [47.625, 12.230000000000004, 3.0]) {
			cylinder(h = 1.0, r = 4.5);
		}
	}
	union() {
		translate(v = [-60.0, -67.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [-60.0, -52.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [-60.0, -37.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [-60.0, -22.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [-60.0, -7.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [-60.0, 7.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [-60.0, 22.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [-60.0, 37.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [-60.0, 52.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [-60.0, 67.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [-60.0, -60.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.5);
			}
		}
		translate(v = [-60.0, -45.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.5);
			}
		}
		translate(v = [-60.0, -30.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.5);
			}
		}
		translate(v = [-60.0, -15.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.5);
			}
		}
		translate(v = [-60.0, 0.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.5);
			}
		}
		translate(v = [-60.0, 15.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.5);
			}
		}
		translate(v = [-60.0, 30.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.5);
			}
		}
		translate(v = [-60.0, 45.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.5);
			}
		}
		translate(v = [-60.0, 60.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.5);
			}
		}
		translate(v = [60.0, -67.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [60.0, -52.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [60.0, -37.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [60.0, -22.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [60.0, -7.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [60.0, 7.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [60.0, 22.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [60.0, 37.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [60.0, 52.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [60.0, 67.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [60.0, -60.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.5);
			}
		}
		translate(v = [60.0, -45.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.5);
			}
		}
		translate(v = [60.0, -30.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.5);
			}
		}
		translate(v = [60.0, -15.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.5);
			}
		}
		translate(v = [60.0, 0.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.5);
			}
		}
		translate(v = [60.0, 15.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.5);
			}
		}
		translate(v = [60.0, 30.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.5);
			}
		}
		translate(v = [60.0, 45.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.5);
			}
		}
		translate(v = [60.0, 60.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.5);
			}
		}
		translate(v = [-38.8, -55.5, -0.1]) {
			cube(size = [77.6, 111.0, 3.2]);
		}
		translate(v = [-47.625, -32.22, -0.1]) {
			cylinder(h = 4.2, r = 1.7525);
		}
		translate(v = [-47.625, -32.22, 0]) {
			cylinder(h = 1.808954320355038, r1 = 3.325, r2 = 1.7525);
		}
		translate(v = [-47.625, 12.230000000000004, -0.1]) {
			cylinder(h = 4.2, r = 1.7525);
		}
		translate(v = [-47.625, 12.230000000000004, 0]) {
			cylinder(h = 1.808954320355038, r1 = 3.325, r2 = 1.7525);
		}
		translate(v = [47.625, -32.22, -0.1]) {
			cylinder(h = 4.2, r = 1.7525);
		}
		translate(v = [47.625, -32.22, 0]) {
			cylinder(h = 1.808954320355038, r1 = 3.325, r2 = 1.7525);
		}
		translate(v = [47.625, 12.230000000000004, -0.1]) {
			cylinder(h = 4.2, r = 1.7525);
		}
		translate(v = [47.625, 12.230000000000004, 0]) {
			cylinder(h = 1.808954320355038, r1 = 3.325, r2 = 1.7525);
		}
	}
}
