# ATX power supply faceplate with M6 and M3 top and side rails

<!-- workshop:start -->
## Recreate this design

[Design](README.md) · [Edit inputs](../../config/part_details/oobb_part_holder_computer_component_power_supply_atx_face_plate_12_width_6_height_22_5_depth/working.yaml) · [Resolved record](working.yaml) · [Populated record](../../parts_source/oobb_part_holder_computer_component_power_supply_atx_face_plate_12_width_6_height_22_5_depth/working.yaml) · [Project workflow](../../README_AI.md)

Full ID `oobb_part_holder_computer_component_power_supply_atx_face_plate_12_width_6_height_22_5_depth`

Input | Value
---|---
`power_supply_oomp_id` | `computer_component_power_supply_atx`
`mounting_sources.ATX/ATX12V Power Supply Design Guide v1.1, Figure 4, page 23` | `https://xdevs.com/doc/Standards/ATX/ATX12V_Power_Supply_Design_Guide_Rev1.1.pdf#page=23`
`oobb_details.power_supply.depth_mm` | `140`
`oobb_details.power_supply.fan_face` | `rear`
`oobb_details.power_supply.fan_size_mm` | `80`
`oobb_details.power_supply.height_mm` | `86`
`oobb_details.power_supply.marker_depth_mm` | `4`
`oobb_details.power_supply.marker_diameter_mm` | `3.5`
`oobb_details.power_supply.thread` | `#6-32 UNC-2B`
`oobb_details.power_supply.width_mm` | `150`
`oobb_details.face_depth_mm` | `3.0`
`oobb_details.border_mm` | `6.0`
`oobb_details.corner_radius_mm` | `7.0`
`oobb_details.edge_radius_mm` | `1.5`

Run from the repository root with Python 3.12 and OpenSCAD on PATH. The output goes to `build/recreate/` under this ID. This exports the committed geometry. Use the source workflow below after changing parameters.

```python
from pathlib import Path
import subprocess
import shutil

part = Path("parts") / "oobb_part_holder_computer_component_power_supply_atx_face_plate_12_width_6_height_22_5_depth"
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

To rebuild from the editable definition, run `python action_make_all.py --filter oobb_part_holder_computer_component_power_supply_atx_face_plate_12_width_6_height_22_5_depth` from the repository root. This updates published files and can also refresh shared indexes.

**Check the result** — Compare hole centres and standoff height with the component drawing. Check cable access before closing the frame.

[Layout SCAD](3dpr.scad) · [Layout STL](3dpr.stl) · [Printer project](working.3mf) · [Plate assignments](plates.yaml) · [Assembly PDF](assembly/assembly_instructions.pdf) · [First of 1 indexed pieces](part_1/)
<!-- workshop:end -->

Edit the [source definition](../../config/part_details/oobb_part_holder_computer_component_power_supply_atx_face_plate_12_width_6_height_22_5_depth/working.yaml) and keep the full taxonomy ID and permanent piece numbers consistent. Rebuild from the repository root.

~~~powershell
python action_make_all.py --filter oobb_part_holder_computer_component_power_supply_atx_face_plate_12_width_6_height_22_5_depth --slice
~~~

Existing computer component CAD recipe and mounting data. Physical fit unverified.

The production dimensions are in millimetres. Grid dimensions count 15 mm OOBB units. Check existing CAD overrides before changing the fit.

[Piece records](pieces.json) · [Printer settings and checks](plates.yaml) · [Design files](README.md)

AI-generated CAD images and instructions. Errors are possible. Physical fit and load capacity have not been tested.
