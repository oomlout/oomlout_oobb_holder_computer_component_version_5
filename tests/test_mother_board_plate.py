"""Check the printed motherboard quadrants and joint stacks against the drawings."""
from pathlib import Path
import unittest

import numpy as np
import trimesh

from oomp_populate_helper import build_oomp_id
import working_mother_board_plate
import working_populate_mother_board_plate


ROOT = Path(__file__).resolve().parents[1]


class MotherBoardPlateTests(unittest.TestCase):
    def test_bed_size_and_mounting_geometry(self):
        part = next(part for part in working_populate_mother_board_plate.main() if "skeleton" not in part["geometry"])
        folder = ROOT / "parts" / build_oomp_id(part)
        data = part["geometry"]
        self.assertEqual(part["mother_board_oomp_id"], "computer_component_mother_board_micro_atx")
        self.assertEqual(len(data["perimeter"]["m6"]), 68)
        self.assertEqual(len(data["perimeter"]["m3"]), 64)

        assembled = trimesh.load_mesh(folder / "3dpr_assembled.stl")
        self.assertTrue(assembled.is_watertight)
        self.assertEqual(len(assembled.split()), 4)
        np.testing.assert_allclose(assembled.extents, [269, 269, 7], atol=.03)
        for quadrant in working_mother_board_plate.QUADRANTS:
            piece = trimesh.load_mesh(folder / f"3dpr_{quadrant}.stl")
            self.assertTrue(piece.is_watertight)
            self.assertEqual(len(piece.split()), 1)
            self.assertLess(max(piece.extents[:2]), 256)
            self.assertAlmostEqual(piece.bounds[0, 2], 0)

        # Figure 3 positions transformed to centred CAD coordinates, rear at +Y.
        mounts = [(-87.63, 111.76), (-41.91, 111.76), (115.57, 88.90),
                  (-41.91, -43.18), (115.57, -43.18), (-41.91, -115.57),
                  (115.57, -115.57), (-107.95, -43.18), (-87.63, -43.18)]
        self.assertFalse(assembled.contains([[x, y, 6.5] for x, y in mounts]).any())
        self.assertFalse(assembled.contains([[x + 3, y, 3] for x, y in mounts]).any())
        self.assertTrue(assembled.contains([[x + 3, y, 6.5] for x, y in mounts]).all())
        for centres in data["perimeter"].values():
            self.assertFalse(assembled.contains([[x, y, 3.5] for x, y in centres]).any())

        self.assertEqual(len(data["joints"]), 12)
        self.assertAlmostEqual(data["thread_reach_mm"], 2.4)
        for joint in data["joints"]:
            x, y = joint["centre"]
            self.assertFalse(assembled.contains([[x, y, z] for z in (.5, 3.6, 4.3, 6.9)]).any())
            self.assertFalse(assembled.contains([[x + 3, y, .5], [x + 3, y, 6.5]]).any())
            self.assertTrue(assembled.contains([[x + 4, y, 3.8], [x + 4, y, 6.4]]).all())

    def test_skeleton_exports_preserve_hardware_and_open_areas(self):
        solid, skeleton = (part for part in working_populate_mother_board_plate.main()
                           if part["mother_board_oomp_id"] == "computer_component_mother_board_micro_atx")
        data = skeleton["geometry"]
        folder = ROOT / "parts" / build_oomp_id(skeleton)
        assembled = trimesh.load_mesh(folder / "3dpr_assembled.stl")
        self.assertIn("_style_skeleton_", folder.name)
        self.assertEqual(data["perimeter"], solid["geometry"]["perimeter"])
        self.assertEqual(data["standoffs"], solid["geometry"]["standoffs"])
        self.assertEqual(len(data["skeleton"]["perimeter_nuts"]), 34)
        self.assertEqual(len(data["joints"]), 12)
        self.assertAlmostEqual(data["thread_reach_mm"], 2.4)
        np.testing.assert_allclose(assembled.extents, [269, 269, 10], atol=.03)
        self.assertTrue(assembled.is_watertight)
        self.assertEqual(len(assembled.split()), 4)
        for quadrant in working_mother_board_plate.QUADRANTS:
            piece = trimesh.load_mesh(folder / f"3dpr_{quadrant}.stl")
            self.assertTrue(piece.is_watertight)
            self.assertEqual(len(piece.split()), 1)
            self.assertLess(max(piece.extents[:2]), 256)
            self.assertAlmostEqual(piece.bounds[0, 2], 0)

        # The 14 mm perimeter ends at 120.5 mm, and the shared rib
        # at the south-west standoffs spans Y=-43.18 ± 7 mm.
        self.assertTrue(assembled.contains([[90, 120.6, 5], [120.6, 75, 5], [-64, -36.28, 5],
                                           [-64, -50.08, 5]]).all())
        self.assertFalse(assembled.contains([[90, 120.4, 5], [120.4, 75, 5], [-64, -36.08, 5],
                                            [-64, -50.28, 5]]).any())

        # Horizontal and vertical pockets retain flats parallel to the rim.
        self.assertFalse(assembled.contains([[-61.95, 127.5, 1], [127.5, 118.05, 1]]).any())
        self.assertTrue(assembled.contains([[-67.5, 132.9, 1], [132.9, 112.5, 1], [-48, 127.5, 1]]).all())
        # Check the printable bridge relief just above the 5.5 mm pocket.
        np.testing.assert_array_equal(assembled.contains([[-67.5, 131.5, 5.62], [-67.5, 131.5, 6.2]]),
                                      [False, True])

        # Both lap ends follow an R7 tip. At the root, the full-width upper
        # tab fits the receiving rail with 0.35 mm clearance per side.
        bodies = assembled.split()
        north_west = next(body for body in bodies if body.contains([[-133, 133, 8]])[0])
        north_east = next(body for body in bodies if body.contains([[133, 133, 8]])[0])
        joint = next(j for j in data["joints"] if (j["upper"], j["lower"]) == ("north_west", "north_east"))
        corner = np.array(joint["tongue_centre"]) + np.array(joint["tongue_size"]) / 2 - 7
        for body, z in ((north_west, 9.5), (north_east, 6.8)):
            probes = [[*(corner + radius / np.sqrt(2)), z] for radius in (6.85, 7.17)]
            np.testing.assert_array_equal(body.contains(probes), [True, False])
        y = joint["centre"][1]
        for sign in (-1, 1):
            probes = [[.5, y + sign * offset, 9.5] for offset in (6.9, 7.18, 7.55)]
            np.testing.assert_array_equal(north_west.contains(probes), [True, False, False])
            np.testing.assert_array_equal(north_east.contains(probes), [False, False, True])

        # The standoff arm meets the perimeter at its full 14 mm width.
        # Its free end rounds around the standoff without narrowing the root.
        x, y = -87.63, 111.76
        self.assertTrue(north_west.contains([[x - 6.9, 120.4, 9], [x + 6.9, 120.4, 9]]).all())
        self.assertFalse(north_west.contains([[x - 7.1, 120.4, 9], [x + 7.1, 120.4, 9]]).any())
        probes = [[x + radius / np.sqrt(2), y - radius / np.sqrt(2), 9] for radius in (6.85, 7.17)]
        np.testing.assert_array_equal(north_west.contains(probes), [True, False])

        for mount in data["standoffs"]:
            x, y = mount["x_mm"], mount["y_mm"]
            self.assertFalse(assembled.contains([[x + 3, y, 4], [x, y, 9.5]]).any())
            self.assertTrue(assembled.contains([[x + 3, y, 9.5]])[0])
        for joint in data["joints"]:
            x, y = joint["centre"]
            self.assertFalse(assembled.contains([[x, y, z] for z in (.5, 6.6, 7.3, 9.9)]).any())
            self.assertTrue(assembled.contains([[x + 4, y, 6.8], [x + 4, y, 9.4]]).all())
            tangent = 1 if joint["direction"][0] else 0
            outer_edge = abs(joint["recess_centre"][tangent]) + joint["recess_size"][tangent] / 2
            self.assertLessEqual(outer_edge, 120.5 - 7.0 + 1e-6)

    def test_atx_carrier_has_both_patterns_and_recessed_micro_atx_triangles(self):
        part = next(part for part in working_populate_mother_board_plate.main()
                    if part["mother_board_oomp_id"] == "computer_component_mother_board_atx")
        folder = ROOT / "parts" / build_oomp_id(part)
        data = part["geometry"]
        self.assertEqual(part["micro_board_oomp_id"], "computer_component_mother_board_micro_atx")
        self.assertEqual(set(data["atx_mounts"]), set("ACFGHJKLM"))
        self.assertEqual(set(data["micro_atx_mounts"]), set("BCFHJLMRS"))
        self.assertEqual(len(data["standoffs"]), 12)
        self.assertEqual(len(data["skeleton"]["perimeter_nuts"]), 38)
        # ATX 2.2 figures 2 and 3, with MicroATX registered to the I/O edge.
        expected = {
            "A": (-135.89, 111.76), "B": (-57.15, 111.76), "C": (-11.43, 111.76),
            "F": (146.05, 88.9), "G": (-135.89, -43.18), "H": (-11.43, -43.18),
            "J": (146.05, -43.18), "K": (-135.89, -115.57), "L": (-11.43, -115.57),
            "M": (146.05, -115.57), "R": (-77.47, -43.18), "S": (-57.15, -43.18),
        }
        self.assertEqual({m["label"]: (m["x_mm"], m["y_mm"]) for m in data["standoffs"]}, expected)
        for mode in ("true", "3dpr"):
            with self.subTest(mode=mode):
                mesh = trimesh.load_mesh(folder / f"{mode}_assembled.stl")
                self.assertTrue(mesh.is_watertight)
                self.assertEqual(len(mesh.split()), 4)
                np.testing.assert_allclose(mesh.extents, [329, 269, 10], atol=.03)
                holes = [[x, y, z] for x, y in expected.values() for z in (.5, 8.7, 9.9)]
                self.assertFalse(mesh.contains(holes).any())
                self.assertFalse(mesh.contains([[x + 2.8, y, 5] for x, y in expected.values()]).any())
                self.assertTrue(mesh.contains([[x + 2.8, y, 9] for x, y in expected.values()]).all())
                # Each triangular floor sits 0.6 mm below the board face.
                floors = mesh.triangles[np.all(np.isclose(mesh.triangles[:, :, 2], 9.4), axis=1)]
                self.assertEqual(len(floors), 9)
                marks = [[x - np.sign(x) * 5, y] for label, (x, y) in expected.items() if label in "BCFHJLMRS"]
                np.testing.assert_allclose(sorted(floors.mean(axis=1)[:, :2].round(3).tolist()), sorted(marks), atol=.001)
                self.assertTrue(mesh.contains([[expected[label][0] + 5, expected[label][1], 9.8]
                                              for label in "AGK"]).all())

    def test_skeleton_layout_accepts_a_rectangular_board(self):
        ddict_mounts = []
        ddict_mounts.append({"label": "A", "x_from_left_mm": 40, "y_from_rear_mm": 40})
        ddict_mounts.append({"label": "B", "x_from_left_mm": 130, "y_from_rear_mm": 111})
        board = {
            "id": "computer_component_mother_board_test_rectangular",
            "mother_board_dimensions": {"width_mm": 180, "depth_mm": 150, "mounts": ddict_mounts},
            "sources": {},
        }
        part = working_populate_mother_board_plate.make_part(board=board, width=14, height=12,
                                                             depth=10, style="skeleton")
        data = part["geometry"]
        self.assertEqual((data["half_x_mm"], data["half_y_mm"]), (104.5, 89.5))
        self.assertEqual(len(data["joints"]), 8)
        self.assertEqual(len(data["skeleton"]["quadrants"]), 4)
        self.assertEqual(part["taxonomy_7"], "test_rectangular")


if __name__ == "__main__":
    unittest.main()
