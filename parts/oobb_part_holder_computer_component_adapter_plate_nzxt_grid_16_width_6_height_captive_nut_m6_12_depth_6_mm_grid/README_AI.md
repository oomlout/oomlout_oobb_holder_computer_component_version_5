# NZXT grid adapter plate, 16 x 6, M6 captive nuts

<!-- workshop:start -->
## Recreate this design

[Design](README.md) · [Edit inputs](../../config/part_details/oobb_part_holder_computer_component_adapter_plate_nzxt_grid_16_width_6_height_captive_nut_m6_12_depth_6_mm_grid/working.yaml) · [Resolved record](working.yaml) · [Populated record](../../parts_source/oobb_part_holder_computer_component_adapter_plate_nzxt_grid_16_width_6_height_captive_nut_m6_12_depth_6_mm_grid/working.yaml) · [Project workflow](../../README_AI.md)

Full ID `oobb_part_holder_computer_component_adapter_plate_nzxt_grid_16_width_6_height_captive_nut_m6_12_depth_6_mm_grid`

Input | Value
---|---
`width` | `16`
`height` | `6`
`depth` | `12.0`
`pattern_source` | `User-specified M4 screws on a 6 mm repeating NZXT grid; corner centres snapped inward symmetrically. Not a manufacturer-verified case dimension.`
`design_reference` | `oomlout_oobb_part_plate_captive_nut_version_5/plate_layout.py and working_scad.py`
`oobb_details.width` | `16`
`oobb_details.height` | `6`
`oobb_details.depth` | `12.0`
`oobb_details.radius_name` | `m6`
`oobb_details.grid_pitch_mm` | `6.0`
`oobb_details.face_depth_mm` | `3.0`
`oobb_details.piece` | `assembled`
`oobb_details.overhang` | `True`
`cut_stock` | `False`

Run from the repository root with Python 3.12 and OpenSCAD on PATH. The output goes to `build/recreate/` under this ID. This exports the committed geometry. Use the source workflow below after changing parameters.

```python
from pathlib import Path
import subprocess
import shutil

part = Path("parts") / "oobb_part_holder_computer_component_adapter_plate_nzxt_grid_16_width_6_height_captive_nut_m6_12_depth_6_mm_grid"
output = Path("build") / "recreate" / part.name
output.mkdir(parents=True, exist_ok=True)
cad = shutil.which("openscad")
if not cad:
    raise FileNotFoundError("OpenSCAD")
files = ['3dpr.scad', 'part_1/3dpr.scad', 'part_2/3dpr.scad', 'part_3/3dpr.scad']
for name in files:
    dst = output / Path(name).with_suffix(".stl")
    dst.parent.mkdir(parents=True, exist_ok=True)
    subprocess.run([cad, "-o", str(dst), str(part / name)], check=True)
    assert dst.stat().st_size > 84, dst
```

To rebuild from the editable definition, run `python action_make_all.py --filter oobb_part_holder_computer_component_adapter_plate_nzxt_grid_16_width_6_height_captive_nut_m6_12_depth_6_mm_grid` from the repository root. This updates published files and can also refresh shared indexes.

**Check the result** — Compare hole centres and standoff height with the component drawing. Check cable access before closing the frame.

[Layout SCAD](3dpr.scad) · [Layout STL](3dpr.stl) · [Printer project](working.3mf) · [Plate assignments](plates.yaml) · [Assembly PDF](assembly/assembly_instructions.pdf) · [First of 3 indexed pieces](part_1/)
<!-- workshop:end -->

Edit the [source definition](../../config/part_details/oobb_part_holder_computer_component_adapter_plate_nzxt_grid_16_width_6_height_captive_nut_m6_12_depth_6_mm_grid/working.yaml) and keep the full taxonomy ID and permanent piece numbers consistent. Rebuild from the repository root.

~~~powershell
python action_make_all.py --filter oobb_part_holder_computer_component_adapter_plate_nzxt_grid_16_width_6_height_captive_nut_m6_12_depth_6_mm_grid --slice
~~~

Existing computer component CAD recipe and mounting data. Physical fit unverified.

The production dimensions are in millimetres. Grid dimensions count 15 mm OOBB units. Check existing CAD overrides before changing the fit.

[Piece records](pieces.json) · [Printer settings and checks](plates.yaml) · [Design files](README.md)

AI-generated CAD images and instructions. Errors are possible. Physical fit and load capacity have not been tested.
