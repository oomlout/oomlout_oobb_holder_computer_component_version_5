"""ATX faceplate. Viewed from outside, X runs right, Y into the PSU and Z up."""
import math

import oobb


def layout(**kwargs):
    psu = kwargs["power_supply"]
    pitch = oobb.gv("osp")
    face_depth = kwargs.get("face_depth_mm", 3.0)
    border = kwargs.get("border_mm", 6.0)
    corner = kwargs.get("corner_radius_mm", 7.0)
    edge = kwargs.get("edge_radius_mm", 1.5)
    screw_diameter = kwargs.get("screw_clearance_mm", 4.0)
    pad_radius = kwargs.get("mount_pad_radius_mm", 6.0)
    nut_depth = kwargs.get("nut_depth_mm", oobb.gv("nut_depth_m6", "3dpr"))
    nut_floor = kwargs.get("nut_floor_mm", 2.5)
    bolt_floor = kwargs.get("bolt_floor_mm", 1.5)
    side_rails = kwargs.get("side_rails", False)
    edge_clearance = kwargs.get("edge_clearance_mm", 1.5)
    side_clearance = kwargs.get("side_clearance_mm", 0.5)
    width = psu["width_mm"]
    height = psu["height_mm"]
    stations = int(width // pitch)
    # Relieve only the back of the frame. The PSU screws, outer dimensions
    # and OOBB grid stay fixed, including the bottom edge at table level.
    rail_height = pitch - edge_clearance
    # Keep the cross holes one pitch from the front and a half pitch
    # from the nut-loading edge, independent of the PSU mounting web.
    rail_depth = pitch * 1.5
    nut_radius = oobb.gv("nut_radius_m6", "3dpr")
    across_flats = math.sqrt(3) * nut_radius
    hole_radius = oobb.gv("hole_radius_m6", "3dpr")
    m3_radius = oobb.gv("hole_radius_m3", "3dpr")
    if (not 0 < edge <= corner < pitch or 2 * edge >= border or edge >= face_depth
            or 2 * corner > min(width, height) - 2 * border):
        raise ValueError("The corner and edge radii must fit the faceplate and window")
    if pitch / 2 <= max(across_flats / 2, hole_radius) + m3_radius:
        raise ValueError("The intermediate M3 holes would open into the M6 nut guides or bores")
    if (stations < 2 or min(pitch / 2, rail_depth - pitch) <= nut_radius
            or pitch <= across_flats / 2 + hole_radius
            or edge_clearance < 0 or pitch / 2 - edge_clearance <= hole_radius
            or not 0 < bolt_floor < nut_floor < nut_floor + nut_depth < rail_height - edge):
        raise ValueError("The alternating rail needs separate M6 holes and room for the nut and bolt end")
    if (not 0 < screw_diameter < 2 * (pad_radius - edge)
            or face_depth >= pitch - nut_radius or not 0 < 2 * border < min(width, height)):
        raise ValueError("Check the ATX frame, mounting pads and nut clearance")
    ddict_mounts = []
    for mount in psu["mounts"]:
        x = mount["x_from_left_mm"]
        z = mount["z_from_base_mm"]
        edge_distance = min(x, width - x, z, height - z)
        if not pad_radius <= edge_distance < border + pad_radius:
            raise ValueError(f'Mount {mount["label"]} needs a pad connected to the frame inside the PSU outline')
        ddict_mounts.append({"label": mount["label"], "x_mm": x - width / 2, "z_mm": z})
    centres = [(index - (stations - 1) / 2) * pitch for index in range(stations)]
    data = {
        "width_mm": width, "psu_height_mm": height, "height_mm": height + pitch,
        "face_depth_mm": face_depth, "border_mm": border, "rail_depth_mm": rail_depth,
        "corner_radius_mm": corner, "edge_radius_mm": edge,
        "pitch_mm": pitch, "rail_height_mm": rail_height, "stations": stations,
        "edge_clearance_mm": edge_clearance, "rail_bottom_mm": height + edge_clearance,
        "m3_x_mm": [x + pitch / 2 for x in centres[:-1]],
        "front_x_mm": centres[::2], "front_z_mm": height + pitch / 2,
        "top_x_mm": centres[1::2], "top_y_mm": pitch,
        "nut_floor_mm": nut_floor, "nut_depth_mm": nut_depth, "bolt_floor_mm": bolt_floor,
        "slot_width_3dpr_mm": round(across_flats, 4),
        "mounts": ddict_mounts, "mount_pad_radius_mm": pad_radius,
        "screw_clearance_mm": screw_diameter,
    }
    if side_rails:
        # Register both side rows to the top grid. A front hole at each
        # corner avoids drilling a sideways bore through the solid top rail.
        count = int(data["height_mm"] // pitch)
        side_z = [data["front_z_mm"] - i * pitch for i in range(count)]
        centre_x = centres[-1] + pitch
        total_clearance = side_clearance + edge_clearance
        inside_x = width / 2 + total_clearance
        if (side_clearance < 0 or count < 2 or centre_x - inside_x <= hole_radius
                or inside_x + nut_floor + nut_depth >= width / 2 + pitch - edge):
            raise ValueError("The side rails need clearance for the PSU, bolt holes and captive nuts")
        data["side_rails"] = {
            "stations": count,
            "outer_width_mm": width + 2 * pitch,
            "clearance_mm": total_clearance,
            "rail_width_mm": pitch - total_clearance,
            "inner_x_mm": inside_x,
            "centre_x_mm": centre_x,
            "front_z_mm": side_z[::2],
            "side_z_mm": side_z[1::2],
            "m3_z_mm": [z - pitch / 2 for z in side_z[:-1]],
        }
    return data


def draw_frame(thing, **kwargs):
    data = kwargs["data"]
    overhang = kwargs.get("overhang", True)
    overlap = kwargs.get("cut_overlap_mm", 0.1)
    segments = kwargs.get("lip_segments", 12)
    width = data["width_mm"]
    height = data["psu_height_mm"]
    face = data["face_depth_mm"]
    rail = data["rail_depth_mm"]
    corner = data["corner_radius_mm"]
    edge = data["edge_radius_mm"]
    border = data["border_mm"]
    frame = oobb.get_default_thing(type="power_supply_frame")
    sides = data.get("side_rails")
    outer_width = sides["outer_width_mm"] if sides else width
    opening = 2 * sides["inner_x_mm"] if sides else width + 2 * overlap

    # Extrude the full front outline, then trim the back to leave square PSU seats.
    oobb.append_full(frame, type="p", shape="oobb_rounded_rectangle_rounded",
                     size=[outer_width, data["height_mm"], rail], radius=corner,
                     radius_bottom=edge, radius_top=edge, rot=[-90, 0, 0],
                     pos=[0, 0, data["height_mm"] / 2], overhang=overhang)
    oobb.append_full(frame, type="n", shape="oobb_cube", zz="bottom",
                     size=[opening, rail - face + overlap, data["rail_bottom_mm"] + overlap],
                     pos=[0, (face + rail + overlap) / 2, -overlap], overhang=overhang)

    # The window flares only towards the exposed face. Short tapered sections
    # follow a quarter circle while keeping each R7 corner on the same axis.
    window_width = width - 2 * border
    window_height = height - 2 * border
    oobb.append_full(frame, type="n", shape="rounded_rectangle",
                     size=[window_width, window_height, face + 2 * overlap], r=corner,
                     pos=[0, -overlap, height / 2], rot=[-90, 0, 0], overhang=overhang)
    previous_y, previous_extra = 0, edge
    for index in range(1, segments + 1):
        angle = math.pi / 2 * index / segments
        y = edge * (1 - math.cos(angle))
        extra = edge * (1 - math.sin(angle))
        oobb.append_full(frame, type="n", shape="rounded_rectangle_extra",
                         size=[window_width + 2 * previous_extra, window_height + 2 * previous_extra,
                               y - previous_y], r=corner + previous_extra, inset=2 * (previous_extra - extra),
                         pos=[0, previous_y, height / 2], rot=[-90, 0, 0], overhang=overhang)
        previous_y, previous_extra = y, extra
    thing["components"].append({
        "type": "rotation", "typetype": "p", "rot": [0, 0, 0],
        "pos": [0, 0, 0], "objects": frame["components"],
    })


def draw(thing, **kwargs):
    pos = kwargs.get("pos", [0, 0, 0])
    overlap = kwargs.get("cut_overlap_mm", 0.1)
    overhang = kwargs.get("overhang", True)
    data = layout(**kwargs)
    face = data["face_depth_mm"]
    rail = data["rail_depth_mm"]
    local = oobb.get_default_thing(type="power_supply_face_plate")

    def front_hole(x, z, length, **size):
        oobb.append_full(local, type="n", shape="oobb_hole", pos=[x, -overlap, z],
                         rot=[-90, 0, 0], depth=length + overlap, overhang=overhang, **size)

    def cross_hole(x, z, size, side=0):
        # Start on the inner face and drill outwards. The nut entry stays
        # on the rear (+Y) edge for all three orientations.
        y = data["top_y_mm"]
        span = data["side_rails"]["rail_width_mm"] if side else data["rail_height_mm"]
        start = -overlap if size == "m6" else data["bolt_floor_mm"]
        up = 0 if side else 1
        oobb.append_full(local, type="n", shape="oobb_hole", radius_name=size,
                         pos=[x + side * start, y, z + up * start], rot=[0, side * 90, 0],
                         depth=span - start + overlap, overhang=overhang)
        if size == "m6":
            floor = data["nut_floor_mm"]
            oobb.append_full(local, type="n", shape="oobb_nut", radius_name="m6", hole=False,
                             pos=[x + side * floor, y, z + up * floor], rot=[90 * side, 0, 90],
                             depth=data["nut_depth_mm"], clearance="side",
                             clearance_side_length=rail - y + overlap, overhang=overhang)

    draw_frame(local, data=data, **kwargs)
    pad = data["mount_pad_radius_mm"]
    for mount in data["mounts"]:
        x, z = mount["x_mm"], mount["z_mm"]
        # Leave a flat bearing surface around each straight clearance hole.
        oobb.append_full(local, type="p", shape="oobb_rounded_rectangle_rounded",
                         size=[2 * pad, 2 * pad, face], radius=pad, radius_top=0,
                         radius_bottom=data["edge_radius_mm"], pos=[x, 0, z],
                         rot=[-90, 0, 0], overhang=overhang)
        front_hole(x, z, face + overlap, radius=data["screw_clearance_mm"] / 2)

    for size, front, top in (
        ("m6", data["front_x_mm"], data["top_x_mm"]),
        ("m3", data["m3_x_mm"], data["m3_x_mm"]),
    ):
        for x in front:
            front_hole(x, data["front_z_mm"], rail + overlap, radius_name=size)
        for x in top:
            cross_hole(x, data["rail_bottom_mm"], size)
    sides = data.get("side_rails")
    if sides:
        for side in (-1, 1):
            centre = side * sides["centre_x_mm"]
            inside = side * sides["inner_x_mm"]
            # At the junction a second perpendicular M3 would meet the
            # side bore. Keep the half-pitch front opening there.
            front_hole(centre - side * data["pitch_mm"] / 2, data["front_z_mm"],
                       rail + overlap, radius_name="m3")
            for z in sides["front_z_mm"]:
                front_hole(centre, z, rail + overlap, radius_name="m6")
            for z in sides["side_z_mm"]:
                cross_hole(inside, z, "m6", side)
            for z in sides["m3_z_mm"]:
                front_hole(centre, z, rail + overlap, radius_name="m3")
                cross_hole(inside, z, "m3", side)

    # Print on the outside face. The installed reference shares the PSU's base datum.
    for mode in ("true", "laser", "3dpr"):
        printing = mode == "3dpr"
        thing["components"].append({
            "type": "rotation", "typetype": "p", "inclusion": mode,
            "rot": [90, 0, 0] if printing else [0, 0, 0],
            "pos": [pos[0], pos[1] + data["height_mm"] / 2, pos[2]] if printing else list(pos),
            "objects": local["components"],
        })
