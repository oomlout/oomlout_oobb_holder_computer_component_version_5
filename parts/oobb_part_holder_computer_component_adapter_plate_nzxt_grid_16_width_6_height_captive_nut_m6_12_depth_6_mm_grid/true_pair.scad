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
		translate(v = [0, 99.0, 0]) {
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
		translate(v = [-112.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-112.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-112.5, -7.5, 9.0]) {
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
		translate(v = [-112.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-112.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-112.5, 7.5, 9.0]) {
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
		translate(v = [-112.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-112.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-112.5, 22.5, 9.0]) {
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
		translate(v = [-112.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-112.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-97.5, -37.5, 9.0]) {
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
		translate(v = [-97.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-97.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-97.5, -22.5, 9.0]) {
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
		translate(v = [-97.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-97.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-97.5, -7.5, 9.0]) {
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
		translate(v = [-97.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-97.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-97.5, 7.5, 9.0]) {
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
		translate(v = [-97.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-97.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-97.5, 22.5, 9.0]) {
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
		translate(v = [-97.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-97.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-97.5, 37.5, 9.0]) {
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
		translate(v = [-97.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-97.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-82.5, -37.5, 9.0]) {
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
		translate(v = [-82.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-82.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-82.5, -22.5, 9.0]) {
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
		translate(v = [-82.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-82.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-82.5, -7.5, 9.0]) {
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
		translate(v = [-82.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-82.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-82.5, 7.5, 9.0]) {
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
		translate(v = [-82.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-82.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-82.5, 22.5, 9.0]) {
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
		translate(v = [-82.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-82.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-82.5, 37.5, 9.0]) {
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
		translate(v = [-82.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-82.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-67.5, -37.5, 9.0]) {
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
		translate(v = [-67.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-67.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-67.5, -22.5, 9.0]) {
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
		translate(v = [-67.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-67.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-67.5, -7.5, 9.0]) {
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
		translate(v = [-67.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-67.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-67.5, 7.5, 9.0]) {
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
		translate(v = [-67.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-67.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-67.5, 22.5, 9.0]) {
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
		translate(v = [-67.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-67.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-67.5, 37.5, 9.0]) {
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
		translate(v = [-67.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-67.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-52.5, -37.5, 9.0]) {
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
		translate(v = [-52.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-52.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-52.5, -22.5, 9.0]) {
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
		translate(v = [-52.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-52.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-52.5, -7.5, 9.0]) {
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
		translate(v = [-52.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-52.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-52.5, 7.5, 9.0]) {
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
		translate(v = [-52.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-52.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-52.5, 22.5, 9.0]) {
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
		translate(v = [-52.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-52.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-52.5, 37.5, 9.0]) {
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
		translate(v = [-52.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-52.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-37.5, -37.5, 9.0]) {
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
		translate(v = [-37.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-37.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-37.5, -22.5, 9.0]) {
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
		translate(v = [-37.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-37.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-37.5, -7.5, 9.0]) {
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
		translate(v = [-37.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-37.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-37.5, 7.5, 9.0]) {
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
		translate(v = [-37.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-37.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-37.5, 22.5, 9.0]) {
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
		translate(v = [-37.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-37.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-37.5, 37.5, 9.0]) {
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
		translate(v = [-37.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-37.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-22.5, -37.5, 9.0]) {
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
		translate(v = [-22.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-22.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-22.5, -22.5, 9.0]) {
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
		translate(v = [-22.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-22.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-22.5, -7.5, 9.0]) {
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
		translate(v = [-22.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-22.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-22.5, 7.5, 9.0]) {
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
		translate(v = [-22.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-22.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-22.5, 22.5, 9.0]) {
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
		translate(v = [-22.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-22.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-22.5, 37.5, 9.0]) {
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
		translate(v = [-22.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-22.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, -37.5, 9.0]) {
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
		translate(v = [-7.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, -22.5, 9.0]) {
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
		translate(v = [-7.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, -7.5, 9.0]) {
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
		translate(v = [-7.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, 7.5, 9.0]) {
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
		translate(v = [-7.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, 22.5, 9.0]) {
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
		translate(v = [-7.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, 37.5, 9.0]) {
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
		translate(v = [-7.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, -37.5, 9.0]) {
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
		translate(v = [7.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, -22.5, 9.0]) {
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
		translate(v = [7.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, -7.5, 9.0]) {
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
		translate(v = [7.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, 7.5, 9.0]) {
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
		translate(v = [7.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, 22.5, 9.0]) {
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
		translate(v = [7.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, 37.5, 9.0]) {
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
		translate(v = [7.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [22.5, -37.5, 9.0]) {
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
		translate(v = [22.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [22.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [22.5, -22.5, 9.0]) {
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
		translate(v = [22.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [22.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [22.5, -7.5, 9.0]) {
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
		translate(v = [22.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [22.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [22.5, 7.5, 9.0]) {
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
		translate(v = [22.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [22.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [22.5, 22.5, 9.0]) {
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
		translate(v = [22.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [22.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [22.5, 37.5, 9.0]) {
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
		translate(v = [22.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [22.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [37.5, -37.5, 9.0]) {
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
		translate(v = [37.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [37.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [37.5, -22.5, 9.0]) {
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
		translate(v = [37.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [37.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [37.5, -7.5, 9.0]) {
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
		translate(v = [37.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [37.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [37.5, 7.5, 9.0]) {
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
		translate(v = [37.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [37.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [37.5, 22.5, 9.0]) {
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
		translate(v = [37.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [37.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [37.5, 37.5, 9.0]) {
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
		translate(v = [37.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [37.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [52.5, -37.5, 9.0]) {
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
		translate(v = [52.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [52.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [52.5, -22.5, 9.0]) {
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
		translate(v = [52.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [52.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [52.5, -7.5, 9.0]) {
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
		translate(v = [52.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [52.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [52.5, 7.5, 9.0]) {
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
		translate(v = [52.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [52.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [52.5, 22.5, 9.0]) {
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
		translate(v = [52.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [52.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [52.5, 37.5, 9.0]) {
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
		translate(v = [52.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [52.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [67.5, -37.5, 9.0]) {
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
		translate(v = [67.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [67.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [67.5, -22.5, 9.0]) {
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
		translate(v = [67.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [67.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [67.5, -7.5, 9.0]) {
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
		translate(v = [67.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [67.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [67.5, 7.5, 9.0]) {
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
		translate(v = [67.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [67.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [67.5, 22.5, 9.0]) {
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
		translate(v = [67.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [67.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [67.5, 37.5, 9.0]) {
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
		translate(v = [67.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [67.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [82.5, -37.5, 9.0]) {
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
		translate(v = [82.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [82.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [82.5, -22.5, 9.0]) {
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
		translate(v = [82.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [82.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [82.5, -7.5, 9.0]) {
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
		translate(v = [82.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [82.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [82.5, 7.5, 9.0]) {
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
		translate(v = [82.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [82.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [82.5, 22.5, 9.0]) {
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
		translate(v = [82.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [82.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [82.5, 37.5, 9.0]) {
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
		translate(v = [82.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [82.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [97.5, -37.5, 9.0]) {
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
		translate(v = [97.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [97.5, -37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [97.5, -22.5, 9.0]) {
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
		translate(v = [97.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [97.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [97.5, -7.5, 9.0]) {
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
		translate(v = [97.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [97.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [97.5, 7.5, 9.0]) {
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
		translate(v = [97.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [97.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [97.5, 22.5, 9.0]) {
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
		translate(v = [97.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [97.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [97.5, 37.5, 9.0]) {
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
		translate(v = [97.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [97.5, 37.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [112.5, -22.5, 9.0]) {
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
		translate(v = [112.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [112.5, -22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [112.5, -7.5, 9.0]) {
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
		translate(v = [112.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [112.5, -7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [112.5, 7.5, 9.0]) {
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
		translate(v = [112.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [112.5, 7.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [112.5, 22.5, 9.0]) {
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
		translate(v = [112.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [112.5, 22.5, 9.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-90.0, -30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						linear_extrude(height = 2.5) {
							polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-90.0, -30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-90.0, -30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-90.0, 30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						linear_extrude(height = 2.5) {
							polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-90.0, 30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-90.0, 30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-30.0, -30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						linear_extrude(height = 2.5) {
							polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-30.0, -30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-30.0, -30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-30.0, 30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						linear_extrude(height = 2.5) {
							polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-30.0, 30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-30.0, 30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [30.0, -30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						linear_extrude(height = 2.5) {
							polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [30.0, -30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [30.0, -30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [30.0, 30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						linear_extrude(height = 2.5) {
							polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [30.0, 30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [30.0, 30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [90.0, -30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						linear_extrude(height = 2.5) {
							polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [90.0, -30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [90.0, -30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [90.0, 30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						linear_extrude(height = 2.5) {
							polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [90.0, 30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [90.0, 30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-111.0, 63.0, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.0);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.25);
						}
						translate(v = [0, 0, -2.3]) {
							cylinder(h = 2.3, r1 = 2.0, r2 = 4.1);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.0);
						}
					}
					union();
				}
			}
		}
		translate(v = [-111.0, 135.0, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.0);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.25);
						}
						translate(v = [0, 0, -2.3]) {
							cylinder(h = 2.3, r1 = 2.0, r2 = 4.1);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.0);
						}
					}
					union();
				}
			}
		}
		translate(v = [111.0, 63.0, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.0);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.25);
						}
						translate(v = [0, 0, -2.3]) {
							cylinder(h = 2.3, r1 = 2.0, r2 = 4.1);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.0);
						}
					}
					union();
				}
			}
		}
		translate(v = [111.0, 135.0, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.0);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.25);
						}
						translate(v = [0, 0, -2.3]) {
							cylinder(h = 2.3, r1 = 2.0, r2 = 4.1);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 2.0);
						}
					}
					union();
				}
			}
		}
		translate(v = [-90.0, 69.0, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [0, 0, -1.7]) {
							cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [-90.0, 129.0, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [0, 0, -1.7]) {
							cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [-30.0, 69.0, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [0, 0, -1.7]) {
							cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [-30.0, 129.0, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [0, 0, -1.7]) {
							cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [30.0, 69.0, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [0, 0, -1.7]) {
							cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [30.0, 129.0, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [0, 0, -1.7]) {
							cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [90.0, 69.0, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [0, 0, -1.7]) {
							cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [90.0, 129.0, 3.0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.5);
						}
						translate(v = [0, 0, -3.2]) {
							cylinder(h = 3.2, r = 1.8);
						}
						translate(v = [0, 0, -1.7]) {
							cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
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
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-112.5, -7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-112.5, 7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-112.5, 22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-97.5, -37.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-97.5, -22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-97.5, -7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-97.5, 7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-97.5, 22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-97.5, 37.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-82.5, -37.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-82.5, -22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-82.5, -7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-82.5, 7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-82.5, 22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-82.5, 37.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-67.5, -37.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-67.5, -22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-67.5, -7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-67.5, 7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-67.5, 22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-67.5, 37.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-52.5, -37.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-52.5, -22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-52.5, -7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-52.5, 7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-52.5, 22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-52.5, 37.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-37.5, -37.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-37.5, -22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-37.5, -7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-37.5, 7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-37.5, 22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-37.5, 37.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-22.5, -37.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-22.5, -22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-22.5, -7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-22.5, 7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-22.5, 22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-22.5, 37.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-7.5, -37.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-7.5, -22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-7.5, -7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-7.5, 7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-7.5, 22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-7.5, 37.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [7.5, -37.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [7.5, -22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [7.5, -7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [7.5, 7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [7.5, 22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [7.5, 37.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [22.5, -37.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [22.5, -22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [22.5, -7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [22.5, 7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [22.5, 22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [22.5, 37.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [37.5, -37.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [37.5, -22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [37.5, -7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [37.5, 7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [37.5, 22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [37.5, 37.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [52.5, -37.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [52.5, -22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [52.5, -7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [52.5, 7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [52.5, 22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [52.5, 37.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [67.5, -37.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [67.5, -22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [67.5, -7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [67.5, 7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [67.5, 22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [67.5, 37.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [82.5, -37.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [82.5, -22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [82.5, -7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [82.5, 7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [82.5, 22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [82.5, 37.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [97.5, -37.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [97.5, -22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [97.5, -7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [97.5, 7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [97.5, 22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [97.5, 37.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [112.5, -22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [112.5, -7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [112.5, 7.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [112.5, 22.5, -0.1]) {
			cylinder(h = 9.2, r = 3.0);
		}
		translate(v = [-111.0, -36.0, -0.1]) {
			cylinder(h = 9.2, r = 2.0);
		}
		translate(v = [-111.0, 36.0, -0.1]) {
			cylinder(h = 9.2, r = 2.0);
		}
		translate(v = [111.0, -36.0, -0.1]) {
			cylinder(h = 9.2, r = 2.0);
		}
		translate(v = [111.0, 36.0, -0.1]) {
			cylinder(h = 9.2, r = 2.0);
		}
		translate(v = [-90.0, -30.0, -0.1]) {
			cylinder(h = 9.2, r = 1.5);
		}
		translate(v = [-90.0, 30.0, -0.1]) {
			cylinder(h = 9.2, r = 1.5);
		}
		translate(v = [-30.0, -30.0, -0.1]) {
			cylinder(h = 9.2, r = 1.5);
		}
		translate(v = [-30.0, 30.0, -0.1]) {
			cylinder(h = 9.2, r = 1.5);
		}
		translate(v = [30.0, -30.0, -0.1]) {
			cylinder(h = 9.2, r = 1.5);
		}
		translate(v = [30.0, 30.0, -0.1]) {
			cylinder(h = 9.2, r = 1.5);
		}
		translate(v = [90.0, -30.0, -0.1]) {
			cylinder(h = 9.2, r = 1.5);
		}
		translate(v = [90.0, 30.0, -0.1]) {
			cylinder(h = 9.2, r = 1.5);
		}
		translate(v = [-112.5, 76.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-112.5, 91.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-112.5, 106.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-112.5, 121.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-97.5, 61.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-97.5, 76.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-97.5, 91.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-97.5, 106.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-97.5, 121.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-97.5, 136.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-82.5, 61.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-82.5, 76.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-82.5, 91.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-82.5, 106.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-82.5, 121.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-82.5, 136.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-67.5, 61.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-67.5, 76.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-67.5, 91.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-67.5, 106.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-67.5, 121.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-67.5, 136.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-52.5, 61.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-52.5, 76.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-52.5, 91.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-52.5, 106.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-52.5, 121.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-52.5, 136.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-37.5, 61.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-37.5, 76.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-37.5, 91.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-37.5, 106.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-37.5, 121.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-37.5, 136.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-22.5, 61.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-22.5, 76.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-22.5, 91.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-22.5, 106.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-22.5, 121.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-22.5, 136.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-7.5, 61.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-7.5, 76.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-7.5, 91.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-7.5, 106.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-7.5, 121.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [-7.5, 136.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [7.5, 61.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [7.5, 76.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [7.5, 91.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [7.5, 106.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [7.5, 121.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [7.5, 136.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [22.5, 61.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [22.5, 76.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [22.5, 91.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [22.5, 106.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [22.5, 121.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [22.5, 136.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [37.5, 61.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [37.5, 76.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [37.5, 91.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [37.5, 106.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [37.5, 121.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [37.5, 136.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [52.5, 61.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [52.5, 76.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [52.5, 91.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [52.5, 106.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [52.5, 121.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [52.5, 136.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [67.5, 61.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [67.5, 76.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [67.5, 91.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [67.5, 106.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [67.5, 121.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [67.5, 136.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [82.5, 61.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [82.5, 76.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [82.5, 91.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [82.5, 106.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [82.5, 121.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [82.5, 136.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [97.5, 61.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [97.5, 76.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [97.5, 91.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [97.5, 106.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [97.5, 121.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [97.5, 136.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [112.5, 76.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [112.5, 91.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [112.5, 106.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
		translate(v = [112.5, 121.5, -0.1]) {
			cylinder(h = 3.2, r = 3.0);
		}
	}
}
