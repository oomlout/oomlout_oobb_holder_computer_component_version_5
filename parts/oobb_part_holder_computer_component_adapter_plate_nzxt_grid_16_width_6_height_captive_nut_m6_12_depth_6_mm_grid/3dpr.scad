$fn = 50;

use <../scad_reference/oobb_rounded_rectangle_edges.scad>;

difference() {
	union() {
		translate(v = [0, 0, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						oobb_rounded_rectangle_edges(radius = 5, radius_bottom = 0, radius_top = 1.5, size = [239, 89, 3.0]);
					}
					union();
				}
			}
		}
		hull() {
			translate(v = [-114.5, 39.5, 0]) {
				cylinder(h = 9.0, r = 5);
			}
			translate(v = [114.5, 39.5, 0]) {
				cylinder(h = 9.0, r = 5);
			}
			translate(v = [-114.5, -39.5, 0]) {
				cylinder(h = 9.0, r = 5);
			}
			translate(v = [114.5, -39.5, 0]) {
				cylinder(h = 9.0, r = 5);
			}
		}
	}
	union() {
		translate(v = [-112.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-112.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-112.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-112.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-112.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-112.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-112.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-112.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-112.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-112.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-112.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-112.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-97.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-97.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-97.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-97.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-97.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-97.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-97.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-97.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-97.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-97.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-97.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-97.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-97.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-97.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-97.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-97.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-97.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-97.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-82.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-82.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-82.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-82.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-82.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-82.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-82.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-82.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-82.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-82.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-82.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-82.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-82.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-82.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-82.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-82.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-82.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-82.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-67.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-67.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-67.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-67.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-67.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-67.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-67.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-67.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-67.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-67.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-67.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-67.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-67.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-67.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-67.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-67.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-67.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-67.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-52.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-52.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-52.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-52.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-52.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-52.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-52.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-52.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-52.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-52.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-52.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-52.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-52.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-52.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-52.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-52.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-52.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-52.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-37.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-37.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-37.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-37.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-37.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-37.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-37.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-37.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-37.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-37.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-37.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-37.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-37.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-37.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-37.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-37.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-37.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-37.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-22.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-22.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-22.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-22.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-22.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-22.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-22.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-22.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-22.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-22.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-22.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-22.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-22.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-22.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-22.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-22.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-22.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-22.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [22.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [22.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [22.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [22.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [22.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [22.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [22.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [22.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [22.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [22.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [22.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [22.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [22.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [22.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [22.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [22.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [22.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [22.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [37.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [37.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [37.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [37.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [37.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [37.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [37.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [37.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [37.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [37.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [37.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [37.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [37.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [37.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [37.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [37.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [37.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [37.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [52.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [52.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [52.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [52.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [52.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [52.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [52.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [52.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [52.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [52.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [52.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [52.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [52.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [52.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [52.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [52.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [52.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [52.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [67.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [67.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [67.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [67.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [67.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [67.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [67.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [67.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [67.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [67.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [67.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [67.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [67.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [67.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [67.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [67.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [67.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [67.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [82.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [82.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [82.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [82.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [82.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [82.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [82.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [82.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [82.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [82.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [82.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [82.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [82.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [82.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [82.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [82.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [82.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [82.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [97.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [97.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [97.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [97.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [97.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [97.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [97.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [97.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [97.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [97.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [97.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [97.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [97.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [97.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [97.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [97.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [97.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [97.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [112.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [112.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [112.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [112.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [112.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [112.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [112.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [112.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [112.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [112.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [112.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -5.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -5.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [112.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-111.0, -36.0, 12.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -12.2]) {
							cylinder(h = 12.2, r = 2.0);
						}
						translate(v = [0, 0, -2.5]) {
							cylinder(h = 2.5, r1 = 2.25, r2 = 4.7);
						}
						translate(v = [0, 0, -12.2]) {
							cylinder(h = 12.2, r = 2.25);
						}
						translate(v = [0, 0, -12.2]) {
							cylinder(h = 12.2, r = 2.0);
						}
					}
					union();
				}
			}
		}
		translate(v = [-111.0, 36.0, 12.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -12.2]) {
							cylinder(h = 12.2, r = 2.0);
						}
						translate(v = [0, 0, -2.5]) {
							cylinder(h = 2.5, r1 = 2.25, r2 = 4.7);
						}
						translate(v = [0, 0, -12.2]) {
							cylinder(h = 12.2, r = 2.25);
						}
						translate(v = [0, 0, -12.2]) {
							cylinder(h = 12.2, r = 2.0);
						}
					}
					union();
				}
			}
		}
		translate(v = [111.0, -36.0, 12.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -12.2]) {
							cylinder(h = 12.2, r = 2.0);
						}
						translate(v = [0, 0, -2.5]) {
							cylinder(h = 2.5, r1 = 2.25, r2 = 4.7);
						}
						translate(v = [0, 0, -12.2]) {
							cylinder(h = 12.2, r = 2.25);
						}
						translate(v = [0, 0, -12.2]) {
							cylinder(h = 12.2, r = 2.0);
						}
					}
					union();
				}
			}
		}
		translate(v = [111.0, 36.0, 12.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -12.2]) {
							cylinder(h = 12.2, r = 2.0);
						}
						translate(v = [0, 0, -2.5]) {
							cylinder(h = 2.5, r1 = 2.25, r2 = 4.7);
						}
						translate(v = [0, 0, -12.2]) {
							cylinder(h = 12.2, r = 2.25);
						}
						translate(v = [0, 0, -12.2]) {
							cylinder(h = 12.2, r = 2.0);
						}
					}
					union();
				}
			}
		}
		translate(v = [-112.5, -22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-112.5, -7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-112.5, 7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-112.5, 22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-97.5, -37.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-97.5, -22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-97.5, -7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-97.5, 7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-97.5, 22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-97.5, 37.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-82.5, -37.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-82.5, -22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-82.5, -7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-82.5, 7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-82.5, 22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-82.5, 37.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-67.5, -37.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-67.5, -22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-67.5, -7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-67.5, 7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-67.5, 22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-67.5, 37.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-52.5, -37.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-52.5, -22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-52.5, -7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-52.5, 7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-52.5, 22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-52.5, 37.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-37.5, -37.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-37.5, -22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-37.5, -7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-37.5, 7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-37.5, 22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-37.5, 37.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-22.5, -37.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-22.5, -22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-22.5, -7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-22.5, 7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-22.5, 22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-22.5, 37.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-7.5, -37.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-7.5, -22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-7.5, -7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-7.5, 7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-7.5, 22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [-7.5, 37.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [7.5, -37.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [7.5, -22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [7.5, -7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [7.5, 7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [7.5, 22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [7.5, 37.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [22.5, -37.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [22.5, -22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [22.5, -7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [22.5, 7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [22.5, 22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [22.5, 37.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [37.5, -37.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [37.5, -22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [37.5, -7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [37.5, 7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [37.5, 22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [37.5, 37.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [52.5, -37.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [52.5, -22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [52.5, -7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [52.5, 7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [52.5, 22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [52.5, 37.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [67.5, -37.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [67.5, -22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [67.5, -7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [67.5, 7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [67.5, 22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [67.5, 37.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [82.5, -37.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [82.5, -22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [82.5, -7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [82.5, 7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [82.5, 22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [82.5, 37.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [97.5, -37.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [97.5, -22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [97.5, -7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [97.5, 7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [97.5, 22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [97.5, 37.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [112.5, -22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [112.5, -7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [112.5, 7.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
		translate(v = [112.5, 22.5, -0.1]) {
			cylinder(h = 12.2, r = 3.25);
		}
	}
}
