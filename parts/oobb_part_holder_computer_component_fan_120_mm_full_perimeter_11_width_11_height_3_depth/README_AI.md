# 120 mm fan plate, full perimeter, 11 × 11 OOBB

<!-- workshop:start -->
## Recreate this design

[Design](README.md) · [Edit inputs](../../config/part_details/oobb_part_holder_computer_component_fan_120_mm_full_perimeter_11_width_11_height_3_depth/working.yaml) · [Resolved record](working.yaml) · [Populated record](../../parts_source/oobb_part_holder_computer_component_fan_120_mm_full_perimeter_11_width_11_height_3_depth/working.yaml) · [Project workflow](../../README_AI.md)

Full ID `oobb_part_holder_computer_component_fan_120_mm_full_perimeter_11_width_11_height_3_depth`

Input | Value
---|---
`fan_oomp_id` | `computer_component_fan_120_mm`
`fan_screw_reference` | `https://media.startech.com/cms/pdfs/fanscrew_datasheet.pdf`
`width` | `11`
`height` | `11`
`depth` | `3.0`
`oobb_details.width` | `11`
`oobb_details.height` | `11`
`oobb_details.depth` | `3.0`
`oobb_details.fan.hole_diameter_mm` | `4.3`
`oobb_details.fan.hole_pitch_mm` | `105`
`oobb_details.fan.opening_diameter_mm` | `114`
`oobb_details.fan.size_mm` | `120`
`oobb_details.fan.thickness_mm` | `25`
`oobb_details.variant` | `full_perimeter`

Run from the repository root with Python 3.12 and OpenSCAD on PATH. The output goes to `build/recreate/` under this ID. This exports the committed geometry. Use the source workflow below after changing parameters.

```python
from pathlib import Path
import subprocess
import shutil

part = Path("parts") / "oobb_part_holder_computer_component_fan_120_mm_full_perimeter_11_width_11_height_3_depth"
output = Path("build") / "recreate" / part.name
output.mkdir(parents=True, exist_ok=True)
cad = shutil.which("openscad")
if not cad:
    raise FileNotFoundError("OpenSCAD")
files = [
    '3dpr.scad',
    'part_1/3dpr.scad',
    'part_2/3dpr.scad',
    'part_3/3dpr.scad',
    'part_4/3dpr.scad',
    'part_5/3dpr.scad',
    'part_6/3dpr.scad',
    'part_7/3dpr.scad',
    'part_8/3dpr.scad',
    'part_9/3dpr.scad',
    'part_10/3dpr.scad',
    'part_11/3dpr.scad',
    'part_12/3dpr.scad',
    'part_13/3dpr.scad',
]
for name in files:
    dst = output / Path(name).with_suffix(".stl")
    dst.parent.mkdir(parents=True, exist_ok=True)
    subprocess.run([cad, "-o", str(dst), str(part / name)], check=True)
    assert dst.stat().st_size > 84, dst
```

To rebuild from the editable definition, run `python action_make_all.py --filter oobb_part_holder_computer_component_fan_120_mm_full_perimeter_11_width_11_height_3_depth` from the repository root. This updates published files and can also refresh shared indexes.

**Check the result** — Compare hole centres and standoff height with the component drawing. Check cable access before closing the frame. For this fan, measure 105 mm between hole centres and allow for a 114 mm air opening. Choose inserts to match your screw heads.

[Layout SCAD](3dpr.scad) · [Layout STL](3dpr.stl) · [Printer project](working.3mf) · [Plate assignments](plates.yaml) · [Assembly PDF](assembly/assembly_instructions.pdf) · [First of 13 indexed pieces](part_1/)
<!-- workshop:end -->

Edit the [source definition](../../config/part_details/oobb_part_holder_computer_component_fan_120_mm_full_perimeter_11_width_11_height_3_depth/working.yaml) and keep the full taxonomy ID and permanent piece numbers consistent. Rebuild from the repository root.

~~~powershell
python action_make_all.py --filter oobb_part_holder_computer_component_fan_120_mm_full_perimeter_11_width_11_height_3_depth --slice
~~~

Existing computer component CAD recipe and mounting data. Physical fit unverified.

The production dimensions are in millimetres. Grid dimensions count 15 mm OOBB units. Check existing CAD overrides before changing the fit.

[Piece records](pieces.json) · [Printer settings and checks](plates.yaml) · [Design files](README.md)

AI-generated CAD images and instructions. Errors are possible. Physical fit and load capacity have not been tested.
