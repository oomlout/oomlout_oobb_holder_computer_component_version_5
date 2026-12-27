# ATX power supply faceplate with M6 and M3 top and side rails

<!-- workshop:start -->
[Open assembly guide](https://oomlout.github.io/oomlout_oobb_holder_computer_component_version_5/parts/oobb_part_holder_computer_component_power_supply_atx_face_plate_12_width_6_height_22_5_depth/assembly/assembly_instructions.html) · [Full assembly guide (PDF)](assembly/assembly_instructions.pdf) · [Print project](working.3mf) · [Print layout](3dpr.stl)

[Recreate this exact design](README_AI.md) · [Project overview](../../README.md)
<!-- workshop:end -->

[Open assembly guide](https://oomlout.github.io/oomlout_oobb_holder_computer_component_version_5/parts/oobb_part_holder_computer_component_power_supply_atx_face_plate_12_width_6_height_22_5_depth/assembly/assembly_instructions.html) · [Offline HTML](https://oomlout.github.io/oomlout_oobb_holder_computer_component_version_5/parts/oobb_part_holder_computer_component_power_supply_atx_face_plate_12_width_6_height_22_5_depth/assembly/assembly_instructions.html) · [Full assembly guide (PDF)](assembly/assembly_instructions.pdf)

[Print project](working.3mf) · [Production STL](3dpr.stl) · [OpenSCAD](3dpr.scad) · [Design definition](../../config/part_details/oobb_part_holder_computer_component_power_supply_atx_face_plate_12_width_6_height_22_5_depth/working.yaml) · [Build notes](README_AI.md)

![ATX faceplate in installed orientation](3dpr.png)

The open frame fits the 150 × 86 mm mounting face. Its lower edge sits level with the PSU base. The top rail projects 19.5 mm over the housing with 1.5 mm clearance underneath. The top edge sits 15 mm above the housing.

The frame and window have R7 corners. Exposed rims have R1.5 roundovers. The mounting face sits flat against the PSU.

## Side rails

The frame is 180 mm wide. The rails leave 2 mm clearance on each side of the PSU. Each side has 6 M6 positions on 15 mm centres, starting at the top corner.

Count down from either corner. Odd positions take front-to-back bolts. Even positions take bolts from the side through the full rail width and a captive M6 nut. Slide the nuts in from the rear edge with their flats against the slot walls. Keep bolt tips clear of the PSU.

The 5 intermediate M3 positions on each side accept a screw from the front or the side. The two M3 holes where the top row joins the side rails accept front screws only.

## Print and fit

1. Print [3dpr.stl](3dpr.stl) with the outer face on the bed. [true.stl](true.stl) shows the installed orientation with the table at Z = 0.
2. Match the four asymmetric holes to the PSU. Fit #6-32 UNC screws through the straight 4 mm clearance holes. The heads sit on the outside of the 3 mm faceplate. Choose the length for the permitted engagement of your PSU.
3. Slide M6 nuts into the slots from the edge above the housing. Push each nut to the closed hex end. The printed channels are 10.24 mm across the flats and use `clearance="side"` and `overhang=True`.
4. Count top stations from the left, excluding the two corner holes while facing the mounting screws. Odd stations take front-to-back M6 bolts. Even stations take M6 bolts from above, 15 mm in from the outer face. These holes pass through the captive nuts and the full 13.5 mm rail. Size the bolts so their tips clear the PSU housing.
5. The 9 intermediate positions take M3 screws from the front or the top. Each pair of bores intersects, so use one direction at a time per position. The vertical M3 holes stop 1.5 mm above the underside of the top rail.

## Dimensions and regeneration

The [generic ATX PSU](https://github.com/oomlout/oomp_computer_version_5/tree/main/parts/computer_component_power_supply_atx) supplies the housing dimensions and mounting pattern. The window clears the reference vents, switch and inlet. Physical fit has yet to be tested. [ATX/ATX12V Power Supply Design Guide v1.1, Figure 4, page 23](https://xdevs.com/doc/Standards/ATX/ATX12V_Power_Supply_Design_Guide_Rev1.1.pdf#page=23)

Run `python action_make_all.py` to rebuild the files. To refresh the [mounting data](../../source_file/atx_power_supply_mounting.yaml) from the sibling computer catalogue, run `python working_populate_power_supply.py` and transfer the reviewed dimensions to the design definition.

## Parts

### Print plates

Bambu Lab P1S · 0.4 mm nozzle · PLA

**[working.3mf](working.3mf)**

| Plate | Design | Pieces | Print notes |
| --- | --- | --- | --- |
| 1 | ATX power supply faceplate with M6 and M3 top and side rails | 1 | Print one copy in its supplied orientation. |

[Plate details (YAML)](plates.yaml)

### Individual pieces

Select a picture or name for the piece files. The printed codes depend on the external oom.lt directory. If a code does not resolve, use the name instead.

| Preview | Piece | Plate | Downloads | Code |
| --- | --- | ---: | --- | --- |
| [<img src="part_1/3dpr.png" width="96" alt="Piece 1">](part_1/) | [1. Power supply face plate](part_1/) | 1 | [STL](part_1/3dpr.stl) · [SCAD](part_1/3dpr.scad) | [7mp2ki_1](https://oom.lt/a/7mp2ki_1) |

## Illustrated assembly

Check the [inventory](assembly/parts.csv) and clear the printed holes and pockets before fitting the hardware.

### 1. Orient the frame

Place the open frame with the long mounting rail above the asymmetric screw pattern.

[Power supply face plate](part_1/) ([7mp2ki_1](https://oom.lt/a/7mp2ki_1))

[<img src="assembly/cards/step_01.png" width="520" alt="Step 1">](assembly/cards/step_01.png)

### 2. Load the captive nuts

Push each nut along its slot from the rear edge. Seat the flats fully before fitting the frame.

[11 × M6 hex nut](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_nut_m6) ([hcpsye](https://oom.lt/a/hcpsye))

[<img src="assembly/cards/step_02.png" width="520" alt="Step 2">](assembly/cards/step_02.png)

### 3. Match the power supply

Align the four asymmetric holes to the rear panel. Keep the rail clear of the supply housing.

[ATX power supply](https://github.com/oomlout/oomp_computer_version_5/tree/main/parts/computer_component_power_supply_atx) ([69r67b](https://oom.lt/a/69r67b))

[<img src="assembly/cards/step_03.png" width="520" alt="Step 3">](assembly/cards/step_03.png)

### 4. Fit the frame

Fit four #6-32 screws from the outside. The illustrated 6 mm length is an example. Check the permitted engagement for your supply before fitting.

[4 × #6-32 × 6 mm flange](https://github.com/oomlout/oomp_hardware_screw_version_5/tree/main/parts/hardware_computer_screw_hex_flange_head_philips_metal_number_6_32_unc_6_mm_length) ([1um7dy](https://oom.lt/a/1um7dy))

[<img src="assembly/cards/step_04.png" width="520" alt="Step 4">](assembly/cards/step_04.png)
