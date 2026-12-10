"""Declare arbitrary sizes of the NZXT-grid captive-nut adapter plate."""
import importlib.util
from pathlib import Path

import yaml


def component():
    path = Path(__file__).resolve().parent / "components/nzxt_grid/working.py"
    spec = importlib.util.spec_from_file_location("nzxt_grid_component", path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def plate(**kwargs):
    width = kwargs.get("width", 3)
    height = kwargs.get("height", 3)
    radius_name = kwargs.get("radius_name", "m6")
    grid_pitch_mm = kwargs.get("grid_pitch_mm", 6.0)
    face_depth_mm = kwargs.get("face_depth_mm", 3.0)
    data = component().layout(width=width, height=height, radius_name=radius_name,
                              grid_pitch_mm=grid_pitch_mm, face_depth_mm=face_depth_mm)
    part = {
        "taxonomy_1": "oobb",
        "taxonomy_2": "part",
        "taxonomy_3": "holder",
        "taxonomy_4": "computer",
        "taxonomy_5": "component",
        "taxonomy_6": "adapter_plate",
        "taxonomy_7": "nzxt_grid",
        "taxonomy_8": f"{width}_width",
        "taxonomy_9": f"{height}_height",
        "taxonomy_10": f"captive_nut_{radius_name}",
        "taxonomy_11": f'{data["assembly_depth"]:g}_depth'.replace(".", "_"),
        "taxonomy_12": f"{grid_pitch_mm:g}_mm_grid".replace(".", "_"),
        "oobb_type": "nzxt_grid_adapter_plate",
        "width": width,
        "height": height,
        "depth": data["assembly_depth"],
        "display_name": f"NZXT grid adapter plate, {width} x {height}, {radius_name.upper()} captive nuts",
        "geometry": data,
        "screw_together_geometry": component().layout(width=width, height=height, radius_name=radius_name,
            grid_pitch_mm=grid_pitch_mm, face_depth_mm=face_depth_mm, joining=True),
        "pattern_source": "User-specified M4 screws on a 6 mm repeating NZXT grid; corner centres snapped inward symmetrically. Not a manufacturer-verified case dimension.",
        "design_reference": "oomlout_oobb_part_plate_captive_nut_version_5/plate_layout.py and working_scad.py",
        "oobb_details": {
            "oobb_type": "nzxt_grid_adapter_plate",
            "width": width,
            "height": height,
            "depth": data["assembly_depth"],
            "radius_name": radius_name,
            "grid_pitch_mm": grid_pitch_mm,
            "face_depth_mm": face_depth_mm,
            "piece": "assembled",
            "overhang": True,
            "run_scad": True,
            "run_solidcraft": False,
        },
    }
    return part


def main(**kwargs):
    settings_path = Path(kwargs.get("nzxt_settings_path", "working_nzxt_grid.yaml"))
    settings = yaml.safe_load(settings_path.read_text(encoding="utf-8")) if settings_path.is_file() else {}
    options = (settings or {}).get("plates", [])
    ddict_parts = []
    for option in options:
        ddict_parts.append(plate(**option))
    return ddict_parts
