"""Four independently printable quadrants with integral screw-fastened laps."""
import math

import oobb


QUADRANTS = {
    "north_west": (-1, 1),
    "north_east": (1, 1),
    "south_west": (-1, -1),
    "south_east": (1, -1),
}


def layout(**kwargs):
    board = kwargs["board"]
    micro_board = kwargs.get("micro_board")
    marker_radius = kwargs.get("marker_radius_mm", 2.0)
    marker_offset = kwargs.get("marker_offset_mm", 5.0)
    marker_depth = kwargs.get("marker_depth_mm", 0.6)
    width = kwargs.get("width", 18)
    height = kwargs.get("height", width)
    depth = kwargs.get("depth", 7.0)
    style = kwargs.get("style", "solid")
    perimeter_band = kwargs.get("perimeter_band_mm", 14.0)
    rib_width = kwargs.get("rib_width_mm", 14.0)
    joint_corner_radius = kwargs.get("joint_corner_radius_mm", 7.0)
    bed_size = kwargs.get("bed_size_mm", 256.0)
    seam_gap = kwargs.get("seam_gap_mm", 0.4)
    tongue_reach = kwargs.get("tongue_reach_mm", 18.0)
    tongue_root = kwargs.get("tongue_root_mm", 2.0)
    tongue_width = kwargs.get("tongue_width_mm", 14.0 if style == "skeleton" else 22.0)
    joint_spacing_width = kwargs.get("joint_spacing_width_mm", 22.0)
    tongue_depth = kwargs.get("tongue_depth_mm", 2.8)
    joint_side_clearance = kwargs.get("joint_side_clearance_mm", 0.35)
    joint_vertical_clearance = kwargs.get("joint_vertical_clearance_mm", 0.1)
    joint_perimeter_gap = kwargs.get("joint_perimeter_gap_mm", 7.0)
    joint_offsets = kwargs.get("joint_offsets_mm")
    joining_screw_length = kwargs.get("joining_screw_length_mm", 6.0)
    joint_head_recess = kwargs.get("joint_head_recess_mm", 0.4)
    joint_nut_depth = kwargs.get("joint_nut_depth_mm", depth - 4.0)
    standoff_nut_depth = kwargs.get("standoff_nut_depth_mm", depth - 2.0)
    perimeter_nut_depth = kwargs.get("perimeter_nut_depth_mm", oobb.gv("nut_depth_m6", "3dpr"))
    min_nut_roof = kwargs.get("min_nut_roof_mm", 1.0)
    min_web = kwargs.get("min_web_mm", 1.5)
    print_gap = kwargs.get("print_gap_mm", 8.0)
    pitch = oobb.gv("osp")
    edge_trim = oobb.gv("osp_minus")
    perimeter_edge_margin = (pitch - edge_trim) / 2
    m6_radius = oobb.gv("hole_radius_m6", "3dpr")
    m3_radius = oobb.gv("hole_radius_m3", "3dpr")
    nut_radius = oobb.gv("nut_radius_m3", "3dpr")
    half_x = (width * pitch - edge_trim) / 2
    half_y = (height * pitch - edge_trim) / 2
    edge_x = (width - 1) * pitch / 2
    edge_y = (height - 1) * pitch / 2
    if style not in ("solid", "skeleton"):
        raise ValueError(f"Unknown motherboard plate style: {style}")
    if width < 2 or height < 2 or width % 2 or height % 2:
        raise ValueError("Use an even OOBB grid so no M6 perimeter holes cross the seams")
    if (edge_x - board["width_mm"] / 2 < m6_radius or edge_y - board["depth_mm"] / 2 < m6_radius
            or max(half_x, half_y) + tongue_reach > bed_size):
        raise ValueError("Plate needs exposed perimeter holes and quadrants within the printer bed")
    if min(seam_gap, tongue_reach, tongue_root, tongue_width, joint_side_clearance,
           joint_vertical_clearance, print_gap) <= 0:
        raise ValueError("Tab dimensions and print clearances must be positive")
    if style == "skeleton" and not 0 < 2 * joint_corner_radius <= min(tongue_reach - seam_gap / 2, tongue_width):
        raise ValueError("The lap corner radius must fit the tongue")
    if style == "skeleton" and joint_perimeter_gap < 0:
        raise ValueError("The lap pocket cannot overlap the perimeter band")
    lip_z = depth - tongue_depth
    shelf_z = lip_z - joint_vertical_clearance
    head_z = depth - joint_head_recess
    engagement = joining_screw_length - (head_z - joint_nut_depth)
    if (min(joint_nut_depth, standoff_nut_depth) <= 0
            or head_z - lip_z <= oobb.gv("screw_countersunk_depth_m3", "3dpr")
            or min(shelf_z - joint_nut_depth, depth - standoff_nut_depth) < min_nut_roof
            or not 2.0 <= engagement <= joint_nut_depth):
        raise ValueError("Countersunk screws need a full seat, nut roof and at least 2 mm of thread reach")
    # Size the joint spacing independently of narrow tabs so their screws
    # stay in the same places when the tab profile changes.
    joint_half_width = max(tongue_width, joint_spacing_width) / 2 + joint_side_clearance
    min_offset = tongue_reach + joint_side_clearance + joint_half_width
    offsets_by_axis = {}
    for axis, edge, half_span in (("x", edge_x, half_x), ("y", edge_y, half_y)):
        max_offset = edge - joint_half_width - min_web
        perimeter_limit = max_offset
        if style == "skeleton":
            perimeter_limit = half_span - perimeter_band - joint_perimeter_gap - tongue_width / 2 - joint_side_clearance
        offsets = joint_offsets.get(axis) if isinstance(joint_offsets, dict) else joint_offsets
        if offsets is None and style == "solid":
            offsets = [35.0, 75.0, 110.0]
        elif offsets is None:
            first = min_offset + min_web + pitch / 4
            last = min(max_offset - pitch / 4, perimeter_limit)
            if first > last:
                raise ValueError("The skeleton quadrant is too small for a lap joint")
            count = min(3, 1 + math.floor((last - first) / (2 * joint_half_width + min_web)))
            offsets = [(first + last) / 2] if count == 1 else [
                first + index * (last - first) / (count - 1) for index in range(count)
            ]
        if (not offsets or not min_offset < min(offsets) <= max(offsets) < max_offset
                or max(offsets) > perimeter_limit
                or any(b - a <= 2 * joint_half_width for a, b in zip(offsets, offsets[1:]))):
            raise ValueError(f"Lap joints along {axis} need ordered offsets clear of each other and the perimeter")
        offsets_by_axis[axis] = offsets

    perimeter = {"m6": [], "m3": []}
    for radius_name, step, edge_clearance in (
        ("m6", pitch, m6_radius + min_web),
        ("m3", pitch / 2, m3_radius + min_web),
    ):
        locations = set()
        for steps, tangent, normal, swap in ((width, edge_x, edge_y, False), (height, edge_y, edge_x, True)):
            count = steps if radius_name == "m6" else 2 * steps - 1
            for index in range(count):
                along = -tangent + index * step
                if abs(along) < seam_gap / 2 + edge_clearance or (radius_name == "m3" and index % 2 == 0):
                    continue
                for coordinate in (-normal, normal):
                    locations.add((coordinate, along) if swap else (along, coordinate))
        perimeter[radius_name] = [list(point) for point in sorted(locations)]

    # Both layouts use the rear and right (I/O) edges as the common datum.
    mounts = {mount["label"]: mount for mount in board["mounts"]}
    micro_labels = set()
    if micro_board:
        if (marker_radius <= 0 or marker_offset - marker_radius <= m3_radius
                or math.hypot(marker_offset + marker_radius / 2, marker_radius * math.sqrt(3) / 2) >= rib_width / 2
                or not 0 < marker_depth <= depth - standoff_nut_depth - min_nut_roof):
            raise ValueError("MicroATX triangles must fit on the rib clear of the bore and nut roof")
        shift = board["width_mm"] - micro_board["width_mm"]
        for mount in micro_board["mounts"]:
            label = mount["label"]
            micro_labels.add(label)
            aligned = dict(mount, x_from_left_mm=round(mount["x_from_left_mm"] + shift, 4))
            if label in mounts:
                if any(not math.isclose(mounts[label][key], aligned[key], abs_tol=0.001)
                       for key in ("x_from_left_mm", "y_from_rear_mm")):
                    raise ValueError(f"Conflicting ATX and MicroATX positions for mount {label}")
            else:
                mounts[label] = aligned
    ddict_standoffs = []
    for mount in mounts.values():
        x = round(mount["x_from_left_mm"] - board["width_mm"] / 2, 4)
        y = round(board["depth_mm"] / 2 - mount["y_from_rear_mm"], 4)
        seam_keepout = seam_gap / 2 if style == "skeleton" else tongue_reach + joint_side_clearance
        if min(abs(x), abs(y)) < seam_keepout + nut_radius + min_web:
            raise ValueError(f'Motherboard mount {mount["label"]} needs a clear nut pocket away from the lap joints')
        if min(half_x - abs(x), half_y - abs(y)) < nut_radius + min_web:
            raise ValueError(f'Motherboard mount {mount["label"]} is too close to the plate edge')
        if any(math.hypot(x - px, y - py) < nut_radius + radius + min_web
               for key, radius in (("m6", m6_radius), ("m3", m3_radius)) for px, py in perimeter[key]):
            raise ValueError(f'Motherboard mount {mount["label"]} is too close to a perimeter hole')
        standoff = {"label": mount["label"], "x_mm": x, "y_mm": y}
        if mount["label"] in micro_labels:
            standoff["triangle_centre"] = [round(x - math.copysign(marker_offset, x), 4), y]
        ddict_standoffs.append(standoff)

    ddict_joints = []
    names = {signs: name for name, signs in QUADRANTS.items()}
    for upper in ("north_west", "south_east"):
        sx, sy = QUADRANTS[upper]
        for axis, normal_sign, tangent_sign, lower in (
            ("x", sx, sy, names[-sx, sy]), ("y", sy, sx, names[sx, -sy]),
        ):
            def oriented(normal, tangent):
                return [normal, tangent] if axis == "x" else [tangent, normal]

            for offset in offsets_by_axis["y" if axis == "x" else "x"]:
                tangent = tangent_sign * offset
                fastener_normal = -normal_sign * tongue_reach / 2
                tab_normal = normal_sign * (tongue_root - tongue_reach) / 2
                joint = {
                    "upper": upper,
                    "lower": lower,
                    "centre": oriented(fastener_normal, tangent),
                    "tongue_centre": oriented(tab_normal, tangent),
                    "tongue_size": oriented(tongue_reach + tongue_root, tongue_width),
                    "recess_size": oriented(tongue_reach + 2 * joint_side_clearance,
                                            tongue_width + 2 * joint_side_clearance),
                }
                if style == "skeleton":
                    # The two halves have the same width and tip. Start the
                    # lower half at its own seam edge to separate the bodies.
                    joint["direction"] = oriented(-normal_sign, 0)
                    joint["receiver_centre"] = oriented(-normal_sign * (tongue_reach + seam_gap / 2) / 2, tangent)
                    joint["receiver_size"] = oriented(tongue_reach - seam_gap / 2, tongue_width)
                    joint["recess_centre"] = joint["tongue_centre"]
                    joint["recess_size"] = [length + 2 * joint_side_clearance for length in joint["tongue_size"]]
                    joint["tongue_radius_mm"] = joint_corner_radius
                    joint["recess_radius_mm"] = joint_corner_radius + joint_side_clearance
                ddict_joints.append(joint)
    data = {
        "half_x_mm": half_x,
        "half_y_mm": half_y,
        "depth_mm": depth,
        "seam_gap_mm": seam_gap,
        "tongue_reach_mm": tongue_reach,
        "lip_z_mm": lip_z,
        "shelf_z_mm": shelf_z,
        "head_z_mm": head_z,
        "joining_screw_length_mm": joining_screw_length,
        "joint_nut_depth_mm": joint_nut_depth,
        "standoff_nut_depth_mm": standoff_nut_depth,
        "thread_reach_mm": round(engagement, 4),
        "print_gap_mm": print_gap,
        "bed_size_mm": bed_size,
        "perimeter": perimeter,
        "standoffs": ddict_standoffs,
        "joints": ddict_joints,
    }
    if micro_board:
        data["atx_mounts"] = [mount["label"] for mount in board["mounts"]]
        data["micro_atx_mounts"] = [mount["label"] for mount in micro_board["mounts"]]
        data["marker_radius_mm"] = marker_radius
        data["marker_depth_mm"] = marker_depth
    if style == "skeleton":
        if (perimeter_band < perimeter_edge_margin + m6_radius + min_web
                or rib_width < 2 * (nut_radius + min_web)
                or perimeter_band + rib_width >= min(half_x, half_y) - seam_gap / 2):
            raise ValueError("The frame needs room around the fasteners and an open area between its rails")
        m6_nut_apothem = oobb.gv("nut_radius_m6", "3dpr") * math.cos(math.pi / 6)
        if (not 0 < perimeter_nut_depth <= depth - min_nut_roof
                or min(perimeter_edge_margin, perimeter_band - perimeter_edge_margin) <= m6_nut_apothem):
            raise ValueError("The perimeter needs enough material around its M6 nut pockets")
        xs = [index * pitch - edge_x for index in range(width)]
        ys = [edge_y - index * pitch for index in range(height)]
        # Traverse the outside once. The flats run along the current edge,
        # and each corner belongs to the side that starts there.
        perimeter_loop = [
            *((x, edge_y, 0) for x in xs[:-1]),
            *((edge_x, y, 90) for y in ys[:-1]),
            *((x, -edge_y, 0) for x in reversed(xs[1:])),
            *((-edge_x, y, 90) for y in reversed(ys[1:])),
        ]
        available = {tuple(point) for point in perimeter["m6"]}
        perimeter_loop = [(x, y, angle) for x, y, angle in perimeter_loop if (x, y) in available]
        ddict_perimeter_nuts = []
        for x, y, angle in perimeter_loop[::2]:
            ddict_perimeter_nuts.append({"centre": [x, y], "rotation_deg": angle})
        data["skeleton"] = {
            "perimeter_band_mm": perimeter_band,
            "rib_width_mm": rib_width,
            "joint_corner_radius_mm": joint_corner_radius,
            "tongue_width_mm": tongue_width,
            "joint_perimeter_gap_mm": joint_perimeter_gap,
            "perimeter_nut_depth_mm": perimeter_nut_depth,
            "perimeter_nuts": ddict_perimeter_nuts,
            "quadrants": {name: skeleton_sections(data=data, quadrant=name, perimeter_band_mm=perimeter_band,
                                                 rib_width_mm=rib_width, pocket_clearance_mm=nut_radius + min_web)
                          for name in QUADRANTS},
        }
    return data


