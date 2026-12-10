# 2.5-inch to 3.5-inch drive adapter

AI-generated CAD and instructions. Physical fit has not been tested.

## Summary

![Production print geometry](3dpr.png)

The 2.5-inch drive is centred across the bay and aligned with its SATA rear edge. Use flexible SATA cables: this is not a connector-aligned hot-swap/backplane adapter. The 1 x 1 size is a taxonomy label; its actual footprint is 101.6 x 147 mm.

## Parts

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

Regenerate from the project root with `python action_make_all.py`. Editable declarations are in `working_populate_drive.py`; sourced drive datums are in `working_drive_dimensions.py`; geometry is in `working_scad.py`. Individual nominal and print-adjusted SCAD/STL files live here. Native CAD/STEP export is disabled for these parts because the configured helper rejects the underside countersink Booleans.
