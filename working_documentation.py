"""Regenerate the human-readable catalogue and instructions from declarations."""
from pathlib import Path
import yaml


def nzxt_page(**kwargs):
    part = kwargs["part"]
    data = part["geometry"]
    screw_data = part["screw_together_geometry"]
    data_text = yaml.safe_dump(data, sort_keys=False)
    return f'''# {part["display_name"]}

AI-generated CAD and instructions. Physical fit has not been tested.

## Summary

![Production print geometry](3dpr.png)

{data["width"]} x {data["height"]} OOBB units, {data["width_mm"]:g} x {data["height_mm"]:g} x {data["assembly_depth"]:g} mm overall. Four countersunk M4 holes replace the corner nut positions. Their centre spans are {data["mount_span_x_mm"]:g} x {data["mount_span_y_mm"]:g} mm: whole multiples of the user-specified {data["grid_pitch_mm"]:g} mm NZXT grid pitch, snapped inward symmetrically.

## Parts

- One {data["radius_name"].upper()} captive-nut plate, with {len(data["nuts"])} working nut pockets.
- {len(data["nuts"])} matching hex nuts, captured beneath a {data["face_depth"]:g} mm cover.
- Four countersunk M4 mounting screws, with length chosen for the plate, case panel and receiving hardware.
- For the screw-together version use {len(screw_data["fasteners"])} M3 × {part.get("guide", {}).get("screw_length_mm", 12)} mm countersunk assembly screws and {len(screw_data["fasteners"])} M3 hex nuts. Check rear clearance.

The grid pitch is the user's measurement, not a manufacturer-verified NZXT specification. X/Y coordinates share the plate's centre as their origin. A 6 mm pitch does not mean a fixed 6 x 6 mm mounting square.

## Assembly

1. For screw-together assembly, print `3dpr_base.stl` and `3dpr_face.stl` individually. Each has the plate's footprint, so the 16 x 6 version fits within 240 x 110 mm per piece. Load the working nuts into the top pockets and M3 joining nuts into the underside pockets, place the face on top, then tighten the M3 countersunk screws. The four M4 screws mount the finished plate to the NZXT grid independently. `3dpr_pair.stl` also supplies both printed pieces together, but its combined layout is larger.
2. Alternatively, print the single-body `3dpr.stl` and add a manual slicer pause after Z={data["base_depth"]:g} mm, before the first cover layer. Insert the nuts flush with the pocket tops, then resume. The STL does not insert a pause automatically.
3. Check the four M4 centres against the case before tightening. Verify screw length and keep electrical hardware clear of the plate.

## Details

Full ID: `{part["id"]}`.

Design adapted from [the version-five captive-nut plate](https://github.com/oomlout/oomlout_oobb_part_plate_captive_nut_version_5), retaining its base/face thicknesses, R5 plan corners, rounded cover and shared OOBB nut/fastener primitives. Every request uses `overhang=True`.

The four original corner nuts are removed even when the corresponding M4 hole shifts inward. Additional pockets omitted to retain a wall around an M4 shaft: {data["omitted_interfering_nuts"] or "none"}. This can occur with M3 half-grid nuts on even plate sizes.

Add a size with `python action_add_nzxt_grid.py --width 5 --height 4 --nut m6`. Use `--nut m3` for the half-grid version. `--no-build` saves the declaration only. Sizes persist under `config/part_details/`; `python action_make_all.py` regenerates all declared plates. Width and height can be any integer at least 2; a one-unit width cannot accommodate four separate M4 countersunk corners.

SCAD and STL files are supplied individually: `3dpr` and `true` are single-body pause prints; `_base` and `_face` are the screw-together pieces; `_pair` contains both. Only the screw-together version has the additional joining holes. Joining screw centres: {screw_data["fasteners"]} mm.

```yaml
{data_text.rstrip()}
```
'''


