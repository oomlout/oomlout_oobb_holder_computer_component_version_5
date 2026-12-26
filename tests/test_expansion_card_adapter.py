"""Verify the MicroATX expansion card datums against the exported carrier."""
from pathlib import Path
import unittest

import numpy as np
import trimesh

from oomp_populate_helper import build_oomp_id
import working_populate_expansion_card_adapter
import working_populate_mother_board_plate


ROOT = Path(__file__).resolve().parents[1]


class ExpansionCardAdapterTests(unittest.TestCase):
    def test_adapter_aligns_with_both_motherboard_frames(self):
        adapter, = working_populate_expansion_card_adapter.main()
        data = adapter["geometry"]
        self.assertEqual(data["frame_mounts"], [[-127.5, 127.5], [-22.5, 127.5]])
        self.assertEqual(data["frame_mount_indices"], [1, 8])
        plates = [plate for plate in working_populate_mother_board_plate.main()
                  if plate["mother_board_oomp_id"] == adapter["mother_board_oomp_id"]]
        self.assertEqual(len(plates), 2)
        for plate in plates:
            for mount in data["frame_mounts"]:
                self.assertIn(mount, plate["geometry"]["perimeter"]["m6"])

        # Independent rear-edge datums from the MicroATX cutout reference.
        self.assertEqual(data["standoff_height_mm"], 10)
        self.assertAlmostEqual(data["screw_rail_z_mm"], 119.52)
        self.assertAlmostEqual(data["tab_tip_z_mm"], .41)
        tabs = [slot["tab_centre"] for slot in data["slots"]]
        screws = [slot["screw_centre"] for slot in data["slots"]]
        np.testing.assert_allclose(tabs, [[x, 122.61] for x in [-107.75, -87.43, -67.11, -46.79]], atol=.001)
        np.testing.assert_allclose(screws, [[x, 128.143] for x in [-99.436, -79.116, -58.796, -38.476]], atol=.001)

    def test_meshes_have_open_tab_slots_and_captive_screw_rail(self):
        adapter, = working_populate_expansion_card_adapter.main()
        folder = ROOT / "parts" / build_oomp_id(adapter)
        data = adapter["geometry"]
        rail_bottom = data["top_rail"][4]
        rail_top = data["screw_rail_z_mm"]
        rear = data["foot"][3]
        centre_x = (data["foot"][0] + data["foot"][1]) / 2
        for mode in ("true", "3dpr"):
            with self.subTest(mode=mode):
                mesh = trimesh.load_mesh(folder / f"{mode}.stl")
                self.assertTrue(mesh.is_watertight)
                self.assertEqual(len(mesh.split()), 1)
                self.assertAlmostEqual(mesh.bounds[0, 2], 0)
                extents = [119, 119.52, 21.08] if mode == "3dpr" else [119, 21.08, 119.52]
                np.testing.assert_allclose(mesh.extents, extents, atol=.03)

                def contains(points):
                    if mode == "3dpr":
                        points = [[x - centre_x, z - rail_top / 2, rear - y] for x, y, z in points]
                    return mesh.contains(points)

                for x, y in data["frame_mounts"]:
                    self.assertFalse(contains([[x, y, z] for z in (.1, 3, 5.9)]).any())
                    self.assertTrue(contains([[x, y + 4.5, 3]])[0])
                    self.assertFalse(contains([[x, y, 80]])[0])
                for slot in data["slots"]:
                    x, y = slot["tab_centre"]
                    self.assertFalse(contains([[x + dx, y + dy, 1.5] for dx in (-5.2, 5.2) for dy in (-.7, .7)]).any())
                    self.assertTrue(contains([[x + 6, y, 1.5]])[0])
                    self.assertFalse(contains([[x, y, .6], [x, y + 7, 55]]).any())
                    x, y = slot["screw_centre"]
                    self.assertFalse(contains([[x, y, rail_top - .2], [x + 2.5, y, rail_bottom + 1]]).any())
                    self.assertTrue(contains([[x + 2.5, y, rail_top - .3]])[0])


if __name__ == "__main__":
    unittest.main()
