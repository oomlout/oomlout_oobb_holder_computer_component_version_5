# ATX and MicroATX skeleton motherboard mounting plate, four piece

<!-- workshop:start -->
[Open assembly guide](https://oomlout.github.io/oomlout_oobb_holder_computer_component_version_5/parts/oobb_part_holder_computer_component_mother_board_atx_mounting_plate_four_piece_style_skeleton_22_width_18_height_10_depth/assembly/assembly_instructions.html) · [Full assembly guide (PDF)](assembly/assembly_instructions.pdf) · [Print project](working.3mf) · [Print layout](3dpr.stl)

[Recreate this exact design](README_AI.md) · [Project overview](../../README.md)
<!-- workshop:end -->

[Open assembly guide](https://oomlout.github.io/oomlout_oobb_holder_computer_component_version_5/parts/oobb_part_holder_computer_component_mother_board_atx_mounting_plate_four_piece_style_skeleton_22_width_18_height_10_depth/assembly/assembly_instructions.html) · [Offline HTML](https://oomlout.github.io/oomlout_oobb_holder_computer_component_version_5/parts/oobb_part_holder_computer_component_mother_board_atx_mounting_plate_four_piece_style_skeleton_22_width_18_height_10_depth/assembly/assembly_instructions.html) · [Full assembly guide (PDF)](assembly/assembly_instructions.pdf)

[Print project](working.3mf) · [Production STL](3dpr.stl) · [OpenSCAD](3dpr.scad) · [Design definition](../../config/part_details/oobb_part_holder_computer_component_mother_board_atx_mounting_plate_four_piece_style_skeleton_22_width_18_height_10_depth/working.yaml) · [Build notes](README_AI.md)

![Assembled plate](3dpr.png)

The 22 × 18 OOBB plate measures 329 × 269 × 10 mm assembled. It has 76 M6 and 72 M3 perimeter holes. The four individual pieces fit a 256 mm square print bed.

The M3 and M6 hole rows sit in a 14 mm perimeter band. Alternate M6 holes have underside hex nut pockets with flats parallel to the edge and `overhang=True`. Print clearance joins the tips of those pockets to adjacent M3 holes near the underside. The 14 mm standoff ribs meet the frame at right angles and have rounded free ends. Both halves of each lap are 14 mm wide, with square roots and R7 tips. The lap pockets stop at least 7 mm short of the perimeter band. The open areas give access to the underside of the board.

## Choosing the standoffs

View the board face with the rear I/O edge at the top, as in the plan view. Each recessed triangle points to a MicroATX hole. Six of these holes also fit ATX. Fit standoffs only where the actual PCB has mounting holes.

| Board | Standoff positions | How to find them |
| --- | --- | --- |
| ATX | A, C, F, G, H, J, K, L, M | Use the unmarked left column and the two rightmost columns. |
| MicroATX | B, C, F, H, J, L, M, R, S | Use the nine holes marked with triangles. |

For ATX, leave B, R and S empty. These are the three marked holes between the left column and the centre seam, away from the seam rail.

## Print files

- [North West quadrant](3dpr_north_west.stl)
- [North East quadrant](3dpr_north_east.stl)
- [South West quadrant](3dpr_south_west.stl)
- [South East quadrant](3dpr_south_east.stl)

[Four-piece print set for splitting in a slicer](3dpr.stl) · [Assembled reference](3dpr_assembled.stl)

## Assembly

1. Print each quadrant in the supplied orientation. The two quadrants with upper tabs are already upside down for printing.
2. Insert 12 M3 hex nuts into the underside pockets at the lap joints. Set the tabbed quadrants into the matching recesses and join them from above using 12 M3 × 6 mm countersunk screws.
3. Fit M3 hex nuts under the standoff positions that match your actual motherboard. The plate supports positions A, C, F, G, H, J, K, L, M, B, R, S. Use male-female M3 standoffs with at least 4.4 mm of male thread and check PCB underside clearance before fitting the board.

The underside joint and standoff nut pockets use `overhang=True`. The nominal screw reach into the joint nut is 2.4 mm. Physical fit has yet to be tested.

## Source and regeneration

[ATX](https://github.com/oomlout/oomp_computer_version_5/tree/main/parts/computer_component_mother_board_atx) and [MicroATX](https://github.com/oomlout/oomp_computer_version_5/tree/main/parts/computer_component_mother_board_micro_atx) share a rear and right edge. The [ATX mounting data](../../source_file/atx_mounting.yaml) comes from Figure 3. [ATX Specification v2.2, Figures 2 and 3](https://analytika.sk/fileadmin/user_upload/developer_specs_atx2_2.PDF#page=10) [microATX Motherboard Interface Specification v1.2, Figures 2 and 3](https://xdevs.com/doc/_PC_HW/Form_factors/matxspe1.2.pdf#page=12)

Run `python action_make_all.py` to regenerate the assembly and the individual quadrants. To refresh the mounting pattern after a computer catalogue edit, rebuild the computer record and run `python working_populate_mother_board_plate.py` here, then transfer the checked dimensions to the design definition before make-all.

For another board size, pass its catalogue record and OOBB grid width and height to `make_part` in [working_populate_mother_board_plate.py](../../working_populate_mother_board_plate.py). Set the plate thickness, perimeter band, rib width, lap width and lap clearance to the perimeter in the same declaration.

## Parts

### Print plates

Bambu Lab P1S · 0.4 mm nozzle · PLA

**[working.3mf](working.3mf)**

| Plate | Design | Pieces | Print notes |
| --- | --- | --- | --- |
| 1 | ATX and MicroATX skeleton motherboard mounting plate, four piece - North west quadrant | 1 | Print all four quadrants for one mounting plate. |
| 2 | ATX and MicroATX skeleton motherboard mounting plate, four piece - North east quadrant | 1 | Print all four quadrants for one mounting plate. |
| 3 | ATX and MicroATX skeleton motherboard mounting plate, four piece - South west quadrant | 1 | Print all four quadrants for one mounting plate. |
| 4 | ATX and MicroATX skeleton motherboard mounting plate, four piece - South east quadrant | 1 | Print all four quadrants for one mounting plate. |

[Plate details (YAML)](plates.yaml)

### Individual pieces

Select a picture or name for the piece files. The printed codes depend on the external oom.lt directory. If a code does not resolve, use the name instead.

| Preview | Piece | Plate | Downloads | Code |
| --- | --- | ---: | --- | --- |
| [<img src="part_1/3dpr.png" width="96" alt="Piece 1">](part_1/) | [1. North west quadrant](part_1/) | 1 | [STL](part_1/3dpr.stl) · [SCAD](part_1/3dpr.scad) | [35xktz_1](https://oom.lt/a/35xktz_1) |
| [<img src="part_2/3dpr.png" width="96" alt="Piece 2">](part_2/) | [2. North east quadrant](part_2/) | 2 | [STL](part_2/3dpr.stl) · [SCAD](part_2/3dpr.scad) | [35xktz_2](https://oom.lt/a/35xktz_2) |
| [<img src="part_3/3dpr.png" width="96" alt="Piece 3">](part_3/) | [3. South west quadrant](part_3/) | 3 | [STL](part_3/3dpr.stl) · [SCAD](part_3/3dpr.scad) | [35xktz_3](https://oom.lt/a/35xktz_3) |
| [<img src="part_4/3dpr.png" width="96" alt="Piece 4">](part_4/) | [4. South east quadrant](part_4/) | 4 | [STL](part_4/3dpr.stl) · [SCAD](part_4/3dpr.scad) | [35xktz_4](https://oom.lt/a/35xktz_4) |

## Illustrated assembly

Check the [inventory](assembly/parts.csv) and clear the printed holes and pockets before fitting the hardware.

### 1. Arrange the receivers

Place the north-east and south-west quadrants opposite each other. Keep the rear I/O edge at the top of the layout.

[North east quadrant](part_2/) ([35xktz_2](https://oom.lt/a/35xktz_2)) · [South west quadrant](part_3/) ([35xktz_3](https://oom.lt/a/35xktz_3))

[<img src="assembly/cards/step_01.png" width="520" alt="Step 1">](assembly/cards/step_01.png)

### 2. Load the joint nuts

Fit 12 M3 nuts into the underside lap pockets. Hold the nuts in their seats while returning the plates to the bench.

[12 × M3 hex nut](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_nut_m3) ([3vb5bz](https://oom.lt/a/3vb5bz))

[<img src="assembly/cards/step_02.png" width="520" alt="Step 2">](assembly/cards/step_02.png)

### 3. Lower the tabs

Turn the north-west and south-east prints over so their tabs face up. Lower the tabs into the recesses and align each countersink.

[North west quadrant](part_1/) ([35xktz_1](https://oom.lt/a/35xktz_1)) · [South east quadrant](part_4/) ([35xktz_4](https://oom.lt/a/35xktz_4))

[<img src="assembly/cards/step_03.png" width="520" alt="Step 3">](assembly/cards/step_03.png)

### 4. Fasten all four seams

Fit the 12 M3 × 6 mm countersunk screws from above. Start all screws before tightening them evenly across the seams.

[12 × M3 × 6 mm countersunk](https://github.com/oomlout/oomp_hardware_screw_version_5/tree/main/parts/hardware_screw_countersunk_hex_head_black_m3_diameter_6_mm_length) ([61zh8r](https://oom.lt/a/61zh8r))

[<img src="assembly/cards/step_04.png" width="520" alt="Step 4">](assembly/cards/step_04.png)
