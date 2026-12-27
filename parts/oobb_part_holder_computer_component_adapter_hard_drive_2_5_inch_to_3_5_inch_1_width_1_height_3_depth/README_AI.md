# 2.5-inch to 3.5-inch drive adapter

<!-- workshop:start -->
## Recreate this design

[Design](README.md) · [Edit inputs](../../config/part_details/oobb_part_holder_computer_component_adapter_hard_drive_2_5_inch_to_3_5_inch_1_width_1_height_3_depth/working.yaml) · [Resolved record](working.yaml) · [Populated record](../../parts_source/oobb_part_holder_computer_component_adapter_hard_drive_2_5_inch_to_3_5_inch_1_width_1_height_3_depth/working.yaml) · [Project workflow](../../README_AI.md)

Full ID `oobb_part_holder_computer_component_adapter_hard_drive_2_5_inch_to_3_5_inch_1_width_1_height_3_depth`

Input | Value
---|---
`width` | `1`
`height` | `1`
`depth` | `3.0`
`extra` | `2_5_inch_to_3_5_inch`
`drive_oomp_id` | `computer_component_hard_drive_2_5_inch`
`target_oomp_id` | `computer_component_hard_drive_3_5_inch`
`adapter_height_mm` | `12.7`
`drive.oomp_id` | `computer_component_hard_drive_2_5_inch`
`drive.width_mm` | `69.85`
`drive.length_mm` | `100.35`
`drive.height_mm` | `7.0`
`drive.width_max_mm` | `70.1`
`drive.length_max_mm` | `100.55`
`drive.bottom_x_mm` | `[-30.86, 30.86]`

Run from the repository root with Python 3.12 and OpenSCAD on PATH. The output goes to `build/recreate/` under this ID. This exports the committed geometry. Use the source workflow below after changing parameters.

```python
from pathlib import Path
import subprocess
import shutil

part = Path("parts") / "oobb_part_holder_computer_component_adapter_hard_drive_2_5_inch_to_3_5_inch_1_width_1_height_3_depth"
output = Path("build") / "recreate" / part.name
output.mkdir(parents=True, exist_ok=True)
cad = shutil.which("openscad")
if not cad:
    raise FileNotFoundError("OpenSCAD")
files = ['3dpr.scad', 'part_1/3dpr.scad']
for name in files:
    dst = output / Path(name).with_suffix(".stl")
    dst.parent.mkdir(parents=True, exist_ok=True)
    subprocess.run([cad, "-o", str(dst), str(part / name)], check=True)
    assert dst.stat().st_size > 84, dst
```

To rebuild from the editable definition, run `python action_make_all.py --filter oobb_part_holder_computer_component_adapter_hard_drive_2_5_inch_to_3_5_inch_1_width_1_height_3_depth` from the repository root. This updates published files and can also refresh shared indexes.

**Check the result** — Compare hole centres and standoff height with the component drawing. Check cable access before closing the frame.

[Layout SCAD](3dpr.scad) · [Layout STL](3dpr.stl) · [Printer project](working.3mf) · [Plate assignments](plates.yaml) · [Assembly PDF](assembly/assembly_instructions.pdf) · [First of 1 indexed pieces](part_1/)
<!-- workshop:end -->

Edit the [source definition](../../config/part_details/oobb_part_holder_computer_component_adapter_hard_drive_2_5_inch_to_3_5_inch_1_width_1_height_3_depth/working.yaml) and keep the full taxonomy ID and permanent piece numbers consistent. Rebuild from the repository root.

~~~powershell
python action_make_all.py --filter oobb_part_holder_computer_component_adapter_hard_drive_2_5_inch_to_3_5_inch_1_width_1_height_3_depth --slice
~~~

Existing computer component CAD recipe and mounting data. Physical fit unverified.

The production dimensions are in millimetres. Grid dimensions count 15 mm OOBB units. Check existing CAD overrides before changing the fit.

[Piece records](pieces.json) · [Printer settings and checks](plates.yaml) · [Design files](README.md)

AI-generated CAD images and instructions. Errors are possible. Physical fit and load capacity have not been tested.
