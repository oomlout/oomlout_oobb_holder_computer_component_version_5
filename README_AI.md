# Rebuild the computer holders

Edit one [full-ID definition](config/part_details/) per complete design. Populate transfers the dimensions and assembly instructions to parts_source. The OOMP stage materialises parts, then the CAD, print, assembly and documentation stages publish each kit.

~~~powershell
python action_make_all.py --slice
python action_make_all.py --filter graphics_card_support_25_mm --slice
python -m pytest -q
~~~

Use Python 3.12, the shared OOMP and OOBB v5 libraries, OpenSCAD, Blender and Bambu Studio. Keep the full collection build for release. A filtered rebuild preserves the existing combined print projects.

To add an NZXT size, run `python action_add_nzxt_grid.py --width 5 --height 4 --nut m6 --no-build`. Review the new definition before building. Choose `--nut m3` for a half-grid version.

Mesh measurements are in [build.json](parts/build.json) and [drive_build.json](parts/drive_build.json). The active designs use OpenSCAD. Pass `run_solidcraft=False` to `action_make_all.main` to skip the optional native launcher.

Run `python working_verify.py --slice` to check the published files and saved slicer results. The [reference models](source_file/assembly/) illustrate hardware and device dimensions.

Use the mounting references in the definitions and the [source files](source_file/) to check hardware dimensions. Verify drawing revisions, screw penetration, insulation and clearances against the actual devices.

AI-generated CAD images and instructions. Errors are possible. Physical fit and load capacity have not been tested.
