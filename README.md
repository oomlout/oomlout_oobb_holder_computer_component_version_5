# Computer component holders

AI-generated CAD and instructions. Physical fit has not been tested.

## Summary

Drive adapters, open-ended drive trays, NZXT-grid captive-nut adapter plates and adjustable graphics-card supports. Built with the shared OOBB primitives and presentation style.

## Parts

- [2.5-inch to 3.5-inch drive adapter](parts/oobb_part_holder_computer_component_adapter_hard_drive_2_5_inch_to_3_5_inch_1_width_1_height_3_depth/)
- [NZXT grid adapter plate, 16 x 6, M6 captive nuts](parts/oobb_part_holder_computer_component_adapter_plate_nzxt_grid_16_width_6_height_captive_nut_m6_12_depth_6_mm_grid/)
- [NZXT grid adapter plate, 3 x 3, M6 captive nuts](parts/oobb_part_holder_computer_component_adapter_plate_nzxt_grid_3_width_3_height_captive_nut_m6_12_depth_6_mm_grid/)
- [Graphics-card support pair, M6 x 100 mm screw](parts/oobb_part_holder_computer_component_graphics_card_support_100_mm_screw_pair_3_width_3_height_113_depth/)
- [Graphics-card support pair, M6 x 25 mm screw](parts/oobb_part_holder_computer_component_graphics_card_support_25_mm_screw_pair_3_width_3_height_52_depth/)
- [Graphics-card support pair, M6 x 50 mm screw](parts/oobb_part_holder_computer_component_graphics_card_support_50_mm_screw_pair_3_width_3_height_70_depth/)
- [2.5-inch drive tray with OOBB side flanges](parts/oobb_part_holder_computer_component_hard_drive_2_5_inch_7_width_7_height_21_depth/)
- [3.5-inch drive tray with OOBB side flanges](parts/oobb_part_holder_computer_component_hard_drive_3_5_inch_9_width_10_height_40_11_depth/)

## Assembly

Follow the instructions in the selected part folder. M3 fits 2.5-inch drives; 6-32 UNC fits standard 3.5-inch drives. The adapter bay holes require tapping. Check your drive's mounting pattern and screw penetration before use.

## Details

Run `python action_make_all.py` from this folder. The populate → working_oomp → working_scad → working_action pipeline regenerates individual SCAD, STL, PNG and instruction files without an AI or GUI session. OpenSCAD, Blender and the shared OOBB/OOMP Python libraries must be installed. The make-all entry also calls the configured SolidCraft helper; these parts disable that route because the helper rejects their underside countersink Booleans. Pass `action_make_all.main(run_solidcraft=False)` to omit the native launcher entirely.

All drive mounting datums and source URLs are in [working_drive_dimensions.py](working_drive_dimensions.py). Edit the top-of-routine kwargs defaults in [working_populate_drive.py](working_populate_drive.py). The adapter is labelled 1 x 1; trays are 7 x 7 and 9 x 10. The OOBB side walls extend above the drive to form an adjustable front-to-back airflow channel when stacked. M6 and intermediate M3 holes run through the full wall height. `parts/drive_build.json` records mesh checks and hashes.

Add an NZXT captive-nut size with `python action_add_nzxt_grid.py --width 5 --height 4 --nut m6`. Sizes persist in [working_nzxt_grid.yaml](working_nzxt_grid.yaml). The four countersunk M4 mounting holes snap inward to the measured 6 mm grid; other compatible captive nuts remain on their OOBB grid. Each part includes single-body pause-print and separate base/cover files.

GPU supports use a 14 mm inner-piece bore and 3 mm sleeve walls. An internal hex socket holds the M6 bolt head so the upper plate adjusts the height when twisted. Both 3 x 3 OOBB pieces are included in each size's `3dpr.stl`. Physical fit and load capacity have not been tested.

| M6 bolt length | Contact-height range | Parts folder |
| --- | --- | --- |
| 25 mm | 59.35–77.85 mm | [Pair](parts/oobb_part_holder_computer_component_graphics_card_support_25_mm_screw_pair_3_width_3_height_52_depth/) |
| 50 mm | 77.35–120.85 mm | [Pair](parts/oobb_part_holder_computer_component_graphics_card_support_50_mm_screw_pair_3_width_3_height_70_depth/) |
| 100 mm | 120.35–212 mm | [Pair](parts/oobb_part_holder_computer_component_graphics_card_support_100_mm_screw_pair_3_width_3_height_113_depth/) |
