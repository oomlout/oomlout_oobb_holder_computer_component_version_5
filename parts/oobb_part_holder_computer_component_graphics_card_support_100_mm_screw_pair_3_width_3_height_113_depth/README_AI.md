# Graphics-card support pair, M6 x 100 mm screw

<!-- workshop:start -->
## Recreate this design

[Design](README.md) · [Edit inputs](../../config/part_details/oobb_part_holder_computer_component_graphics_card_support_100_mm_screw_pair_3_width_3_height_113_depth/working.yaml) · [Resolved record](working.yaml) · [Populated record](../../parts_source/oobb_part_holder_computer_component_graphics_card_support_100_mm_screw_pair_3_width_3_height_113_depth/working.yaml) · [Project workflow](../../README_AI.md)

Full ID `oobb_part_holder_computer_component_graphics_card_support_100_mm_screw_pair_3_width_3_height_113_depth`

Input | Value
---|---
`width` | `3`
`height` | `3`
`depth` | `113.0`
`oobb_details.screw_length_mm` | `100`
`oobb_details.stem_length_mm` | `110.0`
`oobb_details.inner_bore_mm` | `14.0`
`oobb_details.inner_wall_mm` | `3.0`
`oobb_details.outer_wall_mm` | `3.0`
`oobb_details.sliding_clearance_mm` | `0.4`
`oobb_details.plate_depth_mm` | `3.0`
`oobb_details.print_gap_mm` | `10.0`
`oobb_details.bolt_socket_diameter_mm` | `20.0`
`oobb_details.bolt_socket_depth_mm` | `4.35`
`oobb_details.bridge_layer_mm` | `0.3`

Run from the repository root with Python 3.12 and OpenSCAD on PATH. The output goes to `build/recreate/` under this ID. This exports the committed geometry. Use the source workflow below after changing parameters.

```python
from pathlib import Path
import subprocess
import shutil

part = Path("parts") / "oobb_part_holder_computer_component_graphics_card_support_100_mm_screw_pair_3_width_3_height_113_depth"
output = Path("build") / "recreate" / part.name
output.mkdir(parents=True, exist_ok=True)
cad = shutil.which("openscad")
if not cad:
    raise FileNotFoundError("OpenSCAD")
files = ['3dpr.scad', 'part_1/3dpr.scad', 'part_2/3dpr.scad']
for name in files:
    dst = output / Path(name).with_suffix(".stl")
    dst.parent.mkdir(parents=True, exist_ok=True)
    subprocess.run([cad, "-o", str(dst), str(part / name)], check=True)
    assert dst.stat().st_size > 84, dst
```

To rebuild from the editable definition, run `python action_make_all.py --filter oobb_part_holder_computer_component_graphics_card_support_100_mm_screw_pair_3_width_3_height_113_depth` from the repository root. This updates published files and can also refresh shared indexes.

**Check the result** — Compare hole centres and standoff height with the component drawing. Check cable access before closing the frame.

[Layout SCAD](3dpr.scad) · [Layout STL](3dpr.stl) · [Printer project](working.3mf) · [Plate assignments](plates.yaml) · [Assembly PDF](assembly/assembly_instructions.pdf) · [First of 2 indexed pieces](part_1/)
<!-- workshop:end -->

Edit the [source definition](../../config/part_details/oobb_part_holder_computer_component_graphics_card_support_100_mm_screw_pair_3_width_3_height_113_depth/working.yaml) and keep the full taxonomy ID and permanent piece numbers consistent. Rebuild from the repository root.

~~~powershell
python action_make_all.py --filter oobb_part_holder_computer_component_graphics_card_support_100_mm_screw_pair_3_width_3_height_113_depth --slice
~~~

Existing computer component CAD recipe and mounting data. Physical fit unverified.

The production dimensions are in millimetres. Grid dimensions count 15 mm OOBB units. Check existing CAD overrides before changing the fit.

[Piece records](pieces.json) · [Printer settings and checks](plates.yaml) · [Design files](README.md)

AI-generated CAD images and instructions. Errors are possible. Physical fit and load capacity have not been tested.
