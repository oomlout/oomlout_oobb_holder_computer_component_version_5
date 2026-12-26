"""OOBB plates with unobstructed fan openings and accessible mounting grids."""
import math

import oobb


def layout(**kwargs):
    fan = kwargs["fan"]
    width = kwargs.get("width", 5)
    height = kwargs.get("height", width)
    variant = kwargs.get("variant", "compact")
    m6_head_clearance = kwargs.get("m6_head_clearance_mm", 6.5)
    fan_screw_hole_diameter = kwargs.get("fan_screw_hole_diameter_mm", 5.5)
    min_web = kwargs.get("min_web_mm", 1.6)
    frame_clearance = kwargs.get("frame_clearance_mm", 0.3)
    pitch = oobb.gv("osp")
    pitch_x = (width - 1) * pitch / 2
    pitch_y = (height - 1) * pitch / 2
    half_fan = fan["size_mm"] / 2
    half_mount = fan["hole_pitch_mm"] / 2
    opening_radius = fan["opening_diameter_mm"] / 2
    mount_radius = fan_screw_hole_diameter / 2
    mount_centres = [(x, y) for x in (-half_mount, half_mount) for y in (-half_mount, half_mount)]
    m6_radius = oobb.gv("hole_radius_m6", "3dpr")
    m3_radius = oobb.gv("hole_radius_m3", "3dpr")
    full_perimeter = variant == "full_perimeter"
    if variant not in ("compact", "full_perimeter"):
        raise ValueError(f"Unknown fan plate variant: {variant}")
    if math.hypot(half_mount, half_mount) - opening_radius - mount_radius < min_web:
        raise ValueError("The fan opening leaves too little material at the fan screw holes")

    def fits(x, y, radius, frame_keepout):
        distance_to_fan = math.hypot(max(abs(x) - half_fan, 0), max(abs(y) - half_fan, 0))
        return (distance_to_fan >= frame_keepout
                and math.hypot(x, y) >= opening_radius + radius + min_web
                and all(math.hypot(x - mx, y - my) >= mount_radius + radius + min_web
                        for mx, my in mount_centres))

    m6_centres = []
    for row in range(height):
        for column in range(width):
            x = column * pitch - pitch_x
            y = row * pitch - pitch_y
            corner = column in (0, width - 1) and row in (0, height - 1)
            perimeter = column in (0, width - 1) or row in (0, height - 1)
            required = corner or (full_perimeter and perimeter)
            keepout = m6_head_clearance if required or full_perimeter else m6_radius + frame_clearance
            if fits(x, y, m6_radius, keepout):
                m6_centres.append((x, y))
            elif required:
                raise ValueError(f"Fan footprint obscures required M6 location {(x, y)}")

    m3_centres = []
    for row in range(2 * height - 1):
        for column in range(2 * width - 1):
            x = column * pitch / 2 - pitch_x
            y = row * pitch / 2 - pitch_y
            if (fits(x, y, m3_radius, m3_radius + frame_clearance)
                    and all(math.hypot(x - hx, y - hy) >= m3_radius + m6_radius + min_web
                            for hx, hy in m6_centres)):
                m3_centres.append((x, y))
    return {
        "opening_radius": opening_radius,
        "mount_radius": mount_radius,
        "mount_centres": mount_centres,
        "m6_centres": m6_centres,
        "m3_centres": m3_centres,
    }


def draw(thing, **kwargs):
    width = kwargs.get("width", 5)
    height = kwargs.get("height", width)
    depth = kwargs.get("depth", 3.0)
    pos = kwargs.get("pos", [0, 0, 0])
    overhang = kwargs.get("overhang", True)
    cut_overlap = kwargs.get("cut_overlap_mm", 0.1)
    adapter_print_gap = kwargs.get("adapter_print_gap_mm", 5.0)
    geometry = layout(**kwargs)
    cut_depth = depth + 2 * cut_overlap
    cut_z = pos[2] - cut_overlap
    oobb.append_full(thing, type="p", shape="oobb_plate", width=width, height=height,
                     depth=depth, holes=False, pos=list(pos), overhang=overhang)
    oobb.append_full(thing, type="n", shape="oobb_hole", radius=geometry["opening_radius"],
                     depth=cut_depth, pos=[pos[0], pos[1], cut_z], overhang=overhang)
    for x, y in geometry["mount_centres"]:
        oobb.append_full(thing, type="n", shape="oobb_hole", radius=geometry["mount_radius"],
                         depth=cut_depth, pos=[pos[0] + x, pos[1] + y, cut_z], overhang=overhang)
    for size in ("m6", "m3"):
        for x, y in geometry[f"{size}_centres"]:
            oobb.append_full(thing, type="n", shape="oobb_hole", radius_name=size,
                             depth=cut_depth, pos=[pos[0] + x, pos[1] + y, cut_z], overhang=overhang)

    # Keep the original plate centred and place the three adapter rows beyond
    # its edge. Isolate their cuts and include the group only in the print file.
    if not math.isfinite(adapter_print_gap) or adapter_print_gap <= 0:
        raise ValueError("The plate and adapters need a positive print gap")
    adapters = oobb.get_default_thing(type="fan_mounting_adapters")
    adapter_rows_length = draw_mounting_adapters(adapters, **kwargs)
    plate_length = height * oobb.gv("osp") - oobb.gv("osp_minus")
    kit_y = pos[1] + (plate_length + adapter_rows_length) / 2 + adapter_print_gap
    thing["components"].append({
        "type": "rotation",
        "typetype": "p",
        "pos": [pos[0], kit_y, pos[2]],
        "rot": [0, 0, 0],
        "inclusion": "3dpr",
        "objects": adapters["components"],
    })


