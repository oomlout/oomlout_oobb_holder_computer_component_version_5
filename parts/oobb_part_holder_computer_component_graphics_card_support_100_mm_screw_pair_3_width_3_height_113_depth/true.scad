$fn = 50;

difference() {
	union() {
		translate(v = [0, 0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						cylinder(h = 110.1, r = 10.0);
						translate(v = [0, 0, 110.0]) {
							hull() {
								translate(v = [-15.0, 15.0, 0]) {
									cylinder(h = 3.0, r = 7);
								}
								translate(v = [15.0, 15.0, 0]) {
									cylinder(h = 3.0, r = 7);
								}
								translate(v = [-15.0, -15.0, 0]) {
									cylinder(h = 3.0, r = 7);
								}
								translate(v = [15.0, -15.0, 0]) {
									cylinder(h = 3.0, r = 7);
								}
							}
						}
					}
					union() {
						translate(v = [0, 0, -0.1]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union() {
										linear_extrude(height = 5.6) {
											polygon(points = [[5.77, 0.0], [2.8850000000000002, 4.996966579836211], [-2.8849999999999985, 4.996966579836211], [-5.77, 7.066212031080227e-16], [-2.8850000000000025, -4.99696657983621], [2.884999999999996, -4.996966579836213]]);
										}
									}
									union();
								}
							}
						}
						translate(v = [0, 0, -0.1]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [0, 0, -0.1]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [0, 0, 8.5]) {
							cylinder(h = 113.0, r = 7.0);
						}
						translate(v = [0, 0, -0.1]) {
							cylinder(h = 8.7, r = 3.0);
						}
						translate(v = [-15.0, -15.0, 109.9]) {
							cylinder(h = 3.2, r = 3.0);
						}
						translate(v = [-15.0, 0.0, 109.9]) {
							cylinder(h = 3.2, r = 3.0);
						}
						translate(v = [-15.0, 15.0, 109.9]) {
							cylinder(h = 3.2, r = 3.0);
						}
						translate(v = [0.0, -15.0, 109.9]) {
							cylinder(h = 3.2, r = 3.0);
						}
						translate(v = [0.0, 15.0, 109.9]) {
							cylinder(h = 3.2, r = 3.0);
						}
						translate(v = [15.0, -15.0, 109.9]) {
							cylinder(h = 3.2, r = 3.0);
						}
						translate(v = [15.0, 0.0, 109.9]) {
							cylinder(h = 3.2, r = 3.0);
						}
						translate(v = [15.0, 15.0, 109.9]) {
							cylinder(h = 3.2, r = 3.0);
						}
						translate(v = [-15.0, -7.5, 109.9]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [-15.0, 7.5, 109.9]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [-7.5, -15.0, 109.9]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [-7.5, 15.0, 109.9]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [7.5, -15.0, 109.9]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [7.5, 15.0, 109.9]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [15.0, -7.5, 109.9]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [15.0, 7.5, 109.9]) {
							cylinder(h = 3.2, r = 1.5);
						}
					}
				}
			}
		}
		translate(v = [0, 0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [54.0, 0, 0.0]) {
							cylinder(h = 113.0, r = 13.2);
						}
						translate(v = [54.0, 0, 0]) {
							hull() {
								translate(v = [-15.0, 15.0, 0]) {
									cylinder(h = 3.0, r = 7);
								}
								translate(v = [15.0, 15.0, 0]) {
									cylinder(h = 3.0, r = 7);
								}
								translate(v = [-15.0, -15.0, 0]) {
									cylinder(h = 3.0, r = 7);
								}
								translate(v = [15.0, -15.0, 0]) {
									cylinder(h = 3.0, r = 7);
								}
							}
						}
					}
					union() {
						translate(v = [54.0, 0, 6.55]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union() {
										linear_extrude(height = 5.3) {
											polygon(points = [[5.77, 0.0], [2.8850000000000002, 4.996966579836211], [-2.8849999999999985, 4.996966579836211], [-5.77, 7.066212031080227e-16], [-2.8850000000000025, -4.99696657983621], [2.884999999999996, -4.996966579836213]]);
										}
									}
									union();
								}
							}
						}
						translate(v = [54.0, 0, -0.1]) {
							cylinder(h = 4.449999999999999, r = 10.0);
						}
						translate(v = [54.0, 0, 4.25]) {
							cylinder(h = 7.6000000000000005, r = 3.0);
						}
						translate(v = [54.0, 0, 11.75]) {
							cylinder(h = 113.0, r = 10.2);
						}
						translate(v = [39.0, -15.0, -0.1]) {
							cylinder(h = 3.2, r = 3.0);
						}
						translate(v = [39.0, 15.0, -0.1]) {
							cylinder(h = 3.2, r = 3.0);
						}
						translate(v = [69.0, -15.0, -0.1]) {
							cylinder(h = 3.2, r = 3.0);
						}
						translate(v = [69.0, 15.0, -0.1]) {
							cylinder(h = 3.2, r = 3.0);
						}
						translate(v = [39.0, -7.5, -0.1]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [39.0, 7.5, -0.1]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [46.5, -15.0, -0.1]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [46.5, 15.0, -0.1]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [61.5, -15.0, -0.1]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [61.5, 15.0, -0.1]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [69.0, -7.5, -0.1]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [69.0, 7.5, -0.1]) {
							cylinder(h = 3.2, r = 1.5);
						}
					}
				}
			}
		}
	}
	union();
}
