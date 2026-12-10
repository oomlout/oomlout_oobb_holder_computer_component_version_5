"""Editable printable declarations referencing generic computer catalogue IDs."""
from working_drive_dimensions import get_drive


def main(**kwargs):
    base_depth_mm = kwargs.get("base_depth_mm", 3.0)
    pad_height_mm = kwargs.get("pad_height_mm", 1.0)
    clearance_mm = kwargs.get("clearance_mm", 1.0)
    stack_air_gap_mm = kwargs.get("stack_air_gap_mm", 10.0)
    wall_mm = kwargs.get("wall_mm", 3.0)
    adapter_height_mm = kwargs.get("adapter_height_mm", 12.7)
    # The native helper rejects these underside countersink Booleans. Keep
    # its route opt-in while the default make-all publishes verified SCAD/STL.
    run_solidcraft = kwargs.get("run_solidcraft", False)
    ddict_parts = []
    ddict_parts.append({
        "oobb_type": "drive_adapter",
        "width": 1,
        "height": 1,
        "depth": base_depth_mm,
        "extra": "2_5_inch_to_3_5_inch",
        "drive_oomp_id": "computer_component_hard_drive_2_5_inch",
        "target_oomp_id": "computer_component_hard_drive_3_5_inch",
        "display_name": "2.5-inch to 3.5-inch drive adapter",
        "adapter_height_mm": adapter_height_mm,
    })
    ddict_parts.append({
        "oobb_type": "drive_tray",
        "width": 7,
        "height": 7,
        "depth": base_depth_mm,
        "extra": "2_5_inch",
        "drive_oomp_id": "computer_component_hard_drive_2_5_inch",
        "display_name": "2.5-inch drive tray with OOBB side flanges",
    })
    ddict_parts.append({
        "oobb_type": "drive_tray",
        "width": 9,
        "height": 10,
        "depth": base_depth_mm,
        "extra": "3_5_inch",
        "drive_oomp_id": "computer_component_hard_drive_3_5_inch",
        "display_name": "3.5-inch drive tray with OOBB side flanges",
    })
    for part in ddict_parts:
        part["drive"] = get_drive(oomp_id=part["drive_oomp_id"])
        if part["oobb_type"] == "drive_tray":
            part["depth"] = base_depth_mm + pad_height_mm + part["drive"]["height_mm"] + stack_air_gap_mm
        part["taxonomy_1"] = "oobb"
        part["taxonomy_2"] = "part"
        part["taxonomy_3"] = "adapter" if part["oobb_type"] == "drive_adapter" else "holder"
        part["taxonomy_4"] = "computer"
        part["taxonomy_5"] = "component"
        part["taxonomy_6"] = "hard_drive"
        part["taxonomy_7"] = part["extra"]
        part["taxonomy_8"] = f'{part["width"]}_width'
        part["taxonomy_9"] = f'{part["height"]}_height'
        part["taxonomy_10"] = f'{part["depth"]:g}_depth'.replace(".", "_")
        part["oobb_details"] = {
            "oobb_type": part["oobb_type"],
            "width": part["width"],
            "height": part["height"],
            "depth": part["depth"],
            "base_depth_mm": base_depth_mm,
            "drive": part["drive"],
            "clearance_mm": clearance_mm,
            "pad_height_mm": pad_height_mm,
            "wall_mm": wall_mm,
            "overhang": True,
            "run_scad": True,
            "run_solidcraft": run_solidcraft,
        }
        if part["oobb_type"] == "drive_tray":
            part["oobb_details"]["stack_air_gap_mm"] = stack_air_gap_mm
        else:
            # Same holder/computer/component prefix as the other holders;
            # adapter is the first taxonomy segment after that prefix.
            part["taxonomy_3"] = "holder"
            part["taxonomy_6"] = "adapter"
            part["taxonomy_7"] = "hard_drive"
            part["taxonomy_8"] = part["extra"]
            part["taxonomy_9"] = f'{part["width"]}_width'
            part["taxonomy_10"] = f'{part["height"]}_height'
            part["taxonomy_11"] = f'{part["depth"]:g}_depth'.replace(".", "_")
            part["target_drive"] = get_drive(oomp_id=part["target_oomp_id"])
            part["oobb_details"]["target_drive"] = part["target_drive"]
            part["oobb_details"]["adapter_height_mm"] = adapter_height_mm
    return ddict_parts
