"""A bolt-on rear bracket for full-height MicroATX expansion cards."""
import oobb


def layout(**kwargs):
    board = kwargs["board"]
    frame_width = kwargs.get("frame_width", 18)
    frame_height = kwargs.get("frame_height", 18)
    standoff_height = kwargs.get("standoff_height_mm", 10.0)
    slot_count = kwargs.get("slot_count", 4)
    slot_pitch = kwargs.get("slot_pitch_mm", 20.32)
    first_tab_from_left = kwargs.get("first_tab_from_left_mm", 14.17)
    first_screw_from_left = kwargs.get("first_screw_from_left_mm", 22.484)
    tab_from_rear = kwargs.get("tab_from_rear_mm", 0.69)
    screw_from_rear = kwargs.get("screw_from_rear_mm", 6.223)
    bracket_width = kwargs.get("bracket_width_mm", 18.42)
    bracket_face_from_rear = kwargs.get("bracket_face_from_rear_mm", 1.65)
    bracket_underside_from_board = kwargs.get("bracket_underside_from_board_mm", 109.72)
    bracket_seat_clearance = kwargs.get("bracket_seat_clearance_mm", 0.2)
    bracket_overall_height = kwargs.get("bracket_overall_height_mm", 120.02)
    bracket_sheet_thickness = kwargs.get("bracket_sheet_thickness_mm", 0.91)
    io_start_from_left = kwargs.get("io_start_from_left_mm", 87.40)
    pcb_under_clearance = kwargs.get("pcb_under_clearance_mm", 6.35)
    tab_slot_width = kwargs.get("tab_slot_width_mm", 11.3)
    tab_slot_depth = kwargs.get("tab_slot_depth_mm", 2.2)
    tab_ledge_height = kwargs.get("tab_ledge_height_mm", 3.0)
    tab_ledge_front = kwargs.get("tab_ledge_front_mm", 2.5)
    left_post_width = kwargs.get("left_post_width_mm", 4.0)
    right_post_width = kwargs.get("right_post_width_mm", 3.0)
    rail_right_extension = kwargs.get("rail_right_extension_mm", 5.0)
    rail_depth = kwargs.get("rail_depth_mm", 6.0)
    nut_depth = kwargs.get("nut_depth_mm", 3.0)
    foot_height = kwargs.get("foot_height_mm", 6.0)
    bridge_setback = kwargs.get("bridge_setback_mm", 3.0)
    ear_setback = kwargs.get("ear_setback_mm", 0.2)
    rear_overhang = kwargs.get("rear_overhang_mm", 6.0)
    access_radius = kwargs.get("bolt_access_radius_mm", 6.5)

    pitch = oobb.gv("osp")
    frame_trim = oobb.gv("osp_minus")
    board_left = -board["width_mm"] / 2
    board_rear = board["depth_mm"] / 2
    frame_y = (frame_height - 1) * pitch / 2
    frame_rear = (frame_height * pitch - frame_trim) / 2
    foot_half = (pitch - frame_trim) / 2
    rear = frame_rear + rear_overhang
    top = standoff_height + bracket_underside_from_board - bracket_seat_clearance
    tab_tip_z = top + bracket_sheet_thickness - bracket_overall_height
    rail_front = board_rear + bracket_face_from_rear
    screw_y = board_rear + screw_from_rear
    tab_y = board_rear + tab_from_rear
    foot_front = board_rear + bridge_setback
    ear_front = board_rear + ear_setback
    ledge_front = board_rear - tab_ledge_front
    nut_radius = oobb.gv("nut_radius_m3", "3dpr")
    bolt_radius = oobb.gv("hole_radius_m6", "3dpr")
    if frame_width % 2 or frame_height % 2 or frame_width < 2 or frame_height < 2:
        raise ValueError("Use an even motherboard frame grid with an uninterrupted rear M6 row")
    if not 1 <= slot_count <= 4 or not 0 < tab_slot_width < slot_pitch:
        raise ValueError("The MicroATX carrier accepts one to four full-height slots")
    if standoff_height - tab_ledge_height < pcb_under_clearance or not 0.35 <= tab_tip_z <= tab_ledge_height - 1.5:
        raise ValueError("The standoff height must clear the PCB and seat the card tab above the frame")
    if (rail_depth - nut_depth < 1.4 or min(screw_y - rail_front, rear - screw_y) < nut_radius + 1
            or frame_y - ear_front < bolt_radius + 1 or foot_front > frame_y
            or not ledge_front < tab_y - tab_slot_depth / 2 < tab_y + tab_slot_depth / 2 < foot_front):
        raise ValueError("Carrier rails need material around the tab seats, nuts and mounting bolts")

    ddict_slots = []
    for index in range(slot_count):
        ddict_slots.append({
            "tab_centre": [board_left + first_tab_from_left + index * slot_pitch, tab_y],
            "screw_centre": [board_left + first_screw_from_left + index * slot_pitch, screw_y],
        })
    opening_left = ddict_slots[0]["tab_centre"][0] - bracket_width / 2
    opening_right = ddict_slots[-1]["tab_centre"][0] + bracket_width / 2
    rail_left = opening_left - left_post_width
    post_right = opening_right + right_post_width
    rail_right = post_right + rail_right_extension
    if post_right > board_left + io_start_from_left:
        raise ValueError("The upright would enter the MicroATX rear I/O opening")
    if rail_right - ddict_slots[-1]["screw_centre"][0] < nut_radius + 1:
        raise ValueError("The last captive nut needs a wider top rail")
    rear_grid = [(index - (frame_width - 1) / 2) * pitch for index in range(frame_width)]
    left_mount = max((x for x in rear_grid if x <= rail_left - access_radius), default=None)
    right_mount = min((x for x in rear_grid if x >= rail_right + access_radius), default=None)
    if left_mount is None or right_mount is None:
        raise ValueError("The rear OOBB row needs accessible M6 centres on both sides of the rail")
    return {
        "slot_pitch_mm": slot_pitch,
        "standoff_height_mm": standoff_height,
        "tab_slot_size": [tab_slot_width, tab_slot_depth],
        "nut_depth_mm": nut_depth,
        "screw_rail_z_mm": top,
        "tab_tip_z_mm": round(tab_tip_z, 4),
        "slots": ddict_slots,
        "frame_mounts": [[left_mount, frame_y], [right_mount, frame_y]],
        "frame_mount_indices": [rear_grid.index(x) + 1 for x in (left_mount, right_mount)],
        "foot": [left_mount - foot_half, right_mount + foot_half, foot_front, rear, 0, foot_height],
        "ear_front_mm": ear_front,
        "foot_half_mm": foot_half,
        "ledge": [opening_left, opening_right, ledge_front, foot_front + 1, 0, tab_ledge_height],
        "left_post": [rail_left, opening_left, rail_front, rear, 0, top],
        "right_post": [opening_right, post_right, rail_front, rear, 0, top],
        "top_rail": [rail_left, rail_right, rail_front, rear, top - rail_depth, top],
    }


