# Graphics-card support pair, M6 x 100 mm screw

AI-generated CAD and instructions. Physical fit and load capacity have not been tested.

## Summary

![Inner piece and wide sleeve with its capped base plate](3dpr.png)

This folder contains both pieces for the M6 x 100 mm graphics-card support. The assembled contact height is 124.95–211.35 mm from the sleeve's base to the upper plate.

## Parts

- One inner and one outer printed piece, both with 3 x 3 OOBB plates.
- One fully threaded M6 x 100 mm external hex-head bolt (ISO 4017 / DIN 933, 10 mm across flats) and two standard M6 steel hex nuts.
- A thin nonconductive contact pad, if required for the card's shroud or backplate. Its thickness adds to the height figures.

The inner piece has a 14 mm central bore, 20 mm outside diameter and an M6 nut seat. The wide sleeve has a 20.4 mm bore, 26.4 mm outside diameter and a 3 × 3 OOBB plate at its 11.75 mm capped end. The underside has a Ø20 mm recess for the bolt head and socket wrench. The shaft passes through a 2.2 mm web into a second M6 hex recess inside the sleeve. The print file adds two bridge steps between the round recess and the shaft, plus relief at the nut pocket.

## Assembly

1. Print [3dpr.stl](3dpr.stl) to make both pieces in one job. Their OOBB plates sit side by side on the bed with a 10 mm gap. Clear the nut pocket and bolt socket of any print debris. Check the bridge at the sleeve's closed end.
2. Drop one M6 nut into the recess inside the wide sleeve. Insert the bolt from underneath and tighten it with a 10 mm socket until the nut clamps the bolt against the cap. The bolt should stay fixed when the upper piece turns.
3. Load the second M6 nut into the inner piece. Slide the inner piece into the sleeve and turn it onto the protruding bolt.
4. With the card lifted clear, hold the sleeve steady and turn the upper plate by hand. Stay within the stated contact-height range. At maximum height, 14.65 mm of guided overlap and 6 mm of bolt reach remain.
5. Seat the upper plate against a rigid, nonconductive contact area of the graphics card, clear of fans and PCB components.

## Details

Full ID: `oobb_part_holder_computer_component_graphics_card_support_100_mm_screw_pair_3_width_3_height_113_depth`. Stem length 110 mm; individual part height 113 mm; OOBB plate thickness 3 mm.

The inner plate has 8 M6 and 8 M3 mounting holes. The outer plate has 4 M6 and 8 M3 mounting holes. Every primitive request uses `overhang=True`.

The lower recess is 4.35 mm deep at the seat. Use a bolt head 3.85–4.15 mm tall.

Regenerate with `python action_make_all.py`. Declarations are in `working_graphics_card_support.py`. Geometry and limits are in `components/graphics_card_support/working.py`. [M6 hex-head bolt dimensions](https://www.asmc.net/m6-x-1-00-x-100-mm-ft-coarse-thread-din-933-iso-4017-class-8-8-hex-cap-screw-bolt-medium-carbon-steel-zinc-plated/)
