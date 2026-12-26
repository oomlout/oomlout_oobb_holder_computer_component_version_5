"""Publisher for the design catalogue, navigation leaves and reproducible build notes."""
import json
import os
from pathlib import Path
import shutil

from PIL import Image
from working_3mf import render_part_print_summary
from working_pieces import ROOT, selected
from working_printed_pieces import digest

NOTICE = "AI-generated CAD images and instructions. Errors are possible. Physical fit and load capacity have not been tested."


def write(path, lines):
    path.parent.mkdir(exist_ok=True, parents=True)
    path.write_text("\n".join(lines).rstrip() + "\n", encoding="utf8")


SITE = "https://oomlout.github.io/oomlout_oobb_holder_computer_component_version_5/"


def downloads(folder, prefix=""):
    online = f"{SITE}parts/{folder.name}/assembly/assembly_instructions.html"
    return (f"[Open assembly guide]({online}) · [Offline HTML]({prefix}assembly/assembly_instructions.html) · "
            f"[Full assembly guide (PDF)]({prefix}assembly/assembly_instructions.pdf)")


def navigation(folder, part):
    keys = [part.get(f"taxonomy_{i}") for i in range(1, 16)]
    leaf = ROOT / "navigation_oobb"
    for key in filter(None, keys):
        leaf = leaf / key
    leaf.mkdir(parents=True, exist_ok=True)
    src = folder / "3dpr.stl"
    dest = leaf / src.name
    shutil.copyfile(src, dest)
    if digest(src) != digest(dest):
        raise ValueError(f"Navigation STL mismatch at {leaf}")
    target = Path(os.path.relpath(folder, leaf)).as_posix()
    write(leaf / "oomp_id.txt", [part["id"]])
    write(leaf / "README.md", [
        "# " + part["display_name"], "",
        f"[Full design and instructions]({target}/) · [Production STL](3dpr.stl) · [Printer project]({target}/working.3mf)",
        "", f"[![Design]({target}/preview.png)]({target}/)",
    ])
    return leaf


def branch_indexes(leaves):
    root = ROOT / "navigation_oobb"
    branches = {}
    for leaf in leaves:
        child = leaf
        while child != root:
            branches.setdefault(child.parent, set()).add(child.name)
            child = child.parent
    for path, children in branches.items():
        heading = "Computer component holders" if path == root else path.name.replace("_", " ").capitalize()
        lines = ["# " + heading, ""]
        for child in sorted(children):
            lines.append(f"- [{child.replace('_', ' ')}]({child}/)")
        write(path / "README.md", lines)


def fan_notes(part):
    details = part["oobb_details"]
    fan = details["fan"]
    return f"""# {part['display_name']}

Fits a {fan['size_mm']} mm square fan with a {fan['hole_pitch_mm']} mm square screw pattern and a {fan['opening_diameter_mm']} mm air opening. Check the cable exit and direction of flow before tightening.

[![Fan plate](3dpr.png)](3dpr.stl)

## Mounting options

Use the four countersunk inserts or the four flat socket-head inserts. Both sets print with the plate. Keep the unused set as spares. The four rear nut carriers take M3 hex nuts. Measure the complete stack before choosing screw length.

[Fan dimensions](https://github.com/oomlout/oomp_computer_version_5/tree/main/parts/{part['fan_oomp_id']}/) · [Mounting adapters](3dpr_mounting_adapters.stl)
"""


