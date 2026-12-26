"""Check the ATX mounting face and the side-loading M6 nut paths in the STLs."""
from pathlib import Path
import unittest

import numpy as np
import trimesh

from oomp_populate_helper import build_oomp_id
import working_populate_power_supply


class PowerSupplyTests(unittest.TestCase):
    def check_mounting_face(self, mesh):
        # Catalogue positions measured from the bottom left of the rear elevation.
        mounts = [(-69, 80), (69, 80), (-69, 16), (45, 6)]
        for radius, solid in ((1.95, False), (2.05, True), (4.3, True)):
            probes = [[x + radius, y, z] for x, z in mounts for y in (.05, 1.5, 2.95)]
            self.assertTrue(np.all(mesh.contains(probes) == solid))
        self.assertFalse(mesh.contains([[x + 3, 3.05, z] for x, z in mounts]).any())
        self.assertFalse(mesh.contains([[-25, 2, 6.5], [-25, 2, 79.5], [45, 2, 13.5], [45, 2, 46]]).any())
        # Both holders clear the 86 mm housing by 1.5 mm behind the mounting face.
        for z, solid in ((87.45, False), (87.55, True)):
            probes = [[x, y, z] for x in (-60, 0, 60) for y in (3.05, 10, 22.4)]
            self.assertTrue(np.all(mesh.contains(probes) == solid))

    def test_faceplate_and_captive_rail(self):
        part = next(p for p in working_populate_power_supply.main() if "side_rails" not in p["geometry"])
        self.assertEqual(part["power_supply_oomp_id"], "computer_component_power_supply_atx")
        folder = Path(__file__).resolve().parents[1] / "parts" / build_oomp_id(part)
        for mode in ("true", "3dpr"):
            with self.subTest(mode=mode):
                mesh = trimesh.load_mesh(folder / f"{mode}.stl")
                self.assertTrue(mesh.is_volume)
                self.assertEqual(len(mesh.split()), 1)
                if mode == "3dpr":
                    np.testing.assert_allclose(mesh.bounds, [[-75, -50.5, 0], [75, 50.5, 22.5]], atol=.01)
                    mesh.apply_translation([0, -50.5, 0])
                    mesh.apply_transform(trimesh.transformations.rotation_matrix(-np.pi / 2, [1, 0, 0]))
                np.testing.assert_allclose(mesh.bounds, [[-75, 0, 0], [75, 22.5, 101]], atol=.01)
                self.assertFalse(np.any((mesh.vertices[:, 1] > 3.01) & (mesh.vertices[:, 2] < 87.49)))
                self.check_mounting_face(mesh)

                # Probe both sides of each R7 outline and the exposed R1.5 rims.
                for side in (-1, 1):
                    for z, direction in ((7, -1), (94, 1)):
                        probes = [[side * (68 + r / np.sqrt(2)), 2, z + direction * r / np.sqrt(2)]
                                  for r in (6.9, 7.1)]
                        np.testing.assert_array_equal(mesh.contains(probes), [True, False])
                rims = [[74, .2, 43], [74.5, .2, 43], [70, .2, 43], [69.5, .2, 43],
                        [0, 22.3, 100], [0, 22.3, 100.5]]
                np.testing.assert_array_equal(mesh.contains(rims), [True, False] * 3)
                self.assertTrue(mesh.contains([[74.9, 2.9, 43], [69.1, 2.9, 43], [0, 22.4, 87.6]]).all())

                front = [-67.5, -37.5, -7.5, 22.5, 52.5]
                top = [-52.5, -22.5, 7.5, 37.5, 67.5]
                self.assertFalse(mesh.contains([[x, y, 93.5] for x in front for y in (.1, 15, 22.4)]).any())
                self.assertTrue(mesh.contains([[x, 15, 100] for x in front]).all())
                self.assertTrue(mesh.contains([[x, .1, 93.5] for x in top]).all())
                # The M6 bores continue at full diameter below the captive nuts.
                bore = 3.25 if mode == "3dpr" else 3.0
                probes = [[x + dx, 15, z] for x in top for dx in (0, bore - .05)
                          for z in (87.55, 88.9, 89.1, 92.5, 97, 100.9)]
                self.assertFalse(mesh.contains(probes).any())
                self.assertTrue(mesh.contains([[x + bore + .05, 15, 87.55] for x in top]).all())

                # Nine half-pitch positions accept an M3 screw on either axis.
                intermediate = range(-60, 61, 15)
                through = [[x, y, 93.5] for x in intermediate for y in (.2, 5, 15, 22.4)]
                vertical = [[x, 15, z] for x in intermediate for z in (89.1, 92.5, 97, 100.9)]
                self.assertFalse(mesh.contains(through + vertical).any())
                self.assertTrue(mesh.contains([[x, 15, 88.9] for x in intermediate]).all())
                radius = 1.8 if mode == "3dpr" else 1.5
                for delta, solid in ((-.05, False), (.05, True)):
                    probes = [[x + radius + delta, y, z] for x in intermediate
                              for y, z in ((4, 93.5), (15, 99), (20, 93.5))]
                    self.assertTrue(np.all(mesh.contains(probes) == solid))

                # A flat enters from +Y. A rotated hex corner cannot pass the guide.
                half_slot = 5.122 if mode == "3dpr" else 4.997
                for side in (-1, 1):
                    for delta, solid in ((-.03, False), (.03, True)):
                        probes = [[x + side * (half_slot + delta), y, 92.5] for x in top for y in (15, 19, 22.45)]
                        self.assertTrue(np.all(mesh.contains(probes) == solid))
                self.assertTrue(mesh.contains([[x, 8.9, 92.5] for x in top]).all())
                self.assertFalse(mesh.contains([[x, 9.4, 92.5] for x in top]).any())
                # The OOBB overhang cuts step out above and below each printed pocket.
                relief = [[x + 4, 15, z] for x in top for z in (89.8, 95.7)]
                self.assertTrue(np.all(mesh.contains(relief) == (mode == "true")))

    def test_side_rails_follow_the_top_grid_and_clear_the_housing(self):
        part = next(p for p in working_populate_power_supply.main() if "side_rails" in p["geometry"])
        folder = Path(__file__).resolve().parents[1] / "parts" / build_oomp_id(part)
        for mode in ("true", "3dpr"):
            with self.subTest(mode=mode):
                mesh = trimesh.load_mesh(folder / f"{mode}.stl")
                self.assertTrue(mesh.is_volume)
                self.assertEqual(len(mesh.split()), 1)
                if mode == "3dpr":
                    mesh.apply_translation([0, -50.5, 0])
                    mesh.apply_transform(trimesh.transformations.rotation_matrix(-np.pi / 2, [1, 0, 0]))
                np.testing.assert_allclose(mesh.bounds, [[-90, 0, 0], [90, 22.5, 101]], atol=.01)
                x, y, z = mesh.vertices.T
                self.assertFalse(np.any((np.abs(x) < 76.99) & (y > 3.01) & (z < 87.49)))
                self.check_mounting_face(mesh)
                for side in (-1, 1):
                    # The existing 0.5 mm side gap plus 1.5 mm extra leaves 154 mm inside.
                    for x, solid in ((76.95, False), (77.05, True)):
                        probes = [[side * x, y, z] for z in (10, 34, 65, 86) for y in (3.05, 10, 22.4)]
                        self.assertTrue(np.all(mesh.contains(probes) == solid))
                    front = (93.5, 63.5, 33.5)
                    cross = (78.5, 48.5, 18.5)
                    middle = (86, 71, 56, 41, 26)
                    self.assertFalse(mesh.contains([[side * 82.5, y, z] for z in front + middle
                                                    for y in (.1, 11, 22.4)]).any())
                    self.assertTrue(mesh.contains([[side * 82.5, .1, z] for z in cross]).all())
                    self.assertTrue(mesh.contains([[side * 89.9, 15, z] for z in front]).all())
                    radius = 3.25 if mode == "3dpr" else 3.0
                    through = [[side * x, 15, z + offset] for z in cross for x in (77.05, 78.5, 81.5, 86, 89.95)
                               for offset in (0, radius - .05)]
                    self.assertFalse(mesh.contains(through).any())
                    self.assertTrue(mesh.contains([[side * 77.05, 15, z + radius + .05] for z in cross]).all())
                    self.assertFalse(mesh.contains([[side * x, 15, z] for z in middle for x in (78.6, 89.9)]).any())
                    self.assertTrue(mesh.contains([[side * 78.4, 15, z] for z in middle]).all())
                    # Each nut slides in along +Y's edge with its flats against the slot.
                    half_slot = 5.122 if mode == "3dpr" else 4.997
                    for delta, solid in ((-.03, False), (.03, True)):
                        probes = [[side * 82.5, y, z + sign * (half_slot + delta)]
                                  for z in cross for y in (15, 20, 22.45) for sign in (-1, 1)]
                        self.assertTrue(np.all(mesh.contains(probes) == solid))
                    relief = [[side * x, 15, z + 4] for z in cross for x in (79.3, 85.2)]
                    self.assertTrue(np.all(mesh.contains(relief) == (mode == "true")))
