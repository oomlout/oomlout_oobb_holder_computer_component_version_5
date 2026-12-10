# NZXT grid adapter plate, 16 x 6, M6 captive nuts

AI-generated CAD and instructions. Physical fit has not been tested.

## Summary

![Production print geometry](3dpr.png)

16 x 6 OOBB units, 239 x 89 x 12 mm overall. Four countersunk M4 holes replace the corner nut positions. Their centre spans are 222 x 72 mm: whole multiples of the user-specified 6 mm NZXT grid pitch, snapped inward symmetrically.

## Parts

- One M6 captive-nut plate, with 92 working nut pockets.
- 92 matching hex nuts, captured beneath a 3 mm cover.
- Four countersunk M4 mounting screws, with length chosen for the plate, case panel and receiving hardware.
- For the screw-together version: 8 M3 countersunk assembly screws and 8 M3 hex nuts. M3 x 12 mm suits the 12 mm M6 plate.

The grid pitch is the user's measurement, not a manufacturer-verified NZXT specification. X/Y coordinates share the plate's centre as their origin. A 6 mm pitch does not mean a fixed 6 x 6 mm mounting square.

## Assembly

1. For screw-together assembly, print `3dpr_base.stl` and `3dpr_face.stl` individually. Each has the plate's footprint, so the 16 x 6 version fits within 240 x 110 mm per piece. Load the working nuts into the top pockets and M3 joining nuts into the underside pockets, place the face on top, then tighten the M3 countersunk screws. The four M4 screws mount the finished plate to the NZXT grid independently. `3dpr_pair.stl` also supplies both printed pieces together, but its combined layout is larger.
2. Alternatively, print the single-body `3dpr.stl` and add a manual slicer pause after Z=9 mm, before the first cover layer. Insert the nuts flush with the pocket tops, then resume. The STL does not insert a pause automatically.
3. Check the four M4 centres against the case before tightening. Verify screw length and keep electrical hardware clear of the plate.

## Details

Full ID: `oobb_part_holder_computer_component_adapter_plate_nzxt_grid_16_width_6_height_captive_nut_m6_12_depth_6_mm_grid`.

Design adapted from [the version-five captive-nut plate](https://github.com/oomlout/oomlout_oobb_part_plate_captive_nut_version_5), retaining its base/face thicknesses, R5 plan corners, rounded cover and shared OOBB nut/fastener primitives. Every request uses `overhang=True`.

The four original corner nuts are removed even when the corresponding M4 hole shifts inward. Additional pockets omitted to retain a wall around an M4 shaft: none. This can occur with M3 half-grid nuts on even plate sizes.

Add a size with `python action_add_nzxt_grid.py --width 5 --height 4 --nut m6`. Use `--nut m3` for the half-grid version. `--no-build` saves the declaration only. Sizes persist in `working_nzxt_grid.yaml`; `python action_make_all.py` regenerates all declared plates. Width and height can be any integer at least 2; a one-unit width cannot accommodate four separate M4 countersunk corners.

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
