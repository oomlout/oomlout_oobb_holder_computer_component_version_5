import copy
import oobb
import yaml
import os
import scad_help
import math

def main(**kwargs):
    make_scad(**kwargs)


def get_graphics_card_support(thing, **kwargs):
    import working_graphics_card_support
    return working_graphics_card_support.component().draw(thing, oobb, **kwargs)


def get_nzxt_grid_adapter_plate(thing, **kwargs):
    import working_nzxt_grid
    return working_nzxt_grid.component().draw(thing, oobb, **kwargs)


def get_fan_plate(thing, **kwargs):
    import working_fan_plate
    working_fan_plate.draw(thing, **kwargs)


def get_power_supply_face_plate(thing, **kwargs):
    import working_power_supply
    working_power_supply.draw(thing, **kwargs)


def get_mother_board_plate(thing, **kwargs):
    import working_mother_board_plate
    working_mother_board_plate.draw(thing, **kwargs)


def get_expansion_card_adapter(thing, **kwargs):
    import working_expansion_card_adapter
    working_expansion_card_adapter.draw(thing, **kwargs)


def drive_component(thing, **kwargs):
    """Fresh component settings avoid inherited transforms and CAD metadata."""
    overhang = kwargs.get("overhang", True)
    settings = copy.deepcopy(kwargs)
    settings["overhang"] = overhang
    oobb.append_full(thing, **settings)


def get_drive_screws(thing, **kwargs):
    drive = kwargs["drive"]
    rear_y = kwargs.get("rear_y", -drive["length_mm"] / 2)
    grip_mm = kwargs.get("grip_mm", 4.0)
    pos = kwargs.get("pos", [0, 0, 0])
    pad_radius_mm = kwargs.get("pad_radius_mm", 4.5)
    base_depth_mm = kwargs.get("base_depth_mm", 3.0)
    pad_height_mm = kwargs.get("pad_height_mm", 1.0)
    head_diameter_mm = kwargs.get("unc_head_diameter_mm", 6.65)
    head_clearance_mm = kwargs.get("unc_head_clearance_mm", 0.55)
    shaft_diameter_mm = kwargs.get("unc_shaft_diameter_mm", 3.505)
    shaft_clearance_mm = kwargs.get("unc_shaft_clearance_mm", 0.295)
    head_angle_deg = kwargs.get("unc_head_angle_deg", 82.0)
    for x in drive["bottom_x_mm"]:
        for y in drive["bottom_y_from_rear_mm"]:
            at = [pos[0] + x, pos[1] + rear_y + y, pos[2]]
            drive_component(thing, type="p", shape="oobb_cylinder",
                            radius=pad_radius_mm, depth=pad_height_mm,
                            zz="bottom", pos=[at[0], at[1], at[2] + base_depth_mm])
            if drive["screw"] == "m3":
                # Head face at underside Z=0, shaft runs up into the drive.
                drive_component(thing, type="n", shape="oobb_screw_countersunk",
                                radius_name="m3", depth=grip_mm + 0.2, pos=at,
                                rot=[180, 0, 0], include_nut=False)
            else:
                # The shared screw catalogue has no UNC entry. Use the shared
                # hole and an explicit 82-degree cone rather than an M3 head.
                for mode in ("true", "laser", "3dpr"):
                    allowance = 1 if mode == "3dpr" else 0
                    shaft_r = (shaft_diameter_mm + allowance * shaft_clearance_mm) / 2
                    head_r = (head_diameter_mm + allowance * head_clearance_mm) / 2
                    cone_depth = (head_r - shaft_r) / math.tan(math.radians(head_angle_deg / 2))
                    drive_component(thing, type="n", shape="oobb_hole", radius=shaft_r,
                                    depth=grip_mm + 0.2, pos=[at[0], at[1], at[2] - 0.1], mode=mode)
                    drive_component(thing, type="n", shape="cylinder", r1=head_r,
                                    r2=shaft_r, h=cone_depth, pos=at, inclusion=mode)


