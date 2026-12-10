$fn = 50;

difference() {
	union() {
		translate(v = [0, 0, 113.0]) {
			rotate(a = [180, 0, 0]) {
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
										translate(v = [-2.875, -5.0, -0.3]) {
											cube(size = [5.75, 10, 0.3]);
										}
										translate(v = [-2.875, -2.875, -0.6]) {
											cube(size = [5.75, 5.75, 0.3]);
										}
										translate(v = [-2.875, -5.0, 5.6]) {
											cube(size = [5.75, 10, 0.3]);
										}
										translate(v = [-2.875, -2.875, 5.8999999999999995]) {
											cube(size = [5.75, 5.75, 0.3]);
										}
									}
									union();
								}
							}
						}
						translate(v = [0, 0, -0.1]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union() {
										translate(v = [-2.875, -5.0, -0.3]) {
											cube(size = [5.75, 10, 0.3]);
										}
										translate(v = [-2.875, -2.875, -0.6]) {
											cube(size = [5.75, 5.75, 0.3]);
										}
										translate(v = [-2.875, -5.0, 5.6]) {
											cube(size = [5.75, 10, 0.3]);
										}
										translate(v = [-2.875, -2.875, 5.8999999999999995]) {
											cube(size = [5.75, 5.75, 0.3]);
										}
									}
									union();
								}
							}
						}
						translate(v = [0, 0, -0.1]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union() {
										linear_extrude(height = 5.6) {
											polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
										}
										translate(v = [-2.875, -5.0, -0.3]) {
											cube(size = [5.75, 10, 0.3]);
										}
										translate(v = [-2.875, -2.875, -0.6]) {
											cube(size = [5.75, 5.75, 0.3]);
										}
										translate(v = [-2.875, -5.0, 5.6]) {
											cube(size = [5.75, 10, 0.3]);
										}
										translate(v = [-2.875, -2.875, 5.8999999999999995]) {
											cube(size = [5.75, 5.75, 0.3]);
										}
									}
									union();
								}
							}
						}
						translate(v = [0, 0, 8.5]) {
							cylinder(h = 113.0, r = 7.0);
						}
						translate(v = [0, 0, -0.1]) {
							cylinder(h = 8.7, r = 3.25);
						}
						translate(v = [-15.0, -15.0, 109.9]) {
							cylinder(h = 3.2, r = 3.25);
						}
						translate(v = [-15.0, 0.0, 109.9]) {
							cylinder(h = 3.2, r = 3.25);
						}
						translate(v = [-15.0, 15.0, 109.9]) {
							cylinder(h = 3.2, r = 3.25);
						}
						translate(v = [0.0, -15.0, 109.9]) {
							cylinder(h = 3.2, r = 3.25);
						}
						translate(v = [0.0, 15.0, 109.9]) {
							cylinder(h = 3.2, r = 3.25);
						}
						translate(v = [15.0, -15.0, 109.9]) {
							cylinder(h = 3.2, r = 3.25);
						}
						translate(v = [15.0, 0.0, 109.9]) {
							cylinder(h = 3.2, r = 3.25);
						}
						translate(v = [15.0, 15.0, 109.9]) {
							cylinder(h = 3.2, r = 3.25);
						}
						translate(v = [-15.0, -7.5, 109.9]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [-15.0, 7.5, 109.9]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [-7.5, -15.0, 109.9]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [-7.5, 15.0, 109.9]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [7.5, -15.0, 109.9]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [7.5, 15.0, 109.9]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [15.0, -7.5, 109.9]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [15.0, 7.5, 109.9]) {
							cylinder(h = 3.2, r = 1.8);
						}
					}
				}
			}
		}
		translate(v = [0, 0, 113.0]) {
			rotate(a = [180, 0, 0]) {
				difference() {
					union() {
						translate(v = [54.0, 0, 0.0]) {
							cylinder(h = 110.1, r = 13.2);
						}
						translate(v = [54.0, 0, 110.0]) {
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
						translate(v = [54.0, 0, 7.0]) {
							cylinder(h = 113.0, r = 10.2);
						}
						translate(v = [54.0, 0, 3.0]) {
							linear_extrude(height = 4.1) {
								polygon(points = [[5.917840259193665, 0.0], [2.958920129596833, 5.125], [-2.958920129596831, 5.125000000000001], [-5.917840259193665, 7.247264131286864e-16], [-2.958920129596835, -5.125], [2.9589201295968284, -5.125000000000003]]);
							}
						}
						translate(v = [51.125, -5.0, 2.7]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [51.125, -2.875, 2.4000000000000004]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [39.0, -15.0, 109.9]) {
							cylinder(h = 3.2, r = 3.25);
						}
						translate(v = [39.0, 15.0, 109.9]) {
							cylinder(h = 3.2, r = 3.25);
						}
						translate(v = [69.0, -15.0, 109.9]) {
							cylinder(h = 3.2, r = 3.25);
						}
						translate(v = [69.0, 15.0, 109.9]) {
							cylinder(h = 3.2, r = 3.25);
						}
						translate(v = [39.0, -7.5, 109.9]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [39.0, 7.5, 109.9]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [46.5, -15.0, 109.9]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [46.5, 15.0, 109.9]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [61.5, -15.0, 109.9]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [61.5, 15.0, 109.9]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [69.0, -7.5, 109.9]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [69.0, 7.5, 109.9]) {
							cylinder(h = 3.2, r = 1.8);
						}
					}
				}
			}
		}
	}
	union();
}
