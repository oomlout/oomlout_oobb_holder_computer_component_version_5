# MicroATX full-height expansion card adapter, 4 slots

![Expansion card adapter](3dpr.png)

This carrier bolts to the rear M6 row of either 18 × 18 MicroATX OOBB mounting plate. It has 4 full-height bracket positions at 20.32 mm pitch, with lower tab slots and an upper screw rail. The open window gives access to card connectors.

## Print and assembly

1. Print [3dpr.stl](3dpr.stl) in its supplied rear-face-down orientation. [true.stl](true.stl) uses the installed orientation, with Z = 0 at the top of the mounting frame.
2. Orient the board with its rear I/O edge away from you and the expansion slots on the left. Bolt the carrier to rear M6 holes 1 and 8, counting from that left corner. Use M6 socket-head screws with 10 mm heads and M6 nuts below the frame.
3. Use 10 mm motherboard standoffs, measured from the mounting frame to the underside of the PCB. Press an M3 hex nut into each pocket under the adapter's top rail. The pockets use `overhang=True`.
4. Guide the bottom tab of the card's metal bracket into its slot while seating the card in the motherboard connector. Fit an M3 × 8 pan-head screw and washer through the bracket flange into the captive nut.

The screw rail is 119.52 mm above the frame. Verify that each card seats fully before tightening. Physical fit and load capacity have yet to be checked.

## Regeneration and dimensions

Run `python action_make_all.py` to regenerate the SCAD, STL and preview. Adjust the standoff height in [working_populate_expansion_card_adapter.py](../../working_populate_expansion_card_adapter.py). The slot and fastener datums are in [working_expansion_card_adapter.py](../../working_expansion_card_adapter.py) and are referenced to the board's left and rear edges.

- [PCI Express Card Electromechanical Specification, full-height I/O bracket](https://whycan.com/files/members/1761/PCIe_CEM_SPEC_R4_V9_12072018_NCB.pdf#page=137)
- [Protocase MicroATX cutout DXF](https://www.protocase.com/resources/how-to-design-for-motherboards/mini-itx-micro-atx-atx-boards.zip)
- [Protocase MicroATX enclosure guide, pages 13 and 29–30](https://www.protocase.com/pdf/guide/Motherboard%20Enclosure%20Design%20Guide.pdf#page=29)
