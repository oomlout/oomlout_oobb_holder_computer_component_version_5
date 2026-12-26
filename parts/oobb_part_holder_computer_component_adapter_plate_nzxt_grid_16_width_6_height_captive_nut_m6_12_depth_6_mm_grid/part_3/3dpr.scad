$fn = 50;

module oobb_rounded_rectangle_edges(size, radius, radius_top, radius_bottom) {
      rt=radius_top; rb=radius_bottom; depth=size[2]; n=16;
      lower=rb==0 ? [[radius,0]] :
        [for(i=[0:n]) let(a=-90+90*i/n) [radius-rb+rb*cos(a),rb+rb*sin(a)]];
      upper=rt==0 ? [[radius,depth]] :
        [for(i=[0:n]) let(a=90*i/n) [radius-rt+rt*cos(a),depth-rt+rt*sin(a)]];
      hull() for(x=[-size[0]/2+radius,size[0]/2-radius])
        for(y=[-size[1]/2+radius,size[1]/2-radius])
          translate([x,y,0]) rotate_extrude()
            polygon(concat([[0,0]],lower,upper,[[0,depth]]));
    }

difference() {
	union() {
		translate(v = [0, 0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						oobb_rounded_rectangle_edges(radius = 5, radius_bottom = 0, radius_top = 1.5, size = [239, 89, 3.0]);
					}
					union();
				}
			}
		}
	}
	union() {
		translate(v = [-111.0, -36.0, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.0);
						}
						translate(v = [0, 0, -2.5]) {
							cylinder(h = 2.5, r1 = 2.25, r2 = 4.7);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.25);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.0);
						}
					}
					union();
				}
			}
		}
		translate(v = [-111.0, 36.0, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.0);
						}
						translate(v = [0, 0, -2.5]) {
							cylinder(h = 2.5, r1 = 2.25, r2 = 4.7);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.25);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.0);
						}
					}
					union();
				}
			}
		}
		translate(v = [111.0, -36.0, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.0);
						}
						translate(v = [0, 0, -2.5]) {
							cylinder(h = 2.5, r1 = 2.25, r2 = 4.7);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.25);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.0);
						}
					}
					union();
				}
			}
		}
		translate(v = [111.0, 36.0, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.0);
						}
						translate(v = [0, 0, -2.5]) {
							cylinder(h = 2.5, r1 = 2.25, r2 = 4.7);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.25);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.0);
						}
					}
					union();
				}
			}
		}
		translate(v = [-90.0, -30.0, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [-90.0, 30.0, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [-30.0, -30.0, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [-30.0, 30.0, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [30.0, -30.0, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [30.0, 30.0, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [90.0, -30.0, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [90.0, 30.0, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [-112.5, -22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-112.5, -7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-112.5, 7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-112.5, 22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-97.5, -37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-97.5, -22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-97.5, -7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-97.5, 7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-97.5, 22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-97.5, 37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-82.5, -37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-82.5, -22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-82.5, -7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-82.5, 7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-82.5, 22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-82.5, 37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-67.5, -37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-67.5, -22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-67.5, -7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-67.5, 7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-67.5, 22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-67.5, 37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-52.5, -37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-52.5, -22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-52.5, -7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-52.5, 7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-52.5, 22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-52.5, 37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-37.5, -37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-37.5, -22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-37.5, -7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-37.5, 7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-37.5, 22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-37.5, 37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-22.5, -37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-22.5, -22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-22.5, -7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-22.5, 7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-22.5, 22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-22.5, 37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-7.5, -37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-7.5, -22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-7.5, -7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-7.5, 7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-7.5, 22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [-7.5, 37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [7.5, -37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [7.5, -22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [7.5, -7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [7.5, 7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [7.5, 22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [7.5, 37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [22.5, -37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [22.5, -22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [22.5, -7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [22.5, 7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [22.5, 22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [22.5, 37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [37.5, -37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [37.5, -22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [37.5, -7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [37.5, 7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [37.5, 22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [37.5, 37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [52.5, -37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [52.5, -22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [52.5, -7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [52.5, 7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [52.5, 22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [52.5, 37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [67.5, -37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [67.5, -22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [67.5, -7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [67.5, 7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [67.5, 22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [67.5, 37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [82.5, -37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [82.5, -22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [82.5, -7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [82.5, 7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [82.5, 22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [82.5, 37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [97.5, -37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [97.5, -22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [97.5, -7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [97.5, 7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [97.5, 22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [97.5, 37.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [112.5, -22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [112.5, -7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [112.5, 7.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
		translate(v = [112.5, 22.5, -0.1]) {
			cylinder(h = 3.2, r = 3.25);
		}
	}
}
