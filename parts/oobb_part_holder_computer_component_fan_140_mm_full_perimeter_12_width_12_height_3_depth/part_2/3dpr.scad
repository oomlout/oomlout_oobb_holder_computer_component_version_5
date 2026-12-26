$fn = 50;
intersection() {
    translate([-22.599999618530273, 94.30868225097656, -0.2]) cube([9.199999237060547, 9.182638549804688, 6.300000095367432]);
    union() {

difference() {
	union() {
		translate(v = [0, 110.9, 0]) {
			rotate(a = [0, 0, 0]) {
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
										translate(v = [0, 0, -1.9]) {
											cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
										}
										translate(v = [0, 0, -6.0]) {
											cylinder(h = 6.0, r = 1.8);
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
										translate(v = [-1.75, -3.25, -0.3]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, -0.6]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										translate(v = [-1.75, -3.25, 3.1]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, 3.4]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										linear_extrude(height = 3.1) {
											polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
										}
										translate(v = [-1.75, -3.25, -0.3]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, -0.6]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										translate(v = [-1.75, -3.25, 3.1]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, 3.4]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										translate(v = [-1.75, -3.25, -0.3]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, -0.6]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										translate(v = [-1.75, -3.25, 3.1]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, 3.4]) {
											cube(size = [3.5, 3.5, 0.3]);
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
										translate(v = [0, 0, -1.9]) {
											cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
										}
										translate(v = [0, 0, -6.0]) {
											cylinder(h = 6.0, r = 1.8);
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
										translate(v = [-1.75, -3.25, -0.3]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, -0.6]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										translate(v = [-1.75, -3.25, 3.1]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, 3.4]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										linear_extrude(height = 3.1) {
											polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
										}
										translate(v = [-1.75, -3.25, -0.3]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, -0.6]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										translate(v = [-1.75, -3.25, 3.1]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, 3.4]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										translate(v = [-1.75, -3.25, -0.3]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, -0.6]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										translate(v = [-1.75, -3.25, 3.1]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, 3.4]) {
											cube(size = [3.5, 3.5, 0.3]);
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
										translate(v = [0, 0, -1.9]) {
											cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
										}
										translate(v = [0, 0, -6.0]) {
											cylinder(h = 6.0, r = 1.8);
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
										translate(v = [-1.75, -3.25, -0.3]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, -0.6]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										translate(v = [-1.75, -3.25, 3.1]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, 3.4]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										linear_extrude(height = 3.1) {
											polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
										}
										translate(v = [-1.75, -3.25, -0.3]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, -0.6]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										translate(v = [-1.75, -3.25, 3.1]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, 3.4]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										translate(v = [-1.75, -3.25, -0.3]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, -0.6]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										translate(v = [-1.75, -3.25, 3.1]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, 3.4]) {
											cube(size = [3.5, 3.5, 0.3]);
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
										translate(v = [0, 0, -1.9]) {
											cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
										}
										translate(v = [0, 0, -6.0]) {
											cylinder(h = 6.0, r = 1.8);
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
										translate(v = [-1.75, -3.25, -0.3]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, -0.6]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										translate(v = [-1.75, -3.25, 3.1]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, 3.4]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										linear_extrude(height = 3.1) {
											polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
										}
										translate(v = [-1.75, -3.25, -0.3]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, -0.6]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										translate(v = [-1.75, -3.25, 3.1]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, 3.4]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										translate(v = [-1.75, -3.25, -0.3]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, -0.6]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										translate(v = [-1.75, -3.25, 3.1]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, 3.4]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
									}
									union();
								}
							}
						}
						translate(v = [-18.0, 0, -0.1]) {
							cylinder(h = 4.4, r = 1.8);
						}
						translate(v = [-18.0, 12, -0.1]) {
							cylinder(h = 6.2, r = 1.6);
						}
						translate(v = [-6.0, 0, -0.1]) {
							cylinder(h = 4.4, r = 1.8);
						}
						translate(v = [-6.0, 12, -0.1]) {
							cylinder(h = 6.2, r = 1.6);
						}
						translate(v = [6.0, 0, -0.1]) {
							cylinder(h = 4.4, r = 1.8);
						}
						translate(v = [6.0, 12, -0.1]) {
							cylinder(h = 6.2, r = 1.6);
						}
						translate(v = [18.0, 0, -0.1]) {
							cylinder(h = 4.4, r = 1.8);
						}
						translate(v = [18.0, 12, -0.1]) {
							cylinder(h = 6.2, r = 1.6);
						}
					}
				}
			}
		}
		hull() {
			translate(v = [-82.5, 82.5, 0]) {
				cylinder(h = 3.0, r = 7);
			}
			translate(v = [82.5, 82.5, 0]) {
				cylinder(h = 3.0, r = 7);
			}
			translate(v = [-82.5, -82.5, 0]) {
				cylinder(h = 3.0, r = 7);
			}
			translate(v = [82.5, -82.5, 0]) {
				cylinder(h = 3.0, r = 7);
			}
		}
	}
	union() {
		translate(v = [0, 0, -0.1]) {
			cylinder(h = 3.2, r = 67.0);
		}
		translate(v = [-62.25, -62.25, -0.1]) {
			cylinder(h = 3.2, r = 2.75);
		}
		translate(v = [-62.25, 62.25, -0.1]) {
			cylinder(h = 3.2, r = 2.75);
		}
		translate(v = [62.25, -62.25, -0.1]) {
			cylinder(h = 3.2, r = 2.75);
		}
		translate(v = [62.25, 62.25, -0.1]) {
			cylinder(h = 3.2, r = 2.75);
		}
		translate(v = [-82.5, -82.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-67.5, -82.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-52.5, -82.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-37.5, -82.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-22.5, -82.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-7.5, -82.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [7.5, -82.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [22.5, -82.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [37.5, -82.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [52.5, -82.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [67.5, -82.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [82.5, -82.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-82.5, -67.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [82.5, -67.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-82.5, -52.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [82.5, -52.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-82.5, -37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [82.5, -37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-82.5, -22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [82.5, -22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-82.5, -7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [82.5, -7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-82.5, 7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [82.5, 7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-82.5, 22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [82.5, 22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-82.5, 37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [82.5, 37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-82.5, 52.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [82.5, 52.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-82.5, 67.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [82.5, 67.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-82.5, 82.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-67.5, 82.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-52.5, 82.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-37.5, 82.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-22.5, 82.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-7.5, 82.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [7.5, 82.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [22.5, 82.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [37.5, 82.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [52.5, 82.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [67.5, 82.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [82.5, 82.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-75.0, -82.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-60.0, -82.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-45.0, -82.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-30.0, -82.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-15.0, -82.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [0.0, -82.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [15.0, -82.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [30.0, -82.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [45.0, -82.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [60.0, -82.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [75.0, -82.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-82.5, -75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-75.0, -75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-67.5, -75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-60.0, -75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-52.5, -75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-45.0, -75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-37.5, -75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-30.0, -75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-22.5, -75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-15.0, -75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-7.5, -75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [0.0, -75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [7.5, -75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [15.0, -75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [22.5, -75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [30.0, -75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [37.5, -75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [45.0, -75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [52.5, -75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [60.0, -75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [67.5, -75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [75.0, -75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [82.5, -75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-75.0, -67.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [75.0, -67.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-82.5, -60.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-75.0, -60.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [75.0, -60.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [82.5, -60.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-75.0, -52.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [75.0, -52.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-82.5, -45.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-75.0, -45.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [75.0, -45.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [82.5, -45.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-75.0, -37.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [75.0, -37.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-82.5, -30.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-75.0, -30.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [75.0, -30.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [82.5, -30.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-75.0, -22.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [75.0, -22.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-82.5, -15.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-75.0, -15.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [75.0, -15.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [82.5, -15.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-75.0, -7.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [75.0, -7.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-82.5, 0.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-75.0, 0.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [75.0, 0.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [82.5, 0.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-75.0, 7.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [75.0, 7.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-82.5, 15.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-75.0, 15.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [75.0, 15.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [82.5, 15.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-75.0, 22.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [75.0, 22.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-82.5, 30.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-75.0, 30.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [75.0, 30.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [82.5, 30.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-75.0, 37.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [75.0, 37.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-82.5, 45.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-75.0, 45.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [75.0, 45.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [82.5, 45.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-75.0, 52.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [75.0, 52.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-82.5, 60.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-75.0, 60.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [75.0, 60.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [82.5, 60.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-75.0, 67.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [75.0, 67.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-82.5, 75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-75.0, 75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-67.5, 75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-60.0, 75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-52.5, 75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-45.0, 75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-37.5, 75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-30.0, 75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-22.5, 75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-15.0, 75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-7.5, 75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [0.0, 75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [7.5, 75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [15.0, 75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [22.5, 75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [30.0, 75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [37.5, 75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [45.0, 75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [52.5, 75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [60.0, 75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [67.5, 75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [75.0, 75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [82.5, 75.0, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-75.0, 82.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-60.0, 82.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-45.0, 82.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-30.0, 82.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [-15.0, 82.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [0.0, 82.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [15.0, 82.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [30.0, 82.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [45.0, 82.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [60.0, 82.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
		translate(v = [75.0, 82.5, -0.1]) {
			cylinder(h = 3.2, r = 1.8);
		}
	}
}

    }
}
