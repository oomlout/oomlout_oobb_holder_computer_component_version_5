$fn = 50;

difference() {
	union() {
		translate(v = [-50.8, -73.5, 0]) {
			cube(size = [101.6, 147.0, 3.0]);
		}
		translate(v = [-50.8, -73.5, 3.0]) {
			cube(size = [14.75, 147.0, 9.7]);
		}
		translate(v = [36.05, -73.5, 3.0]) {
			cube(size = [14.75, 147.0, 9.7]);
		}
		translate(v = [-30.86, -59.5, 3.0]) {
			cylinder(h = 1.0, r = 4.5);
		}
		translate(v = [-30.86, 17.099999999999994, 3.0]) {
			cylinder(h = 1.0, r = 4.5);
		}
		translate(v = [30.86, -59.5, 3.0]) {
			cylinder(h = 1.0, r = 4.5);
		}
		translate(v = [30.86, 17.099999999999994, 3.0]) {
			cylinder(h = 1.0, r = 4.5);
		}
	}
	union() {
		translate(v = [-30.86, -59.5, 0]) {
			rotate(a = [180, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -4.2]) {
							cylinder(h = 4.2, r = 1.5);
						}
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
						translate(v = [0, 0, -4.2]) {
							cylinder(h = 4.2, r = 1.8);
						}
						translate(v = [0, 0, -4.2]) {
							cylinder(h = 4.2, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [-30.86, 17.099999999999994, 0]) {
			rotate(a = [180, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -4.2]) {
							cylinder(h = 4.2, r = 1.5);
						}
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
						translate(v = [0, 0, -4.2]) {
							cylinder(h = 4.2, r = 1.8);
						}
						translate(v = [0, 0, -4.2]) {
							cylinder(h = 4.2, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [30.86, -59.5, 0]) {
			rotate(a = [180, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -4.2]) {
							cylinder(h = 4.2, r = 1.5);
						}
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
						translate(v = [0, 0, -4.2]) {
							cylinder(h = 4.2, r = 1.8);
						}
						translate(v = [0, 0, -4.2]) {
							cylinder(h = 4.2, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [30.86, 17.099999999999994, 0]) {
			rotate(a = [180, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -4.2]) {
							cylinder(h = 4.2, r = 1.5);
						}
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
						translate(v = [0, 0, -4.2]) {
							cylinder(h = 4.2, r = 1.8);
						}
						translate(v = [0, 0, -4.2]) {
							cylinder(h = 4.2, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [-50.9, -45.0, 6.35]) {
			rotate(a = [0, 90, 0]) {
				cylinder(h = 8.1, r = 1.35);
			}
		}
		translate(v = [-50.9, -3.3900000000000006, 6.35]) {
			rotate(a = [0, 90, 0]) {
				cylinder(h = 8.1, r = 1.35);
			}
		}
		translate(v = [-50.9, 56.599999999999994, 6.35]) {
			rotate(a = [0, 90, 0]) {
				cylinder(h = 8.1, r = 1.35);
			}
		}
		translate(v = [50.9, -45.0, 6.35]) {
			rotate(a = [0, -90, 0]) {
				cylinder(h = 8.1, r = 1.35);
			}
		}
		translate(v = [50.9, -3.3900000000000006, 6.35]) {
			rotate(a = [0, -90, 0]) {
				cylinder(h = 8.1, r = 1.35);
			}
		}
		translate(v = [50.9, 56.599999999999994, 6.35]) {
			rotate(a = [0, -90, 0]) {
				cylinder(h = 8.1, r = 1.35);
			}
		}
		translate(v = [-47.625, -32.22, -0.1]) {
			cylinder(h = 8.1, r = 1.35);
		}
		translate(v = [-47.625, 12.230000000000004, -0.1]) {
			cylinder(h = 8.1, r = 1.35);
		}
		translate(v = [47.625, -32.22, -0.1]) {
			cylinder(h = 8.1, r = 1.35);
		}
		translate(v = [47.625, 12.230000000000004, -0.1]) {
			cylinder(h = 8.1, r = 1.35);
		}
		translate(v = [-23.0, -58.5, -0.1]) {
			cube(size = [46.0, 117.0, 3.2]);
		}
	}
}
