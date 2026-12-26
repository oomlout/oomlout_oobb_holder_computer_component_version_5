"""Declare printable parts before OOMP materialization and CAD generation."""
from pathlib import Path
import re
import shutil

from oomp_populate_helper import build_oomp_id, write_extras

from part_details import load_definitions
import working_expansion_card_adapter
import working_graphics_card_support
import working_mother_board_plate
import working_nzxt_grid
import working_power_supply


def resolve_design(part):
    """Derive layouts from editable dimensions, never from a saved build."""
    details = part["oobb_details"]
    kind = part["oobb_type"]
    if details["oobb_type"] != kind:
        raise ValueError(f"Inconsistent CAD type in {part['display_name']}")
    for key in ("width", "height", "depth", "drive", "target_drive", "adapter_height_mm"):
        if key in details and key in part:
            part[key] = details[key]
    if kind == "graphics_card_support":
        recipe = working_graphics_card_support.component()
        part["geometry"] = {
            "inner": recipe.layout(**dict(details, piece="inner")),
            "outer": recipe.layout(**dict(details, piece="outer")),
        }
    elif kind == "nzxt_grid_adapter_plate":
        component = working_nzxt_grid.component()
        part["geometry"] = component.layout(**details)
        part["screw_together_geometry"] = component.layout(**dict(details, joining=True))
    elif kind == "mother_board_plate":
        part["geometry"] = working_mother_board_plate.layout(**details)
    elif kind == "expansion_card_adapter":
        part["geometry"] = working_expansion_card_adapter.layout(**details)
    elif kind == "power_supply_face_plate":
        part["geometry"] = working_power_supply.layout(**details)
    return part


def migrate_superseded_taxonomy(**kwargs):
    root = Path(kwargs.get("project_root", Path.cwd())).resolve()
    old_ids = {
        "oobb_part_adapter_computer_component_hard_drive_2_5_inch_to_3_5_inch_1_width_1_height_3_depth",
        "oobb_part_holder_computer_component_hard_drive_2_5_inch_7_width_7_height_11_depth",
        "oobb_part_holder_computer_component_hard_drive_3_5_inch_9_width_10_height_30_11_depth",
    }
    old_support = re.compile(
        r"oobb_part_holder_computer_component_graphics_card_support_(25|50|100)_mm_screw_"
        r"(inner|outer)_3_width_3_height_[0-9_]+_depth"
    )
    archive = (root / "temporary/superseded_taxonomy").resolve()
    for parent in ("parts_source", "parts"):
        parts_dir = root / parent
        if not parts_dir.is_dir():
            continue
        for folder in parts_dir.iterdir():
            if not folder.is_dir() or (folder.name not in old_ids and not old_support.fullmatch(folder.name)):
                continue
            source = folder.resolve()
            target = (archive / parent / folder.name).resolve()
            if source.parent != parts_dir or not target.is_relative_to(root):
                raise ValueError("Taxonomy migration escaped the project")
            if target.exists():
                raise FileExistsError(f"Archive already exists: {target}")
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.move(str(source), str(target))


def main(**kwargs):
    root = Path(kwargs.get("project_root", Path(__file__).resolve().parent))
    part_filter = kwargs.get("part_filter", kwargs.get("filter", ""))
    manual_path = Path(kwargs.get("manual_path", "working_manual.yaml"))
    ddict_parts = []
    for part in load_definitions(root, manual_path=manual_path):
        if part.get("oobb_details"):
            ddict_parts.append(resolve_design(part))
        else:
            ddict_parts.append(part)
    seen = set()
    selected = []
    for part in ddict_parts:
        part_id = build_oomp_id(part)
        if not part_id or part_id in seen:
            raise ValueError(f"Empty or duplicate printable part ID: {part_id}")
        seen.add(part_id)
        if part_filter in part_id:
            selected.append(part)
    if not selected:
        raise ValueError(f"No design matches {part_filter!r}")
    write_extras(selected)
    if not part_filter:
        migrate_superseded_taxonomy(**kwargs)
    return selected


if __name__ == "__main__":
    main()
