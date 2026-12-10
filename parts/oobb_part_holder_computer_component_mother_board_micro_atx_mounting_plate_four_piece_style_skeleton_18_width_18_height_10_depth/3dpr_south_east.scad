$fn = 50;

difference() {
	union() {
		translate(v = [-58.25, -58.25, 10.0]) {
			rotate(a = [180, 0, 0]) {
				difference() {
					union() {
						translate(v = [120.5, -134.5, 0]) {
							cube(size = [14.0, 134.3, 10.0]);
						}
						translate(v = [0.19999999999998863, -134.5, 0]) {
							cube(size = [134.3, 14.0, 10.0]);
						}
						translate(v = [0.1999999999999993, -134.5, 0]) {
							cube(size = [14.0, 134.3, 10.0]);
						}
						translate(v = [0.19999999999998863, -14.2, 0]) {
							cube(size = [134.3, 14.0, 10.0]);
						}
						translate(v = [108.57, -50.18, 0]) {
							cube(size = [25.930000000000007, 14.0, 10.0]);
						}
						translate(v = [108.57, -122.57, 0]) {
							cube(size = [25.930000000000007, 14.0, 10.0]);
						}
						translate(v = [-8.0, -34.95, 7.2]) {
							hull() {
								translate(v = [-3.0, 4.0, 0]) {
									cylinder(h = 2.8, r = 7.0);
								}
								translate(v = [3.0, 4.0, 0]) {
									cylinder(h = 2.8, r = 7.0);
								}
								translate(v = [-3.0, -4.0, 0]) {
									cylinder(h = 2.8, r = 7.0);
								}
								translate(v = [3.0, -4.0, 0]) {
									cylinder(h = 2.8, r = 7.0);
								}
							}
						}
						translate(v = [-8.0, -72.92500000000001, 7.2]) {
							hull() {
								translate(v = [-3.0, 4.0, 0]) {
									cylinder(h = 2.8, r = 7.0);
								}
								translate(v = [3.0, 4.0, 0]) {
									cylinder(h = 2.8, r = 7.0);
								}
								translate(v = [-3.0, -4.0, 0]) {
									cylinder(h = 2.8, r = 7.0);
								}
								translate(v = [3.0, -4.0, 0]) {
									cylinder(h = 2.8, r = 7.0);
								}
							}
						}
						translate(v = [-8.0, -110.9, 7.2]) {
							hull() {
								translate(v = [-3.0, 4.0, 0]) {
									cylinder(h = 2.8, r = 7.0);
								}
								translate(v = [3.0, 4.0, 0]) {
									cylinder(h = 2.8, r = 7.0);
								}
								translate(v = [-3.0, -4.0, 0]) {
									cylinder(h = 2.8, r = 7.0);
								}
								translate(v = [3.0, -4.0, 0]) {
									cylinder(h = 2.8, r = 7.0);
								}
							}
						}
						translate(v = [34.95, 8.0, 7.2]) {
							hull() {
								translate(v = [-4.0, 3.0, 0]) {
									cylinder(h = 2.8, r = 7.0);
								}
								translate(v = [4.0, 3.0, 0]) {
									cylinder(h = 2.8, r = 7.0);
								}
								translate(v = [-4.0, -3.0, 0]) {
									cylinder(h = 2.8, r = 7.0);
								}
								translate(v = [4.0, -3.0, 0]) {
									cylinder(h = 2.8, r = 7.0);
								}
							}
						}
						translate(v = [72.92500000000001, 8.0, 7.2]) {
							hull() {
								translate(v = [-4.0, 3.0, 0]) {
									cylinder(h = 2.8, r = 7.0);
								}
								translate(v = [4.0, 3.0, 0]) {
									cylinder(h = 2.8, r = 7.0);
								}
								translate(v = [-4.0, -3.0, 0]) {
									cylinder(h = 2.8, r = 7.0);
								}
								translate(v = [4.0, -3.0, 0]) {
									cylinder(h = 2.8, r = 7.0);
								}
							}
						}
						translate(v = [110.9, 8.0, 7.2]) {
							hull() {
								translate(v = [-4.0, 3.0, 0]) {
									cylinder(h = 2.8, r = 7.0);
								}
								translate(v = [4.0, 3.0, 0]) {
									cylinder(h = 2.8, r = 7.0);
								}
								translate(v = [-4.0, -3.0, 0]) {
									cylinder(h = 2.8, r = 7.0);
								}
								translate(v = [4.0, -3.0, 0]) {
									cylinder(h = 2.8, r = 7.0);
								}
							}
						}
					}
					union() {
						translate(v = [115.57, -43.18, -0.1]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union() {
										translate(v = [-1.75, -3.25, -0.3]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, -0.6]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										translate(v = [-1.75, -3.25, 8.1]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, 8.4]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										linear_extrude(height = 8.1) {
											polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
										}
										translate(v = [-1.75, -3.25, -0.3]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, -0.6]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										translate(v = [-1.75, -3.25, 8.1]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, 8.4]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										translate(v = [-1.75, -3.25, -0.3]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, -0.6]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										translate(v = [-1.75, -3.25, 8.1]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, 8.4]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
									}
									union();
								}
							}
						}
						translate(v = [115.57, -115.57, -0.1]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union() {
										translate(v = [-1.75, -3.25, -0.3]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, -0.6]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										translate(v = [-1.75, -3.25, 8.1]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, 8.4]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										linear_extrude(height = 8.1) {
											polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
										}
										translate(v = [-1.75, -3.25, -0.3]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, -0.6]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										translate(v = [-1.75, -3.25, 8.1]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, 8.4]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										translate(v = [-1.75, -3.25, -0.3]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, -0.6]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
										translate(v = [-1.75, -3.25, 8.1]) {
											cube(size = [3.5, 6.5, 0.3]);
										}
										translate(v = [-1.75, -1.75, 8.4]) {
											cube(size = [3.5, 3.5, 0.3]);
										}
									}
									union();
								}
							}
						}
						translate(v = [-9.0, -34.95, 9.6]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union() {
										translate(v = [0, 0, -2.4999999999999996]) {
											cylinder(h = 2.4999999999999996, r = 1.5);
										}
										translate(v = [0, 0, -1.9]) {
											cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
										}
										cylinder(h = 250, r = 3.6);
										translate(v = [0, 0, -2.4999999999999996]) {
											cylinder(h = 2.4999999999999996, r = 1.8);
										}
										translate(v = [0, 0, -2.4999999999999996]) {
											cylinder(h = 2.4999999999999996, r = 1.5);
										}
									}
									union();
								}
							}
						}
						translate(v = [-9.0, -72.92500000000001, 9.6]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union() {
										translate(v = [0, 0, -2.4999999999999996]) {
											cylinder(h = 2.4999999999999996, r = 1.5);
										}
										translate(v = [0, 0, -1.9]) {
											cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
										}
										cylinder(h = 250, r = 3.6);
										translate(v = [0, 0, -2.4999999999999996]) {
											cylinder(h = 2.4999999999999996, r = 1.8);
										}
										translate(v = [0, 0, -2.4999999999999996]) {
											cylinder(h = 2.4999999999999996, r = 1.5);
										}
									}
									union();
								}
							}
						}
						translate(v = [-9.0, -110.9, 9.6]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union() {
										translate(v = [0, 0, -2.4999999999999996]) {
											cylinder(h = 2.4999999999999996, r = 1.5);
										}
										translate(v = [0, 0, -1.9]) {
											cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
										}
										cylinder(h = 250, r = 3.6);
										translate(v = [0, 0, -2.4999999999999996]) {
											cylinder(h = 2.4999999999999996, r = 1.8);
										}
										translate(v = [0, 0, -2.4999999999999996]) {
											cylinder(h = 2.4999999999999996, r = 1.5);
										}
									}
									union();
								}
							}
						}
						translate(v = [34.95, 9.0, 9.6]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union() {
										translate(v = [0, 0, -2.4999999999999996]) {
											cylinder(h = 2.4999999999999996, r = 1.5);
										}
										translate(v = [0, 0, -1.9]) {
											cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
										}
										cylinder(h = 250, r = 3.6);
										translate(v = [0, 0, -2.4999999999999996]) {
											cylinder(h = 2.4999999999999996, r = 1.8);
										}
										translate(v = [0, 0, -2.4999999999999996]) {
											cylinder(h = 2.4999999999999996, r = 1.5);
										}
									}
									union();
								}
							}
						}
						translate(v = [72.92500000000001, 9.0, 9.6]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union() {
										translate(v = [0, 0, -2.4999999999999996]) {
											cylinder(h = 2.4999999999999996, r = 1.5);
										}
										translate(v = [0, 0, -1.9]) {
											cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
										}
										cylinder(h = 250, r = 3.6);
										translate(v = [0, 0, -2.4999999999999996]) {
											cylinder(h = 2.4999999999999996, r = 1.8);
										}
										translate(v = [0, 0, -2.4999999999999996]) {
											cylinder(h = 2.4999999999999996, r = 1.5);
										}
									}
									union();
								}
							}
						}
						translate(v = [110.9, 9.0, 9.6]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union() {
										translate(v = [0, 0, -2.4999999999999996]) {
											cylinder(h = 2.4999999999999996, r = 1.5);
										}
										translate(v = [0, 0, -1.9]) {
											cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
										}
										cylinder(h = 250, r = 3.6);
										translate(v = [0, 0, -2.4999999999999996]) {
											cylinder(h = 2.4999999999999996, r = 1.8);
										}
										translate(v = [0, 0, -2.4999999999999996]) {
											cylinder(h = 2.4999999999999996, r = 1.5);
										}
									}
									union();
								}
							}
						}
						translate(v = [7.5, -127.5, -0.1]) {
							cylinder(h = 10.2, r = 3.25);
						}
						translate(v = [22.5, -127.5, -0.1]) {
							cylinder(h = 10.2, r = 3.25);
						}
						translate(v = [37.5, -127.5, -0.1]) {
							cylinder(h = 10.2, r = 3.25);
						}
						translate(v = [52.5, -127.5, -0.1]) {
							cylinder(h = 10.2, r = 3.25);
						}
						translate(v = [67.5, -127.5, -0.1]) {
							cylinder(h = 10.2, r = 3.25);
						}
						translate(v = [82.5, -127.5, -0.1]) {
							cylinder(h = 10.2, r = 3.25);
						}
						translate(v = [97.5, -127.5, -0.1]) {
							cylinder(h = 10.2, r = 3.25);
						}
						translate(v = [112.5, -127.5, -0.1]) {
							cylinder(h = 10.2, r = 3.25);
						}
						translate(v = [127.5, -127.5, -0.1]) {
							cylinder(h = 10.2, r = 3.25);
						}
						translate(v = [127.5, -112.5, -0.1]) {
							cylinder(h = 10.2, r = 3.25);
						}
						translate(v = [127.5, -97.5, -0.1]) {
							cylinder(h = 10.2, r = 3.25);
						}
						translate(v = [127.5, -82.5, -0.1]) {
							cylinder(h = 10.2, r = 3.25);
						}
						translate(v = [127.5, -67.5, -0.1]) {
							cylinder(h = 10.2, r = 3.25);
						}
						translate(v = [127.5, -52.5, -0.1]) {
							cylinder(h = 10.2, r = 3.25);
						}
						translate(v = [127.5, -37.5, -0.1]) {
							cylinder(h = 10.2, r = 3.25);
						}
						translate(v = [127.5, -22.5, -0.1]) {
							cylinder(h = 10.2, r = 3.25);
						}
						translate(v = [127.5, -7.5, -0.1]) {
							cylinder(h = 10.2, r = 3.25);
						}
						translate(v = [15.0, -127.5, -0.1]) {
							cylinder(h = 10.2, r = 1.8);
						}
						translate(v = [30.0, -127.5, -0.1]) {
							cylinder(h = 10.2, r = 1.8);
						}
						translate(v = [45.0, -127.5, -0.1]) {
							cylinder(h = 10.2, r = 1.8);
						}
						translate(v = [60.0, -127.5, -0.1]) {
							cylinder(h = 10.2, r = 1.8);
						}
						translate(v = [75.0, -127.5, -0.1]) {
							cylinder(h = 10.2, r = 1.8);
						}
						translate(v = [90.0, -127.5, -0.1]) {
							cylinder(h = 10.2, r = 1.8);
						}
						translate(v = [105.0, -127.5, -0.1]) {
							cylinder(h = 10.2, r = 1.8);
						}
						translate(v = [120.0, -127.5, -0.1]) {
							cylinder(h = 10.2, r = 1.8);
						}
						translate(v = [127.5, -120.0, -0.1]) {
							cylinder(h = 10.2, r = 1.8);
						}
						translate(v = [127.5, -105.0, -0.1]) {
							cylinder(h = 10.2, r = 1.8);
						}
						translate(v = [127.5, -90.0, -0.1]) {
							cylinder(h = 10.2, r = 1.8);
						}
						translate(v = [127.5, -75.0, -0.1]) {
							cylinder(h = 10.2, r = 1.8);
						}
						translate(v = [127.5, -60.0, -0.1]) {
							cylinder(h = 10.2, r = 1.8);
						}
						translate(v = [127.5, -45.0, -0.1]) {
							cylinder(h = 10.2, r = 1.8);
						}
						translate(v = [127.5, -30.0, -0.1]) {
							cylinder(h = 10.2, r = 1.8);
						}
						translate(v = [127.5, -15.0, -0.1]) {
							cylinder(h = 10.2, r = 1.8);
						}
						translate(v = [115.57, -43.18, -0.1]) {
							cylinder(h = 10.2, r = 1.8);
						}
						translate(v = [115.57, -115.57, -0.1]) {
							cylinder(h = 10.2, r = 1.8);
						}
					}
				}
			}
		}
	}
	union();
}