def graphics_card_page(**kwargs):
    part = kwargs["part"]
    data = part["geometry"]["inner"]
    outer = part["geometry"]["outer"]
    return f'''# {part["display_name"]}

AI-generated CAD and instructions. Physical fit and load capacity have not been tested.

## Summary

![Inner piece and wide sleeve with its capped base plate](3dpr.png)

This folder contains both pieces for the M6 x {data["screw_length_mm"]} mm graphics-card support. The assembled contact height is {data["minimum_height_mm"]:g}–{data["maximum_height_mm"]:g} mm from the sleeve's base to the upper plate.

## Parts

- One inner and one outer printed piece, both with 3 x 3 OOBB plates.
- One fully threaded M6 x {data["screw_length_mm"]} mm external hex-head bolt (ISO 4017 / DIN 933, 10 mm across flats) and two standard M6 steel hex nuts.
- A thin nonconductive contact pad, if required for the card's shroud or backplate. Its thickness adds to the height figures.

The inner piece has a 14 mm central bore, 20 mm outside diameter and an M6 nut seat. The wide sleeve has a 20.4 mm bore, 26.4 mm outside diameter and a 3 × 3 OOBB plate at its {outer["sleeve_floor_mm"]:g} mm capped end. The underside has a Ø{outer["bolt_socket_diameter_mm"]:g} mm recess for the bolt head and socket wrench. The shaft passes through a {outer["cap_web_mm"]:g} mm web into a second M6 hex recess inside the sleeve. The print file adds two bridge steps between the round recess and the shaft, plus relief at the nut pocket.

## Assembly

1. Print [3dpr.stl](3dpr.stl) to make both pieces in one job. Their OOBB plates sit side by side on the bed with a {part["oobb_details"]["print_gap_mm"]:g} mm gap. Clear the nut pocket and bolt socket of any print debris. Check the bridge at the sleeve's closed end.
2. Drop one M6 nut into the recess inside the wide sleeve. Insert the bolt from underneath and tighten it with a 10 mm socket until the nut clamps the bolt against the cap. The bolt should stay fixed when the upper piece turns.
3. Load the second M6 nut into the inner piece. Slide the inner piece into the sleeve and turn it onto the protruding bolt.
4. With the card lifted clear, hold the sleeve steady and turn the upper plate by hand. Stay within the stated contact-height range. At maximum height, {data["minimum_overlap_mm"]:g} mm of guided overlap and {data["minimum_engagement_mm"]:g} mm of bolt reach remain.
5. Seat the upper plate against a rigid, nonconductive contact area of the graphics card, clear of fans and PCB components.

## Details

Full ID: `{part["id"]}`. Stem length {data["stem_length_mm"]:g} mm; individual part height {data["part_height_mm"]:g} mm; OOBB plate thickness 3 mm.

The inner plate has {len(data["m6_locations"])} M6 and {len(data["m3_locations"])} M3 mounting holes. The outer plate has {len(outer["m6_locations"])} M6 and {len(outer["m3_locations"])} M3 mounting holes. Every primitive request uses `overhang=True`.

The lower recess is {outer["bolt_socket_depth_mm"]:g} mm deep at the seat. Use a bolt head {outer["bolt_head_min_height_mm"]:g}–{outer["bolt_head_max_height_mm"]:g} mm tall.

Regenerate with `python action_make_all.py`. Source dimensions are in the linked design definition. Geometry and limits are in `components/graphics_card_support/working.py`. [M6 hex-head bolt dimensions](https://www.asmc.net/m6-x-1-00-x-100-mm-ft-coarse-thread-din-933-iso-4017-class-8-8-hex-cap-screw-bolt-medium-carbon-steel-zinc-plated/)
'''


