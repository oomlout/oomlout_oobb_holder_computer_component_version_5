# Rebuild the computer holders

<!-- workshop:start -->
## Recreate the featured design

[Design](parts/oobb_part_holder_computer_component_fan_120_mm_full_perimeter_11_width_11_height_3_depth/README.md) · [Part notes](parts/oobb_part_holder_computer_component_fan_120_mm_full_perimeter_11_width_11_height_3_depth/README_AI.md) · [Edit inputs](config/part_details/oobb_part_holder_computer_component_fan_120_mm_full_perimeter_11_width_11_height_3_depth/working.yaml) · [Resolved record](parts/oobb_part_holder_computer_component_fan_120_mm_full_perimeter_11_width_11_height_3_depth/working.yaml) · [Populated record](parts_source/oobb_part_holder_computer_component_fan_120_mm_full_perimeter_11_width_11_height_3_depth/working.yaml)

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

[Layout SCAD](parts/oobb_part_holder_computer_component_fan_120_mm_full_perimeter_11_width_11_height_3_depth/3dpr.scad) · [Layout STL](parts/oobb_part_holder_computer_component_fan_120_mm_full_perimeter_11_width_11_height_3_depth/3dpr.stl) · [Printer project](parts/oobb_part_holder_computer_component_fan_120_mm_full_perimeter_11_width_11_height_3_depth/working.3mf) · [Plate assignments](parts/oobb_part_holder_computer_component_fan_120_mm_full_perimeter_11_width_11_height_3_depth/plates.yaml) · [Assembly PDF](parts/oobb_part_holder_computer_component_fan_120_mm_full_perimeter_11_width_11_height_3_depth/assembly/assembly_instructions.pdf) · [First of 13 indexed pieces](parts/oobb_part_holder_computer_component_fan_120_mm_full_perimeter_11_width_11_height_3_depth/part_1/)

## Rebuild the documentation

Edit the full-ID YAML in `config/part_details/` and preserve its taxonomy.

Edit [working_ai.yaml](working_ai.yaml) for descriptions, links and individual design notes. The [templates](showcase/templates/) control the layout. Install the documentation dependencies with `python -m pip install -r showcase/requirements.txt`.

Each design has its own `parts/<full-id>/README_AI.md`. Run `python working_showcase.py` to refresh the workshop sections and `python working_showcase.py --check` to detect drift. Run `python working_showcase.py --render` to rebuild the [Blender scene](showcase/workshop.blend).
<!-- workshop:end -->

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
