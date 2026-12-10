# MicroATX skeleton motherboard mounting plate, four piece

![Assembled plate](3dpr.png)

The 18 × 18 OOBB plate measures 269 × 269 × 10 mm assembled. It has 68 M6 and 64 M3 perimeter holes. The four individual pieces fit a 256 mm square print bed.

The M3 and M6 hole rows sit in a 14 mm perimeter band. Alternate M6 holes have underside hex nut pockets with flats parallel to the edge and `overhang=True`. The 14 mm standoff ribs meet the frame at right angles and have rounded free ends. Both halves of each lap are 14 mm wide, with square roots and R7 tips. The open areas give access to the underside of the board.

## Print files

- [North West quadrant](3dpr_north_west.stl)
- [North East quadrant](3dpr_north_east.stl)
- [South West quadrant](3dpr_south_west.stl)
- [South East quadrant](3dpr_south_east.stl)

[Four-piece print set for splitting in a slicer](3dpr.stl) · [Assembled reference](3dpr_assembled.stl)

## Assembly

1. Print each quadrant in the supplied orientation. The two quadrants with upper tabs are already upside down for printing.
2. Insert 12 M3 hex nuts into the underside pockets at the lap joints. Set the tabbed quadrants into the matching recesses and join them from above using 12 M3 × 6 mm countersunk screws.
3. Fit M3 hex nuts under the standoff positions that match your actual motherboard. The plate supports positions B, C, F, H, J, L, M, R, S. Use male-female M3 standoffs with at least 4.4 mm of male thread and check PCB underside clearance before fitting the board.

The underside joint and standoff nut pockets use `overhang=True`. The nominal screw reach into the joint nut is 2.4 mm. Physical fit has yet to be tested.

## Source and regeneration

The board follows the [generic computer catalogue record](https://github.com/oomlout/oomp_computer_version_5/tree/main/parts/computer_component_mother_board_micro_atx). [microATX Motherboard Interface Specification v1.2, Figures 2 and 3](https://xdevs.com/doc/_PC_HW/Form_factors/matxspe1.2.pdf#page=12)

Run `python action_make_all.py` to regenerate the assembly and the individual quadrants. To refresh the mounting pattern after a computer catalogue edit, rebuild the computer record and run `python working_populate_mother_board_plate.py` here before make-all.

For another board size, pass its catalogue record and OOBB grid width and height to `make_part` in [working_populate_mother_board_plate.py](../../working_populate_mother_board_plate.py). Set the plate thickness, perimeter band, rib width and lap width in the same declaration.
