"""Two telescoping, screw-adjusted GPU supports with OOBB end plates."""
import copy
import math


def layout(**kwargs):
    screw_length_mm = kwargs.get("screw_length_mm", 25)
    piece = kwargs.get("piece", "inner")
    inner_bore_mm = kwargs.get("inner_bore_mm", 14.0)
    inner_wall_mm = kwargs.get("inner_wall_mm", 3.0)
    outer_wall_mm = kwargs.get("outer_wall_mm", 3.0)
    sliding_clearance_mm = kwargs.get("sliding_clearance_mm", 0.4)
    plate_depth_mm = kwargs.get("plate_depth_mm", 3.0)
    floor_depth_mm = kwargs.get("floor_depth_mm", 3.0)
    bolt_socket_flats_mm = kwargs.get("bolt_socket_flats_mm", 10.25)
    bolt_socket_depth_mm = kwargs.get("bolt_socket_depth_mm", 4.0)
    bolt_head_min_height_mm = kwargs.get("bolt_head_min_height_mm", 3.85)
    bolt_head_max_height_mm = kwargs.get("bolt_head_max_height_mm", 4.15)
    minimum_engagement_mm = kwargs.get("minimum_engagement_mm", 6.0)
    minimum_sleeve_overlap_mm = kwargs.get("minimum_sleeve_overlap_mm", 14.0)
    end_gap_mm = kwargs.get("end_gap_mm", 0.2)
    nut_depth_mm = kwargs.get("nut_depth_mm", 5.5)
    nut_roof_mm = kwargs.get("nut_roof_mm", 3.0)
    stem_length_mm = kwargs.get("stem_length_mm", {25: 49.0, 50: 67.0, 100: 110.0}.get(screw_length_mm))
    if piece not in ("inner", "outer") or stem_length_mm is None:
        raise ValueError("Expected inner/outer piece and a 25, 50 or 100 mm screw (or explicit stem length)")
    if min(inner_bore_mm, inner_wall_mm, outer_wall_mm, plate_depth_mm, floor_depth_mm,
           sliding_clearance_mm, nut_roof_mm) <= 0:
        raise ValueError("Tube walls, bore, plate and sliding clearance must be positive")
    inner_od = inner_bore_mm + 2 * inner_wall_mm
    sleeve_bore = inner_od + sliding_clearance_mm
    sleeve_od = sleeve_bore + 2 * outer_wall_mm
    part_height = stem_length_mm + plate_depth_mm
    sleeve_floor_z = floor_depth_mm + bolt_socket_depth_mm
    if not 0 < bolt_head_min_height_mm <= bolt_head_max_height_mm or bolt_socket_depth_mm <= 0:
        raise ValueError("Bolt head heights and socket depth must be positive and ordered")
    if not 10 <= bolt_socket_flats_mm < min(10 / math.cos(math.pi / 6), sleeve_bore * math.cos(math.pi / 6)):
        raise ValueError("Socket must admit the M6 hex head through the bore and stop it turning")
    # Use the tallest head for retraction clearance and the shortest head for
    # thread reach. Keep enough cylinder overlap even with the longest bolt.
    minimum_extension = max(sleeve_floor_z, floor_depth_mm + bolt_head_max_height_mm) + end_gap_mm
    thread_limit = floor_depth_mm + bolt_head_min_height_mm + screw_length_mm - minimum_engagement_mm
    maximum_extension = min(thread_limit, part_height - minimum_sleeve_overlap_mm)
    if maximum_extension <= minimum_extension:
        raise ValueError("Length leaves insufficient telescoping overlap or adjustment travel")
    if floor_depth_mm + bolt_head_max_height_mm + screw_length_mm > minimum_extension + stem_length_mm - 1:
        raise ValueError("Adjustment screw could protrude into the GPU contact area")
    m6_locations = []
    m3_locations = []
    tube_radius = (inner_od if piece == "inner" else sleeve_od) / 2
    for x in (-15.0, 0.0, 15.0):
        for y in (-15.0, 0.0, 15.0):
            if (abs(x) == 15 or abs(y) == 15) and math.hypot(x, y) >= tube_radius + 3.25 + 0.8:
                m6_locations.append([x, y])
    for x in (-15.0, -7.5, 0.0, 7.5, 15.0):
        for y in (-15.0, -7.5, 0.0, 7.5, 15.0):
            if (abs(x) == 15 or abs(y) == 15) and [x, y] not in m6_locations:
                if math.hypot(x, y) >= tube_radius + 1.65 + 0.8:
                    m3_locations.append([x, y])
    return {
        "piece": piece,
        "screw_length_mm": screw_length_mm,
        "screw_thread": "M6 x 1",
        "inner_bore_mm": inner_bore_mm,
        "inner_od_mm": inner_od,
        "sleeve_bore_mm": sleeve_bore,
        "sleeve_od_mm": sleeve_od,
        "outer_wall_mm": outer_wall_mm,
        "sliding_clearance_mm": sliding_clearance_mm,
        "stem_length_mm": stem_length_mm,
        "part_height_mm": part_height,
        "plate_depth_mm": plate_depth_mm,
        "floor_depth_mm": floor_depth_mm,
        "sleeve_floor_mm": sleeve_floor_z,
        "bolt_socket_flats_mm": bolt_socket_flats_mm,
        "bolt_socket_depth_mm": bolt_socket_depth_mm,
        "bolt_head_min_height_mm": bolt_head_min_height_mm,
        "bolt_head_max_height_mm": bolt_head_max_height_mm,
        "nut_depth_mm": nut_depth_mm,
        "nut_roof_mm": nut_roof_mm,
        "minimum_engagement_mm": minimum_engagement_mm,
        "minimum_overlap_mm": part_height - maximum_extension,
        "minimum_height_mm": part_height + minimum_extension,
        "maximum_height_mm": part_height + maximum_extension,
        "minimum_extension_mm": minimum_extension,
        "maximum_extension_mm": maximum_extension,
        "m6_locations": m6_locations,
        "m3_locations": m3_locations,
    }