def mother_board_page(**kwargs):
    part = kwargs["part"]
    data = part["geometry"]
    from working_mother_board_plate import QUADRANTS

    files = "\n".join(
        f'- [{piece.replace("_", " ").title()} quadrant](3dpr_{piece}.stl)' for piece in QUADRANTS
    )
    mounts = ", ".join(mount["label"] for mount in data["standoffs"])
    standoff_thread = data["depth_mm"] - data["standoff_nut_depth_mm"] + 2.4
    skeleton = data.get("skeleton")
    layout_text = ""
    reuse_text = ""
    if skeleton:
        layout_text = (f'\n\nThe M3 and M6 hole rows sit in a {skeleton["perimeter_band_mm"]:g} mm perimeter band. '
                       'Alternate M6 holes have underside hex nut pockets with flats parallel to the edge and `overhang=True`. '
                       'Print clearance joins the tips of those pockets to adjacent M3 holes near the underside. '
                       f'The {skeleton["rib_width_mm"]:g} mm standoff ribs meet the frame at right angles and have rounded free ends. '
                       f'Both halves of each lap are {skeleton["tongue_width_mm"]:g} mm wide, with square roots and '
                       f'R{skeleton["joint_corner_radius_mm"]:g} tips. '
                       f'The lap pockets stop at least {skeleton["joint_perimeter_gap_mm"]:g} mm short of the perimeter band. '
                       'The open areas give access to the underside of the board.')
        reuse_text = ('\n\nFor another board size, pass its catalogue record and OOBB grid width and height to '
                      '`make_part` in [working_populate_mother_board_plate.py](../../working_populate_mother_board_plate.py). '
                      'Set the plate thickness, perimeter band, rib width, lap width and lap clearance to the perimeter in the same declaration.')
    sources = " ".join(f"[{title}]({url})" for title, url in part["mounting_sources"].items())
    catalogue = f'https://github.com/oomlout/oomp_computer_version_5/tree/main/parts/{part["mother_board_oomp_id"]}'
    reference = f"The board follows the [generic computer catalogue record]({catalogue}). {sources}"
    if part.get("micro_board_oomp_id"):
        micro_catalogue = f'https://github.com/oomlout/oomp_computer_version_5/tree/main/parts/{part["micro_board_oomp_id"]}'
        reference = (f'[ATX]({catalogue}) and [MicroATX]({micro_catalogue}) share a rear and right edge. '
                     f'The [ATX mounting data](../../source_file/atx_mounting.yaml) comes from Figure 3. {sources}')
        layout_text += f'''

## Choosing the standoffs

View the board face with the rear I/O edge at the top, as in the plan view. Each recessed triangle points to a MicroATX hole. Six of these holes also fit ATX. Fit standoffs only where the actual PCB has mounting holes.

| Board | Standoff positions | How to find them |
| --- | --- | --- |
| ATX | {", ".join(data["atx_mounts"])} | Use the unmarked left column and the two rightmost columns. |
| MicroATX | {", ".join(data["micro_atx_mounts"])} | Use the nine holes marked with triangles. |

For ATX, leave B, R and S empty. These are the three marked holes between the left column and the centre seam, away from the seam rail.'''
    return f'''# {part["display_name"]}

![Assembled plate](3dpr.png)

The {part["width"]} × {part["height"]} OOBB plate measures {2 * data["half_x_mm"]:g} × {2 * data["half_y_mm"]:g} × {data["depth_mm"]:g} mm assembled. It has {len(data["perimeter"]["m6"])} M6 and {len(data["perimeter"]["m3"])} M3 perimeter holes. The four individual pieces fit a {data["bed_size_mm"]:g} mm square print bed.{layout_text}

## Print files

{files}

[Four-piece print set for splitting in a slicer](3dpr.stl) · [Assembled reference](3dpr_assembled.stl)

## Assembly

1. Print each quadrant in the supplied orientation. The two quadrants with upper tabs are already upside down for printing.
2. Insert {len(data["joints"])} M3 hex nuts into the underside pockets at the lap joints. Set the tabbed quadrants into the matching recesses and join them from above using {len(data["joints"])} M3 × {data["joining_screw_length_mm"]:g} mm countersunk screws.
3. Fit M3 hex nuts under the standoff positions that match your actual motherboard. The plate supports positions {mounts}. Use male-female M3 standoffs with at least {standoff_thread:g} mm of male thread and check PCB underside clearance before fitting the board.

The underside joint and standoff nut pockets use `overhang=True`. The nominal screw reach into the joint nut is {data["thread_reach_mm"]:g} mm. Physical fit has yet to be tested.

## Source and regeneration

{reference}

Run `python action_make_all.py` to regenerate the assembly and the individual quadrants. To refresh the mounting pattern after a computer catalogue edit, rebuild the computer record and run `python working_populate_mother_board_plate.py` here, then transfer the checked dimensions to the design definition before make-all.{reuse_text}
'''


