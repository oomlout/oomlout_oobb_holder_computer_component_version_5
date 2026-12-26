"""Populate four-piece MicroATX and combination ATX motherboard carriers."""
from pathlib import Path

import yaml

import working_mother_board_plate


MOTHER_BOARD_ID = "computer_component_mother_board_micro_atx"
DATA_PATH = Path(__file__).with_name("source_file") / "micro_atx_mounting.yaml"
ATX_ID = "computer_component_mother_board_atx"
ATX_PATH = DATA_PATH.with_name("atx_mounting.yaml")


def main(**kwargs):
    data_path = Path(kwargs.get("mother_board_catalogue_path", DATA_PATH))
    atx_path = Path(kwargs.get("atx_mounting_path", ATX_PATH))
    atx_width = kwargs.get("atx_grid_width", 22)
    atx_height = kwargs.get("atx_grid_height", 18)
    atx_joint_offsets = kwargs.get("atx_joint_offsets_mm", {"y": [30.0, 65.0, 100.0]})
    marker_radius = kwargs.get("micro_atx_marker_radius_mm", 2.0)
    marker_offset = kwargs.get("micro_atx_marker_offset_mm", 5.0)
    marker_depth = kwargs.get("micro_atx_marker_depth_mm", 0.6)
    grid_units = kwargs.get("mother_board_plate_grid_units", 18)
    grid_height = kwargs.get("mother_board_plate_grid_height", grid_units)
    depth = kwargs.get("mother_board_plate_depth_mm", 7.0)
    skeleton_depth = kwargs.get("mother_board_skeleton_depth_mm", 10.0)
    perimeter_band = kwargs.get("mother_board_perimeter_band_mm", 14.0)
    rib_width = kwargs.get("mother_board_rib_width_mm", 14.0)
    tongue_width = kwargs.get("mother_board_tongue_width_mm", 14.0)
    joint_corner_radius = kwargs.get("mother_board_joint_corner_radius_mm", 7.0)
    joint_perimeter_gap = kwargs.get("mother_board_joint_perimeter_gap_mm", 7.0)
    board = yaml.safe_load(data_path.read_text(encoding="utf-8"))
    if board["id"] != MOTHER_BOARD_ID:
        raise ValueError("The plate requires the generic MicroATX motherboard catalogue record")
    atx = yaml.safe_load(atx_path.read_text(encoding="utf-8"))
    if atx["id"] != ATX_ID:
        raise ValueError("The combined carrier requires the generic ATX mounting record")
    skeleton = dict(
        depth=skeleton_depth,
        style="skeleton",
        perimeter_band_mm=perimeter_band,
        rib_width_mm=rib_width,
        tongue_width_mm=tongue_width,
        joint_corner_radius_mm=joint_corner_radius,
        joint_perimeter_gap_mm=joint_perimeter_gap,
    )
    ddict_parts = []
    ddict_parts.append(make_part(board=board, width=grid_units, height=grid_height, depth=depth))
    ddict_parts.append(make_part(board=board, width=grid_units, height=grid_height, **skeleton))
    # H and L lie on the receiving rail. Keep their nut pockets between laps.
    ddict_parts.append(make_part(
        board=atx, micro_board=board, width=atx_width, height=atx_height,
        display_name="ATX and MicroATX", joint_offsets_mm=atx_joint_offsets,
        marker_radius_mm=marker_radius, marker_offset_mm=marker_offset, marker_depth_mm=marker_depth,
        **skeleton,
    ))
    return ddict_parts


