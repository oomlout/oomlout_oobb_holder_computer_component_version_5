"""Publish indexed print bodies, retaining existing kit layouts and alternative plates."""
from pathlib import Path

import numpy as np
import trimesh
import yaml

import working_printed_pieces

ROOT = Path(__file__).resolve().parent


def selected(**kwargs):
    part_filter = kwargs.get("part_filter", kwargs.get("filter", ""))
    for definition in sorted((ROOT / "config/part_details").glob("*/working.yaml")):
        if part_filter in definition.parent.name:
            folder = ROOT / "parts" / definition.parent.name
            part = yaml.safe_load((folder / "working.yaml").read_bytes())
            if part["id"] != folder.name:
                raise ValueError(f"Unexpected part ID under {folder}")
            yield folder, part


def extract_piece(folder, body, stem, solids):
    """Clip the complete standalone SCAD in the empty gap around this solid."""
    low, high = body.bounds
    pad = .2
    for other in solids:
        if other is not body and np.all(other.bounds[0] < high + pad) and np.all(other.bounds[1] > low - pad):
            raise ValueError(f"No empty bounding box for {stem}")
    scad = (folder / "3dpr.scad").read_text(encoding="utf8")
    clip = f"    translate({(low-pad).tolist()}) cube({(body.extents+2*pad).tolist()});"
    fn, rest = scad.split("\n", 1)
    if not fn.startswith("$fn"):
        raise ValueError(f"Expected SCAD resolution in {folder}")
    text = f"{fn}\nintersection() {{\n{clip}\n    union() {{\n{rest}\n    }}\n}}\n"
    (folder / f"{stem}.scad").write_text(text, encoding="utf8")
    body.export(folder / f"{stem}.stl")


def split_kit(folder, part):
    specs = part["oobb_details"]["printed_pieces"]
    if part["oobb_type"] not in ("fan_plate", "graphics_card_support", "nzxt_grid_adapter_plate"):
        return
    bodies = list(trimesh.load_mesh(folder / "3dpr.stl").split(only_watertight=False))
    if part["oobb_type"] == "nzxt_grid_adapter_plate":
        import shutil
        for extension in ("scad", "stl"):
            shutil.copyfile(folder / f"3dpr.{extension}", folder / f"3dpr_pause.{extension}")
        return
    if part["oobb_type"] == "fan_plate":
        bodies.sort(key=lambda body: (round(body.centroid[1], 2), body.centroid[0]))
    elif part["oobb_type"] == "graphics_card_support":
        bodies.sort(key=lambda body: body.centroid[0])
    else:
        return
    for spec, body in zip(specs, bodies, strict=True):
        if not body.is_volume or abs(body.bounds[0, 2]) > .01:
            raise ValueError(f"Invalid body in {folder}")
        extract_piece(folder, body, spec["source"], bodies)


def main(**kwargs):
    kwargs.setdefault("root", ROOT)
    for folder, part in selected(**kwargs):
        split_kit(folder, part)
        specs = part["oobb_details"]["printed_pieces"]
        working_printed_pieces.publish(folder, specs, **kwargs)
        print(f"Published {len(specs)} pieces for {folder.name}", flush=True)


if __name__ == "__main__":
    import argparse
    parser = argparse.ArgumentParser()
    parser.add_argument("--filter", default="")
    main(**vars(parser.parse_args()))