def expansion_card_page(**kwargs):
    part = kwargs["part"]
    data = part["geometry"]
    details = part["oobb_details"]
    left_anchor, right_anchor = data["frame_mount_indices"]
    sources = "\n".join(f"- [{title}]({url})" for title, url in part["mounting_sources"].items())
    return f'''# {part["display_name"]}

![Expansion card adapter](3dpr.png)

This carrier bolts to the rear M6 row of either {details["frame_width"]} × {details["frame_height"]} MicroATX OOBB mounting plate. It has {len(data["slots"])} full-height bracket positions at {data["slot_pitch_mm"]:g} mm pitch, with lower tab slots and an upper screw rail. The open window gives access to card connectors.

## Print and assembly

1. Print [3dpr.stl](3dpr.stl) in its supplied rear-face-down orientation. [true.stl](true.stl) uses the installed orientation, with Z = 0 at the top of the mounting frame.
2. Orient the board with its rear I/O edge away from you and the expansion slots on the left. Bolt the carrier to rear M6 holes {left_anchor} and {right_anchor}, counting from that left corner. Use M6 socket-head screws with 10 mm heads and M6 nuts below the frame.
3. Use {data["standoff_height_mm"]:g} mm motherboard standoffs, measured from the mounting frame to the underside of the PCB. Press an M3 hex nut into each pocket under the adapter's top rail. The pockets use `overhang=True`.
4. Guide the bottom tab of the card's metal bracket into its slot while seating the card in the motherboard connector. Fit an M3 × 8 pan-head screw and washer through the bracket flange into the captive nut.

The screw rail is {data["screw_rail_z_mm"]:g} mm above the frame. Verify that each card seats fully before tightening. Physical fit and load capacity have yet to be checked.

## Regeneration and dimensions

Run `python action_make_all.py` to regenerate the SCAD, STL and preview. Adjust the standoff height in the linked design definition. The slot and fastener datums are in [working_expansion_card_adapter.py](../../working_expansion_card_adapter.py) and are referenced to the board's left and rear edges.

{sources}
'''