def get_drive_tray(thing, **kwargs):
    drive = kwargs["drive"]
    width = kwargs.get("width", 7)
    height = kwargs.get("height", 7)
    clearance_mm = kwargs.get("clearance_mm", 1.0)
    wall_mm = kwargs.get("wall_mm", 3.0)
    base_depth_mm = kwargs.get("base_depth_mm", 3.0)
    pad_height_mm = kwargs.get("pad_height_mm", 1.0)
    stack_air_gap_mm = kwargs.get("stack_air_gap_mm", 10.0)
    seated_drive_top = base_depth_mm + pad_height_mm + drive["height_mm"]
    depth = kwargs.get("depth", seated_drive_top + stack_air_gap_mm)
    vent_margin_x_mm = kwargs.get("vent_margin_x_mm", 12.0)
    vent_margin_y_mm = kwargs.get("vent_margin_y_mm", 18.0)
    pos = kwargs.get("pos", [0, 0, 0])
    thing["compound_cuts"] = True
    pitch = oobb.gv("osp")
    edge_trim = oobb.gv("osp_minus")
    outer_width = width * pitch - edge_trim
    outer_length = height * pitch - edge_trim
    inside_width = drive["width_max_mm"] + 2 * clearance_mm
    inside_length = drive["length_max_mm"] + 2 * clearance_mm
    hole_x = (width - 1) * pitch / 2
    if outer_length < inside_length or hole_x - inside_width / 2 - wall_mm < 4.0:
        raise ValueError("Tray grid is too small for drive clearance, walls and side holes")
    if base_depth_mm < 2.5 or pad_height_mm <= 0:
        raise ValueError("Countersunk tray needs at least 2.5 mm floor and positive drive mounting pads")
    if not math.isfinite(stack_air_gap_mm) or stack_air_gap_mm <= 0 or not math.isclose(depth, seated_drive_top + stack_air_gap_mm):
        raise ValueError("Tray depth must include a positive stacking air gap above the drive")
    drive_component(thing, type="p", shape="oobb_plate", width=width, height=height,
                    depth=base_depth_mm, holes=False, pos=list(pos))
    # Keep the outside OOBB corner rounds, but fill the inside half of each
    # flange through both ends so it meets the drive wall in one flat face.
    for side in (-1, 1):
        drive_component(thing, type="p", shape="oobb_plate", width=1, height=height,
                        depth=depth, holes=False,
                        pos=[pos[0] + side * hole_x, pos[1], pos[2]])
        guide_width = hole_x - inside_width / 2 + 0.2
        drive_component(thing, type="p", shape="oobb_cube",
                        size=[guide_width, outer_length, depth - base_depth_mm],
                        pos=[pos[0] + side * (inside_width / 2 + guide_width / 2),
                             pos[1], pos[2] + base_depth_mm], zz="bottom")
        # Two shared arrays avoid duplicate M3 cutters at occupied M6 centres.
        # The M3 array is centred between the M6 holes at half-pitch offsets.
        drive_component(thing, type="n", shape="oobb_holes", width=1, height=height,
                        holes="all", radius_name="m6", depth=depth + 0.2,
                        pos=[pos[0] + side * hole_x, pos[1], pos[2] - 0.1])
        drive_component(thing, type="n", shape="oobb_holes", width=1, height=height - 1,
                        holes="all", radius_name="m3", depth=depth + 0.2,
                        pos=[pos[0] + side * hole_x, pos[1], pos[2] - 0.1])
    drive_component(thing, type="n", shape="oobb_cube",
                    size=[drive["width_mm"] - 2 * vent_margin_x_mm,
                          drive["length_mm"] - 2 * vent_margin_y_mm, base_depth_mm + 0.2],
                    pos=[pos[0], pos[1], pos[2] - 0.1], zz="bottom")
    settings = copy.deepcopy(kwargs)
    settings.update(base_depth_mm=base_depth_mm, grip_mm=base_depth_mm + pad_height_mm,
                    pad_height_mm=pad_height_mm, pos=list(pos))
    get_drive_screws(thing, **settings)


