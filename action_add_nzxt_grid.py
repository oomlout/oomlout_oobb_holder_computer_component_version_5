"""Persist another plate size, then rebuild through the normal project stages."""
import argparse
from pathlib import Path

import yaml

import working_nzxt_grid


def main(**kwargs):
    width = kwargs.get("width", 3)
    height = kwargs.get("height", 3)
    radius_name = kwargs.get("radius_name", "m6")
    settings_path = Path(kwargs.get("settings_path", "working_nzxt_grid.yaml"))
    build = kwargs.get("build", True)
    option = {"width": width, "height": height, "radius_name": radius_name, "grid_pitch_mm": 6.0}
    working_nzxt_grid.plate(**option)  # Reject invalid geometry before saving.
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