def make_part(**kwargs):
    """Declare one plate from a motherboard catalogue record and OOBB grid size."""
    board = kwargs["board"]
    micro_board = kwargs.get("micro_board")
    marker_radius = kwargs.get("marker_radius_mm", 2.0)
    marker_offset = kwargs.get("marker_offset_mm", 5.0)
    marker_depth = kwargs.get("marker_depth_mm", 0.6)
    width = kwargs["width"]
    height = kwargs.get("height", width)
    depth = kwargs.get("depth", 7.0)
    style = kwargs.get("style", "solid")
    perimeter_band = kwargs.get("perimeter_band_mm", 14.0)
    rib_width = kwargs.get("rib_width_mm", 14.0)
    tongue_width = kwargs.get("tongue_width_mm", 14.0)
    joint_corner_radius = kwargs.get("joint_corner_radius_mm", 7.0)
    joint_perimeter_gap = kwargs.get("joint_perimeter_gap_mm", 7.0)
    board_type = board["id"].removeprefix("computer_component_mother_board_")
    if not board_type or board_type == board["id"]:
        raise ValueError("Expected a computer motherboard catalogue ID")
    display_name = kwargs.get("display_name", board_type.replace("_", " "))
    if board["id"] == MOTHER_BOARD_ID:
        display_name = "MicroATX"
    details = {
        "oobb_type": "mother_board_plate",
        "board": board["mother_board_dimensions"],
        "width": width,
        "height": height,
        "depth": depth,
        "overhang": True,
        "run_scad": True,
        "run_solidcraft": False,
    }
    if style != "solid":
        details.update(style=style, perimeter_band_mm=perimeter_band, rib_width_mm=rib_width,
                       tongue_width_mm=tongue_width, joint_corner_radius_mm=joint_corner_radius,
                       joint_perimeter_gap_mm=joint_perimeter_gap)
    if "joint_offsets_mm" in kwargs:
        details["joint_offsets_mm"] = kwargs["joint_offsets_mm"]
    if micro_board:
        details.update(micro_board=micro_board["mother_board_dimensions"],
                       marker_radius_mm=marker_radius, marker_offset_mm=marker_offset, marker_depth_mm=marker_depth)
    geometry = working_mother_board_plate.layout(**details)
    size_taxonomy = [f"{width}_width", f"{height}_height", f"{depth:g}_depth".replace(".", "_")]
    if style != "solid":
        size_taxonomy.insert(0, f"style_{style}")
        display_name += f" {style}"
    part = {
        "taxonomy_1": "oobb",
        "taxonomy_2": "part",
        "taxonomy_3": "holder",
        "taxonomy_4": "computer",
        "taxonomy_5": "component",
        "taxonomy_6": "mother_board",
        "taxonomy_7": board_type,
        "taxonomy_8": "mounting_plate",
        "taxonomy_9": "four_piece",
        "display_name": f"{display_name} motherboard mounting plate, four piece",
        "mother_board_oomp_id": board["id"],
        "mounting_sources": board["sources"],
        "oobb_type": "mother_board_plate",
        "width": width,
        "height": height,
        "depth": depth,
        "geometry": geometry,
        "oobb_details": details,
    }
    if micro_board:
        part["micro_board_oomp_id"] = micro_board["id"]
        part["mounting_sources"] = {**board["sources"], **micro_board["sources"]}
    for level, value in enumerate(size_taxonomy, start=10):
        part[f"taxonomy_{level}"] = value
    return part


def update_catalogue(**kwargs):
    computer_parts = Path(kwargs.get("computer_parts", Path(__file__).resolve().parent.parent / "oomp_computer_version_5" / "parts"))
    data_path = Path(kwargs.get("mother_board_catalogue_path", DATA_PATH))
    record = yaml.safe_load((computer_parts / MOTHER_BOARD_ID / "working.yaml").read_text(encoding="utf-8"))
    if record["id"] != MOTHER_BOARD_ID:
        raise ValueError("Motherboard catalogue ID disagrees with its part folder")
    board = {key: record[key] for key in ("id", "mother_board_dimensions", "sources")}
    header = "# Refresh from the computer catalogue with python working_populate_mother_board_plate.py.\n"
    data_path.write_text(header + yaml.safe_dump(board, sort_keys=False), encoding="utf-8")


if __name__ == "__main__":
    update_catalogue()