def get_drive_adapter(thing, **kwargs):
    drive = kwargs["drive"]
    target = kwargs["target_drive"]
    depth = kwargs.get("depth", 3.0)
    pad_height_mm = kwargs.get("pad_height_mm", 1.0)
    clearance_mm = kwargs.get("clearance_mm", 1.0)
    adapter_height_mm = kwargs.get("adapter_height_mm", 12.7)
    pilot_diameter_mm = kwargs.get("pilot_diameter_mm", 2.7)
    pilot_depth_mm = kwargs.get("pilot_depth_mm", 8.0)
    vent_width_mm = kwargs.get("vent_width_mm", 46.0)
    vent_end_margin_mm = kwargs.get("vent_end_margin_mm", 15.0)
    pos = kwargs.get("pos", [0, 0, 0])
    thing["compound_cuts"] = True
    outer_width = target["width_mm"]
    outer_length = target["length_mm"]
    inside_width = drive["width_max_mm"] + 2 * clearance_mm
    rail_width = (outer_width - inside_width) / 2
    rear_y = -outer_length / 2
    if rail_width < 5 or adapter_height_mm <= target["side_z_mm"] + pilot_diameter_mm / 2:
        raise ValueError("Adapter rails are too small for the bay mounting pilots")
    drive_component(thing, type="p", shape="oobb_cube", size=[outer_width, outer_length, depth],
                    pos=list(pos), zz="bottom")
    for side in (-1, 1):
        rail_x = side * (inside_width / 2 + rail_width / 2)
        drive_component(thing, type="p", shape="oobb_cube",
                        size=[rail_width, outer_length, adapter_height_mm - depth],
                        pos=[pos[0] + rail_x, pos[1], pos[2] + depth], zz="bottom")
        # Pilot bores are tapped 6-32 after printing. No false printed threads.
        for y in target["side_y_from_rear_mm"]:
            drive_component(thing, type="n", shape="oobb_hole", radius=pilot_diameter_mm / 2,
                            depth=pilot_depth_mm + 0.1, rot=[0, -90 * side, 0],
                            pos=[pos[0] + side * (outer_width / 2 + 0.1),
                                 pos[1] + rear_y + y, pos[2] + target["side_z_mm"]])
    for x in target["bottom_x_mm"]:
        for y in target["bottom_y_from_rear_mm"]:
            drive_component(thing, type="n", shape="oobb_hole", radius=pilot_diameter_mm / 2,
                            depth=pilot_depth_mm + 0.1,
                            pos=[pos[0] + x, pos[1] + rear_y + y, pos[2] - 0.1])
    drive_component(thing, type="n", shape="oobb_cube",
                    size=[vent_width_mm, outer_length - 2 * vent_end_margin_mm, depth + 0.2],
                    pos=[pos[0], pos[1], pos[2] - 0.1], zz="bottom")
    settings = copy.deepcopy(kwargs)
    settings.update(base_depth_mm=depth, grip_mm=depth + pad_height_mm,
                    pad_height_mm=pad_height_mm, rear_y=rear_y, pos=list(pos))
    get_drive_screws(thing, **settings)

def make_scad(**kwargs):
    typ = scad_help.get_typ(**kwargs)
    oomp_mode = "project"
    #oomp_mode = "oobb"
    filt = ""
    build_variables = scad_help.get_build_variables(typ, filter=filt)
    if True:
        kwargs.setdefault("filter", build_variables["filter"])
        kwargs.setdefault("save_type", build_variables["save_type"])
        kwargs.setdefault("navigation", build_variables["navigation"])
        kwargs.setdefault("overwrite", build_variables["overwrite"])
        kwargs.setdefault("modes", build_variables["modes"])
        kwargs["oomp_mode"] = oomp_mode
        kwargs["oomp_run"] = build_variables["oomp_run"]
    parts = get_parts(kwargs, oomp_mode)
    
    kwargs["parts"] = parts

    scad_help.make_parts(**kwargs)
    make_nzxt_pair_files(**kwargs)
    make_fan_mounting_adapter_files(**kwargs)
    make_mother_board_plate_files(**kwargs)

    if kwargs["navigation"]:
        oobb_style = False  
        sort = scad_help.get_navigation_sort(oobb_style=oobb_style)
        scad_help.generate_navigation(sort=sort)


