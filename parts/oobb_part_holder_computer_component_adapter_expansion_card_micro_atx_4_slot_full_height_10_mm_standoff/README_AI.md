# MicroATX full-height expansion card adapter, 4 slots

<!-- workshop:start -->
## Recreate this design

[Design](README.md) · [Edit inputs](../../config/part_details/oobb_part_holder_computer_component_adapter_expansion_card_micro_atx_4_slot_full_height_10_mm_standoff/working.yaml) · [Resolved record](working.yaml) · [Populated record](../../parts_source/oobb_part_holder_computer_component_adapter_expansion_card_micro_atx_4_slot_full_height_10_mm_standoff/working.yaml) · [Project workflow](../../README_AI.md)

Full ID `oobb_part_holder_computer_component_adapter_expansion_card_micro_atx_4_slot_full_height_10_mm_standoff`

Input | Value
---|---
`mother_board_oomp_id` | `computer_component_mother_board_micro_atx`
`oobb_details.board.depth_mm` | `243.84`
`oobb_details.board.hole_diameter_mm` | `3.96`
`oobb_details.board.thickness_mm` | `1.57`
`oobb_details.board.width_mm` | `243.84`
`oobb_details.frame_width` | `18`
`oobb_details.frame_height` | `18`
`oobb_details.slot_count` | `4`
`oobb_details.standoff_height_mm` | `10.0`
`oobb_details.overhang` | `True`
`mounting_sources.Protocase MicroATX enclosure guide, pages 13 and 29–30` | `https://www.protocase.com/pdf/guide/Motherboard%20Enclosure%20Design%20Guide.pdf#page=29`
`mounting_sources.Protocase MicroATX cutout DXF` | `https://www.protocase.com/resources/how-to-design-for-motherboards/mini-itx-micro-atx-atx-boards.zip`
`mounting_sources.PCI Express Card Electromechanical Specification, full-height I/O bracket` | `https://whycan.com/files/members/1761/PCIe_CEM_SPEC_R4_V9_12072018_NCB.pdf#page=137`
`cut_stock` | `False`

Run from the repository root with Python 3.12 and OpenSCAD on PATH. The output goes to `build/recreate/` under this ID. This exports the committed geometry. Use the source workflow below after changing parameters.

```python
from pathlib import Path
import subprocess
import shutil

part = Path("parts") / "oobb_part_holder_computer_component_adapter_expansion_card_micro_atx_4_slot_full_height_10_mm_standoff"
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

To rebuild from the editable definition, run `python action_make_all.py --filter oobb_part_holder_computer_component_adapter_expansion_card_micro_atx_4_slot_full_height_10_mm_standoff` from the repository root. This updates published files and can also refresh shared indexes.

**Check the result** — Compare hole centres and standoff height with the component drawing. Check cable access before closing the frame.

[Layout SCAD](3dpr.scad) · [Layout STL](3dpr.stl) · [Printer project](working.3mf) · [Plate assignments](plates.yaml) · [Assembly PDF](assembly/assembly_instructions.pdf) · [First of 1 indexed pieces](part_1/)
<!-- workshop:end -->

Edit the [source definition](../../config/part_details/oobb_part_holder_computer_component_adapter_expansion_card_micro_atx_4_slot_full_height_10_mm_standoff/working.yaml) and keep the full taxonomy ID and permanent piece numbers consistent. Rebuild from the repository root.

~~~powershell
python action_make_all.py --filter oobb_part_holder_computer_component_adapter_expansion_card_micro_atx_4_slot_full_height_10_mm_standoff --slice
~~~

Existing computer component CAD recipe and mounting data. Physical fit unverified.

The production dimensions are in millimetres. Grid dimensions count 15 mm OOBB units. Check existing CAD overrides before changing the fit.

[Piece records](pieces.json) · [Printer settings and checks](plates.yaml) · [Design files](README.md)

AI-generated CAD images and instructions. Errors are possible. Physical fit and load capacity have not been tested.
