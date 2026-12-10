# 3.5-inch drive tray with OOBB side flanges

AI-generated CAD and instructions. Physical fit has not been tested.

## Summary

![Production print geometry](3dpr.png)

OOBB grid 9 x 10; outside footprint 134 x 149 mm. Clearance is 1 mm per side beyond the maximum-width envelope. Front and rear remain open.

## Parts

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

Regenerate from the project root with `python action_make_all.py`. Editable declarations are in `working_populate_drive.py`; sourced drive datums are in `working_drive_dimensions.py`; geometry is in `working_scad.py`. Individual nominal and print-adjusted SCAD/STL files live here. Native CAD/STEP export is disabled for these parts because the configured helper rejects the underside countersink Booleans.