def power_supply_page(**kwargs):
    part = kwargs["part"]
    data = part["geometry"]
    psu = part["oobb_details"]["power_supply"]
    sources = " ".join(f"[{title}]({url})" for title, url in part["mounting_sources"].items())
    sides = data.get("side_rails")
    side_text = ""
    top_start = "from the left"
    if sides:
        top_start = "from the left, excluding the two corner holes"
        side_text = f'''

## Side rails

The frame is {sides["outer_width_mm"]:g} mm wide. The rails leave {sides["clearance_mm"]:g} mm clearance on each side of the PSU. Each side has {sides["stations"]} M6 positions on {data["pitch_mm"]:g} mm centres, starting at the top corner.

Count down from either corner. Odd positions take front-to-back bolts. Even positions take bolts from the side through the full rail width and a captive M6 nut. Slide the nuts in from the rear edge with their flats against the slot walls. Keep bolt tips clear of the PSU.

The {len(sides["m3_z_mm"])} intermediate M3 positions on each side accept a screw from the front or the side. The two M3 holes where the top row joins the side rails accept front screws only.'''
    return f'''# {part["display_name"]}

![ATX faceplate in installed orientation](3dpr.png)

The open frame fits the {data["width_mm"]:g} × {data["psu_height_mm"]:g} mm mounting face. Its lower edge sits level with the PSU base. The top rail projects {data["rail_depth_mm"] - data["face_depth_mm"]:g} mm over the housing with {data["edge_clearance_mm"]:g} mm clearance underneath. The top edge sits {data["height_mm"] - data["psu_height_mm"]:g} mm above the housing.

The frame and window have R{data["corner_radius_mm"]:g} corners. Exposed rims have R{data["edge_radius_mm"]:g} roundovers. The mounting face sits flat against the PSU.{side_text}

## Print and fit

1. Print [3dpr.stl](3dpr.stl) with the outer face on the bed. [true.stl](true.stl) shows the installed orientation with the table at Z = 0.
2. Match the four asymmetric holes to the PSU. Fit {psu["thread"].split("-2B")[0]} screws through the straight {data["screw_clearance_mm"]:g} mm clearance holes. The heads sit on the outside of the {data["face_depth_mm"]:g} mm faceplate. Choose the length for the permitted engagement of your PSU.
3. Slide M6 nuts into the slots from the edge above the housing. Push each nut to the closed hex end. The printed channels are {data["slot_width_3dpr_mm"]:.2f} mm across the flats and use `clearance="side"` and `overhang=True`.
4. Count top stations {top_start} while facing the mounting screws. Odd stations take front-to-back M6 bolts. Even stations take M6 bolts from above, {data["top_y_mm"]:g} mm in from the outer face. These holes pass through the captive nuts and the full {data["rail_height_mm"]:g} mm rail. Size the bolts so their tips clear the PSU housing.
5. The {len(data["m3_x_mm"])} intermediate positions take M3 screws from the front or the top. Each pair of bores intersects, so use one direction at a time per position. The vertical M3 holes stop {data["bolt_floor_mm"]:g} mm above the underside of the top rail.

## Dimensions and regeneration

The [generic ATX PSU](https://github.com/oomlout/oomp_computer_version_5/tree/main/parts/{part["power_supply_oomp_id"]}) supplies the housing dimensions and mounting pattern. The window clears the reference vents, switch and inlet. Physical fit has yet to be tested. {sources}

Run `python action_make_all.py` to rebuild the files. To refresh the [mounting data](../../source_file/atx_power_supply_mounting.yaml) from the sibling computer catalogue, run `python working_populate_power_supply.py` and transfer the reviewed dimensions to the design definition.
'''