def draw(thing, **kwargs):
    data = layout(**kwargs)
    pos = kwargs.get("pos", [0, 0, 0])
    overhang = kwargs.get("overhang", True)
    overlap = kwargs.get("cut_overlap_mm", 0.1)
    local = oobb.get_default_thing(type="expansion_card_adapter")

    def box(bounds, kind="p"):
        x0, x1, y0, y1, z0, z1 = bounds
        oobb.append_full(local, type=kind, shape="oobb_cube", size=[x1 - x0, y1 - y0, z1 - z0],
                         pos=[(x0 + x1) / 2, (y0 + y1) / 2, z0], zz="bottom", overhang=overhang)

    for feature in ("foot", "ledge", "left_post", "right_post", "top_rail"):
        box(data[feature])
    _, _, _, rear, _, foot_height = data["foot"]
    half = data["foot_half_mm"]
    for x, y in data["frame_mounts"]:
        box([x - half, x + half, data["ear_front_mm"], rear, 0, foot_height])
        oobb.append_full(local, type="n", shape="oobb_hole", radius_name="m6",
                         depth=foot_height + 2 * overlap, pos=[x, y, -overlap], overhang=overhang)
    tab_w, tab_d = data["tab_slot_size"]
    rail_bottom = data["top_rail"][4]
    rail_top = data["top_rail"][5]
    for slot in data["slots"]:
        x, y = slot["tab_centre"]
        box([x - tab_w / 2, x + tab_w / 2, y - tab_d / 2, y + tab_d / 2,
             -overlap, data["ledge"][5] + overlap], kind="n")
        x, y = slot["screw_centre"]
        oobb.append_full(local, type="n", shape="oobb_hole", radius_name="m3",
                         depth=rail_top - rail_bottom + 2 * overlap, pos=[x, y, rail_bottom - overlap],
                         overhang=overhang)
        oobb.append_full(local, type="n", shape="oobb_nut", radius_name="m3", hole=False,
                         depth=data["nut_depth_mm"] + overlap, pos=[x, y, rail_bottom - overlap],
                         overhang=overhang)

    # The rear of both rails, both uprights and the bolt ears is coplanar,
    # so the printed frame lies on that face without a raised crossbar.
    centre_x = (data["foot"][0] + data["foot"][1]) / 2
    for mode in ("true", "laser", "3dpr"):
        printing = mode == "3dpr"
        thing["components"].append({
            "type": "rotation",
            "typetype": "p",
            "inclusion": mode,
            "rot": [-90, 0, 0] if printing else [0, 0, 0],
            "pos": [pos[0] - centre_x, pos[1] - rail_top / 2, pos[2] + rear] if printing else list(pos),
            "objects": local["components"],
        })
