"""Declare compact and full-perimeter OOBB plates for the computer fan catalogue."""
from pathlib import Path
import math

import oobb
import yaml


def main(**kwargs):
    catalogue_path = Path(kwargs.get("fan_catalogue_path", Path(__file__).with_name("source_file") / "fan_mounting.yaml"))
    depth = kwargs.get("fan_plate_depth_mm", 3.0)
    head_clearance_radius = kwargs.get("fan_plate_m6_head_clearance_mm", 6.5)
    fan_screw_hole_diameter = kwargs.get("fan_plate_screw_hole_diameter_mm", 5.5)
    socket_cap_diameter = kwargs.get("socket_cap_diameter_mm", 8.0)
    socket_cap_depth = kwargs.get("socket_cap_depth_mm", 1.5)
    screw_reference = kwargs.get("fan_plate_screw_reference", "https://media.startech.com/cms/pdfs/fanscrew_datasheet.pdf")
    min_web = kwargs.get("fan_plate_min_web_mm", 1.6)
    pitch = oobb.gv("osp")
    trim = oobb.gv("osp_minus")
    if depth <= 0 or not (oobb.gv("hole_radius_m6", "3dpr") < head_clearance_radius <= (pitch - trim) / 2):
        raise ValueError("Fan plates need positive depth and an M6 head clearance that fits the OOBB edge")

    fans = yaml.safe_load(catalogue_path.read_text(encoding="utf-8"))
    ddict_parts = []
    for fan_id, fan in fans.items():
        size = fan["size_mm"]
        # The diagonal clearance is enough at compact corners. The full
        # perimeter also clears the head at the closest point on each side.
        compact = math.ceil((size + math.sqrt(2) * head_clearance_radius) / pitch) + 1
        perimeter = max(compact + 1, math.ceil((size + 2 * head_clearance_radius) / pitch) + 1)
        for variant, width in (("compact", compact), ("full_perimeter", perimeter)):
            ddict_parts.append({
                "taxonomy_1": "oobb",
                "taxonomy_2": "part",
                "taxonomy_3": "holder",
                "taxonomy_4": "computer",
                "taxonomy_5": "component",
                "taxonomy_6": "fan",
                "taxonomy_7": f"{size}_mm",
                "taxonomy_8": variant,
                "taxonomy_9": f"{width}_width",
                "taxonomy_10": f"{width}_height",
                "taxonomy_11": f"{depth:g}_depth".replace(".", "_"),
                "display_name": f"{size} mm fan plate, {variant.replace('_', ' ')}, {width} × {width} OOBB",
                "fan_oomp_id": fan_id,
                "fan_screw_reference": screw_reference,
                "oobb_type": "fan_plate",
                "width": width,
                "height": width,
                "depth": depth,
                "oobb_details": {
                    "oobb_type": "fan_plate",
                    "width": width,
                    "height": width,
                    "depth": depth,
                    "fan": dict(fan),
                    "variant": variant,
                    "m6_head_clearance_mm": head_clearance_radius,
                    "fan_screw_hole_diameter_mm": fan_screw_hole_diameter,
                    "socket_cap_diameter_mm": socket_cap_diameter,
                    "socket_cap_depth_mm": socket_cap_depth,
                    "min_web_mm": min_web,
                    "overhang": True,
                    "run_scad": True,
                    "run_solidcraft": False,
                },
            })
    return ddict_parts


def update_catalogue(**kwargs):
    computer_parts = Path(kwargs.get("computer_parts", Path(__file__).resolve().parent.parent / "oomp_computer_version_5" / "parts"))
    catalogue_path = Path(kwargs.get("fan_catalogue_path", Path(__file__).with_name("source_file") / "fan_mounting.yaml"))
    fans = {}
    for path in sorted(computer_parts.glob("computer_component_fan_*/working.yaml")):
        part = yaml.safe_load(path.read_text(encoding="utf-8"))
        if part.get("fan_dimensions") and not part.get("manufacturer"):
            fans[part["id"]] = part["fan_dimensions"]
    if not fans:
        raise ValueError(f"No materialized generic fans with dimensions in {computer_parts}")
    header = "# Dimensions from oomp_computer_version_5. Refresh with python working_populate_fan_plate.py.\n"
    catalogue_path.write_text(header + yaml.safe_dump(fans, sort_keys=False), encoding="utf-8")


if __name__ == "__main__":
    import argparse

    parser = argparse.ArgumentParser(description="Refresh the local copy of the computer fan mounting data.")
    parser.add_argument("--computer-parts", type=Path)
    arguments = {key: value for key, value in vars(parser.parse_args()).items() if value is not None}
    update_catalogue(**arguments)