def skeleton_sections(**kwargs):
    data = kwargs["data"]
    quadrant = kwargs["quadrant"]
    band = kwargs.get("perimeter_band_mm", 14.0)
    rib_width = kwargs.get("rib_width_mm", 14.0)
    pocket_clearance = kwargs.get("pocket_clearance_mm", 5.0)
    sx, sy = QUADRANTS[quadrant]
    hx, hy = data["half_x_mm"], data["half_y_mm"]
    seam = data["seam_gap_mm"] / 2
    half_rib = rib_width / 2
    # Work in unsigned quadrant coordinates. The two perimeter bands and
    # two seam rails meet at the corners to form a rigid frame.
    sections = []
    sections.append([hx - band, seam, hx, hy])
    sections.append([seam, hy - band, hx, hy])
    sections.append([seam, seam, seam + rib_width, hy])
    sections.append([seam, seam, hx, seam + rib_width])
    anchors = (seam + half_rib, hx - band / 2), (seam + half_rib, hy - band / 2)
    spans = {}
    for mount in data["standoffs"]:
        x, y = sx * mount["x_mm"], sy * mount["y_mm"]
        if min(x, y) <= 0:
            continue
        for joint in data["joints"]:
            if joint["lower"] == quadrant:
                jx, jy = joint["recess_centre"]
                w, h = joint["recess_size"]
            elif joint["upper"] == quadrant:
                jx, jy = joint["tongue_centre"]
                w, h = joint["tongue_size"]
            else:
                continue
            if math.hypot(max(0, abs(x - sx * jx) - w / 2),
                          max(0, abs(y - sy * jy) - h / 2)) < pocket_clearance:
                raise ValueError(f'Motherboard mount {mount["label"]} overlaps a lap joint')
        # Extend the mounting pad to the nearest frame rail. Each rib
        # reaches the rail centreline so the two solids overlap.
        _, axis, anchor = min((abs(coord - anchor), axis, anchor)
                              for axis, coord in enumerate((x, y)) for anchor in anchors[axis])
        coord, tangent = (x, y) if axis == 0 else (y, x)
        key = axis, tangent
        start, end = spans.get(key, (coord, coord))
        spans[key] = min(start, coord, anchor), max(end, coord, anchor)

    # Collinear mounts can share one beam, including mounts anchored to
    # opposite rails. This keeps a continuous rib along that row or column.
    ribs = []
    for (axis, tangent), (start, end) in spans.items():
        if axis == 0:
            ribs.append([start - half_rib, tangent - half_rib, end + half_rib, tangent + half_rib])
        else:
            ribs.append([tangent - half_rib, start - half_rib, tangent + half_rib, end + half_rib])

    return {
        "frame": sections,
        "ribs": [[max(seam, x0), max(seam, y0), min(hx, x1), min(hy, y1)] for x0, y0, x1, y1 in ribs],
    }


