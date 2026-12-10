# Graphics-card support pair, M6 x 50 mm screw

AI-generated CAD and instructions. Physical fit and load capacity have not been tested.

## Summary

![Nominal inner and outer pieces with their plates on top](3dpr.png)

This folder contains both pieces for the axial M6 x 50 mm graphics-card support. The assembled contact height is 77.35–120.85 mm from the sleeve's closed bottom to the upper plate's top.

## Parts

- One inner and one outer printed piece, both with 3 x 3 OOBB plates.
- One fully threaded M6 x 50 mm external hex-head bolt (ISO 4017 / DIN 933, 10 mm across flats) and one standard M6 steel hex nut.
- A thin nonconductive contact pad, if required for the card's shroud or backplate. Its thickness adds to the height figures.

The inner piece has a 14 mm central bore, 20 mm outside diameter and a hex seat for the M6 nut. The outer sleeve has a 20.4 mm bore and 26.4 mm outside diameter, giving 3 mm walls and 0.4 mm diametral sliding clearance. Its internal hex socket measures 10.25 mm across flats and 4 mm deep at the seating ledges. The socket holds the bolt head steady while the inner piece turns. The print file includes OOBB bridge steps in both hex pockets.

## Assembly

1. Print [3dpr.stl](3dpr.stl) to make both pieces in one job. Their OOBB plates sit side by side on the bed with a 10 mm gap. Clear the nut pocket and bolt socket of any print debris. Check the bridge at the sleeve's closed end.
2. Fit the M6 nut into the lower hex seat of the inner piece. Thread the bolt into the nut with its hex head pointing down. Slide the assembly into the outer sleeve and turn it until the bolt head drops into the socket.
3. With the card lifted clear, hold the outer sleeve steady and keep light downward pressure on the inner piece to seat the bolt head. Twist the upper plate by hand to raise or lower the support.
4. Keep the clear gap between the plates within 4.35–47.85 mm (top-to-top plate offset 7.35–50.85 mm). At maximum height, 19.15 mm of guided overlap and at least 6 mm of bolt reach remain.
5. Seat the upper contact plate against a rigid, nonconductive contact area on the graphics card, clear of fans, exposed PCB and components. Adjust only enough to support the card.

## Details

Full ID: `oobb_part_holder_computer_component_graphics_card_support_50_mm_screw_pair_3_width_3_height_70_depth`. Stem length 67 mm; individual part height 70 mm; OOBB plate thickness 3 mm.

The inner plate has 8 M6 and 8 M3 mounting holes. The outer plate has 4 M6 and 8 M3 mounting holes. Every primitive request uses `overhang=True`.

The calculated height range allows for a bolt head 3.85–4.15 mm tall. Retest fit and overlap after changing defaults.

Regenerate with `python action_make_all.py`. Declarations are in `working_graphics_card_support.py`. Geometry and limits are in `components/graphics_card_support/working.py`. [M6 hex-head bolt dimensions](https://www.asmc.net/m6-x-1-00-x-100-mm-ft-coarse-thread-din-933-iso-4017-class-8-8-hex-cap-screw-bolt-medium-carbon-steel-zinc-plated/)