def design_page(folder, part):
    spec = f"../../config/part_details/{folder.name}/working.yaml"
    readme = folder / "README.md"
    if part["oobb_type"] == "fan_plate":
        shutil.copyfile(folder / "part_1/3dpr.png", folder / "3dpr.png")
        body = fan_notes(part)
    else:
        body = readme.read_text(encoding="utf8")
    body = body.strip()
    pieces = json.loads((folder / "pieces.json").read_bytes())
    first, tail = body.split("\n", 1)
    lines = [first, ""]
    if part["assembly_required"]:
        lines.extend([downloads(folder), ""])
    lines.extend([f"[Print project](working.3mf) · [Production STL](3dpr.stl) · [OpenSCAD](3dpr.scad) · [Design definition]({spec}) · [Build notes](README_AI.md)", ""])
    intro, _, details = tail.partition("## Parts\n")
    lines.extend([intro.strip(), "", "## Parts", "", render_part_print_summary(folder, folder, ROOT),
                  "", "### Individual pieces", "",
                  "Select a picture or name for the piece files. The printed codes depend on the external oom.lt directory. If a code does not resolve, use the name instead.", "",
                  "| Preview | Piece | Plate | Downloads | Code |", "| --- | --- | ---: | --- | --- |"])
    for piece in pieces:
        base = piece["folder"]
        code = piece["links"]["a"]
        lines.append(f'| [<img src="{base}/3dpr.png" width="96" alt="Piece {piece["index"]}">]({base}/) | [{piece["index"]}. {piece["name"]}]({base}/) | {piece["plate"]} | [STL]({base}/3dpr.stl) · [SCAD]({base}/3dpr.scad) | [{code.split("/")[-1]}]({code}) |')
    if details:
        lines.extend(["", "### Components and fit", "", details.strip()])
    if part["assembly_required"]:
        book = json.loads((folder / "assembly/assembly_manifest.json").read_bytes())
        lines.extend(["", "## Illustrated assembly", "", "Check the [inventory](assembly/parts.csv) and clear the printed holes and pockets before fitting the hardware.", ""])
        for number, step in enumerate(book["steps"], 1):
            used = []
            for role, quantity in step["loose_parts"].items():
                item = book["parts"][role]
                target = f"part_{item['index']}/" if "index" in item else item["identity_source"]
                label = item["name"] if quantity == 1 else f"{quantity} × {item['name']}"
                used.append(f"[{label}]({target}) ([{item['md5_6_alpha']}]({item['short_url']}))")
            links = " · ".join(used)
            card = f"assembly/cards/{step['key']}.png"
            lines.extend([f"### {number}. {step['title']}", "", step["action"], "", links, "",
                          f'[<img src="{card}" width="520" alt="Step {number}">]({card})', ""])
    write(readme, lines)
    write(folder / "README_AI.md", [
        "# " + part["display_name"], "", f"Edit the [source definition]({spec}) and keep the full taxonomy ID and permanent piece numbers consistent. Rebuild from the repository root.", "",
        "~~~powershell", f"python action_make_all.py --filter {folder.name} --slice", "~~~", "",
        part["evidence"], "", "The production dimensions are in millimetres. Grid dimensions count 15 mm OOBB units. Check existing CAD overrides before changing the fit.", "",
        "[Piece records](pieces.json) · [Printer settings and checks](plates.yaml) · [Design files](README.md)", "", NOTICE,
    ])
    with Image.open(folder / "3dpr.png") as image:
        image.thumbnail((520, 320), Image.Resampling.LANCZOS)
        image.save(folder / "preview.png")


