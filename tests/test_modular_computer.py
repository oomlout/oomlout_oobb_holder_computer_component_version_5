"""Protect full-ID definitions, per-design filters and assembly operations."""
from collections import Counter
from pathlib import Path
from unittest.mock import patch

import yaml
import pytest

import working_oomp_populate as populate
from part_details import definition_id
from working_assembly import RECIPES, gpu, motherboard

ROOT = Path(__file__).resolve().parents[1]


def records(term=""):
    with patch.object(populate, "write_extras"), patch.object(populate, "migrate_superseded_taxonomy"):
        return populate.main(part_filter=term)


def test_active_definitions():
    paths = sorted((ROOT / "config/part_details").glob("*/working.yaml"))
    assert len(paths) >= 26
    for p in paths:
        entry = yaml.safe_load(p.read_bytes())
        assert definition_id(entry) == p.parent.name
        assert "geometry" not in entry
        specs = entry["oobb_details"]["printed_pieces"]
        assert sorted(item["index"] for item in specs) == list(range(1, len(specs)+1))
        assert len({item["role"] for item in specs}) == len(specs)
        assert all(type(entry[field]) is bool for field in ("cut_stock", "assembly_required"))


def test_filtered_population():
    pilot, = records("graphics_card_support_25_mm")
    assert pilot["geometry"]["inner"]["screw_length_mm"] == 25
    assert len(records("fan_")) == 12
    with pytest.raises(ValueError, match="No design matches"):
        records("absent_kit")


def test_design_changes_reach_layout():
    pilot, = records("graphics_card_support_25_mm")
    pilot["oobb_details"]["sliding_clearance_mm"] = .55
    assert populate.resolve_design(pilot)["geometry"]["outer"]["sleeve_bore_mm"] == pytest.approx(20.55)


def test_fastener_direction_and_quantity():
    for part in records("graphics_card_support"):
        placements, _ = gpu(part)
        _, origin, rotation = placements["bolt"]
        data = part["geometry"]["outer"]
        assert rotation == [180, 0, 0]
        assert origin[2] - data["screw_length_mm"] == pytest.approx(data["bolt_seat_mm"])
        assert Counter(k for s in part["guide"]["steps"] for k in s["add"]) == Counter(placements.keys())
    for part in records("mother_board"):
        placements, _ = motherboard(part)
        assert Counter(k for s in part["guide"]["steps"] for k in s["add"]) == Counter(placements.keys())
        for index, joint in enumerate(part["geometry"]["joints"], 1):
            _, screw, _ = placements[f"screw_{index}"]
            _, nut, _ = placements[f"nut_{index}"]
            assert screw[:2] == nut[:2] == joint["centre"]
            assert screw[2] == pytest.approx(nut[2])


@pytest.mark.parametrize("thread,length", [("m3", 10), ("m6", 12)])
def test_new_nzxt_size(tmp_path, monkeypatch, thread, length):
    import action_add_nzxt_grid
    from part_details import load_definitions
    monkeypatch.chdir(tmp_path)
    for _ in range(2):
        action_add_nzxt_grid.main(width=5, height=4, radius_name=thread, build=False)
    record, = load_definitions(tmp_path)
    design = populate.resolve_design(record)
    assert design["guide"]["screw_length_mm"] == length
    assert design["guide"]["alternatives"] == ["pause"]
    assert [s["plate"] for s in design["oobb_details"]["printed_pieces"]] == [1, 2, 3]
    placements, _ = RECIPES[design["oobb_type"]](design)
    assert Counter(k for s in design["guide"]["steps"] for k in s["add"]) == Counter(placements.keys())
    for item in design["guide"]["hardware"].values():
        assert (ROOT / "source_file/assembly" / (item["id"] + ".glb")).is_file()


def test_assembly_inventory_matches_each_design():
    for part in records():
        guide = part["guide"]
        placements, _ = RECIPES[part["oobb_type"]](part)
        assert Counter(k for s in guide["steps"] for k in s["add"]) == Counter(placements.keys())
        quantities = Counter(value[0] for value in placements.values())
        for name, item in guide["hardware"].items():
            assert quantities.pop(name) == item["quantity"]
        prints = part["oobb_details"]["printed_pieces"]
        assert quantities == Counter(item["role"] for item in prints if item["role"] not in guide.get("alternatives", []))