def draw_quadrant(thing, **kwargs):
    data = kwargs["data"]
    quadrant = kwargs["quadrant"]
    overhang = kwargs.get("overhang", True)
    overlap = kwargs.get("cut_overlap_mm", 0.1)
    hx = data["half_x_mm"]
    hy = data["half_y_mm"]
    depth = data["depth_mm"]
    seam = data["seam_gap_mm"] / 2
    sx, sy = QUADRANTS[quadrant]
    skeleton = data.get("skeleton")

    def outline(kind, centre, size, z, thickness, radius=None, direction=None):
        position = [*centre, z]
        if radius:
            pitch = oobb.gv("osp")
            trim = oobb.gv("osp_minus")
            oobb.append_full(thing, type=kind, shape="oobb_plate", width=(size[0] + trim) / pitch,
                             height=(size[1] + trim) / pitch, depth=thickness, r=radius, holes=False,
                             pos=position, zz="bottom", overhang=overhang)
            if direction is None:
                return
            # Fill the two rounded root corners. The exposed tip keeps
            # its radius, and the root joins its rail at full width.
            axis = 0 if direction[0] else 1
            position[axis] -= direction[axis] * (size[axis] - radius) / 2
            size = list(size)
            size[axis] = radius
        oobb.append_full(thing, type=kind, shape="oobb_cube", size=[*size, thickness],
                         pos=position, zz="bottom", overhang=overhang)

    sections = skeleton["quadrants"][quadrant] if skeleton else {"frame": [[seam, seam, hx, hy]], "ribs": []}
    for x0, y0, x1, y1 in sections["frame"]:
        oobb.append_full(thing, type="p", shape="oobb_cube", size=[x1 - x0, y1 - y0, depth],
                         pos=[sx * (x0 + x1) / 2, sy * (y0 + y1) / 2, 0],
                         zz="bottom", overhang=overhang)
    for x0, y0, x1, y1 in sections["ribs"]:
        size = [x1 - x0, y1 - y0]
        outline("p", [sx * (x0 + x1) / 2, sy * (y0 + y1) / 2], size, 0, depth,
                radius=min(skeleton["rib_width_mm"] / 2, min(size) / 2))
    for radius_name, centres in data["perimeter"].items():
        for x, y in centres:
            if sx * x > 0 and sy * y > 0:
                oobb.append_full(thing, type="n", shape="oobb_hole", radius_name=radius_name,
                                 depth=depth + 2 * overlap, pos=[x, y, -overlap], overhang=overhang)
    if skeleton:
        for pocket in skeleton["perimeter_nuts"]:
            x, y = pocket["centre"]
            if sx * x > 0 and sy * y > 0:
                oobb.append_full(thing, type="n", shape="oobb_nut", radius_name="m6", hole=False,
                                 pos=[x, y, -overlap], depth=skeleton["perimeter_nut_depth_mm"] + overlap,
                                 rot=[0, 0, pocket["rotation_deg"]], overhang=overhang)

    def nut_mount(x, y, pocket, height):
        oobb.append_full(thing, type="n", shape="oobb_hole", radius_name="m3",
                         pos=[x, y, -overlap], depth=height + 2 * overlap, overhang=overhang)
        oobb.append_full(thing, type="n", shape="oobb_nut", radius_name="m3", hole=False,
                         pos=[x, y, -overlap], depth=pocket + overlap, overhang=overhang)

    for mount in data["standoffs"]:
        x, y = mount["x_mm"], mount["y_mm"]
        if sx * x > 0 and sy * y > 0:
            nut_mount(x, y, data["standoff_nut_depth_mm"], depth)
            if "triangle_centre" in mount:
                # The triangle points towards its standoff on the board face.
                oobb.append_full(thing, type="negative", shape="polyg", sides=3, r=data["marker_radius_mm"],
                                 height=data["marker_depth_mm"] + overlap,
                                 pos=[*mount["triangle_centre"], depth - data["marker_depth_mm"]],
                                 rot=[0, 0, 180 if x < 0 else 0], overhang=overhang)

    lip_z = data["lip_z_mm"]
    shelf_z = data["shelf_z_mm"]
    head_z = data["head_z_mm"]
    for joint in data["joints"]:
        x, y = joint["centre"]
        if quadrant == joint["upper"]:
            outline("p", joint["tongue_centre"], joint["tongue_size"], lip_z, depth - lip_z,
                    joint.get("tongue_radius_mm"), joint.get("direction"))
            oobb.append_full(thing, type="n", shape="oobb_screw_countersunk", radius_name="m3",
                             depth=head_z - lip_z + overlap, pos=[x, y, head_z],
                             clearance="top", include_nut=False, overhang=overhang)
        elif quadrant == joint["lower"]:
            if skeleton:
                outline("p", joint["receiver_centre"], joint["receiver_size"], 0, shelf_z,
                        joint["tongue_radius_mm"], joint["direction"])
            outline("n", joint.get("recess_centre", joint["centre"]), joint["recess_size"], shelf_z,
                    depth - shelf_z + overlap, joint.get("recess_radius_mm"), joint.get("direction"))
            nut_mount(x, y, data["joint_nut_depth_mm"], shelf_z)


