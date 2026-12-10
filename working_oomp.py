"""Materialize full taxonomy IDs without GUI or AI actions."""
import copy
from pathlib import Path

import oomp
import yaml


def main(**kwargs):
    source_root = Path(kwargs.get("source_root", "parts_source"))
    parts_root = Path(kwargs.get("parts_root", "parts"))
    part_filter = kwargs.get("part_filter", "")
    for path in sorted(source_root.glob("*/working.yaml")):
        source = yaml.safe_load(path.read_text(encoding="utf-8"))
        # Leave the blank project_base sample out of this hardware catalogue.
        if source.get("taxonomy_1") == "first_item" or not source.get("oobb_details") or part_filter not in path.parent.name:
            continue
        part = oomp.add_part(**copy.deepcopy(source), make_files=False)
        if part["id"] != path.parent.name:
            raise ValueError(f"Taxonomy ID disagrees with {path}")
        folder = parts_root / part["id"]
        folder.mkdir(parents=True, exist_ok=True)
        part.pop("make_files", None)
        part["directory"] = folder.as_posix()
        part["name_proper"] = source.get("display_name", part["name"])
        (folder / "working.yaml").write_text(
            yaml.safe_dump(part, allow_unicode=True, sort_keys=False), encoding="utf-8")
        print(f'Materialized {part["id"]}')


if __name__ == "__main__":
    main()
