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
    bolt_socket_diameter_mm = kwargs.get("bolt_socket_diameter_mm", 20.0)
    bolt_socket_depth_mm = kwargs.get("bolt_socket_depth_mm", 4.35)
    bridge_layer_mm = kwargs.get("bridge_layer_mm", 0.3)
    bolt_head_min_height_mm = kwargs.get("bolt_head_min_height_mm", 3.85)
    bolt_head_max_height_mm = kwargs.get("bolt_head_max_height_mm", 4.15)
    cap_web_mm = kwargs.get("cap_web_mm", 2.2)
    retaining_nut_depth_mm = kwargs.get("retaining_nut_depth_mm", 5.2)
    minimum_engagement_mm = kwargs.get("minimum_engagement_mm", 6.0)
    minimum_sleeve_overlap_mm = kwargs.get("minimum_sleeve_overlap_mm", 14.0)
    end_gap_mm = kwargs.get("end_gap_mm", 0.2)
    nut_depth_mm = kwargs.get("nut_depth_mm", 5.5)
    nut_roof_mm = kwargs.get("nut_roof_mm", 3.0)
    stem_length_mm = kwargs.get("stem_length_mm", {25: 49.0, 50: 67.0, 100: 110.0}.get(screw_length_mm))
    if piece not in ("inner", "outer") or stem_length_mm is None:
        raise ValueError("Expected inner/outer piece and a 25, 50 or 100 mm screw (or explicit stem length)")
    if min(inner_bore_mm, inner_wall_mm, outer_wall_mm, plate_depth_mm,
           sliding_clearance_mm, nut_roof_mm, cap_web_mm, retaining_nut_depth_mm) <= 0:
        raise ValueError("Tube walls, bore, plate and sliding clearance must be positive")
    inner_od = inner_bore_mm + 2 * inner_wall_mm
    sleeve_bore = inner_od + sliding_clearance_mm
    sleeve_od = sleeve_bore + 2 * outer_wall_mm
    part_height = stem_length_mm + plate_depth_mm
    bolt_seat_mm = bolt_socket_depth_mm
    retaining_nut_z = bolt_seat_mm + cap_web_mm
    sleeve_floor_z = retaining_nut_z + retaining_nut_depth_mm
    if not 0 < bolt_head_min_height_mm <= bolt_head_max_height_mm <= bolt_socket_depth_mm:
        raise ValueError("The underside socket must fully recess the M6 bolt head")
    if not 10 / math.cos(math.pi / 6) < bolt_socket_diameter_mm <= sleeve_od - 2 * outer_wall_mm:
        raise ValueError("The bolt recess needs clearance for the head and enough sleeve wall")
    if not 0 < 2 * bridge_layer_mm < cap_web_mm:
        raise ValueError("The bridge steps must fit inside the cap web")
    # The bolt is retained through the cap. Only the thread above the nut
    # pocket can enter the inner slider. Keep the same overlap at extension.
    minimum_extension = sleeve_floor_z + end_gap_mm
    thread_limit = bolt_seat_mm + screw_length_mm - minimum_engagement_mm
    maximum_extension = min(thread_limit, part_height - minimum_sleeve_overlap_mm)
    if maximum_extension <= minimum_extension:
        raise ValueError("Length leaves insufficient telescoping overlap or adjustment travel")
    if bolt_seat_mm + screw_length_mm > minimum_extension + stem_length_mm - 1:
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
        "bolt_seat_mm": bolt_seat_mm,
        "retaining_nut_z_mm": retaining_nut_z,
        "retaining_nut_depth_mm": retaining_nut_depth_mm,
        "cap_web_mm": cap_web_mm,
        "sleeve_floor_mm": sleeve_floor_z,
        "bolt_socket_diameter_mm": bolt_socket_diameter_mm,
        "bolt_socket_depth_mm": bolt_socket_depth_mm,
        "bridge_layer_mm": bridge_layer_mm,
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
    outer = data["piece"] == "outer"
    plate_z = 0 if outer else data["stem_length_mm"]
    tube_depth = data["part_height_mm"] if outer else data["stem_length_mm"] + 0.1
    add(type="p", shape="oobb_cylinder", radius=tube_diameter / 2,
        depth=tube_depth, pos=[0, 0, 0], zz="bottom")
    add(type="p", shape="oobb_plate", width=3, height=3,
        depth=data["plate_depth_mm"], pos=[0, 0, plate_z], holes=False)
    if outer:
        seat_z = data["bolt_seat_mm"]
        socket_diameter = data["bolt_socket_diameter_mm"]
        add(type="n", shape="oobb_hole", radius=socket_diameter / 2, depth=seat_z + .1,
            pos=[0, 0, -.1])
        add(type="n", shape="oobb_hole", radius_name="m6",
            depth=data["sleeve_floor_mm"] - seat_z + .2, pos=[0, 0, seat_z - .1])
        add(type="n", shape="oobb_nut", radius_name="m6", hole=False,
            depth=data["retaining_nut_depth_mm"] + .1, pos=[0, 0, data["retaining_nut_z_mm"]],
            zz="bottom", overhang=overhang)
        add(type="n", shape="oobb_hole", radius=data["sleeve_bore_mm"] / 2,
            depth=data["part_height_mm"], pos=[0, 0, data["sleeve_floor_mm"]])
        if overhang:
            # The shared M6 bridge spans its nut pocket. Scale this pair of
            # steps to the larger head recess before closing to the shaft.
            layer = data["bridge_layer_mm"]
            shaft_width = 2 * api.gv("hole_radius_m6", "3dpr") + .2
            add(type="n", shape="oobb_cube", size=[shaft_width, socket_diameter, layer + .02],
                pos=[0, 0, seat_z - .01], zz="bottom", inclusion="3dpr")
            add(type="n", shape="oobb_cube", size=[shaft_width, shaft_width, layer + .02],
                pos=[0, 0, seat_z + layer - .01], zz="bottom", inclusion="3dpr")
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
                pos=[0, 0, plate_z - .1])
    # The sleeve is already plate-down. Flip the inner piece for printing.
    objects = copy.deepcopy(thing["components"][initial_components:])
    del thing["components"][initial_components:]
    for mode in ("true", "laser", "3dpr"):
        flip = mode == "3dpr" and not outer
        thing["components"].append({
            "type": "rotation",
            "typetype": "p",
            "rot": [180, 0, 0] if flip else [0, 0, 0],
            "pos": [0, 0, data["part_height_mm"] + 2 * pos[2]] if flip else [0, 0, 0],
            "inclusion": mode,
            "objects": copy.deepcopy(objects),
        })
    return thing