def main(**kwargs):
    import working_documentation
    working_documentation.main(**kwargs)
    for folder, part in selected(**kwargs):
        design_page(folder, part)
        navigation(folder, part)
    records = list(selected())
    if kwargs.get("part_filter") or kwargs.get("filter"):
        if any(not (folder / "README_AI.md").exists() for folder, _ in records):
            return
    leaves = []
    table = []
    books = []
    supports = []
    for folder, part in records:
        leaf = ROOT / "navigation_oobb"
        for i in range(1, 16):
            if segment := part.get(f"taxonomy_{i}"):
                leaf /= segment
        leaves.append(leaf)
        link = f"parts/{folder.name}/"
        label = part["display_name"]
        if part["oobb_type"] == "graphics_card_support":
            g = part["geometry"]["inner"]
            supports.append((g["screw_length_mm"], f"| {g['screw_length_mm']:g} mm | {g['minimum_height_mm']:g}–{g['maximum_height_mm']:g} mm | [Pair]({link}) |"))
        table.append(f'| [<img src="{link}preview.png" width="150" alt="{label}">]({link}) | [{label}]({link}) | [STL]({link}3dpr.stl) · [3MF]({link}working.3mf) |')
        if part["assembly_required"]:
            books.append(f"| [{label}]({link}) | {downloads(folder, link)} |")
    branch_indexes(leaves)
    write(ROOT / "README.md", [
        "# OOBB computer component holders", "",
        "Choose a fan mount, drive tray, motherboard frame, power supply plate, expansion card bracket, NZXT grid adapter or adjustable graphics card support for the 15 mm OOBB grid.", "",
        "Built with [Oomlout’s OOBB system](https://github.com/oomlout/oomlout_oobb_version_5) and the [computer component catalogue](https://github.com/oomlout/oomp_computer_version_5).", "",
        NOTICE, "",
        "[Browse by size](navigation_oobb/) · [Print collection](output/main/) · [Rebuild the catalogue](README_AI.md)", "",
        "## Choosing a holder", "",
        "For the adjustable GPU supports, measure from the mounting surface to the contact point. Allow for any pad on the top plate.", "",
        "| M6 bolt length | Contact height | Design |", "| --- | --- | --- |", *(row for _, row in sorted(supports)), "",
        "For drive trays, check the [mounting datums](working_drive_dimensions.py) against your drive. The trays take M3 screws for 2.5-inch drives and 6-32 UNC for standard 3.5-inch drives. Tap the adapter bay holes before fitting it.", "",
        "For an NZXT grid plate, choose either a single print with a nut insertion pause or a separate base and cover. The four M4 mounting holes follow a measured 6 mm pitch. Confirm this spacing on the case.", "",
        "## Assembly", "", f"[Browse the online guides]({SITE}) or download a standalone HTML file to use without a connection.", "",
        "| Design | Instructions |", "| --- | --- |", *books, "",
        "## 3D Print", "", "Open the [plate index](output/main/README.md) for the combined projects. Use the individual 3MF beside each design to print one kit.", "",
        "## Catalogue", "", "| Preview | Design | Print files |", "| --- | --- | --- |", *table, "",
        "This is an AI-generated coding project. The source can be difficult to read. The finished files are provided for direct use, and the individual design definitions support changes with your own AI tools.",
    ])
    write(ROOT / "README_AI.md", [
        "# Rebuild the computer holders", "", "Edit one [full-ID definition](config/part_details/) per complete design. Populate transfers the dimensions and assembly instructions to parts_source. The OOMP stage materialises parts, then the CAD, print, assembly and documentation stages publish each kit.", "",
        "~~~powershell", "python action_make_all.py --slice", "python action_make_all.py --filter graphics_card_support_25_mm --slice", "python -m pytest -q", "~~~", "",
        "Use Python 3.12, the shared OOMP and OOBB v5 libraries, OpenSCAD, Blender and Bambu Studio. Keep the full collection build for release. A filtered rebuild preserves the existing combined print projects.", "",
        "To add an NZXT size, run `python action_add_nzxt_grid.py --width 5 --height 4 --nut m6 --no-build`. Review the new definition before building. Choose `--nut m3` for a half-grid version.", "",
        "Mesh measurements are in [build.json](parts/build.json) and [drive_build.json](parts/drive_build.json). The active designs use OpenSCAD. Pass `run_solidcraft=False` to `action_make_all.main` to skip the optional native launcher.", "",
        "Run `python working_verify.py --slice` to check the published files and saved slicer results. The [reference models](source_file/assembly/) illustrate hardware and device dimensions.", "",
        "Use the mounting references in the definitions and the [source files](source_file/) to check hardware dimensions. Verify drawing revisions, screw penetration, insulation and clearances against the actual devices.", "", NOTICE,
    ])
