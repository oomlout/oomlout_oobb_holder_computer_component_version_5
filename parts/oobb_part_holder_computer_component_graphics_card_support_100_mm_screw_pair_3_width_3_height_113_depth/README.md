# Graphics-card support pair, M6 x 100 mm screw

<!-- workshop:start -->
[Open assembly guide](https://oomlout.github.io/oomlout_oobb_holder_computer_component_version_5/parts/oobb_part_holder_computer_component_graphics_card_support_100_mm_screw_pair_3_width_3_height_113_depth/assembly/assembly_instructions.html) · [Full assembly guide (PDF)](assembly/assembly_instructions.pdf) · [Print project](working.3mf) · [Print layout](3dpr.stl)

[Recreate this exact design](README_AI.md) · [Project overview](../../README.md)
<!-- workshop:end -->

[Open assembly guide](https://oomlout.github.io/oomlout_oobb_holder_computer_component_version_5/parts/oobb_part_holder_computer_component_graphics_card_support_100_mm_screw_pair_3_width_3_height_113_depth/assembly/assembly_instructions.html) · [Offline HTML](https://oomlout.github.io/oomlout_oobb_holder_computer_component_version_5/parts/oobb_part_holder_computer_component_graphics_card_support_100_mm_screw_pair_3_width_3_height_113_depth/assembly/assembly_instructions.html) · [Full assembly guide (PDF)](assembly/assembly_instructions.pdf)

[Print project](working.3mf) · [Production STL](3dpr.stl) · [OpenSCAD](3dpr.scad) · [Design definition](../../config/part_details/oobb_part_holder_computer_component_graphics_card_support_100_mm_screw_pair_3_width_3_height_113_depth/working.yaml) · [Build notes](README_AI.md)

AI-generated CAD and instructions. Physical fit and load capacity have not been tested.

## Summary

![Inner piece and wide sleeve with its capped base plate](3dpr.png)

This folder contains both pieces for the M6 x 100 mm graphics-card support. The assembled contact height is 124.95–211.35 mm from the sleeve's base to the upper plate.

## Parts

### Print plates

Bambu Lab P1S · 0.4 mm nozzle · PLA

**[working.3mf](working.3mf)**

| Plate | Design | Pieces | Print notes |
| --- | --- | --- | --- |
| 1 | Graphics-card support pair, M6 x 100 mm screw | 2 | Print the inner post and sleeve together. Keep the bore clear. |

[Plate details (YAML)](plates.yaml)

### Individual pieces

Select a picture or name for the piece files. The printed codes depend on the external oom.lt directory. If a code does not resolve, use the name instead.

| Preview | Piece | Plate | Downloads | Code |
| --- | --- | ---: | --- | --- |
| [<img src="part_1/3dpr.png" width="96" alt="Piece 1">](part_1/) | [1. Threaded inner post](part_1/) | 1 | [STL](part_1/3dpr.stl) · [SCAD](part_1/3dpr.scad) | [8yhvck_1](https://oom.lt/a/8yhvck_1) |
| [<img src="part_2/3dpr.png" width="96" alt="Piece 2">](part_2/) | [2. Outer sleeve and foot](part_2/) | 1 | [STL](part_2/3dpr.stl) · [SCAD](part_2/3dpr.scad) | [8yhvck_2](https://oom.lt/a/8yhvck_2) |

### Components and fit

- One inner and one outer printed piece, both with 3 x 3 OOBB plates.
- One fully threaded M6 x 100 mm external hex-head bolt (ISO 4017 / DIN 933, 10 mm across flats) and two standard M6 steel hex nuts.
- A thin nonconductive contact pad, if required for the card's shroud or backplate. Its thickness adds to the height figures.

The inner piece has a 14 mm central bore, 20 mm outside diameter and an M6 nut seat. The wide sleeve has a 20.4 mm bore, 26.4 mm outside diameter and a 3 × 3 OOBB plate at its 11.75 mm capped end. The underside has a Ø20 mm recess for the bolt head and socket wrench. The shaft passes through a 2.2 mm web into a second M6 hex recess inside the sleeve. The print file adds two bridge steps between the round recess and the shaft, plus relief at the nut pocket.

## Assembly

1. Print [3dpr.stl](3dpr.stl) to make both pieces in one job. Their OOBB plates sit side by side on the bed with a 10 mm gap. Clear the nut pocket and bolt socket of any print debris. Check the bridge at the sleeve's closed end.
2. Drop one M6 nut into the recess inside the wide sleeve. Insert the bolt from underneath and tighten it with a 10 mm socket until the nut clamps the bolt against the cap. The bolt should stay fixed when the upper piece turns.
3. Load the second M6 nut into the inner piece. Slide the inner piece into the sleeve and turn it onto the protruding bolt.
4. With the card lifted clear, hold the sleeve steady and turn the upper plate by hand. Stay within the stated contact-height range. At maximum height, 14.65 mm of guided overlap and 6 mm of bolt reach remain.
5. Seat the upper plate against a rigid, nonconductive contact area of the graphics card, clear of fans and PCB components.

## Details

Full ID: `oobb_part_holder_computer_component_graphics_card_support_100_mm_screw_pair_3_width_3_height_113_depth`. Stem length 110 mm; individual part height 113 mm; OOBB plate thickness 3 mm.

The inner plate has 8 M6 and 8 M3 mounting holes. The outer plate has 4 M6 and 8 M3 mounting holes. Every primitive request uses `overhang=True`.

The lower recess is 4.35 mm deep at the seat. Use a bolt head 3.85–4.15 mm tall.

Regenerate with `python action_make_all.py`. Source dimensions are in the linked design definition. Geometry and limits are in `components/graphics_card_support/working.py`. [M6 hex-head bolt dimensions](https://www.asmc.net/m6-x-1-00-x-100-mm-ft-coarse-thread-din-933-iso-4017-class-8-8-hex-cap-screw-bolt-medium-carbon-steel-zinc-plated/)

## Illustrated assembly

Check the [inventory](assembly/parts.csv) and clear the printed holes and pockets before fitting the hardware.

### 1. Seat the sleeve nut

Clear the sleeve recess. Lower one M6 nut into the hexagonal pocket inside the wide sleeve.

[Outer sleeve and foot](part_2/) ([8yhvck_2](https://oom.lt/a/8yhvck_2)) · [M6 hex nut](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_nut_m6) ([hcpsye](https://oom.lt/a/hcpsye))

[<img src="assembly/cards/step_01.png" width="520" alt="Step 1">](assembly/cards/step_01.png)

### 2. Lock the bolt

Insert the M6 × 100 mm bolt from below. Tighten with a 10 mm socket so the bolt stays fixed as the post turns.

[M6 × 100 mm hex bolt](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_set_screw_m6_100_mm_length) ([9fphsf](https://oom.lt/a/9fphsf))

[<img src="assembly/cards/step_02.png" width="520" alt="Step 2">](assembly/cards/step_02.png)

### 3. Fit the adjustment nut

Seat the second M6 nut in the open end of the inner post. Keep the nut captive as you turn the post upright.

[Threaded inner post](part_1/) ([8yhvck_1](https://oom.lt/a/8yhvck_1)) · [M6 hex nut](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_nut_m6) ([hcpsye](https://oom.lt/a/hcpsye))

[<img src="assembly/cards/step_03.png" width="520" alt="Step 3">](assembly/cards/step_03.png)

### 4. Engage the thread

Slide the post into the sleeve and turn it by hand onto the fixed bolt. Set the height with the graphics card lifted clear.



[<img src="assembly/cards/step_04.png" width="520" alt="Step 4">](assembly/cards/step_04.png)
