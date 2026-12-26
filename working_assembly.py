"""Resolve each assembly from its indexed prints and measured hardware."""
from collections import Counter
import csv
import hashlib
import json
from pathlib import Path
import shutil

from PIL import Image
import numpy as np
from oomp_labels import alpha_codes
from presentation import assembly_booklet
from presentation.scripts.lib.assembly_offline import publish_offline_guide
from working_pieces import ROOT, selected
import working_printed_pieces as printed

PROJECT = "https://github.com/oomlout/oomlout_oobb_holder_computer_component_version_5"
STYLE = dict(border="000000", border_radius_mm=3, border_width_pt=3, component_border_width_pt=1.1,
             columns=2, rows=2, font_body_pt=7, font_code_pt=6.4, font_url_prefix_pt=4.8, gutter_mm=4,
             margin_mm=6, page_mm=[297, 210], quantity_pt=5.8, quantity_shift_mm=1, thumbnail_height_mm=8.5)


def gpu(part):
    geometry = part["geometry"]["inner"]
    height = geometry["part_height_mm"]
    extension = geometry["minimum_extension_mm"]
    offset = 44 + part["oobb_details"]["print_gap_mm"]
    placements = {
        "outer": ("outer", [-offset, 0, 0], [0, 0, 0]),
        "inner": ("inner", [0, 0, height + extension], [180, 0, 0]),
        "bolt": ("bolt", [0, 0, geometry["bolt_seat_mm"] + geometry["screw_length_mm"]], [180, 0, 0]),
        "retainer": ("nut", [0, 0, geometry["retaining_nut_z_mm"]], [0, 0, 0]),
        "adjuster": ("nut", [0, 0, extension + geometry["nut_depth_mm"] - 5.2], [0, 0, 0]),
    }
    notes = [
        f"Adjust from {geometry['minimum_height_mm']:g} to {geometry['maximum_height_mm']:g} mm. Allow for any contact pad.",
        "Support a rigid, nonconductive contact area. Leave all fans and board components clear.",
    ]
    return placements, notes


def motherboard(part):
    from working_mother_board_plate import QUADRANTS
    geometry = part["geometry"]
    placements = {}
    for key, (sx, sy) in QUADRANTS.items():
        tab = sx != sy
        edge = -geometry["tongue_reach_mm"] if tab else geometry["seam_gap_mm"] / 2
        x = sx * (geometry["half_x_mm"] + edge) / 2
        y = sy * (geometry["half_y_mm"] + edge) / 2
        placements[key] = (key, [x, y, geometry["depth_mm"] if tab else 0], [180 if tab else 0, 0, 0])
    for number, joint in enumerate(geometry["joints"], 1):
        x, y = joint["centre"]
        placements[f"nut_{number}"] = ("nut", [x, y, geometry["joint_nut_depth_mm"] - 2.4], [0, 0, 0])
        placements[f"screw_{number}"] = ("screw", [x, y, geometry["head_z_mm"] - 6], [0, 0, 0])
    notes = [
        "Use all four print plates. The assembled layout is a reference for orientation.",
        "The joint hardware makes the frame. Choose standoffs separately to match the mounting holes on the actual PCB.",
    ]
    return placements, notes


def fan_mount(part):
    detail = part["oobb_details"]
    fan = detail["fan"]
    pitch = fan["hole_pitch_mm"] / 2
    front = detail["front_cap_depth_mm"]
    rear = detail["rear_cap_depth_mm"]
    frame = front + detail["depth"]
    top = frame + fan["thickness_mm"] + rear
    span = detail["adapter_print_spacing_mm"]
    rows = 2 * span + detail["adapter_cap_diameter_mm"]
    centre = (15 * detail["height"] - 1 + rows) / 2 + detail["adapter_print_gap_mm"]
    length = part["guide"]["screw_length_mm"]
    nut_z = top - detail["nut_pocket_depth_mm"]
    if not 0 < length - nut_z <= detail["nut_pocket_depth_mm"]:
        raise ValueError("Check screw reach for this fan thickness")
    placements = {
        "plate": ("plate", [0, 0, front], [0, 0, 0]),
        "fan": ("fan", [0, 0, frame], [0, 0, 0]),
    }
    for number, (x, y) in enumerate([(-pitch, -pitch), (pitch, -pitch), (-pitch, pitch), (pitch, pitch)], 1):
        offset = x - (number - 2.5) * span
        insert, carrier = f"countersunk_{number}", f"carrier_{number}"
        placements[insert] = (insert, [offset, y - centre + span, 0], [0, 0, 0])
        placements[carrier] = (carrier, [offset, y + centre + span, top], [180, 0, 0])
        placements[f"nut_{number}"] = ("nut", [x, y, nut_z], [0, 0, 0])
        placements[f"screw_{number}"] = ("screw", [x, y, length], [180, 0, 0])
    notes = [
        f"The reference frame is {fan['thickness_mm']:g} mm thick with {2*pitch:g} mm hole spacing. Check the actual stack before selecting screws.",
        "The four socket inserts on the print plate are alternatives. This build uses the countersunk set only.",
    ]
    return placements, notes


