$fn = 50;

use <../scad_reference/oobb_rounded_rectangle_edges.scad>;

difference() {
	union() {
		translate(v = [0, 0, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						oobb_rounded_rectangle_edges(radius = 5, radius_bottom = 0, radius_top = 1.5, size = [44, 44, 3.0]);
					}
					union();
				}
			}
		}
		hull() {
			translate(v = [-17.0, 17.0, 0]) {
				cylinder(h = 9.0, r = 5);
			}
			translate(v = [17.0, 17.0, 0]) {
				cylinder(h = 9.0, r = 5);
			}
			translate(v = [-17.0, -17.0, 0]) {
				cylinder(h = 9.0, r = 5);
			}
			translate(v = [17.0, -17.0, 0]) {
				cylinder(h = 9.0, r = 5);
			}
		}
	}
	union() {
		translate(v = [-15.0, 0.0, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5]) {
							linear_extrude(height = 5) {
								polygon(points = [[5.77, 0.0], [2.8850000000000002, 4.996966579836211], [-2.8849999999999985, 4.996966579836211], [-5.77, 7.066212031080227e-16], [-2.8850000000000025, -4.99696657983621], [2.884999999999996, -4.996966579836213]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [-15.0, 0.0, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-15.0, 0.0, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -15.0, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5]) {
							linear_extrude(height = 5) {
								polygon(points = [[5.77, 0.0], [2.8850000000000002, 4.996966579836211], [-2.8849999999999985, 4.996966579836211], [-5.77, 7.066212031080227e-16], [-2.8850000000000025, -4.99696657983621], [2.884999999999996, -4.996966579836213]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, -15.0, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -15.0, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 0.0, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5]) {
							linear_extrude(height = 5) {
								polygon(points = [[5.77, 0.0], [2.8850000000000002, 4.996966579836211], [-2.8849999999999985, 4.996966579836211], [-5.77, 7.066212031080227e-16], [-2.8850000000000025, -4.99696657983621], [2.884999999999996, -4.996966579836213]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, 0.0, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 0.0, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 15.0, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5]) {
							linear_extrude(height = 5) {
								polygon(points = [[5.77, 0.0], [2.8850000000000002, 4.996966579836211], [-2.8849999999999985, 4.996966579836211], [-5.77, 7.066212031080227e-16], [-2.8850000000000025, -4.99696657983621], [2.884999999999996, -4.996966579836213]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, 15.0, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 15.0, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [15.0, 0.0, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5]) {
							linear_extrude(height = 5) {
								polygon(points = [[5.77, 0.0], [2.8850000000000002, 4.996966579836211], [-2.8849999999999985, 4.996966579836211], [-5.77, 7.066212031080227e-16], [-2.8850000000000025, -4.99696657983621], [2.884999999999996, -4.996966579836213]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [15.0, 0.0, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [15.0, 0.0, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-15.0, -15.0, 12.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -12.2]) {
							cylinder(h = 12.2, r = 2.0);
						}
						translate(v = [0, 0, -12.2]) {
							cylinder(h = 12.2, r = 2.25);
						}
						translate(v = [0, 0, -2.3]) {
							cylinder(h = 2.3, r1 = 2.0, r2 = 4.1);
						}
						translate(v = [0, 0, -12.2]) {
							cylinder(h = 12.2, r = 2.0);
						}
					}
					union();
				}
			}
		}
		translate(v = [-15.0, 15.0, 12.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -12.2]) {
							cylinder(h = 12.2, r = 2.0);
						}
						translate(v = [0, 0, -12.2]) {
							cylinder(h = 12.2, r = 2.25);
						}
						translate(v = [0, 0, -2.3]) {
							cylinder(h = 2.3, r1 = 2.0, r2 = 4.1);
						}
						translate(v = [0, 0, -12.2]) {
							cylinder(h = 12.2, r = 2.0);
						}
					}
					union();
				}
			}
		}
		translate(v = [15.0, -15.0, 12.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -12.2]) {
							cylinder(h = 12.2, r = 2.0);
						}
						translate(v = [0, 0, -12.2]) {
							cylinder(h = 12.2, r = 2.25);
						}
						translate(v = [0, 0, -2.3]) {
							cylinder(h = 2.3, r1 = 2.0, r2 = 4.1);
						}
						translate(v = [0, 0, -12.2]) {
							cylinder(h = 12.2, r = 2.0);
						}
					}
					union();
				}
			}
		}
		translate(v = [15.0, 15.0, 12.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -12.2]) {
							cylinder(h = 12.2, r = 2.0);
						}
						translate(v = [0, 0, -12.2]) {
							cylinder(h = 12.2, r = 2.25);
						}
						translate(v = [0, 0, -2.3]) {
							cylinder(h = 2.3, r1 = 2.0, r2 = 4.1);
						}
						translate(v = [0, 0, -12.2]) {
							cylinder(h = 12.2, r = 2.0);
						}
					}
					union();
				}
			}
		}
		translate(v = [-15.0, 0.0, -0.1]) {
			cylinder(h = 12.2, r = 3.0);
		}
		translate(v = [0.0, -15.0, -0.1]) {
			cylinder(h = 12.2, r = 3.0);
		}
		translate(v = [0.0, 0.0, -0.1]) {
			cylinder(h = 12.2, r = 3.0);
		}
		translate(v = [0.0, 15.0, -0.1]) {
			cylinder(h = 12.2, r = 3.0);
		}
		translate(v = [15.0, 0.0, -0.1]) {
			cylinder(h = 12.2, r = 3.0);
		}
	}
}