def draw(thing, **kwargs):
    piece = kwargs.get("piece", "print_set")
    pos = kwargs.get("pos", [0, 0, 0])
    data = layout(**kwargs)
    if piece not in ("print_set", "assembled", *QUADRANTS):
        raise ValueError(f"Unknown motherboard plate view or quadrant: {piece}")
    for quadrant, (sx, sy) in QUADRANTS.items():
        if piece in QUADRANTS and piece != quadrant:
            continue
        local = oobb.get_default_thing(type=quadrant)
        draw_quadrant(local, data=data, quadrant=quadrant, **kwargs)
        top_tabs = sx != sy
        if piece == "assembled":
            rotation = [0, 0, 0]
            translation = list(pos)
        else:
            hx = data["half_x_mm"]
            hy = data["half_y_mm"]
            reach = data["tongue_reach_mm"]
            inner_edge = -reach if top_tabs else data["seam_gap_mm"] / 2
            centre_x = sx * (hx + inner_edge) / 2
            centre_y = sy * (hy + inner_edge) / 2
            flip = -1 if top_tabs else 1
            rotation = [180, 0, 0] if top_tabs else [0, 0, 0]
            translation = [pos[0] - centre_x, pos[1] - flip * centre_y, pos[2] + (data["depth_mm"] if top_tabs else 0)]
            if piece == "print_set":
                translation[0] += sx * (hx + reach + data["print_gap_mm"]) / 2
                translation[1] += sy * (hy + reach + data["print_gap_mm"]) / 2
        thing["components"].append({
            "type": "rotation", "typetype": "p", "pos": translation,
            "rot": rotation, "objects": local["components"],
        })
