"""NZXT corner mounting on the version-five captive-nut base/face design.

Reference: C:/gh/oomlout_oobb_part_plate_captive_nut_version_5/
plate_layout.py and working_scad.draw_plate. Local recipe keeps regeneration
independent of later edits to that sibling checkout. All dimensions are mm.
"""
import copy
import math


def layout(**kwargs):
    width = kwargs.get("width", 3)
    height = kwargs.get("height", 3)
    radius_name = kwargs.get("radius_name", "m6")
    grid_pitch_mm = kwargs.get("grid_pitch_mm", 6.0)
    face_depth_mm = kwargs.get("face_depth_mm", 3.0)
    minimum_wall_mm = kwargs.get("minimum_wall_mm", 1.0)
    head_radius_mm = kwargs.get("head_radius_mm", 4.7)
    shaft_radius_mm = kwargs.get("shaft_radius_mm", 2.25)
    joining = kwargs.get("joining", False)
    joining_pitch_mm = kwargs.get("joining_pitch_mm", 60.0)
    nut_envelope_mm = kwargs.get("nut_envelope_mm", 5.92 if radius_name == "m6" else 3.70)
    if any(type(value) is not int or value < 2 for value in (width, height)):
        raise ValueError("Four separate M4 corner countersinks require width and height of at least 2 OOBB units")
    if radius_name not in ("m3", "m6"):
        raise ValueError("Captive nut size must be m3 or m6")
    if not math.isfinite(grid_pitch_mm) or grid_pitch_mm <= 0:
        raise ValueError("Grid pitch must be positive and finite")
    if face_depth_mm < 3:
        raise ValueError("Retain at least 3 mm cover above the captive nuts")
    assembly_depth = (12.0 if radius_name == "m6" else 9.0) + face_depth_mm - 3.0
    base_depth = assembly_depth - face_depth_mm
    sx, sy = (width - 1) * 15, (height - 1) * 15
    nx = math.floor(sx / grid_pitch_mm + 1e-9)
    ny = math.floor(sy / grid_pitch_mm + 1e-9)
    mount_x, mount_y = nx * grid_pitch_mm / 2, ny * grid_pitch_mm / 2
    if min(nx, ny) < 1 or min(mount_x, mount_y) < head_radius_mm + minimum_wall_mm / 2:
        raise ValueError("Plate is too small for four separate M4 countersunk heads on this pitch")
    mounts = []
    removed_corners = []
    for sign_x in (-1, 1):
        for sign_y in (-1, 1):
            mounts.append([sign_x * mount_x, sign_y * mount_y])
            removed_corners.append([sign_x * sx / 2, sign_y * sy / 2])
    pitch = 15.0 if radius_name == "m6" else 7.5
    nuts = []
    omitted = []
    for column in range(round(sx / pitch) + 1):
        for row in range(round(sy / pitch) + 1):
            point = [-sx / 2 + column * pitch, -sy / 2 + row * pitch]
            if point in removed_corners:
                continue
            # The M4 shaft passes through the nut pocket's Z band. Snapping
            # inward can approach an adjacent half-grid M3 pocket; preserve a
            # real wall rather than silently breaking into that pocket.
            if any(math.dist(point, mount) < shaft_radius_mm + nut_envelope_mm + minimum_wall_mm
                   for mount in mounts):
                omitted.append(point)
            else:
                nuts.append(point)
    fasteners = []
    if joining:
        # M6 plates use the interstitial half-grid, retaining their working
        # nuts. M3 plates use selected nut locations for the joining screws.
        xs = [value + pitch / 2 for value in sorted({p[0] for p in nuts})[:-1]] if radius_name == "m6" else sorted({p[0] for p in nuts})
        ys = [value + pitch / 2 for value in sorted({p[1] for p in nuts})[:-1]] if radius_name == "m6" else sorted({p[1] for p in nuts})
        selected_y = [ys[0], ys[-1]] if len(ys) > 1 else ys
        xs = [x for x in xs if all(math.dist([x, y], mount) >= head_radius_mm + 3.6 + minimum_wall_mm
                                  for y in selected_y for mount in mounts)]
        if len(xs) > 1:
            divisions = max(1, math.ceil((xs[-1] - xs[0]) / joining_pitch_mm))
            indices = [round(i * (len(xs) - 1) / divisions) for i in range(divisions + 1)]
            selected_x = [xs[i] for i in sorted(set(indices))]
        else:
            selected_x = xs
        for x in selected_x:
            for y in selected_y:
                point = [x, y]
                if all(math.dist(point, mount) >= head_radius_mm + 3.6 + minimum_wall_mm for mount in mounts):
                    fasteners.append(point)
        if not fasteners:
            raise ValueError("No clear joining-screw positions; increase the plate size")
        nuts = [p for p in nuts if p not in fasteners]
    return {
        "width": width,
        "height": height,
        "width_mm": width * 15 - 1,
        "height_mm": height * 15 - 1,
        "radius_name": radius_name,
        "grid_pitch_mm": grid_pitch_mm,
        "nut_pitch_mm": pitch,
        "assembly_depth": assembly_depth,
        "base_depth": base_depth,
        "face_depth": face_depth_mm,
        "mount_span_x_mm": nx * grid_pitch_mm,
        "mount_span_y_mm": ny * grid_pitch_mm,
        "mounts": mounts,
        "removed_corner_nuts": removed_corners,
        "omitted_interfering_nuts": omitted,
        "nuts": nuts,
        "fasteners": fasteners,
        "joining": joining,
    }


