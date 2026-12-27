"""Arrange this project in millimetres. The studio supplies the Blender primitives."""
PART = ROOT / "parts" / "oobb_part_holder_computer_component_fan_120_mm_full_perimeter_11_width_11_height_3_depth"


def arrange(**kwargs):
    bench(335,-7)
    mesh(PART/"part_1/3dpr.stl")
    mesh("source_file/assembly/computer_component_fan_120_mm.stl","black",(0,0,3))
    for x in (-52.5,52.5):
        for y in (-52.5,52.5):
            hardware("cap35",(x,y,28),shade="black")
            hardware("nut3",(x,y,-2.4))
    for i,colour in enumerate(("black","red","yellow")):
        cable("Fan loom",colour,[(58,50+i*2,14),(84,54+i*2,12),(113,64+i*2,2),(172,55+i*2,2)],1)
    camera(335,(0,0,13),(.6,-1.4,1.6))