def drive_mount(part):
    drive = part["drive"]
    depth = part["oobb_details"]["base_depth_mm"] + part["oobb_details"]["pad_height_mm"]
    rear = -part.get("target_drive", drive)["length_mm"] / 2
    kind = part["oobb_type"]
    placements = {
        kind: (kind, [0, 0, 0], [0, 0, 0]),
        "drive": ("drive", [0, rear + drive["length_mm"] / 2, depth + drive["height_mm"] / 2], [0, 0, 0]),
    }
    index = 0
    for x in drive["bottom_x_mm"]:
        for y in drive["bottom_y_from_rear_mm"]:
            index += 1
            placements[f"screw_{index}"] = ("screw", [x, rear + y, 6], [180, 0, 0])
    return placements, ["The device model is a dimensional envelope. Verify the connector position against the actual drive."]


def power_supply(part):
    g = part["geometry"]
    kind = part["oobb_type"]
    placements = {
        kind: (kind, [0, 0, g["height_mm"] / 2], [-90, 0, 0]),
        "supply": ("supply", [0, g["face_depth_mm"] + part["oobb_details"]["power_supply"]["depth_mm"] / 2, 0], [0, 0, 0]),
    }
    for index, hole in enumerate(g["mounts"], 1):
        placements[f"screw_{index}"] = ("screw", [hole["x_mm"], 6, hole["z_mm"]], [90, 0, 0])
    for index, x in enumerate(g["top_x_mm"], 1):
        placements[f"nut_{index}"] = ("nut", [x, g["top_y_mm"], g["rail_bottom_mm"] + g["nut_floor_mm"]], [0, 0, 90])
    sides = g.get("side_rails")
    if sides:
        for sign in (-1, 1):
            for z in sides["side_z_mm"]:
                index += 1
                x = sign * (sides["inner_x_mm"] + g["nut_floor_mm"])
                placements[f"nut_{index}"] = ("nut", [x, g["top_y_mm"], z], [90 * sign, 0, 90])
    return placements, ["Choose rail hardware to suit the mounting structure. Keep bolt tips clear of the power supply."]


def expansion_card(part):
    g = part["geometry"]
    kind = part["oobb_type"]
    centre = sum(g["foot"][:2]) / 2
    placements = {kind: (kind, [centre, g["top_rail"][3], g["top_rail"][5] / 2], [90, 0, 0])}
    for index, slot in enumerate(g["slots"], 1):
        placements[f"nut_{index}"] = ("nut", [*slot["screw_centre"], g["top_rail"][4] + g["nut_depth_mm"] - 2.4], [0, 0, 0])
    return placements, ["The carrier is ready to mount. See the installation notes for rear-row holes 1 and 8, card brackets and standoff height."]


def nzxt(part):
    g = part["screw_together_geometry"]
    placements = {
        "base": ("base", [0, 0, 0], [0, 0, 0]),
        "face": ("face", [0, 0, g["base_depth"]], [0, 0, 0]),
    }
    nut_depth = 5.5 if g["radius_name"] == "m6" else 3.0
    for index, (x, y) in enumerate(g["nuts"], 1):
        placements[f"nut_{index}"] = ("nut", [x, y, g["base_depth"] - nut_depth], [0, 0, 0])
    for index, (x, y) in enumerate(g["fasteners"], 1):
        placements[f"join_{index}"] = ("join", [x, y, .6], [0, 0, 0])
        placements[f"screw_{index}"] = ("screw", [x, y, g["assembly_depth"] - part["guide"].get("screw_length_mm", 12)], [0, 0, 0])
    return placements, ["The single-body pause print is a separate option. Follow the part README if using plate 1."]


RECIPES = {
    "graphics_card_support": gpu, "mother_board_plate": motherboard, "fan_plate": fan_mount,
    "drive_adapter": drive_mount, "drive_tray": drive_mount, "power_supply_face_plate": power_supply,
    "expansion_card_adapter": expansion_card, "nzxt_grid_adapter_plate": nzxt,
}


def inventory(folder, guide):
    items = {}
    assets = {}
    for row in json.loads((folder / "pieces.json").read_bytes()):
        role = row["role"]
        if role in guide.get("alternatives", []):
            continue
        items[role] = printed.book_part(row, PROJECT)
        assets[role] = (folder / row["folder"] / "3dpr.stl", guide.get("colours", {}).get(role, "teal"))
    for role, spec in guide["hardware"].items():
        identity = spec["id"]
        digest = hashlib.md5(identity.encode("utf8"), usedforsecurity=False).hexdigest()
        code = alpha_codes(digest)[1]
        items[role] = dict(spec, key=role, md5=digest, md5_6_alpha=code, short_url="https://oom.lt/a/"+code,
                           short_label="oom.lt/a/"+code,
                           identity_source=f"https://github.com/oomlout/{spec['repo']}/tree/main/parts/{identity}")
        assets[role] = (ROOT / "source_file/assembly" / (identity + spec.get("extension", ".glb")), spec.get("material", "steel"))
    return items, assets


