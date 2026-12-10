"""Populate the MicroATX four-slot adapter from the motherboard catalogue."""
from pathlib import Path

import yaml

import working_expansion_card_adapter
from working_populate_mother_board_plate import DATA_PATH, MOTHER_BOARD_ID


def main(**kwargs):
    data_path = Path(kwargs.get("mother_board_catalogue_path", DATA_PATH))
    frame_width = kwargs.get("mother_board_plate_grid_units", 18)
    frame_height = kwargs.get("mother_board_plate_grid_height", frame_width)
    standoff_height = kwargs.get("expansion_card_standoff_height_mm", 10.0)
    slot_count = kwargs.get("expansion_card_slot_count", 4)
    board = yaml.safe_load(data_path.read_text(encoding="utf-8"))
    if board["id"] != MOTHER_BOARD_ID:
        raise ValueError("The expansion card adapter requires the MicroATX catalogue datum")
    details = {
        "oobb_type": "expansion_card_adapter",
        "board": board["mother_board_dimensions"],
        "frame_width": frame_width,
        "frame_height": frame_height,
        "slot_count": slot_count,
        "standoff_height_mm": standoff_height,
        "overhang": True,
        "run_scad": True,
        "run_solidcraft": False,
    }
    geometry = working_expansion_card_adapter.layout(**details)
    ddict_parts = []
    ddict_parts.append({
        "taxonomy_1": "oobb",
        "taxonomy_2": "part",
        "taxonomy_3": "holder",
        "taxonomy_4": "computer",
        "taxonomy_5": "component",
        "taxonomy_6": "adapter",
        "taxonomy_7": "expansion_card",
        "taxonomy_8": "micro_atx",
        "taxonomy_9": f"{slot_count}_slot",
        "taxonomy_10": "full_height",
        "taxonomy_11": f'{standoff_height:g}_mm_standoff'.replace(".", "_"),
        "display_name": f"MicroATX full-height expansion card adapter, {slot_count} slots",
        "mother_board_oomp_id": board["id"],
        "oobb_type": "expansion_card_adapter",
        "geometry": geometry,
        "oobb_details": details,
        "mounting_sources": {
            "Protocase MicroATX enclosure guide, pages 13 and 29–30":
                "https://www.protocase.com/pdf/guide/Motherboard%20Enclosure%20Design%20Guide.pdf#page=29",
            "Protocase MicroATX cutout DXF":
                "https://www.protocase.com/resources/how-to-design-for-motherboards/mini-itx-micro-atx-atx-boards.zip",
            "PCI Express Card Electromechanical Specification, full-height I/O bracket":
                "https://whycan.com/files/members/1761/PCIe_CEM_SPEC_R4_V9_12072018_NCB.pdf#page=137",
        },
    })
    return ddict_parts
