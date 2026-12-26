"""Persist another plate size, then rebuild through the normal project stages."""
import argparse
from pathlib import Path

import yaml

import working_nzxt_grid


def new_guide(layout):
    """Seed editable per-size instructions, including the M3 half-grid option."""
    thread = layout["radius_name"]
    length = 12 if thread == "m6" else 10
    nuts = [f"nut_{i+1}" for i in range(len(layout["nuts"]))]
    joins = [f"join_{i+1}" for i in range(len(layout["fasteners"]))]
    screws = [f"screw_{i+1}" for i in range(len(joins))]
    hardware = {
        "nut": dict(name=f"{thread.upper()} hex nut", id=f"hardware_nut_{thread}",
                    repo="oomp_hardware_bolt_version_5", quantity=len(nuts)),
        "join": dict(name="M3 hex nut", id="hardware_nut_m3",
                     repo="oomp_hardware_bolt_version_5", quantity=len(joins)),
        "screw": dict(name=f"M3 × {length} mm countersunk", quantity=len(screws),
                      id=f"hardware_screw_countersunk_hex_head_black_m3_diameter_{length}_mm_length",
                      repo="oomp_hardware_screw_version_5"),
    }
    steps = []
    steps.append(dict(title="Load the joining nuts", action="Print plates 2 and 3. Fit the M3 nuts underneath the base.",
                      add=["base"] + joins, move={k: [0, 0, -14] for k in joins}, eye=[1.15, -1.55, -2.2]))
    steps.append(dict(title="Fill the working pockets", action=f"Seat the {thread.upper()} nuts in the top pockets.",
                      add=nuts, move={k: [0, 0, 16] for k in nuts}))
    steps.append(dict(title="Fit the face", action="Align the four M4 corner holes and lower the cover.",
                      add=["face"], move={"face": [0, 0, 24]}))
    clearance = " Allow 1 mm of rear clearance for the 9 mm plate." if thread == "m3" else ""
    steps.append(dict(title="Secure the cover", action="Tighten the countersunk screws evenly." + clearance,
                      add=screws, move={k: [0, 0, 24] for k in screws}))
    return dict(title="NZXT captive nut plate", subtitle=f"{layout['width']} × {layout['height']} / screw-together option",
                hardware=hardware, steps=steps, alternatives=["pause"], screw_length_mm=length)


def main(**kwargs):
    width = kwargs.get("width", 3)
    height = kwargs.get("height", 3)
    radius_name = kwargs.get("radius_name", "m6")
    settings_path = Path(kwargs.get("settings_path", "working_nzxt_grid.yaml"))
    build = kwargs.get("build", True)
    option = {"width": width, "height": height, "radius_name": radius_name, "grid_pitch_mm": 6.0}
    from part_details import create_definition, definition_id, SOURCE
    part = working_nzxt_grid.plate(**option)
    part.pop("geometry")
    layout = part.pop("screw_together_geometry")
    part["guide"] = new_guide(layout)
    part["evidence"] = "Case pitch from the original NZXT adapter. Verify hole positions and screw protrusion on the case."
    part.update(cut_stock=False, assembly_required=True)
    pieces = []
    pieces.append(dict(index=1, role="pause", name="Pause-print plate", source="3dpr_pause", plate=1))
    pieces.append(dict(index=2, role="base", name="Screw-together base", source="3dpr_base", plate=2))
    pieces.append(dict(index=3, role="face", name="Retaining cover", source="3dpr_face", plate=3))
    part["oobb_details"]["printed_pieces"] = pieces
    if not (SOURCE / definition_id(part) / "working.yaml").exists():
        create_definition(Path.cwd(), part)
    settings = yaml.safe_load(settings_path.read_text(encoding="utf-8")) if settings_path.is_file() else {}
    ddict_plates = []
    for existing in (settings or {}).get("plates", []):
        ddict_plates.append(existing)
    if not any(existing.get("width") == width and existing.get("height") == height and
               existing.get("radius_name", "m6") == radius_name for existing in ddict_plates):
        ddict_plates.append(option)
    settings_path.write_text(yaml.safe_dump({"plates": ddict_plates}, sort_keys=False), encoding="utf-8")
    if build:
        import action_make_all
        action_make_all.main(run_solidcraft=False, nzxt_settings_path=str(settings_path))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--width", type=int, required=True)
    parser.add_argument("--height", type=int, required=True)
    parser.add_argument("--nut", dest="radius_name", choices=("m3", "m6"), default="m6")
    parser.add_argument("--build", action=argparse.BooleanOptionalAction, default=True)
    main(**vars(parser.parse_args()))
