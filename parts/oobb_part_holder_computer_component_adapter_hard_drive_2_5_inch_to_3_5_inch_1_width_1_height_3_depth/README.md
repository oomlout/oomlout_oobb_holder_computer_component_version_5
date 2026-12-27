# 2.5-inch to 3.5-inch drive adapter

<!-- workshop:start -->
[Open assembly guide](https://oomlout.github.io/oomlout_oobb_holder_computer_component_version_5/parts/oobb_part_holder_computer_component_adapter_hard_drive_2_5_inch_to_3_5_inch_1_width_1_height_3_depth/assembly/assembly_instructions.html) · [Full assembly guide (PDF)](assembly/assembly_instructions.pdf) · [Print project](working.3mf) · [Print layout](3dpr.stl)

[Recreate this exact design](README_AI.md) · [Project overview](../../README.md)
<!-- workshop:end -->

[Open assembly guide](https://oomlout.github.io/oomlout_oobb_holder_computer_component_version_5/parts/oobb_part_holder_computer_component_adapter_hard_drive_2_5_inch_to_3_5_inch_1_width_1_height_3_depth/assembly/assembly_instructions.html) · [Offline HTML](https://oomlout.github.io/oomlout_oobb_holder_computer_component_version_5/parts/oobb_part_holder_computer_component_adapter_hard_drive_2_5_inch_to_3_5_inch_1_width_1_height_3_depth/assembly/assembly_instructions.html) · [Full assembly guide (PDF)](assembly/assembly_instructions.pdf)

[Print project](working.3mf) · [Production STL](3dpr.stl) · [OpenSCAD](3dpr.scad) · [Design definition](../../config/part_details/oobb_part_holder_computer_component_adapter_hard_drive_2_5_inch_to_3_5_inch_1_width_1_height_3_depth/working.yaml) · [Build notes](README_AI.md)

AI-generated CAD and instructions. Physical fit has not been tested.

## Summary

![Production print geometry](3dpr.png)

The 2.5-inch drive is centred across the bay and aligned with its SATA rear edge. Use flexible SATA cables: this is not a connector-aligned hot-swap/backplane adapter. The 1 x 1 size is a taxonomy label; its actual footprint is 101.6 x 147 mm.

## Parts

### Print plates

Bambu Lab P1S · 0.4 mm nozzle · PLA

**[working.3mf](working.3mf)**

| Plate | Design | Pieces | Print notes |
| --- | --- | --- | --- |
| 1 | 2.5-inch to 3.5-inch drive adapter | 1 | Print one copy in its supplied orientation. |

[Plate details (YAML)](plates.yaml)

### Individual pieces

Select a picture or name for the piece files. The printed codes depend on the external oom.lt directory. If a code does not resolve, use the name instead.

| Preview | Piece | Plate | Downloads | Code |
| --- | --- | ---: | --- | --- |
| [<img src="part_1/3dpr.png" width="96" alt="Piece 1">](part_1/) | [1. Drive adapter](part_1/) | 1 | [STL](part_1/3dpr.stl) · [SCAD](part_1/3dpr.scad) | [72804p_1](https://oom.lt/a/72804p_1) |

### Components and fit

Drive OOMP ID: [`computer_component_hard_drive_2_5_inch`](https://github.com/oomlout/oomp_computer_version_5/tree/main/parts/computer_component_hard_drive_2_5_inch/).

Four underside M3 countersunk screws into the 2.5-inch drive. Tap the adapter's ten 2.7 mm bay pilots 6-32 UNC before installing chassis screws. Six side and four bottom positions are provided; use the positions supported by your chassis.

M3 x 6 mm countersunk screws give about 2 mm engagement through the 4 mm grip; measure the actual recess and follow your drive's screw-depth limit.

## Assembly

1. Print `3dpr.stl` with the flat underside on the bed. The countersinks face the bed. Check and clear the holes before inserting hardware.
2. Seat the drive on the four 1 mm raised pads; leave the PCB clear. Insert the four countersunk screws from underneath and tighten gently.
3. Tap the selected bay pilots 6-32, then install the adapter in the chassis. Confirm cable access, ventilation and the drive manufacturer grounding requirements.


## Details

Full printed-part ID: `oobb_part_holder_computer_component_adapter_hard_drive_2_5_inch_to_3_5_inch_1_width_1_height_3_depth`.

The floor is 3 mm thick and the drive mounting grip is 4 mm. `overhang=True` is passed on every primitive. The shared countersunk primitive emits a tapered head recess.

Bottom-hole X centres: [-30.86, 30.86] mm about the drive centreline. Y centres from the SATA rear datum: [14.0, 90.6] mm. Drive rear is negative Y. The 3.5-inch pattern is the legacy four-hole pattern; check higher-capacity drives individually.

[Mounting drawing](https://www.seagate.com/www-content/product-content/seagate-laptop-fam/barracuda_25/en-us/docs/100807728h.pdf). 100807728 Rev H, section 3.4 and Figure 6, printed p.24 (PDF p.25). 61.72 mm cross spacing also tabulated in Marathon manual A29. Generic mounting pattern; 7 mm reference envelope, not every 2.5-inch height.

Regenerate from the project root with `python action_make_all.py`. Editable declarations are in the linked design definition; sourced drive datums are in `working_drive_dimensions.py`; geometry is in `working_scad.py`. Individual nominal and print-adjusted SCAD/STL files live here. Native CAD/STEP export is disabled for these parts because the configured helper rejects the underside countersink Booleans.

## Illustrated assembly

Check the [inventory](assembly/parts.csv) and clear the printed holes and pockets before fitting the hardware.

### 1. Prepare the holder

Clear the four countersinks and check the support pads. Keep the cable end open.

[Drive adapter](part_1/) ([72804p_1](https://oom.lt/a/72804p_1))

[<img src="assembly/cards/step_01.png" width="520" alt="Step 1">](assembly/cards/step_01.png)

### 2. Align the drive

Seat the drive on the four raised pads. Match the underside pattern before inserting screws. The black block shows the reference envelope.

[2.5 inch drive](https://github.com/oomlout/oomp_computer_version_5/tree/main/parts/computer_component_hard_drive_2_5_inch) ([tsbpmu](https://oom.lt/a/tsbpmu))

[<img src="assembly/cards/step_02.png" width="520" alt="Step 2">](assembly/cards/step_02.png)

### 3. Fit the drive screws

Insert four M3 × 6 mm countersunk screws from below. Confirm the actual thread depth and check the cable opening before tightening.

[4 × M3 × 6 mm countersunk](https://github.com/oomlout/oomp_hardware_screw_version_5/tree/main/parts/hardware_screw_countersunk_hex_head_black_m3_diameter_6_mm_length) ([61zh8r](https://oom.lt/a/61zh8r))

[<img src="assembly/cards/step_03.png" width="520" alt="Step 3">](assembly/cards/step_03.png)
