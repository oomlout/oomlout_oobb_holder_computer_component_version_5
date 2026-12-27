# 3.5-inch drive tray with OOBB side flanges

<!-- workshop:start -->
[Open assembly guide](https://oomlout.github.io/oomlout_oobb_holder_computer_component_version_5/parts/oobb_part_holder_computer_component_hard_drive_3_5_inch_9_width_10_height_40_11_depth/assembly/assembly_instructions.html) · [Full assembly guide (PDF)](assembly/assembly_instructions.pdf) · [Print project](working.3mf) · [Print layout](3dpr.stl)

[Recreate this exact design](README_AI.md) · [Project overview](../../README.md)
<!-- workshop:end -->

[Open assembly guide](https://oomlout.github.io/oomlout_oobb_holder_computer_component_version_5/parts/oobb_part_holder_computer_component_hard_drive_3_5_inch_9_width_10_height_40_11_depth/assembly/assembly_instructions.html) · [Offline HTML](https://oomlout.github.io/oomlout_oobb_holder_computer_component_version_5/parts/oobb_part_holder_computer_component_hard_drive_3_5_inch_9_width_10_height_40_11_depth/assembly/assembly_instructions.html) · [Full assembly guide (PDF)](assembly/assembly_instructions.pdf)

[Print project](working.3mf) · [Production STL](3dpr.stl) · [OpenSCAD](3dpr.scad) · [Design definition](../../config/part_details/oobb_part_holder_computer_component_hard_drive_3_5_inch_9_width_10_height_40_11_depth/working.yaml) · [Build notes](README_AI.md)

AI-generated CAD and instructions. Physical fit has not been tested.

## Summary

![Production print geometry](3dpr.png)

OOBB grid 9 x 10; outside footprint 134 x 149 mm. Clearance is 1 mm per side beyond the maximum-width envelope. Front and rear remain open.

## Parts

### Print plates

Bambu Lab P1S · 0.4 mm nozzle · PLA

**[working.3mf](working.3mf)**

| Plate | Design | Pieces | Print notes |
| --- | --- | --- | --- |
| 1 | 3.5-inch drive tray with OOBB side flanges | 1 | Print one copy in its supplied orientation. |

[Plate details (YAML)](plates.yaml)

### Individual pieces

Select a picture or name for the piece files. The printed codes depend on the external oom.lt directory. If a code does not resolve, use the name instead.

| Preview | Piece | Plate | Downloads | Code |
| --- | --- | ---: | --- | --- |
| [<img src="part_1/3dpr.png" width="96" alt="Piece 1">](part_1/) | [1. Drive tray](part_1/) | 1 | [STL](part_1/3dpr.stl) · [SCAD](part_1/3dpr.scad) | [8d1xwm_1](https://oom.lt/a/8d1xwm_1) |

### Components and fit

Drive OOMP ID: [`computer_component_hard_drive_3_5_inch`](https://github.com/oomlout/oomp_computer_version_5/tree/main/parts/computer_component_hard_drive_3_5_inch/).

Four underside 6-32 UNC countersunk screws into the drive. The two full-height side flanges have M6 OOBB holes on 15 mm centres and intermediate M3 holes offset 7.5 mm. There are no front or rear hole rows or walls.

Use 82-degree Phillips flat-head 6-32 screws, head diameter at most 6.65 mm (not larger socket flat heads). A 1/4-inch screw gives about 2.35 mm engagement through the 4 mm grip; keep penetration below the drive-specific limit (3.8 mm for the reference drawing).

## Assembly

1. Print `3dpr.stl` with the flat underside on the bed. The countersinks face the bed. Check and clear the holes before inserting hardware.
2. Seat the drive on the four 1 mm raised pads; leave the PCB clear. Insert the four countersunk screws from underneath and tighten gently.
3. Attach the two OOBB side flanges to the supporting structure. Confirm cable access, ventilation and the drive manufacturer grounding requirements.

Stack trays of the same size with the upper tray resting on both side walls. Align the four corner M6 holes and secure the stack through them. The walls leave 10 mm between the reference drive's top and the next tray's underside. The gap forms a front-to-back airflow channel, and the floor vent exposes the drive underside between the mounting pads.

Direct airflow along the gaps and keep the cabling clear of the openings. Check the hottest drive under sustained load against its model's operating temperature specification. An assembled stack has yet to be thermally tested. [Seagate cooling verification guidance](https://www.seagate.com/www-content/product-content/enterprise-hdd-fam/enterprise-capacity-3-5-hdd/constellation-es-4/en-us/docs/100780701g.pdf#page=15)


## Details

Full printed-part ID: `oobb_part_holder_computer_component_hard_drive_3_5_inch_9_width_10_height_40_11_depth`.

The floor is 3 mm thick and the drive mounting grip is 4 mm. The straight side walls make the tray 40.11 mm high overall and extend 10 mm above the seated reference drive. `overhang=True` is passed on every primitive. The shared countersunk primitive emits a tapered head recess.

Bottom-hole X centres: [-47.625, 47.625] mm about the drive centreline. Y centres from the SATA rear datum: [41.28, 85.73] mm. Drive rear is negative Y. The 3.5-inch pattern is the legacy four-hole pattern; check higher-capacity drives individually.

[Mounting drawing](https://www.seagate.com/www-content/product-content/video_3_5_pipeline-fam/pipeline-hd/video-3-5-hdd/en-us/docs/100805921a.pdf). 100805921 Rev A, Figure 2, printed p.22 (PDF p.23). Four-hole legacy bottom pattern; not a universal high-capacity-drive pattern.

Regenerate from the project root with `python action_make_all.py`. Editable declarations are in the linked design definition; sourced drive datums are in `working_drive_dimensions.py`; geometry is in `working_scad.py`. Individual nominal and print-adjusted SCAD/STL files live here. Native CAD/STEP export is disabled for these parts because the configured helper rejects the underside countersink Booleans.

## Illustrated assembly

Check the [inventory](assembly/parts.csv) and clear the printed holes and pockets before fitting the hardware.

### 1. Prepare the holder

Clear the four countersinks and check the support pads. Keep the cable end open.

[Drive tray](part_1/) ([8d1xwm_1](https://oom.lt/a/8d1xwm_1))

[<img src="assembly/cards/step_01.png" width="520" alt="Step 1">](assembly/cards/step_01.png)

### 2. Align the drive

Seat the drive on the four raised pads. Match the underside pattern before inserting screws. The black block shows the reference envelope.

[3.5 inch drive](https://github.com/oomlout/oomp_computer_version_5/tree/main/parts/computer_component_hard_drive_3_5_inch) ([r9glal](https://oom.lt/a/r9glal))

[<img src="assembly/cards/step_02.png" width="520" alt="Step 2">](assembly/cards/step_02.png)

### 3. Fit the drive screws

Insert four #6-32 × 6 mm flat head screws from below. Confirm the actual thread depth and check the cable opening before tightening.

[4 × #6-32 × 6 mm flat head](https://github.com/oomlout/oomp_hardware_screw_version_5/tree/main/parts/hardware_computer_screw_flat_head_philips_metal_number_6_32_unc_6_mm_length) ([kx1bsp](https://oom.lt/a/kx1bsp))

[<img src="assembly/cards/step_03.png" width="520" alt="Step 3">](assembly/cards/step_03.png)