def stage(folder, part, raw, items, assets):
    guide = part["guide"]
    placements, notes = RECIPES[part["oobb_type"]](part)
    # All physical pieces should be introduced once, including repeated hardware.
    expected = Counter({key: row["quantity"] for key, row in items.items()})
    if Counter(v[0] for v in placements.values()) != expected:
        raise ValueError(f"Incorrect physical quantities for {folder.name}")
    jobs = []
    for key, (source, color) in assets.items():
        target = raw / f"part_{key}.png"
        if "index" in items[key]:
            shutil.copyfile(source.with_suffix(".png"), target)
        else:
            jobs.append(dict(objects=[(source, color, [0, 0, 0], [0, 0, 0])], target=target, size=500))
    active = []
    steps = []

    def view(key, move, eye):
        objects = []
        for name in active:
            role, position, rotation = placements[name]
            path, color = assets[role]
            position = np.array(position) + 1.35 * np.array(move.get(name, [0, 0, 0]))
            objects.append((path, color, position.tolist(), rotation))
        jobs.append(dict(objects=objects, target=raw / (key + ".png"), size=1050, eye=eye))

    eye = guide.get("eye", [1.15, -1.55, 1.15])
    for i, step in enumerate(guide["steps"], 1):
        active.extend(step["add"])
        if len(set(active)) != len(active) or set(step["move"]) - set(active):
            raise ValueError(f"Check newly fitted items at step {i}")
        new = Counter(placements[name][0] for name in step["add"])
        key = f"step_{i:02d}"
        steps.append(dict(step, key=key, loose_parts=dict(new), cumulative=list(active)))
        view(key, step["move"], step.get("eye", eye))
    if set(placements) != set(active):
        raise ValueError(f"Unplaced items: {set(placements)-set(active)}")
    view("book_cover", {}, eye)
    printed.render_jobs(jobs, root=ROOT / "build/books")
    return steps, notes, placements


def publish(folder, part):
    output = folder / "assembly"
    raw = ROOT / "build" / folder.name / "manual"
    raw.mkdir(parents=True, exist_ok=True)
    output.mkdir(exist_ok=True)
    guide = part["guide"]
    items, assets = inventory(folder, guide)
    if "drive" in assets:
        import trimesh
        drive = part["drive"]
        envelope = raw / "drive_envelope.stl"
        trimesh.creation.box([drive["width_mm"], drive["length_mm"], drive["height_mm"]]).export(envelope)
        assets["drive"] = (envelope, "black")
    steps, notes, placements = stage(folder, part, raw, items, assets)
    book = dict(cover_title=guide["title"], cover_subtitle=guide["subtitle"], project_name=ROOT.name,
                project_url=PROJECT, logo_svg="source_file/assembly/oomlout-LOGO-unshaded-vector.svg",
                logo_symbol_subpaths=3, details_title="Print and assembly",
                details=[s["action"] for s in steps] + notes + ["AI-generated illustrations and instructions. Physical fit remains untested."],
                summary_title="Printed parts", hardware_title="Hardware", summary_view="book_cover",
                signature_pages=4, summary_step=True, viewer_layout="a4-landscape-four-step")
    data = dict(configuration_title=guide["title"], style=STYLE, book=book, parts=items, steps=steps,
                placements=placements, printed_keys=[k for k, v in items.items() if "index" in v],
                physical_item_count=sum(p["quantity"] for p in items.values()),
                print_layout_sha256=printed.digest(folder / "3dpr.stl"))
    assembly_booklet.publish(output=output, data=data, raw=raw)
    assembly_booklet.review_outputs(output=output, data=data)
    slides = []
    for number, page in enumerate(data["book_pages"], 1):
        kind = page["kind"]
        indices = []
        label = page.get("title", kind.capitalize())
        if kind == "instructions":
            first = page["group"] * 4 + 1
            indices = list(range(first, min(first + 4, len(steps) + 1)))
            label = f"Steps {first}–{indices[-1]}"
        slides.append(dict(id=f"page-{number:02d}", number=number, kind=kind, label=label, steps=indices))
    publish_offline_guide(pdf=output / "assembly_instructions.pdf", title=part["display_name"],
                          project_url=PROJECT, slides=slides, step_count=len(steps))
    with (output / "parts.csv").open("w", newline="", encoding="utf8") as stream:
        columns = ["key", "name", "quantity", "id", "index", "md5_6_alpha", "short_url", "identity_source", "bip", "md5", "oomp"]
        writer = csv.DictWriter(stream, fieldnames=columns, extrasaction="ignore", lineterminator="\n")
        writer.writeheader()
        for item in items.values():
            writer.writerow(dict(item, **item.get("links", {})))
    with Image.open(raw / "book_cover.png") as image:
        image.thumbnail((480, 480), Image.Resampling.LANCZOS)
        image.save(output / "thumbnail.png")
    print(f"{folder.name}: {len(steps)} steps, {len(slides)} pages", flush=True)


def main(**kwargs):
    for folder, part in selected(**kwargs):
        if part.get("assembly_required"):
            publish(folder, part)


if __name__ == "__main__":
    import argparse
    parser = argparse.ArgumentParser()
    parser.add_argument("--filter", default="")
    main(**vars(parser.parse_args()))
