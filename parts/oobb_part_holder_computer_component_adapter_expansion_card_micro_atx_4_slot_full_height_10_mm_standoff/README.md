# MicroATX full-height expansion card adapter, 4 slots

<!-- workshop:start -->
[Open assembly guide](https://oomlout.github.io/oomlout_oobb_holder_computer_component_version_5/parts/oobb_part_holder_computer_component_adapter_expansion_card_micro_atx_4_slot_full_height_10_mm_standoff/assembly/assembly_instructions.html) · [Full assembly guide (PDF)](assembly/assembly_instructions.pdf) · [Print project](working.3mf) · [Print layout](3dpr.stl)

[Recreate this exact design](README_AI.md) · [Project overview](../../README.md)
<!-- workshop:end -->

[Open assembly guide](https://oomlout.github.io/oomlout_oobb_holder_computer_component_version_5/parts/oobb_part_holder_computer_component_adapter_expansion_card_micro_atx_4_slot_full_height_10_mm_standoff/assembly/assembly_instructions.html) · [Offline HTML](https://oomlout.github.io/oomlout_oobb_holder_computer_component_version_5/parts/oobb_part_holder_computer_component_adapter_expansion_card_micro_atx_4_slot_full_height_10_mm_standoff/assembly/assembly_instructions.html) · [Full assembly guide (PDF)](assembly/assembly_instructions.pdf)

[Print project](working.3mf) · [Production STL](3dpr.stl) · [OpenSCAD](3dpr.scad) · [Design definition](../../config/part_details/oobb_part_holder_computer_component_adapter_expansion_card_micro_atx_4_slot_full_height_10_mm_standoff/working.yaml) · [Build notes](README_AI.md)

![Expansion card adapter](3dpr.png)

This carrier bolts to the rear M6 row of either 18 × 18 MicroATX OOBB mounting plate. It has 4 full-height bracket positions at 20.32 mm pitch, with lower tab slots and an upper screw rail. The open window gives access to card connectors.

## Print and assembly

1. Print [3dpr.stl](3dpr.stl) in its supplied rear-face-down orientation. [true.stl](true.stl) uses the installed orientation, with Z = 0 at the top of the mounting frame.
2. Orient the board with its rear I/O edge away from you and the expansion slots on the left. Bolt the carrier to rear M6 holes 1 and 8, counting from that left corner. Use M6 socket-head screws with 10 mm heads and M6 nuts below the frame.
3. Use 10 mm motherboard standoffs, measured from the mounting frame to the underside of the PCB. Press an M3 hex nut into each pocket under the adapter's top rail. The pockets use `overhang=True`.
4. Guide the bottom tab of the card's metal bracket into its slot while seating the card in the motherboard connector. Fit an M3 × 8 pan-head screw and washer through the bracket flange into the captive nut.

The screw rail is 119.52 mm above the frame. Verify that each card seats fully before tightening. Physical fit and load capacity have yet to be checked.

## Regeneration and dimensions

Run `python action_make_all.py` to regenerate the SCAD, STL and preview. Adjust the standoff height in the linked design definition. The slot and fastener datums are in [working_expansion_card_adapter.py](../../working_expansion_card_adapter.py) and are referenced to the board's left and rear edges.

- [PCI Express Card Electromechanical Specification, full-height I/O bracket](https://whycan.com/files/members/1761/PCIe_CEM_SPEC_R4_V9_12072018_NCB.pdf#page=137)
- [Protocase MicroATX cutout DXF](https://www.protocase.com/resources/how-to-design-for-motherboards/mini-itx-micro-atx-atx-boards.zip)
- [Protocase MicroATX enclosure guide, pages 13 and 29–30](https://www.protocase.com/pdf/guide/Motherboard%20Enclosure%20Design%20Guide.pdf#page=29)

## Parts

### Print plates

Bambu Lab P1S · 0.4 mm nozzle · PLA

**[working.3mf](working.3mf)**

| Plate | Design | Pieces | Print notes |
| --- | --- | --- | --- |
| 1 | MicroATX full-height expansion card adapter, 4 slots | 1 | Print one copy in its supplied orientation. |

[Plate details (YAML)](plates.yaml)

### Individual pieces

Select a picture or name for the piece files. The printed codes depend on the external oom.lt directory. If a code does not resolve, use the name instead.

| Preview | Piece | Plate | Downloads | Code |
| --- | --- | ---: | --- | --- |
| [<img src="part_1/3dpr.png" width="96" alt="Piece 1">](part_1/) | [1. Expansion card adapter](part_1/) | 1 | [STL](part_1/3dpr.stl) · [SCAD](part_1/3dpr.scad) | [4q1ajj_1](https://oom.lt/a/4q1ajj_1) |

## Illustrated assembly

Check the [inventory](assembly/parts.csv) and clear the printed holes and pockets before fitting the hardware.

### 1. Orient the carrier

Lay the carrier with the top screw rail accessible and identify the four lower bracket slots.

[Expansion card adapter](part_1/) ([4q1ajj_1](https://oom.lt/a/4q1ajj_1))

[<img src="assembly/cards/step_01.png" width="520" alt="Step 1">](assembly/cards/step_01.png)

### 2. Load the bracket nuts

Press four M3 nuts into the underside pockets. Keep the flats aligned with the walls of each recess.

[4 × M3 hex nut](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_nut_m3) ([3vb5bz](https://oom.lt/a/3vb5bz))

[<img src="assembly/cards/step_02.png" width="520" alt="Step 2">](assembly/cards/step_02.png)
