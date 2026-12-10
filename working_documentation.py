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
- For the screw-together version: {len(screw_data["fasteners"])} M3 countersunk assembly screws and {len(screw_data["fasteners"])} M3 hex nuts. M3 x 12 mm suits the 12 mm M6 plate.

The grid pitch is the user's measurement, not a manufacturer-verified NZXT specification. X/Y coordinates share the plate's centre as their origin. A 6 mm pitch does not mean a fixed 6 x 6 mm mounting square.

## Assembly

1. For screw-together assembly, print `3dpr_base.stl` and `3dpr_face.stl` individually. Each has the plate's footprint, so the 16 x 6 version fits within 240 x 110 mm per piece. Load the working nuts into the top pockets and M3 joining nuts into the underside pockets, place the face on top, then tighten the M3 countersunk screws. The four M4 screws mount the finished plate to the NZXT grid independently. `3dpr_pair.stl` also supplies both printed pieces together, but its combined layout is larger.
2. Alternatively, print the single-body `3dpr.stl` and add a manual slicer pause after Z={data["base_depth"]:g} mm, before the first cover layer. Insert the nuts flush with the pocket tops, then resume. The STL does not insert a pause automatically.
3. Check the four M4 centres against the case before tightening. Verify screw length and keep electrical hardware clear of the plate.

## Details

Full ID: `{part["id"]}`.

