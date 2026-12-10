$fn = 50;

difference() {
	union() {
		hull() {
			translate(v = [-45.0, 45.0, 0]) {
				cylinder(h = 3.0, r = 7);
			}
			translate(v = [45.0, 45.0, 0]) {
				cylinder(h = 3.0, r = 7);
			}
			translate(v = [-45.0, -45.0, 0]) {
				cylinder(h = 3.0, r = 7);
			}
			translate(v = [45.0, -45.0, 0]) {
				cylinder(h = 3.0, r = 7);
			}
		}
		translate(v = [-45.0, 0, 0]) {
			hull() {
				translate(v = [0.0, 45.0, 0]) {
					cylinder(h = 21.0, r = 7);
				}
				translate(v = [0.0, 45.0, 0]) {
					cylinder(h = 21.0, r = 7);
				}
				translate(v = [0.0, -45.0, 0]) {
					cylinder(h = 21.0, r = 7);
				}
				translate(v = [0.0, -45.0, 0]) {
					cylinder(h = 21.0, r = 7);
				}
			}
		}
		translate(v = [-45.2, -52.0, 3.0]) {
			cube(size = [9.150000000000002, 104, 18.0]);
		}
		translate(v = [45.0, 0, 0]) {
			hull() {
				translate(v = [0.0, 45.0, 0]) {
					cylinder(h = 21.0, r = 7);
				}
				translate(v = [0.0, 45.0, 0]) {
					cylinder(h = 21.0, r = 7);
				}
				translate(v = [0.0, -45.0, 0]) {
					cylinder(h = 21.0, r = 7);
				}
				translate(v = [0.0, -45.0, 0]) {
					cylinder(h = 21.0, r = 7);
				}
			}
		}
		translate(v = [36.05, -52.0, 3.0]) {
			cube(size = [9.150000000000002, 104, 18.0]);
		}
		translate(v = [-30.86, -36.175, 3.0]) {
			cylinder(h = 1.0, r = 4.5);
		}
		translate(v = [-30.86, 40.425, 3.0]) {
			cylinder(h = 1.0, r = 4.5);
		}
		translate(v = [30.86, -36.175, 3.0]) {
			cylinder(h = 1.0, r = 4.5);
		}
		translate(v = [30.86, 40.425, 3.0]) {
			cylinder(h = 1.0, r = 4.5);
		}
	}
	union() {
		translate(v = [-30.86, -36.175, 0]) {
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
		translate(v = [-30.86, 40.425, 0]) {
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
		translate(v = [30.86, -36.175, 0]) {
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
		translate(v = [30.86, 40.425, 0]) {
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
		translate(v = [-45.0, -45.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [-45.0, -30.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [-45.0, -15.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [-45.0, 0.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [-45.0, 15.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [-45.0, 30.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [-45.0, 45.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [-45.0, -37.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.8);
			}
		}
		translate(v = [-45.0, -22.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.8);
			}
		}
		translate(v = [-45.0, -7.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.8);
			}
		}
		translate(v = [-45.0, 7.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.8);
			}
		}
		translate(v = [-45.0, 22.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.8);
			}
		}
		translate(v = [-45.0, 37.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.8);
			}
		}
		translate(v = [45.0, -45.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [45.0, -30.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [45.0, -15.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [45.0, 0.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [45.0, 15.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [45.0, 30.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [45.0, 45.0, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [45.0, -37.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.8);
			}
		}
		translate(v = [45.0, -22.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.8);
			}
		}
		translate(v = [45.0, -7.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.8);
			}
		}
		translate(v = [45.0, 7.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.8);
			}
		}
		translate(v = [45.0, 22.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.8);
			}
		}
		translate(v = [45.0, 37.5, -0.1]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 1.8);
			}
		}
		translate(v = [-22.924999999999997, -32.175, -0.1]) {
			cube(size = [45.849999999999994, 64.35, 3.2]);
		}
	}
}
