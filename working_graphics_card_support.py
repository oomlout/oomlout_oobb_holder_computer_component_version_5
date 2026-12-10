"""Populate one matched inner and outer pair per support range."""
import importlib.util
from pathlib import Path


def component():
    path = Path(__file__).resolve().parent / "components/graphics_card_support/working.py"
    spec = importlib.util.spec_from_file_location("graphics_card_support_component", path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def main(**kwargs):
    inner_bore_mm = kwargs.get("inner_bore_mm", 14.0)
    inner_wall_mm = kwargs.get("inner_wall_mm", 3.0)
    outer_wall_mm = kwargs.get("outer_wall_mm", 3.0)
    sliding_clearance_mm = kwargs.get("sliding_clearance_mm", .4)
    plate_depth_mm = kwargs.get("plate_depth_mm", 3.0)
    print_gap_mm = kwargs.get("print_gap_mm", 10.0)
    bolt_socket_diameter_mm = kwargs.get("bolt_socket_diameter_mm", 20.0)
    bolt_socket_depth_mm = kwargs.get("bolt_socket_depth_mm", 4.35)
    bridge_layer_mm = kwargs.get("bridge_layer_mm", 0.3)
    cap_web_mm = kwargs.get("cap_web_mm", 2.2)
    retaining_nut_depth_mm = kwargs.get("retaining_nut_depth_mm", 5.2)
    stem_length_25_mm = kwargs.get("stem_length_25_mm", 49.0)
    stem_length_50_mm = kwargs.get("stem_length_50_mm", 67.0)
    stem_length_100_mm = kwargs.get("stem_length_100_mm", 110.0)
    ddict_sizes = []
    ddict_sizes.append({"screw_length_mm": 25, "stem_length_mm": stem_length_25_mm})
    ddict_sizes.append({"screw_length_mm": 50, "stem_length_mm": stem_length_50_mm})
    ddict_sizes.append({"screw_length_mm": 100, "stem_length_mm": stem_length_100_mm})
    ddict_parts = []
    support = component()
    for size in ddict_sizes:
        settings = dict(size)
        settings.update(inner_bore_mm=inner_bore_mm, inner_wall_mm=inner_wall_mm,
                        outer_wall_mm=outer_wall_mm, sliding_clearance_mm=sliding_clearance_mm,
                        plate_depth_mm=plate_depth_mm, print_gap_mm=print_gap_mm,
                        bolt_socket_diameter_mm=bolt_socket_diameter_mm, bolt_socket_depth_mm=bolt_socket_depth_mm,
                        bridge_layer_mm=bridge_layer_mm,
                        cap_web_mm=cap_web_mm, retaining_nut_depth_mm=retaining_nut_depth_mm)
        inner = support.layout(piece="inner", **settings)
        outer = support.layout(piece="outer", **settings)
        depth = inner["part_height_mm"]
        ddict_parts.append({
            "taxonomy_1": "oobb",
            "taxonomy_2": "part",
            "taxonomy_3": "holder",
            "taxonomy_4": "computer",
            "taxonomy_5": "component",
            "taxonomy_6": "graphics_card_support",
            "taxonomy_7": f'{size["screw_length_mm"]}_mm_screw',
            "taxonomy_8": "pair",
            "taxonomy_9": "3_width",
            "taxonomy_10": "3_height",
            "taxonomy_11": f'{depth:g}_depth'.replace(".", "_"),
            "oobb_type": "graphics_card_support",
            "display_name": f'Graphics-card support pair, M6 x {size["screw_length_mm"]} mm screw',
            "width": 3,
            "height": 3,
            "depth": depth,
            "geometry": {"inner": inner, "outer": outer},
            "oobb_details": dict(settings, oobb_type="graphics_card_support", piece="pair",
                width=3, height=3, depth=depth, overhang=True, run_scad=True, run_solidcraft=False),
        })
    return ddict_parts