def draw(thing, api, **kwargs):
    piece = kwargs.get("piece", "assembled")
    pos = list(kwargs.get("pos", [0, 0, 0]))
    print_gap_mm = kwargs.get("print_gap_mm", 10.0)
    overhang = kwargs.get("overhang", True)
    data = layout(**kwargs)
    if piece == "pair":
        for child in ("base", "face"):
            settings = copy.deepcopy(kwargs)
            settings["piece"] = child
            settings["pos"] = list(pos)
            if child == "face":
                settings["pos"][1] += data["height_mm"] + print_gap_mm
            draw(thing, api, **settings)
        return thing
    if piece not in ("assembled", "base", "face"):
        raise ValueError("piece must be assembled, pair, base or face")

    def add(**settings):
        settings["overhang"] = overhang
        local = settings.pop("pos", [0, 0, 0])
        settings["pos"] = [a + b for a, b in zip(pos, local)]
        api.append_full(thing, **settings)

    # Preserve the source's 3 mm face, R5 plan corners and 1.5 mm top rim.
    if piece != "face":
        add(type="p", shape="oobb_plate", width=data["width"], height=data["height"],
            depth=data["base_depth"], holes=False, r=5)
    if piece != "base":
        add(type="p", shape="oobb_rounded_rectangle_rounded",
            size=[data["width_mm"], data["height_mm"], data["face_depth"]],
            radius=5, radius_top=1.5, radius_bottom=0,
            pos=[0, 0, data["base_depth"] if piece == "assembled" else 0])
    depth = data["assembly_depth"] if piece == "assembled" else data[f"{piece}_depth"]
    for x, y in data["nuts"]:
        add(type="n", shape="oobb_hole", pos=[x, y, -0.1],
            radius_name=data["radius_name"], depth=depth + 0.2)
        if piece != "face":
            for mode in ("true", "laser", "3dpr"):
                add(type="n", shape="oobb_nut", pos=[x, y, data["base_depth"]],
                    radius_name=data["radius_name"], depth=api.gv("nut_depth_" + data["radius_name"], mode),
                    zz="top", mode=mode)
    for x, y in data["mounts"]:
        if piece == "base":
            add(type="n", shape="oobb_hole", pos=[x, y, -0.1], radius_name="m4", depth=depth + 0.2)
        else:
            add(type="n", shape="oobb_screw_countersunk", pos=[x, y, depth],
                radius_name="m4", depth=depth + 0.2, zz="top", hole=True, nut_include=False)
    for x, y in data["fasteners"]:
        if piece == "base":
            add(type="n", shape="oobb_hole", pos=[x, y, -0.1], radius_name="m3", depth=depth + 0.2)
        else:
            add(type="n", shape="oobb_screw_countersunk", pos=[x, y, depth], radius_name="m3",
                depth=depth + 0.2, zz="top", hole=True, nut_include=False)
        if piece != "face":
            for mode in ("true", "laser", "3dpr"):
                add(type="n", shape="oobb_nut", pos=[x, y, 0], radius_name="m3",
                    depth=api.gv("nut_depth_m3", mode), zz="bottom", mode=mode)
    return thing
