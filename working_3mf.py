"""Build individually selectable P1S kits from indexed production pieces."""
import argparse
from collections import defaultdict
from pathlib import Path
import sys

import trimesh

from working_pieces import ROOT, selected
sys.path.insert(0, str(ROOT / "components/print_profiles"))
from print_projects import publish_print_projects, slice_print_projects
from project_summary import SummaryPlate
from print_project_readmes import render_part_print_summary


def design_plates(folder, part):
    groups = defaultdict(list)
    for spec in part["oobb_details"]["printed_pieces"]:
        groups[spec["plate"]].append(spec)
    if sorted(groups) != list(range(1, len(groups) + 1)):
        raise ValueError(f"Nonconsecutive plates for {folder.name}")
    for number, specs in sorted(groups.items()):
        pieces = []
        sources = []
        for spec in specs:
            path = folder / f"part_{spec['index']}" / "3dpr.stl"
            mesh = trimesh.load_mesh(path)
            if mesh.body_count != 1 or not mesh.is_volume or abs(mesh.bounds[0, 2]) > .01:
                raise ValueError(f"Expected a closed, print-oriented piece: {path}")
            pieces.append((spec["name"], mesh))
            sources.append(path.relative_to(ROOT).as_posix())
        name = part["display_name"]
        pause = None
        note = "Print one copy in its supplied orientation."
        if len(groups) > 1:
            name += " - " + specs[0]["name"]
        if part["oobb_type"] == "mother_board_plate":
            note = "Print all four quadrants for one mounting plate."
        elif part["oobb_type"] == "nzxt_grid_adapter_plate":
            if number == 1:
                pause = part["geometry"]["base_depth"]
                note = f"Insert nuts at the {pause:g} mm pause. Skip plates 2 and 3 for this option."
            else:
                note = "For screw assembly print plates 2 and 3 only."
        elif part["oobb_type"] == "fan_plate":
            note = "Use either four countersunk or four socket inserts, plus the four rear nut carriers."
        elif part["oobb_type"] == "graphics_card_support":
            note = "Print the inner post and sleeve together. Keep the bore clear."
        yield SummaryPlate(
            part_id=folder.name, name=name, pieces=pieces, source_stls=sources,
            notes=note, keep_layout=True, pause_after_mm=pause,
        )


def main(**kwargs):
    kwargs.setdefault("part_filter", kwargs.get("filter", ""))
    kwargs.setdefault("slice_profiles", False)
    plates = []
    for folder, part in selected(**kwargs):
        for plate in design_plates(folder, part):
            plates.append(plate)
    indexes = publish_print_projects(
        repo_root=ROOT, title="OOBB computer component holders", plates=plates,
        template=ROOT / "source_file/print_profiles/default.3mf",
        full_catalogue=not kwargs["part_filter"],
    )
    if kwargs["slice_profiles"]:
        # Reuse evidence only when all file hashes and plate checks still match.
        from working_verify import print_rows
        pending = []
        for index in indexes:
            try:
                print_rows(index.parent, sliced=True)
            except (KeyError, ValueError, IndexError):
                pending.append(index)
            else:
                print(f"Verified existing slice results for {index.parent.name}", flush=True)
        if pending:
            slice_print_projects(pending)
    return indexes


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--filter", default="")
    parser.add_argument("--slice", action="store_true", dest="slice_profiles")
    main(**vars(parser.parse_args()))
