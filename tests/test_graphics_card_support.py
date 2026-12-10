"""Physical bore/roof, telescoping clearance, orientation and range checks."""
from pathlib import Path
import unittest

import numpy as np
import trimesh
from oomp_populate_helper import build_oomp_id

import working_graphics_card_support
import working_populate_drive


ROOT = Path(__file__).resolve().parents[1]


class GraphicsCardSupportTests(unittest.TestCase):
    def test_adjustment_ranges_and_adapter_taxonomy(self):
        parts = working_graphics_card_support.main()
        self.assertEqual(len(parts), 3)
        self.assertEqual(len({build_oomp_id(p) for p in parts}), 3)
        ranges = []
        for part in parts:
            self.assertEqual(set(part["geometry"]), {"inner", "outer"})
            data = part["geometry"]["inner"]
            self.assertEqual((part["width"], part["height"]), (3, 3))
            self.assertAlmostEqual(data["sleeve_floor_mm"], 11.75)
            self.assertGreaterEqual(data["minimum_overlap_mm"], 14)
            bolt_tip = data["bolt_seat_mm"] + data["screw_length_mm"]
            self.assertLessEqual(bolt_tip, data["minimum_height_mm"] - 4)
            ranges.append((data["minimum_height_mm"], data["maximum_height_mm"]))
        np.testing.assert_allclose(ranges, [(63.95, 75.35), (81.95, 118.35), (124.95, 211.35)])
        adapter = next(p for p in working_populate_drive.main() if p["oobb_type"] == "drive_adapter")
        self.assertEqual([adapter[f"taxonomy_{i}"] for i in range(1, 8)],
                         ["oobb", "part", "holder", "computer", "component", "adapter", "hard_drive"])
        self.assertFalse((ROOT / "parts/oobb_part_adapter_computer_component_hard_drive_2_5_inch_to_3_5_inch_1_width_1_height_3_depth").exists())

    def test_meshes_bores_and_print_orientation(self):
        for part in working_graphics_card_support.main():
            folder = ROOT / "parts" / build_oomp_id(part)
            for mode in ("true", "3dpr"):
                mesh = trimesh.load_mesh(folder / f"{mode}.stl")
                self.assertTrue(mesh.is_watertight)
                pieces = sorted(mesh.split(), key=lambda body: body.bounds[0, 0])
                self.assertEqual(len(pieces), 2)
                self.assertAlmostEqual(pieces[1].bounds[0, 0] - pieces[0].bounds[1, 0], 10.0)
                for piece, body in zip(("inner", "outer"), pieces):
                    data = part["geometry"][piece]
                    with self.subTest(screw=data["screw_length_mm"], piece=piece, mode=mode):
                        self.assertAlmostEqual(body.bounds[0, 2], 0.0)
                        np.testing.assert_allclose(body.extents, [44, 44, data["part_height_mm"]], atol=.03)
                        center_x = body.bounds[:, 0].mean()

                        def contains(points):
                            points = np.array(points, dtype=float)
                            points[:, 0] += center_x
                            if mode == "3dpr" and piece == "inner":
                                points[:, 1] *= -1
                                points[:, 2] = data["part_height_mm"] - points[:, 2]
                            return body.contains(points)

                        if piece == "inner":
                            plate_z = data["stem_length_mm"] + 1.5
                            self.assertTrue(contains([[20, 0, plate_z]])[0])
                            self.assertFalse(contains([[6.8, 0, 12], [0, 0, 7], [4, 0, 2]]).any())
                            self.assertTrue(contains([[7.2, 0, 12], [9.8, 0, 12], [4, 0, 7]]).all())
                            self.assertFalse(contains([[10.2, 0, 12]])[0])
                        else:
                            plate_z = 1.5
                            floor = data["sleeve_floor_mm"]
                            seat = data["bolt_seat_mm"]
                            nut = data["retaining_nut_z_mm"]
                            self.assertTrue(contains([[20, 0, plate_z], [10.4, 0, floor + 1], [13, 0, floor + 1]]).all())
                            self.assertFalse(contains([[20, 0, data["stem_length_mm"] + 1.5], [10, 0, floor + 1], [13.4, 0, floor + 1]]).any())
                            # The round recess keeps its full diameter up to
                            # the bearing ledges at the bolt-head depth.
                            self.assertFalse(contains([[9.9, 0, .2], [0, 9.9, seat - .2]]).any())
                            self.assertTrue(contains([[10.1, 0, .2], [0, 10.1, seat - .2],
                                                     [4, 0, seat + .12]]).all())
                            # The web passes the M6 shaft and retains the head
                            # below an open-top pocket sized for the second nut.
                            self.assertFalse(contains([[0, 0, seat + 1], [5.5, 0, nut + .6], [9, 0, floor + .2]]).any())
                            self.assertTrue(contains([[4, 0, seat + 1], [6.5, 0, nut + .6], [9, 0, floor - .2]]).all())
                            self.assertEqual(contains([[0, 8, seat + .12]])[0], mode == "true")
                            self.assertEqual(contains([[3.2, 3.2, seat + .45]])[0], mode == "true")
                            self.assertTrue(contains([[0, 8, seat + .45], [3.2, 3.2, seat + .75]]).all())
                        for x, y in data["m6_locations"] + data["m3_locations"]:
                            self.assertFalse(contains([[x, y, plate_z]])[0])

    def test_real_meshes_slide_without_collision_at_both_limits(self):
        for part in working_graphics_card_support.main():
            mesh = trimesh.load_mesh(ROOT / "parts" / build_oomp_id(part) / "true.stl")
            inner, outer = sorted(mesh.split(), key=lambda body: body.bounds[0, 0])
            for piece in (inner, outer):
                piece.apply_translation([-piece.bounds[:, 0].mean(), 0, 0])
            data = part["geometry"]["inner"]
            for extension in (data["minimum_extension_mm"], data["maximum_extension_mm"]):
                vertices = inner.vertices.copy()
                vertices[:, 2] += extension
                self.assertFalse(outer.contains(vertices).any(),
                                 f'Collision for {data["screw_length_mm"]} mm screw at {extension}')


if __name__ == "__main__":
    unittest.main()