Design adapted from [the version-five captive-nut plate](https://github.com/oomlout/oomlout_oobb_part_plate_captive_nut_version_5), retaining its base/face thicknesses, R5 plan corners, rounded cover and shared OOBB nut/fastener primitives. Every request uses `overhang=True`.

The four original corner nuts are removed even when the corresponding M4 hole shifts inward. Additional pockets omitted to retain a wall around an M4 shaft: {data["omitted_interfering_nuts"] or "none"}. This can occur with M3 half-grid nuts on even plate sizes.

Add a size with `python action_add_nzxt_grid.py --width 5 --height 4 --nut m6`. Use `--nut m3` for the half-grid version. `--no-build` saves the declaration only. Sizes persist in `working_nzxt_grid.yaml`; `python action_make_all.py` regenerates all declared plates. Width and height can be any integer at least 2; a one-unit width cannot accommodate four separate M4 countersunk corners.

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

![Nominal inner and outer pieces with their plates on top](3dpr.png)

This folder contains both pieces for the axial M6 x {data["screw_length_mm"]} mm graphics-card support. The assembled contact height is {data["minimum_height_mm"]:g}–{data["maximum_height_mm"]:g} mm from the sleeve's closed bottom to the upper plate's top.

## Parts

- One inner and one outer printed piece, both with 3 x 3 OOBB plates.
- One fully threaded M6 x {data["screw_length_mm"]} mm external hex-head bolt (ISO 4017 / DIN 933, 10 mm across flats) and one standard M6 steel hex nut.
- A thin nonconductive contact pad, if required for the card's shroud or backplate. Its thickness adds to the height figures.

The inner piece has a 14 mm central bore, 20 mm outside diameter and a hex seat for the M6 nut. The outer sleeve has a 20.4 mm bore and 26.4 mm outside diameter, giving 3 mm walls and 0.4 mm diametral sliding clearance. Its internal hex socket measures {outer["bolt_socket_flats_mm"]:g} mm across flats and {outer["bolt_socket_depth_mm"]:g} mm deep at the seating ledges. The socket holds the bolt head steady while the inner piece turns. The print file includes OOBB bridge steps in both hex pockets.

## Assembly

1. Print [3dpr.stl](3dpr.stl) to make both pieces in one job. Their OOBB plates sit side by side on the bed with a {part["oobb_details"]["print_gap_mm"]:g} mm gap. Clear the nut pocket and bolt socket of any print debris. Check the bridge at the sleeve's closed end.
2. Fit the M6 nut into the lower hex seat of the inner piece. Thread the bolt into the nut with its hex head pointing down. Slide the assembly into the outer sleeve and turn it until the bolt head drops into the socket.
3. With the card lifted clear, hold the outer sleeve steady and keep light downward pressure on the inner piece to seat the bolt head. Twist the upper plate by hand to raise or lower the support.
4. Keep the clear gap between the plates within {data["minimum_extension_mm"] - data["plate_depth_mm"]:g}–{data["maximum_extension_mm"] - data["plate_depth_mm"]:g} mm (top-to-top plate offset {data["minimum_extension_mm"]:g}–{data["maximum_extension_mm"]:g} mm). At maximum height, {data["minimum_overlap_mm"]:g} mm of guided overlap and at least {data["minimum_engagement_mm"]:g} mm of bolt reach remain.
5. Seat the upper contact plate against a rigid, nonconductive contact area on the graphics card, clear of fans, exposed PCB and components. Adjust only enough to support the card.

## Details

Full ID: `{part["id"]}`. Stem length {data["stem_length_mm"]:g} mm; individual part height {data["part_height_mm"]:g} mm; OOBB plate thickness 3 mm.

The inner plate has {len(data["m6_locations"])} M6 and {len(data["m3_locations"])} M3 mounting holes. The outer plate has {len(outer["m6_locations"])} M6 and {len(outer["m3_locations"])} M3 mounting holes. Every primitive request uses `overhang=True`.

The calculated height range allows for a bolt head {outer["bolt_head_min_height_mm"]:g}–{outer["bolt_head_max_height_mm"]:g} mm tall. Retest fit and overlap after changing defaults.

Regenerate with `python action_make_all.py`. Declarations are in `working_graphics_card_support.py`. Geometry and limits are in `components/graphics_card_support/working.py`. [M6 hex-head bolt dimensions](https://www.asmc.net/m6-x-1-00-x-100-mm-ft-coarse-thread-din-933-iso-4017-class-8-8-hex-cap-screw-bolt-medium-carbon-steel-zinc-plated/)
'''


def main(**kwargs):
    parts_root = Path(kwargs.get("parts_root", "parts"))
    ddict_parts = []
    for path in sorted(parts_root.glob("*/working.yaml")):
        part = yaml.safe_load(path.read_text(encoding="utf-8"))
        if part.get("oobb_type") not in ("drive_adapter", "drive_tray", "nzxt_grid_adapter_plate", "graphics_card_support"):
            continue
        ddict_parts.append(part)
        if part["oobb_type"] == "graphics_card_support":
            (path.parent / "README.md").write_text(graphics_card_page(part=part), encoding="utf-8")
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

Regenerate from the project root with `python action_make_all.py`. Editable declarations are in `working_populate_drive.py`; sourced drive datums are in `working_drive_dimensions.py`; geometry is in `working_scad.py`. Individual nominal and print-adjusted SCAD/STL files live here. Native CAD/STEP export is disabled for these parts because the configured helper rejects the underside countersink Booleans.
'''
        (path.parent / "README.md").write_text(text, encoding="utf-8")
    lines = ["# Computer component holders", "", "AI-generated CAD and instructions. Physical fit has not been tested.", "", "## Summary", "", "Drive adapters, open-ended drive trays, NZXT-grid captive-nut adapter plates and adjustable graphics-card supports. Built with the shared OOBB primitives and presentation style.", "", "## Parts", ""]
    for part in ddict_parts:
        lines.append(f'- [{part["display_name"]}](parts/{part["id"]}/)')
    lines.extend(["", "## Assembly", "", "Follow the instructions in the selected part folder. M3 fits 2.5-inch drives; 6-32 UNC fits standard 3.5-inch drives. The adapter bay holes require tapping. Check your drive's mounting pattern and screw penetration before use.", "", "## Details", "", "Run `python action_make_all.py` from this folder. The populate → working_oomp → working_scad → working_action pipeline regenerates individual SCAD, STL, PNG and instruction files without an AI or GUI session. OpenSCAD, Blender and the shared OOBB/OOMP Python libraries must be installed. The make-all entry also calls the configured SolidCraft helper; these parts disable that route because the helper rejects their underside countersink Booleans. Pass `action_make_all.main(run_solidcraft=False)` to omit the native launcher entirely.", "", "All drive mounting datums and source URLs are in [working_drive_dimensions.py](working_drive_dimensions.py). Edit the top-of-routine kwargs defaults in [working_populate_drive.py](working_populate_drive.py). The adapter is labelled 1 x 1; trays are 7 x 7 and 9 x 10. The OOBB side walls extend above the drive to form an adjustable front-to-back airflow channel when stacked. M6 and intermediate M3 holes run through the full wall height. `parts/drive_build.json` records mesh checks and hashes.", ""])
    Path("README.md").write_text("\n".join(lines), encoding="utf-8")
    with Path("README.md").open("a", encoding="utf-8") as handle:
        handle.write("\nAdd an NZXT captive-nut size with `python action_add_nzxt_grid.py --width 5 --height 4 --nut m6`. Sizes persist in [working_nzxt_grid.yaml](working_nzxt_grid.yaml). The four countersunk M4 mounting holes snap inward to the measured 6 mm grid; other compatible captive nuts remain on their OOBB grid. Each part includes single-body pause-print and separate base/cover files.\n")
        handle.write("\nGPU supports use a 14 mm inner-piece bore and 3 mm sleeve walls. An internal hex socket holds the M6 bolt head so the upper plate adjusts the height when twisted. Both 3 x 3 OOBB pieces are included in each size's `3dpr.stl`. Physical fit and load capacity have not been tested.\n\n")
        handle.write("| M6 bolt length | Contact-height range | Parts folder |\n| --- | --- | --- |\n")
        gpu_pairs = [part for part in ddict_parts if part["oobb_type"] == "graphics_card_support"]
        for pair in sorted(gpu_pairs, key=lambda part: part["geometry"]["inner"]["screw_length_mm"]):
            data = pair["geometry"]["inner"]
            handle.write(f'| {data["screw_length_mm"]} mm | {data["minimum_height_mm"]:g}–{data["maximum_height_mm"]:g} mm | [Pair](parts/{pair["id"]}/) |\n')


if __name__ == "__main__":
    main()