def draw(thing, api, **kwargs):
    pos = list(kwargs.get("pos", [0, 0, 0]))
    overhang = kwargs.get("overhang", True)
    piece = kwargs.get("piece", "inner")
    print_gap_mm = kwargs.get("print_gap_mm", 10.0)
    if piece == "pair":
        if not math.isfinite(print_gap_mm) or print_gap_mm <= 0:
            raise ValueError("Print gap must leave the two pieces separate")
        plate_width = 3 * api.gv("osp") - api.gv("osp_minus")
        outer_pos = [pos[0] + plate_width + print_gap_mm, pos[1], pos[2]]
        draw(thing, api, **dict(kwargs, piece="inner", pos=pos))
        draw(thing, api, **dict(kwargs, piece="outer", pos=outer_pos))
        return thing

    data = layout(**kwargs)
    initial_components = len(thing["components"])

    def add(**settings):
        settings.setdefault("overhang", overhang)
        at = settings.pop("pos", [0, 0, 0])
        settings["pos"] = [a + b for a, b in zip(pos, at)]
        api.append_full(thing, **settings)

    tube_diameter = data["inner_od_mm"] if data["piece"] == "inner" else data["sleeve_od_mm"]
    add(type="p", shape="oobb_cylinder", radius=tube_diameter / 2,
        depth=data["stem_length_mm"] + 0.1, pos=[0, 0, 0], zz="bottom")
    add(type="p", shape="oobb_plate", width=3, height=3,
        depth=data["plate_depth_mm"], pos=[0, 0, data["stem_length_mm"]], holes=False)
    if data["piece"] == "outer":
        # Keep a closed seat beneath the internal hex socket. The socket
        # opens into the sleeve bore so the bolt drops in head first.
        add(type="n", shape="oobb_hole", radius=data["sleeve_bore_mm"] / 2,
            depth=data["part_height_mm"], pos=[0, 0, data["sleeve_floor_mm"]])
        add(type="n", shape="polyg", sides=6,
            r=data["bolt_socket_flats_mm"] / math.sqrt(3),
            height=data["bolt_socket_depth_mm"] + 0.1, pos=[0, 0, data["floor_depth_mm"]])
        if overhang:
            # The print is flipped onto its plate, so the socket floor
            # bridges last. Cut the standard M6 steps between its ledges.
            add(type="n", shape="oobb_overhang", radius_name="m6", zz="top",
                pos=[0, 0, data["floor_depth_mm"]], overhang=True)
    else:
        bore_start = data["nut_depth_mm"] + data["nut_roof_mm"]
        add(type="n", shape="oobb_hole", radius=data["inner_bore_mm"] / 2,
            depth=data["part_height_mm"], pos=[0, 0, bore_start])
        add(type="n", shape="oobb_hole", radius_name="m6", depth=bore_start + .2, pos=[0, 0, -.1])
        for mode in ("true", "laser", "3dpr"):
            # Load from the open lower end. The roof transfers compression
            # from the support to a steel nut rather than printed threads.
            add(type="n", shape="oobb_nut", radius_name="m6", depth=data["nut_depth_mm"] + .1,
                pos=[0, 0, -.1], zz="bottom", overhang=True, mode=mode)
    for radius_name, locations in (("m6", data["m6_locations"]), ("m3", data["m3_locations"])):
        if locations:
            grid_locations = []
            for x, y in locations:
                grid_locations.append([x / 15 + 2, y / 15 + 2])
            add(type="n", shape="oobb_holes", width=3, height=3, holes="single", loc=grid_locations,
                radius_name=radius_name, depth=data["plate_depth_mm"] + .2,
                pos=[0, 0, data["stem_length_mm"] - .1])
    # Nominal CAD has the plate on top. Flip only the print file onto its
    # plate; every printable piece remains one independent solid.
    objects = copy.deepcopy(thing["components"][initial_components:])
    del thing["components"][initial_components:]
    for mode in ("true", "laser", "3dpr"):
        thing["components"].append({
            "type": "rotation",
            "typetype": "p",
            "rot": [180, 0, 0] if mode == "3dpr" else [0, 0, 0],
            "pos": [0, 0, data["part_height_mm"] + 2 * pos[2]] if mode == "3dpr" else [0, 0, 0],
            "inclusion": mode,
            "objects": copy.deepcopy(objects),
        })
    return thing
