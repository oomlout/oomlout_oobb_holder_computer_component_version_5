# NZXT grid adapter plate, 16 x 6, M6 captive nuts

<!-- workshop:start -->
[Open assembly guide](https://oomlout.github.io/oomlout_oobb_holder_computer_component_version_5/parts/oobb_part_holder_computer_component_adapter_plate_nzxt_grid_16_width_6_height_captive_nut_m6_12_depth_6_mm_grid/assembly/assembly_instructions.html) · [Full assembly guide (PDF)](assembly/assembly_instructions.pdf) · [Print project](working.3mf) · [Print layout](3dpr.stl)

[Recreate this exact design](README_AI.md) · [Project overview](../../README.md)
<!-- workshop:end -->

[Open assembly guide](https://oomlout.github.io/oomlout_oobb_holder_computer_component_version_5/parts/oobb_part_holder_computer_component_adapter_plate_nzxt_grid_16_width_6_height_captive_nut_m6_12_depth_6_mm_grid/assembly/assembly_instructions.html) · [Offline HTML](https://oomlout.github.io/oomlout_oobb_holder_computer_component_version_5/parts/oobb_part_holder_computer_component_adapter_plate_nzxt_grid_16_width_6_height_captive_nut_m6_12_depth_6_mm_grid/assembly/assembly_instructions.html) · [Full assembly guide (PDF)](assembly/assembly_instructions.pdf)

[Print project](working.3mf) · [Production STL](3dpr.stl) · [OpenSCAD](3dpr.scad) · [Design definition](../../config/part_details/oobb_part_holder_computer_component_adapter_plate_nzxt_grid_16_width_6_height_captive_nut_m6_12_depth_6_mm_grid/working.yaml) · [Build notes](README_AI.md)

AI-generated CAD and instructions. Physical fit has not been tested.

## Summary

![Production print geometry](3dpr.png)

16 x 6 OOBB units, 239 x 89 x 12 mm overall. Four countersunk M4 holes replace the corner nut positions. Their centre spans are 222 x 72 mm: whole multiples of the user-specified 6 mm NZXT grid pitch, snapped inward symmetrically.

## Parts

### Print plates

Bambu Lab P1S · 0.4 mm nozzle · PLA

**[working.3mf](working.3mf)**

| Plate | Design | Pieces | Print notes |
| --- | --- | --- | --- |
| 1 | NZXT grid adapter plate, 16 x 6, M6 captive nuts - Pause-print plate | 1 | Insert nuts at the 9 mm pause. Skip plates 2 and 3 for this option. |
| 2 | NZXT grid adapter plate, 16 x 6, M6 captive nuts - Screw-together base | 1 | For screw assembly print plates 2 and 3 only. |
| 3 | NZXT grid adapter plate, 16 x 6, M6 captive nuts - Retaining cover | 1 | For screw assembly print plates 2 and 3 only. |

[Plate details (YAML)](plates.yaml)

### Individual pieces

Select a picture or name for the piece files. The printed codes depend on the external oom.lt directory. If a code does not resolve, use the name instead.

| Preview | Piece | Plate | Downloads | Code |
| --- | --- | ---: | --- | --- |
| [<img src="part_1/3dpr.png" width="96" alt="Piece 1">](part_1/) | [1. Pause-print plate](part_1/) | 1 | [STL](part_1/3dpr.stl) · [SCAD](part_1/3dpr.scad) | [6ebxtm_1](https://oom.lt/a/6ebxtm_1) |
| [<img src="part_2/3dpr.png" width="96" alt="Piece 2">](part_2/) | [2. Screw-together base](part_2/) | 2 | [STL](part_2/3dpr.stl) · [SCAD](part_2/3dpr.scad) | [6ebxtm_2](https://oom.lt/a/6ebxtm_2) |
| [<img src="part_3/3dpr.png" width="96" alt="Piece 3">](part_3/) | [3. Retaining cover](part_3/) | 3 | [STL](part_3/3dpr.stl) · [SCAD](part_3/3dpr.scad) | [6ebxtm_3](https://oom.lt/a/6ebxtm_3) |

### Components and fit

- One M6 captive-nut plate, with 92 working nut pockets.
- 92 matching hex nuts, captured beneath a 3 mm cover.
- Four countersunk M4 mounting screws, with length chosen for the plate, case panel and receiving hardware.
- For the screw-together version use 8 M3 × 12 mm countersunk assembly screws and 8 M3 hex nuts. Check rear clearance.

The grid pitch is the user's measurement, not a manufacturer-verified NZXT specification. X/Y coordinates share the plate's centre as their origin. A 6 mm pitch does not mean a fixed 6 x 6 mm mounting square.

## Assembly

1. For screw-together assembly, print `3dpr_base.stl` and `3dpr_face.stl` individually. Each has the plate's footprint, so the 16 x 6 version fits within 240 x 110 mm per piece. Load the working nuts into the top pockets and M3 joining nuts into the underside pockets, place the face on top, then tighten the M3 countersunk screws. The four M4 screws mount the finished plate to the NZXT grid independently. `3dpr_pair.stl` also supplies both printed pieces together, but its combined layout is larger.
2. Alternatively, print the single-body `3dpr.stl` and add a manual slicer pause after Z=9 mm, before the first cover layer. Insert the nuts flush with the pocket tops, then resume. The STL does not insert a pause automatically.
3. Check the four M4 centres against the case before tightening. Verify screw length and keep electrical hardware clear of the plate.

## Details

Full ID: `oobb_part_holder_computer_component_adapter_plate_nzxt_grid_16_width_6_height_captive_nut_m6_12_depth_6_mm_grid`.

Design adapted from [the version-five captive-nut plate](https://github.com/oomlout/oomlout_oobb_part_plate_captive_nut_version_5), retaining its base/face thicknesses, R5 plan corners, rounded cover and shared OOBB nut/fastener primitives. Every request uses `overhang=True`.

The four original corner nuts are removed even when the corresponding M4 hole shifts inward. Additional pockets omitted to retain a wall around an M4 shaft: none. This can occur with M3 half-grid nuts on even plate sizes.

Add a size with `python action_add_nzxt_grid.py --width 5 --height 4 --nut m6`. Use `--nut m3` for the half-grid version. `--no-build` saves the declaration only. Sizes persist under `config/part_details/`; `python action_make_all.py` regenerates all declared plates. Width and height can be any integer at least 2; a one-unit width cannot accommodate four separate M4 countersunk corners.

SCAD and STL files are supplied individually: `3dpr` and `true` are single-body pause prints; `_base` and `_face` are the screw-together pieces; `_pair` contains both. Only the screw-together version has the additional joining holes. Joining screw centres: [[-90.0, -30.0], [-90.0, 30.0], [-30.0, -30.0], [-30.0, 30.0], [30.0, -30.0], [30.0, 30.0], [90.0, -30.0], [90.0, 30.0]] mm.

```yaml
assembly_depth: 12.0
base_depth: 9.0
face_depth: 3.0
fasteners: []
grid_pitch_mm: 6.0
height: 6
height_mm: 89
joining: false
mount_span_x_mm: 222.0
mount_span_y_mm: 72.0
mounts:
- - -111.0
  - -36.0
- - -111.0
  - 36.0
- - 111.0
  - -36.0
- - 111.0
  - 36.0
nut_pitch_mm: 15.0
nuts:
- - -112.5
  - -22.5
- - -112.5
  - -7.5
- - -112.5
  - 7.5
- - -112.5
  - 22.5
- - -97.5
  - -37.5
- - -97.5
  - -22.5
- - -97.5
  - -7.5
- - -97.5
  - 7.5
- - -97.5
  - 22.5
- - -97.5
  - 37.5
- - -82.5
  - -37.5
- - -82.5
  - -22.5
- - -82.5
  - -7.5
- - -82.5
  - 7.5
- - -82.5
  - 22.5
- - -82.5
  - 37.5
- - -67.5
  - -37.5
- - -67.5
  - -22.5
- - -67.5
  - -7.5
- - -67.5
  - 7.5
- - -67.5
  - 22.5
- - -67.5
  - 37.5
- - -52.5
  - -37.5
- - -52.5
  - -22.5
- - -52.5
  - -7.5
- - -52.5
  - 7.5
- - -52.5
  - 22.5
- - -52.5
  - 37.5
- - -37.5
  - -37.5
- - -37.5
  - -22.5
- - -37.5
  - -7.5
- - -37.5
  - 7.5
- - -37.5
  - 22.5
- - -37.5
  - 37.5
- - -22.5
  - -37.5
- - -22.5
  - -22.5
- - -22.5
  - -7.5
- - -22.5
  - 7.5
- - -22.5
  - 22.5
- - -22.5
  - 37.5
- - -7.5
  - -37.5
- - -7.5
  - -22.5
- - -7.5
  - -7.5
- - -7.5
  - 7.5
- - -7.5
  - 22.5
- - -7.5
  - 37.5
- - 7.5
  - -37.5
- - 7.5
  - -22.5
- - 7.5
  - -7.5
- - 7.5
  - 7.5
- - 7.5
  - 22.5
- - 7.5
  - 37.5
- - 22.5
  - -37.5
- - 22.5
  - -22.5
- - 22.5
  - -7.5
- - 22.5
  - 7.5
- - 22.5
  - 22.5
- - 22.5
  - 37.5
- - 37.5
  - -37.5
- - 37.5
  - -22.5
- - 37.5
  - -7.5
- - 37.5
  - 7.5
- - 37.5
  - 22.5
- - 37.5
  - 37.5
- - 52.5
  - -37.5
- - 52.5
  - -22.5
- - 52.5
  - -7.5
- - 52.5
  - 7.5
- - 52.5
  - 22.5
- - 52.5
  - 37.5
- - 67.5
  - -37.5
- - 67.5
  - -22.5
- - 67.5
  - -7.5
- - 67.5
  - 7.5
- - 67.5
  - 22.5
- - 67.5
  - 37.5
- - 82.5
  - -37.5
- - 82.5
  - -22.5
- - 82.5
  - -7.5
- - 82.5
  - 7.5
- - 82.5
  - 22.5
- - 82.5
  - 37.5
- - 97.5
  - -37.5
- - 97.5
  - -22.5
- - 97.5
  - -7.5
- - 97.5
  - 7.5
- - 97.5
  - 22.5
- - 97.5
  - 37.5
- - 112.5
  - -22.5
- - 112.5
  - -7.5
- - 112.5
  - 7.5
- - 112.5
  - 22.5
omitted_interfering_nuts: []
radius_name: m6
removed_corner_nuts:
- - -112.5
  - -37.5
- - -112.5
  - 37.5
- - 112.5
  - -37.5
- - 112.5
  - 37.5
width: 16
width_mm: 239
```

## Illustrated assembly

Check the [inventory](assembly/parts.csv) and clear the printed holes and pockets before fitting the hardware.

### 1. Load the joining nuts

Print plates 2 and 3. Fit M3 nuts into the underside pockets in the base. Keep the four M4 corners clear.

[Screw-together base](part_2/) ([6ebxtm_2](https://oom.lt/a/6ebxtm_2)) · [8 × M3 hex nut](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_nut_m3) ([3vb5bz](https://oom.lt/a/3vb5bz))

[<img src="assembly/cards/step_01.png" width="520" alt="Step 1">](assembly/cards/step_01.png)

### 2. Fill the working pockets

Set one M6 nut into each working pocket from above. Check all nuts sit below the top surface.

[92 × M6 hex nut](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_nut_m6) ([hcpsye](https://oom.lt/a/hcpsye))

[<img src="assembly/cards/step_02.png" width="520" alt="Step 2">](assembly/cards/step_02.png)

### 3. Fit the face

Align the four corner holes and lower the cover onto the base.

[Retaining cover](part_3/) ([6ebxtm_3](https://oom.lt/a/6ebxtm_3))

[<img src="assembly/cards/step_03.png" width="520" alt="Step 3">](assembly/cards/step_03.png)

### 4. Secure the cover

Insert the M3 countersunk screws from the cover side. Tighten evenly, then check the M4 mounting pattern against the case.

[8 × M3 × 12 mm countersunk](https://github.com/oomlout/oomp_hardware_screw_version_5/tree/main/parts/hardware_screw_countersunk_hex_head_black_m3_diameter_12_mm_length) ([1qf1ul](https://oom.lt/a/1qf1ul))

[<img src="assembly/cards/step_04.png" width="520" alt="Step 4">](assembly/cards/step_04.png)