def make_nzxt_pair_files(**kwargs):
    parts = kwargs.get("parts", [])
    modes = kwargs.get("modes", ["true", "3dpr"])
    part_filter = kwargs.get("part_filter", kwargs.get("filter", ""))
    for part in parts:
        if part.get("oobb_type") != "nzxt_grid_adapter_plate" or part_filter not in part["id"]:
            continue
        for piece in ("pair", "base", "face"):
            settings = copy.deepcopy(part["kwargs"])
            settings["piece"] = piece
            settings["joining"] = True
            thing = oobb.get_default_thing(type="nzxt_grid_adapter_plate")
            get_nzxt_grid_adapter_plate(thing, **settings)
            for mode in modes:
                oobb.opsc_make_object(f'parts/{part["id"]}/{mode}_{piece}.scad', thing["components"],
                                     mode=mode, save_type="none", overwrite=True)


def make_fan_mounting_adapter_files(**kwargs):
    parts = kwargs.get("parts", [])
    modes = kwargs.get("modes", ["true", "3dpr"])
    part_filter = kwargs.get("filter", "")
    import working_fan_plate

    for part in parts:
        if part.get("oobb_type") != "fan_plate" or part_filter not in part["id"]:
            continue
        thing = oobb.get_default_thing(type="fan_mounting_adapters")
        working_fan_plate.draw_mounting_adapters(thing, **part["kwargs"])
        for mode in modes:
            oobb.opsc_make_object(f'parts/{part["id"]}/{mode}_mounting_adapters.scad', thing["components"],
                                 mode=mode, save_type="none", overwrite=True)


def make_mother_board_plate_files(**kwargs):
    parts = kwargs.get("parts", [])
    modes = kwargs.get("modes", ["true", "3dpr"])
    part_filter = kwargs.get("filter", "")
    from working_mother_board_plate import QUADRANTS

    for part in parts:
        if part.get("oobb_type") != "mother_board_plate" or part_filter not in part["id"]:
            continue
        for piece in ("assembled", *QUADRANTS):
            settings = dict(part["kwargs"], piece=piece)
            thing = oobb.get_default_thing(type="mother_board_plate")
            get_mother_board_plate(thing, **settings)
            for mode in modes:
                oobb.opsc_make_object(f'parts/{part["id"]}/{mode}_{piece}.scad', thing["components"],
                                     mode=mode, save_type="none", overwrite=True)


def get_parts(kwargs, oomp_mode):
    import working_cad
    part_filter = kwargs.get("part_filter", "")
    parts = []    

    #load parts from parts/folder/working.yaml
    parts_directory = os.path.join(os.path.dirname(__file__), "parts")
    if not os.path.isdir(parts_directory):
        return parts

    for folder in os.listdir(parts_directory):
        if part_filter not in folder:
            continue
        folder_path = os.path.join(parts_directory, folder)
        if not os.path.isdir(folder_path):
            continue

        working_yaml_path = os.path.join(folder_path, "working.yaml")
        if not os.path.isfile(working_yaml_path):
            continue

        with open(working_yaml_path, "r", encoding="utf-8") as infile:
            loaded_part = yaml.safe_load(infile)

        if not isinstance(loaded_part, dict):
            continue

        oobb_details = loaded_part.get("oobb_details")
        if not isinstance(oobb_details, dict):
            continue

        if not working_cad.enabled(oobb_details, "scad"):
            continue
        part = loaded_part

        part_kwargs = copy.deepcopy(kwargs)
        part_kwargs.update(copy.deepcopy(loaded_part.get("kwargs", {})))
        part_kwargs.update(copy.deepcopy(oobb_details))
        for key in ("modes", "save_type", "overwrite", "filter", "navigation", "oomp_run"):
            if key in kwargs:
                part_kwargs[key] = copy.deepcopy(kwargs[key])
        part["kwargs"] = working_cad.geometry_parameters(part_kwargs)
        part["oobb_name"] = part.get("oobb_name", oobb_details.get("oobb_name", oobb_details.get("oobb_type", "default")))

        if oomp_mode == "oobb":
            part["kwargs"]["oomp_size"] = part["oobb_name"]

        parts.append(part)


    return parts