def main(**kwargs):
    parts_root = Path(kwargs.get("parts_root", "parts"))
    part_filter = kwargs.get("part_filter", kwargs.get("filter", ""))
    for path in sorted(parts_root.glob("*/working.yaml")):
        if part_filter not in path.parent.name:
            continue
        part = yaml.safe_load(path.read_text(encoding="utf-8"))
        if part.get("oobb_type") not in ("drive_adapter", "drive_tray", "nzxt_grid_adapter_plate",
                                        "graphics_card_support", "mother_board_plate", "expansion_card_adapter",
                                        "power_supply_face_plate"):
            continue
        if part["oobb_type"] == "power_supply_face_plate":
            (path.parent / "README.md").write_text(power_supply_page(part=part), encoding="utf-8")
            continue
        if part["oobb_type"] == "graphics_card_support":
            (path.parent / "README.md").write_text(graphics_card_page(part=part), encoding="utf-8")
            continue
        if part["oobb_type"] == "mother_board_plate":
            (path.parent / "README.md").write_text(mother_board_page(part=part), encoding="utf-8")
            continue
        if part["oobb_type"] == "expansion_card_adapter":
            (path.parent / "README.md").write_text(expansion_card_page(part=part), encoding="utf-8")
            continue
        if part.get("oobb_type") == "nzxt_grid_adapter_plate":
            (path.parent / "README.md").write_text(nzxt_page(part=part), encoding="utf-8")
            continue
        drive = part["drive"]
        details = part["oobb_details"]
        base_depth_mm = details.get("base_depth_mm", 3.0)
        adapter = part["oobb_type"] == "drive_adapter"
        stacking = ""
        flange = ""
        if not adapter:
            air_gap = details["stack_air_gap_mm"]
            flange = f'The straight side walls make the tray {details["depth"]:g} mm high overall and extend {air_gap:g} mm above the seated reference drive. '
            stacking = f'''
Stack trays of the same size with the upper tray resting on both side walls. Align the four corner M6 holes and secure the stack through them. The walls leave {air_gap:g} mm between the reference drive's top and the next tray's underside. The gap forms a front-to-back airflow channel, and the floor vent exposes the drive underside between the mounting pads.

Direct airflow along the gaps and keep the cabling clear of the openings. Check the hottest drive under sustained load against its model's operating temperature specification. An assembled stack has yet to be thermally tested. [Seagate cooling verification guidance](https://www.seagate.com/www-content/product-content/enterprise-hdd-fam/enterprise-capacity-3-5-hdd/constellation-es-4/en-us/docs/100780701g.pdf#page=15)
'''
        mounting = "Four underside M3 countersunk screws into the 2.5-inch drive. Tap the adapter's ten 2.7 mm bay pilots 6-32 UNC before installing chassis screws. Six side and four bottom positions are provided; use the positions supported by your chassis." if adapter else f'Four underside {drive["thread"]} countersunk screws into the drive. The two full-height side flanges have M6 OOBB holes on 15 mm centres and intermediate M3 holes offset 7.5 mm. There are no front or rear hole rows or walls.'
        limits = "The 2.5-inch drive is centred across the bay and aligned with its SATA rear edge. Use flexible SATA cables: this is not a connector-aligned hot-swap/backplane adapter. The 1 x 1 size is a taxonomy label; its actual footprint is 101.6 x 147 mm." if adapter else f'OOBB grid {part["width"]} x {part["height"]}; outside footprint {part["width"] * 15 - 1:g} x {part["height"] * 15 - 1:g} mm. Clearance is {details["clearance_mm"]:g} mm per side beyond the maximum-width envelope. Front and rear remain open.'
        fasteners = "M3 x 6 mm countersunk screws give about 2 mm engagement through the 4 mm grip; measure the actual recess and follow your drive's screw-depth limit." if drive["screw"] == "m3" else 'Use 82-degree Phillips flat-head 6-32 screws, head diameter at most 6.65 mm (not larger socket flat heads). A 1/4-inch screw gives about 2.35 mm engagement through the 4 mm grip; keep penetration below the drive-specific limit (3.8 mm for the reference drawing).'
        text = f'''# {part["display_name"]}

AI-generated CAD and instructions. Physical fit has not been tested.

## Summary

![Production print geometry](3dpr.png)

{limits}

## Parts

Drive OOMP ID: [`{drive["oomp_id"]}`](https://github.com/oomlout/oomp_computer_version_5/tree/main/parts/{drive["oomp_id"]}/).

{mounting}

{fasteners}

## Assembly

1. Print `3dpr.stl` with the flat underside on the bed. The countersinks face the bed. Check and clear the holes before inserting hardware.
2. Seat the drive on the four {details["pad_height_mm"]:g} mm raised pads; leave the PCB clear. Insert the four countersunk screws from underneath and tighten gently.
3. {'Tap the selected bay pilots 6-32, then install the adapter in the chassis.' if adapter else 'Attach the two OOBB side flanges to the supporting structure.'} Confirm cable access, ventilation and the drive manufacturer grounding requirements.
{stacking}

## Details

Full printed-part ID: `{part["id"]}`.

The floor is {base_depth_mm:g} mm thick and the drive mounting grip is {base_depth_mm + details["pad_height_mm"]:g} mm. {flange}`overhang=True` is passed on every primitive. The shared countersunk primitive emits a tapered head recess.

Bottom-hole X centres: {drive["bottom_x_mm"]} mm about the drive centreline. Y centres from the SATA rear datum: {drive["bottom_y_from_rear_mm"]} mm. Drive rear is negative Y. The 3.5-inch pattern is the legacy four-hole pattern; check higher-capacity drives individually.

[Mounting drawing]({drive["source_url"]}). {drive["source_detail"]}

Regenerate from the project root with `python action_make_all.py`. Editable declarations are in the linked design definition; sourced drive datums are in `working_drive_dimensions.py`; geometry is in `working_scad.py`. Individual nominal and print-adjusted SCAD/STL files live here. Native CAD/STEP export is disabled for these parts because the configured helper rejects the underside countersink Booleans.
'''
        (path.parent / "README.md").write_text(text, encoding="utf-8")


if __name__ == "__main__":
    main()