def draw_mounting_adapters(thing, **kwargs):
    fan = kwargs["fan"]
    plate_depth = kwargs.get("depth", 3.0)
    fan_screw_hole_diameter = kwargs.get("fan_screw_hole_diameter_mm", 5.5)
    cap_diameter = kwargs.get("adapter_cap_diameter_mm", 8.8)
    front_cap_depth = kwargs.get("front_cap_depth_mm", 3.2)
    socket_cap_diameter = kwargs.get("socket_cap_diameter_mm", 8.0)
    socket_cap_depth = kwargs.get("socket_cap_depth_mm", 1.5)
    rear_cap_depth = kwargs.get("rear_cap_depth_mm", 4.8)
    front_pilot_clearance = kwargs.get("front_pilot_clearance_mm", 0.35)
    front_pilot_end_gap = kwargs.get("front_pilot_end_gap_mm", 0.3)
    rear_pilot_clearance = kwargs.get("rear_pilot_clearance_mm", 0.25)
    rear_pilot_depth = kwargs.get("rear_pilot_depth_mm", 1.2)
    rear_shaft_diameter = kwargs.get("rear_shaft_diameter_mm", 3.2)
    nut_pocket_depth = kwargs.get("nut_pocket_depth_mm", oobb.gv("nut_depth_m3", "3dpr"))
    print_spacing = kwargs.get("adapter_print_spacing_mm", 12.0)
    cut_overlap = kwargs.get("cut_overlap_mm", 0.1)
    overhang = kwargs.get("overhang", True)
    front_pilot_radius = (fan_screw_hole_diameter - front_pilot_clearance) / 2
    front_pilot_depth = plate_depth - front_pilot_end_gap
    rear_pilot_radius = (fan["hole_diameter_mm"] - rear_pilot_clearance) / 2
    cap_radius = cap_diameter / 2
    if (front_pilot_depth <= 0 or front_pilot_radius <= oobb.gv("hole_radius_m3", "3dpr")
            or rear_pilot_radius <= rear_shaft_diameter / 2 or rear_cap_depth <= nut_pocket_depth
            or cap_radius <= max(oobb.gv("nut_radius_m3", "3dpr"),
                                 oobb.gv("screw_countersunk_radius_m3", "3dpr"))
            or socket_cap_diameter <= fan_screw_hole_diameter or socket_cap_depth <= cut_overlap
            or print_spacing <= max(cap_diameter, socket_cap_diameter)):
        raise ValueError("Fan mounting adapters need space around the screw and nut")

    front_y = -print_spacing
    socket_y = 0
    rear_y = print_spacing
    for index in range(4):
        x = (index - 1.5) * print_spacing
        # Both front inserts print face down and locate in the same plate hole.
        for y, radius, thickness in ((front_y, cap_radius, front_cap_depth),
                                     (socket_y, socket_cap_diameter / 2, socket_cap_depth)):
            oobb.append_full(thing, type="p", shape="oobb_cylinder", radius=radius,
                             depth=thickness, pos=[x, y, 0], zz="bottom", overhang=overhang)
            oobb.append_full(thing, type="p", shape="oobb_cylinder", radius=front_pilot_radius,
                             depth=front_pilot_depth + cut_overlap,
                             pos=[x, y, thickness - cut_overlap], zz="bottom", overhang=overhang)
        oobb.append_full(thing, type="n", shape="oobb_screw_countersunk", radius_name="m3",
                         depth=front_cap_depth + front_pilot_depth + cut_overlap,
                         pos=[x, front_y, 0], rot=[180, 0, 0], include_nut=False, overhang=overhang)
        # The socket head bears directly on the flat flange.
        oobb.append_full(thing, type="n", shape="oobb_hole", radius_name="m3",
                         depth=socket_cap_depth + front_pilot_depth + 2 * cut_overlap,
                         pos=[x, socket_y, -cut_overlap], overhang=overhang)

        # At the rear of the fan the small pilot locates the nut carrier.
        # Load the nut from the flat face after printing, opposite the pilot.
        oobb.append_full(thing, type="p", shape="oobb_cylinder", radius=cap_radius,
                         depth=rear_cap_depth, pos=[x, rear_y, 0], zz="bottom", overhang=overhang)
        oobb.append_full(thing, type="p", shape="oobb_cylinder", radius=rear_pilot_radius,
                         depth=rear_pilot_depth + cut_overlap,
                         pos=[x, rear_y, rear_cap_depth - cut_overlap], zz="bottom", overhang=overhang)
        oobb.append_full(thing, type="n", shape="oobb_nut", radius_name="m3", hole=False,
                         depth=nut_pocket_depth + cut_overlap, pos=[x, rear_y, -cut_overlap],
                         overhang=overhang)
        oobb.append_full(thing, type="n", shape="oobb_hole", radius=rear_shaft_diameter / 2,
                         depth=rear_cap_depth + rear_pilot_depth + 2 * cut_overlap,
                         pos=[x, rear_y, -cut_overlap], overhang=overhang)
    return 2 * print_spacing + cap_diameter
