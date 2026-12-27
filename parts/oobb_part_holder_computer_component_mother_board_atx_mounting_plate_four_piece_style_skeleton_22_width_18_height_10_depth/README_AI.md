# ATX and MicroATX skeleton motherboard mounting plate, four piece

<!-- workshop:start -->
## Recreate this design

[Design](README.md) · [Edit inputs](../../config/part_details/oobb_part_holder_computer_component_mother_board_atx_mounting_plate_four_piece_style_skeleton_22_width_18_height_10_depth/working.yaml) · [Resolved record](working.yaml) · [Populated record](../../parts_source/oobb_part_holder_computer_component_mother_board_atx_mounting_plate_four_piece_style_skeleton_22_width_18_height_10_depth/working.yaml) · [Project workflow](../../README_AI.md)

Full ID `oobb_part_holder_computer_component_mother_board_atx_mounting_plate_four_piece_style_skeleton_22_width_18_height_10_depth`

Input | Value
---|---
`mother_board_oomp_id` | `computer_component_mother_board_atx`
`mounting_sources.ATX Specification v2.2, Figures 2 and 3` | `https://analytika.sk/fileadmin/user_upload/developer_specs_atx2_2.PDF#page=10`
`mounting_sources.microATX Motherboard Interface Specification v1.2, Figures 2 and 3` | `https://xdevs.com/doc/_PC_HW/Form_factors/matxspe1.2.pdf#page=12`
`width` | `22`
`height` | `18`
`depth` | `10.0`
`oobb_details.board.width_mm` | `304.8`
`oobb_details.board.depth_mm` | `243.84`
`oobb_details.board.hole_diameter_mm` | `3.96`
`oobb_details.width` | `22`
`oobb_details.height` | `18`
`oobb_details.depth` | `10.0`
`oobb_details.overhang` | `True`
`oobb_details.style` | `skeleton`

Run from the repository root with Python 3.12 and OpenSCAD on PATH. The output goes to `build/recreate/` under this ID. This exports the committed geometry. Use the source workflow below after changing parameters.

```python
from pathlib import Path
import subprocess
import shutil

part = Path("parts") / "oobb_part_holder_computer_component_mother_board_atx_mounting_plate_four_piece_style_skeleton_22_width_18_height_10_depth"
output = Path("build") / "recreate" / part.name
output.mkdir(parents=True, exist_ok=True)
cad = shutil.which("openscad")
if not cad:
    raise FileNotFoundError("OpenSCAD")
files = ['3dpr.scad', 'part_1/3dpr.scad', 'part_2/3dpr.scad', 'part_3/3dpr.scad', 'part_4/3dpr.scad']
for name in files:
    dst = output / Path(name).with_suffix(".stl")
    dst.parent.mkdir(parents=True, exist_ok=True)
    subprocess.run([cad, "-o", str(dst), str(part / name)], check=True)
    assert dst.stat().st_size > 84, dst
```

To rebuild from the editable definition, run `python action_make_all.py --filter oobb_part_holder_computer_component_mother_board_atx_mounting_plate_four_piece_style_skeleton_22_width_18_height_10_depth` from the repository root. This updates published files and can also refresh shared indexes.

**Check the result** — Compare hole centres and standoff height with the component drawing. Check cable access before closing the frame.

[Layout SCAD](3dpr.scad) · [Layout STL](3dpr.stl) · [Printer project](working.3mf) · [Plate assignments](plates.yaml) · [Assembly PDF](assembly/assembly_instructions.pdf) · [First of 4 indexed pieces](part_1/)
<!-- workshop:end -->

Edit the [source definition](../../config/part_details/oobb_part_holder_computer_component_mother_board_atx_mounting_plate_four_piece_style_skeleton_22_width_18_height_10_depth/working.yaml) and keep the full taxonomy ID and permanent piece numbers consistent. Rebuild from the repository root.

~~~powershell
python action_make_all.py --filter oobb_part_holder_computer_component_mother_board_atx_mounting_plate_four_piece_style_skeleton_22_width_18_height_10_depth --slice
~~~

Existing computer component CAD recipe and mounting data. Physical fit unverified.

The production dimensions are in millimetres. Grid dimensions count 15 mm OOBB units. Check existing CAD overrides before changing the fit.

[Piece records](pieces.json) · [Printer settings and checks](plates.yaml) · [Design files](README.md)

AI-generated CAD images and instructions. Errors are possible. Physical fit and load capacity have not been tested.