def get_base(thing, **kwargs):

    prepare_print = kwargs.get("prepare_print", False)
    width = kwargs.get("width", 1)
    height = kwargs.get("height", 1)
    depth = kwargs.get("depth", 3)                    
    rot = kwargs.get("rot", [0, 0, 0])
    pos = kwargs.get("pos", [0, 0, 0])
    extra = kwargs.get("extra", "")
    


    #add plate
    if True:
        p3 = copy.deepcopy(kwargs)
        p3["type"] = "positive"
        p3["shape"] = f"oobb_plate"    
        p3["depth"] = depth
        #p3["holes"] = True         uncomment to include default holes
        #p3["m"] = "#"
        pos1 = copy.deepcopy(pos)         
        p3["pos"] = pos1
        oobb.append_full(thing,**p3)
    
    #add holes seperate
    if True:
        p3 = copy.deepcopy(kwargs)
        p3["type"] = "p"
        p3["shape"] = f"oobb_holes"
        p3["both_holes"] = True  
        p3["depth"] = depth
        p3["holes"] = "perimeter"
        #p3["m"] = "#"
        pos1 = copy.deepcopy(pos)         
        p3["pos"] = pos1
        oobb.append_full(thing,**p3)

    #add a test screw_countersunk
    if True:
        p3 = copy.deepcopy(kwargs)
        p3["type"] = "p"
        p3["shape"] = f"screw_countersunk"
        p3["depth"] = depth
        p3["radius_name"] = "m3"
        pos1 = copy.deepcopy(pos)         
        pos1[2] += depth
        p3["pos"] = pos1
        p3["m"] = "#"
        oobb.append_full(thing,**p3)

    if prepare_print:
        scad_help.prepare_base_for_print(thing, pos, **kwargs)

