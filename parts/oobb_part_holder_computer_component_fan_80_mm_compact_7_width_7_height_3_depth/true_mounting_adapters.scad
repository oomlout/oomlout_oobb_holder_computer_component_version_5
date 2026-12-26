$fn = 50;

difference() {
	union() {
		translate(v = [-18.0, -12, 0.0]) {
			cylinder(h = 3.2, r = 4.4);
		}
		translate(v = [-18.0, -12, 3.1]) {
			cylinder(h = 2.8000000000000003, r = 2.575);
		}
		translate(v = [-18.0, 0, 0.0]) {
			cylinder(h = 1.5, r = 4.0);
		}
		translate(v = [-18.0, 0, 1.4]) {
			cylinder(h = 2.8000000000000003, r = 2.575);
		}
		translate(v = [-18.0, 12, 0.0]) {
			cylinder(h = 4.8, r = 4.4);
		}
		translate(v = [-18.0, 12, 4.7]) {
			cylinder(h = 1.3, r = 2.025);
		}
		translate(v = [-6.0, -12, 0.0]) {
			cylinder(h = 3.2, r = 4.4);
		}
		translate(v = [-6.0, -12, 3.1]) {
			cylinder(h = 2.8000000000000003, r = 2.575);
		}
		translate(v = [-6.0, 0, 0.0]) {
			cylinder(h = 1.5, r = 4.0);
		}
		translate(v = [-6.0, 0, 1.4]) {
			cylinder(h = 2.8000000000000003, r = 2.575);
		}
		translate(v = [-6.0, 12, 0.0]) {
			cylinder(h = 4.8, r = 4.4);
		}
		translate(v = [-6.0, 12, 4.7]) {
			cylinder(h = 1.3, r = 2.025);
		}
		translate(v = [6.0, -12, 0.0]) {
			cylinder(h = 3.2, r = 4.4);
		}
		translate(v = [6.0, -12, 3.1]) {
			cylinder(h = 2.8000000000000003, r = 2.575);
		}
		translate(v = [6.0, 0, 0.0]) {
			cylinder(h = 1.5, r = 4.0);
		}
		translate(v = [6.0, 0, 1.4]) {
			cylinder(h = 2.8000000000000003, r = 2.575);
		}
		translate(v = [6.0, 12, 0.0]) {
			cylinder(h = 4.8, r = 4.4);
		}
		translate(v = [6.0, 12, 4.7]) {
			cylinder(h = 1.3, r = 2.025);
		}
		translate(v = [18.0, -12, 0.0]) {
			cylinder(h = 3.2, r = 4.4);
		}
		translate(v = [18.0, -12, 3.1]) {
			cylinder(h = 2.8000000000000003, r = 2.575);
		}
		translate(v = [18.0, 0, 0.0]) {
			cylinder(h = 1.5, r = 4.0);
		}
		translate(v = [18.0, 0, 1.4]) {
			cylinder(h = 2.8000000000000003, r = 2.575);
		}
		translate(v = [18.0, 12, 0.0]) {
			cylinder(h = 4.8, r = 4.4);
		}
		translate(v = [18.0, 12, 4.7]) {
			cylinder(h = 1.3, r = 2.025);
		}
	}
	union() {
		translate(v = [-18.0, -12, 0]) {
			rotate(a = [180, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -6.0]) {
							cylinder(h = 6.0, r = 1.5);
						}
						translate(v = [0, 0, -6.0]) {
							cylinder(h = 6.0, r = 1.8);
						}
						translate(v = [0, 0, -1.7]) {
							cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
						}
						translate(v = [0, 0, -6.0]) {
							cylinder(h = 6.0, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [-18.0, 12, -0.1]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						linear_extrude(height = 3.1) {
							polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-6.0, -12, 0]) {
			rotate(a = [180, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -6.0]) {
							cylinder(h = 6.0, r = 1.5);
						}
						translate(v = [0, 0, -6.0]) {
							cylinder(h = 6.0, r = 1.8);
						}
						translate(v = [0, 0, -1.7]) {
							cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
						}
						translate(v = [0, 0, -6.0]) {
							cylinder(h = 6.0, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [-6.0, 12, -0.1]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						linear_extrude(height = 3.1) {
							polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [6.0, -12, 0]) {
			rotate(a = [180, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -6.0]) {
							cylinder(h = 6.0, r = 1.5);
						}
						translate(v = [0, 0, -6.0]) {
							cylinder(h = 6.0, r = 1.8);
						}
						translate(v = [0, 0, -1.7]) {
							cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
						}
						translate(v = [0, 0, -6.0]) {
							cylinder(h = 6.0, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [6.0, 12, -0.1]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						linear_extrude(height = 3.1) {
							polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [18.0, -12, 0]) {
			rotate(a = [180, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -6.0]) {
							cylinder(h = 6.0, r = 1.5);
						}
						translate(v = [0, 0, -6.0]) {
							cylinder(h = 6.0, r = 1.8);
						}
						translate(v = [0, 0, -1.7]) {
							cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
						}
						translate(v = [0, 0, -6.0]) {
							cylinder(h = 6.0, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [18.0, 12, -0.1]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						linear_extrude(height = 3.1) {
							polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-18.0, 0, -0.1]) {
			cylinder(h = 4.4, r = 1.5);
		}
		translate(v = [-18.0, 12, -0.1]) {
			cylinder(h = 6.2, r = 1.6);
		}
		translate(v = [-6.0, 0, -0.1]) {
			cylinder(h = 4.4, r = 1.5);
		}
		translate(v = [-6.0, 12, -0.1]) {
			cylinder(h = 6.2, r = 1.6);
		}
		translate(v = [6.0, 0, -0.1]) {
			cylinder(h = 4.4, r = 1.5);
		}
		translate(v = [6.0, 12, -0.1]) {
			cylinder(h = 6.2, r = 1.6);
		}
		translate(v = [18.0, 0, -0.1]) {
			cylinder(h = 4.4, r = 1.5);
		}
		translate(v = [18.0, 12, -0.1]) {
			cylinder(h = 6.2, r = 1.6);
		}
	}
}
