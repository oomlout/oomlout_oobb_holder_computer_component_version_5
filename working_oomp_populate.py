"""Declare printable parts before OOMP materialization and CAD generation."""
from pathlib import Path
import re
import shutil

from oomp_populate_helper import build_oomp_id, write_extras

import working_populate_drive
import working_populate_fan_plate
import working_populate_mother_board_plate
import working_populate_expansion_card_adapter
import working_nzxt_grid
import working_graphics_card_support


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


def manual_part(option, index):
    def slugify(value):
        return re.sub(r"[^a-z0-9]+", "_", str(value).lower()).strip("_")
    part = dict(option)
    keys = [f"taxonomy_{level}" for level in range(1, 16)]
    for key in keys:
        if part.get(key):
            part[key] = slugify(part[key])
    if not any(part.get(key) for key in keys):
        segments = ["manual", f"entry_{index}"]
        if part.get("type_name") == "hole_cover":
            segments = ["oobb", "part", "hole_cover"]
            for field in ("diameter", "depth", "hole_top_diameter"):
                if part.get(field) is not None:
                    segments.append(f"{slugify(part[field])}_mm_{field}")
        part.update(zip(keys, segments))
    if part.get("type_name") == "hole_cover":
        part.setdefault("oobb_type", "hole_cover")
    if part.get("oobb_type"):
        details = {"run_scad": True, "run_solidcraft": False}
        details.update({key: value for key, value in part.items() if key != "oobb_details"})
        details.update(part.get("oobb_details", {}))
        part["oobb_details"] = details
    return part


def main(**kwargs):
    manual_path = Path(kwargs.get("manual_path", "working_manual.yaml"))
    ddict_parts = []
    for part in working_populate_drive.main(**kwargs):
        ddict_parts.append(part)
    for part in working_populate_fan_plate.main(**kwargs):
        ddict_parts.append(part)
    for part in working_populate_mother_board_plate.main(**kwargs):
        ddict_parts.append(part)
    for part in working_populate_expansion_card_adapter.main(**kwargs):
        ddict_parts.append(part)
    for part in working_nzxt_grid.main(**kwargs):
        ddict_parts.append(part)
    for part in working_graphics_card_support.main(**kwargs):
        ddict_parts.append(part)
    if manual_path.is_file():
        import yaml
        manual = yaml.safe_load(manual_path.read_text(encoding="utf-8")) or {}
        for index, part in enumerate(manual.get("options", []), start=1):
            ddict_parts.append(manual_part(part, index))
    seen = set()
    for part in ddict_parts:
        part_id = build_oomp_id(part)
        if not part_id or part_id in seen:
            raise ValueError(f"Empty or duplicate printable part ID: {part_id}")
        seen.add(part_id)
    write_extras(ddict_parts)
    migrate_superseded_taxonomy(**kwargs)
    return ddict_parts


if __name__ == "__main__":
    main()