def get_hole_cover(thing, **kwargs):

    prepare_print = kwargs.get("prepare_print", False)
    width = kwargs.get("width", 1)
    height = kwargs.get("height", 1)
    depth = kwargs.get("depth", 3)                    
    rot = kwargs.get("rot", [0, 0, 0])
    pos = kwargs.get("pos", [0, 0, 0])
    extra = kwargs.get("extra", "")
    
    diameter = kwargs.get("diameter", 10)
    clearance = kwargs.get("clearance", 0.5)
    thickness_wall = 2
    depth_taper = 3
    depth_top = 2
    diameter_top_extra = 10
    radius_gap=6
    diameter_top_taper = 5

    #add cylinder
    p3 = copy.deepcopy(kwargs)
    p3["type"] = "positive"
    p3["shape"] = f"oobb_cylinder"    
    dep = depth - depth_taper 
    p3["depth"] = dep
    p3["radius"] = (diameter-clearance)/2
    #p3["m"] = "#"
    pos1 = copy.deepcopy(pos)         
    pos1[2] += depth_taper + dep/2
    p3["pos"] = pos1
    oobb.append_full(thing,**p3)
    
    #add cylinder taper using radius_1 and radius_2
    p3 = copy.deepcopy(kwargs)
    p3["type"] = "positive"
    p3["shape"] = f"oobb_cylinder"
    p3["depth"] = depth_taper
    p3["radius_2"] = (diameter-clearance)/2
    p3["radius_1"] = (diameter+clearance-thickness_wall)/2    
    #p3["m"] = "#"
    pos1 = copy.deepcopy(pos)
    pos1[2] += depth_taper/2
    p3["pos"] = pos1
    oobb.append_full(thing,**p3)

    #add top cylinder
    p3 = copy.deepcopy(kwargs)
    p3["type"] = "positive"
    p3["shape"] = f"oobb_cylinder"
    p3["depth"] = depth_top
    dia = diameter+diameter_top_extra
    p3["radius_2"] = (dia-diameter_top_taper)/2
    p3["radius_1"] = (dia)/2
    #p3["m"] = "#"
    pos1 = copy.deepcopy(pos)
    pos1[2] += depth-depth_top/2
    p3["pos"] = pos1
    oobb.append_full(thing,**p3)

    

    #add hole
    p3 = copy.deepcopy(kwargs)
    p3["type"] = "negative"
    p3["shape"] = f"oobb_cylinder"
    p3["depth"] = depth - depth_top/2
    p3["radius"] = (diameter+clearance-thickness_wall)/2    

    pos1 = copy.deepcopy(pos)
    pos1[2] += depth/2 - depth_top/2
    p3["pos"] = pos1
    #p3["m"] = "#"
    oobb.append_full(thing,**p3)

    
    #diameter_top 30
    #add hole_top
    diameter_top_hole = 30
    p3 = copy.deepcopy(kwargs)
    p3["type"] = "negative"
    p3["shape"] = f"oobb_cylinder"
    p3["depth"] = depth_top
    p3["radius"] = (diameter_top_hole)/2
    pos1 = copy.deepcopy(pos)
    pos1[2] += depth - depth_top/2

    p3["pos"] = pos1
    p3["m"] = "#"
    oobb.append_full(thing,**p3)

    pos1 = copy.deepcopy(pos)
    pos1[1] += 100



    if prepare_print:
        scad_help.prepare_base_for_print(thing, pos, **kwargs)

    
def get_plate(thing, **kwargs):

    prepare_print = kwargs.get("prepare_print", False)
    width = kwargs.get("width", 1)
    height = kwargs.get("height", 1)
    depth = kwargs.get("depth", 3)
    rot = kwargs.get("rot", [0, 0, 0])
    pos = kwargs.get("pos", [0, 0, 0])
    extra = kwargs.get("extra", "")



    #add plate
    if True:
        if width == 1 and height == 1:
            p3 = copy.deepcopy(kwargs)
            p3["type"] = "positive"
            p3["shape"] = f"oobb_plate"
            p3["depth"] = depth
            #p3["holes"] = True         uncomment to include default holes
            #p3["m"] = "#"
            pos1 = copy.deepcopy(pos)
            p3["pos"] = pos1
            oobb.append_full(thing,**p3)
        else:
            p3 = copy.deepcopy(kwargs)
            p3["type"] = "positive"
            p3["shape"] = f"oobb_rounded_rectangle_rounded"
            wid = (width *15)-1
            hei = (height *15)-1
            dep = depth
            size = [wid, hei, dep]
            p3["radius_rounded"] = 1.5
            p3["size"] = size
            #p3["holes"] = True         uncomment to include default holes
            #p3["m"] = "#"
            pos1 = copy.deepcopy(pos)
            p3["pos"] = pos1
            oobb.append_full(thing,**p3)

    #add holes seperate
    if True:
        p3 = copy.deepcopy(kwargs)
        p3["type"] = "p"
        p3["shape"] = f"oobb_holes"
        p3["both_holes"] = True
        p3["depth"] = depth
        p3["holes"] = "all"
        #p3["m"] = "#"
        pos1 = copy.deepcopy(pos)
        p3["pos"] = pos1
        oobb.append_full(thing,**p3)

    if prepare_print:
        scad_help.prepare_base_for_print(thing, pos, **kwargs)


if __name__ == '__main__':
    main()
