"""Declare the ATX rear faceplate from the generic computer catalogue."""
from pathlib import Path

import yaml

import working_power_supply


POWER_SUPPLY_ID = "computer_component_power_supply_atx"
DATA_PATH = Path(__file__).with_name("source_file") / "atx_power_supply_mounting.yaml"


def main(**kwargs):
    data_path = Path(kwargs.get("power_supply_catalogue_path", DATA_PATH))
    face_depth = kwargs.get("power_supply_face_depth_mm", 3.0)
    border = kwargs.get("power_supply_border_mm", 6.0)
    corner_radius = kwargs.get("power_supply_corner_radius_mm", 7.0)
    edge_radius = kwargs.get("power_supply_edge_radius_mm", 1.5)
    resolution = kwargs.get("power_supply_resolution", 48)
    screw_clearance = kwargs.get("power_supply_screw_clearance_mm", 4.0)
    edge_clearance = kwargs.get("power_supply_edge_clearance_mm", 1.5)
    side_clearance = kwargs.get("power_supply_side_clearance_mm", 0.5)
    record = yaml.safe_load(data_path.read_text(encoding="utf-8"))
    if record["id"] != POWER_SUPPLY_ID:
        raise ValueError("The faceplate requires the generic ATX power supply record")
    details = {
        "oobb_type": "power_supply_face_plate",
        "power_supply": record["power_supply_dimensions"],
        "face_depth_mm": face_depth,
        "border_mm": border,
        "corner_radius_mm": corner_radius,
        "edge_radius_mm": edge_radius,
        # Include all four cardinal points so the rounded frame sits at Z=0.
        "resolution": resolution,
        "screw_clearance_mm": screw_clearance,
        "edge_clearance_mm": edge_clearance,
        "overhang": True,
        "run_scad": True,
        "run_solidcraft": False,
    }
    ddict_parts = []
    ddict_parts.append(make_part(record=record, details=details))
    ddict_parts.append(make_part(record=record, details=dict(details, side_rails=True,
                                                             side_clearance_mm=side_clearance)))
    return ddict_parts


def make_part(**kwargs):
    record = kwargs["record"]
    details = kwargs["details"]
    geometry = working_power_supply.layout(**details)
    sides = geometry.get("side_rails")
    columns = geometry["stations"] + 2 if sides else geometry["stations"]
    rows = sides["stations"] if sides else 1
    rails = "top and side rails" if sides else "top rail"
    return {
        "taxonomy_1": "oobb",
        "taxonomy_2": "part",
        "taxonomy_3": "holder",
        "taxonomy_4": "computer",
        "taxonomy_5": "component",
        "taxonomy_6": "power_supply",
        "taxonomy_7": "atx",
        "taxonomy_8": "face_plate",
        "taxonomy_9": f"{columns}_width",
        "taxonomy_10": f"{rows}_height",
        "taxonomy_11": f'{geometry["rail_depth_mm"]:g}_depth'.replace(".", "_"),
        "display_name": f"ATX power supply faceplate with M6 and M3 {rails}",
        "power_supply_oomp_id": record["id"],
        "mounting_sources": record["sources"],
        "oobb_type": details["oobb_type"],
        "geometry": geometry,
        "oobb_details": details,
    }


def update_catalogue(**kwargs):
    computer_parts = Path(kwargs.get("computer_parts", Path(__file__).resolve().parent.parent / "oomp_computer_version_5" / "parts"))
    data_path = Path(kwargs.get("power_supply_catalogue_path", DATA_PATH))
    record = yaml.safe_load((computer_parts / POWER_SUPPLY_ID / "working.yaml").read_text(encoding="utf-8"))
    if record["id"] != POWER_SUPPLY_ID:
        raise ValueError("Power supply catalogue ID disagrees with its part folder")
    source = {key: record[key] for key in ("id", "power_supply_dimensions", "sources")}
    header = "# Refresh from the computer catalogue with python working_populate_power_supply.py.\n"
    data_path.write_text(header + yaml.safe_dump(source, sort_keys=False), encoding="utf-8")


if __name__ == "__main__":
    update_catalogue()
