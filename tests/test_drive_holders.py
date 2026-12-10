"""Check catalogue identity and physical mounting paths in the exported meshes."""
import importlib.util
from pathlib import Path
import unittest

import numpy as np
import trimesh

import working_populate_drive
from oomp_populate_helper import build_oomp_id


ROOT = Path(__file__).resolve().parents[1]


class DriveHolderTests(unittest.TestCase):
    def test_generic_ids_match_computer_catalogue(self):
        source = Path("C:/gh/oomp_computer_version_5/working_populate_component.py")
        if not source.is_file():
            self.skipTest("Sibling computer catalogue not installed")
        spec = importlib.util.spec_from_file_location("computer_components", source)
        module = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(module)
        ids = {f'computer_{part["family"]}_{part["device_type"]}_{part.get("variant_slug_1", part.get("variant_slug", ""))}'
               for part in module.main() if not part["manufacturer"]}
        for part in working_populate_drive.main():
            self.assertIn(part["drive_oomp_id"], ids)
            if "target_oomp_id" in part:
                self.assertIn(part["target_oomp_id"], ids)

    def test_mesh_mounts_and_clearance(self):
        for part in working_populate_drive.main():
            part_id = build_oomp_id(part)
            for mode in ("3dpr", "true"):
                with self.subTest(part=part_id, mode=mode):
                    path = ROOT / "parts" / part_id / f"{mode}.stl"
                    self.assertTrue(path.is_file(), f"Run make-all first: {path}")
                    mesh = trimesh.load_mesh(path)
                    self.assertTrue(mesh.is_watertight)
                    self.assertEqual(len(mesh.split()), 1)
                    adapter = part["oobb_type"] == "drive_adapter"
                    small = part["drive"]["screw"] == "m3"
                    expected_extent = [101.6, 147, 12.7] if adapter else ([104, 104, 21] if small else [134, 149, 40.11])
                    np.testing.assert_allclose(mesh.extents, expected_extent, atol=0.01)
                    # Independent drawing coordinates, not calculated from CAD kwargs.
                    xs = (-30.86, 30.86) if small else (-47.625, 47.625)
                    ys = (-59.5, 17.1) if adapter else ((-36.175, 40.425) if small else (-32.22, 12.23))
                    for x in xs:
                        for y in ys:
                            self.assertFalse(mesh.contains([[x, y, z] for z in (.1, 1, 2.9, 3.9)]).any())
                            # Wide entry underneath; retained pad annulus above.
                            self.assertFalse(mesh.contains([[x + 2.1, y, .1]])[0])
                            self.assertTrue(mesh.contains([[x + 2.1, y, 3.5]])[0])
                    # Front and rear cable access stays open above the floor.
                    end_y = expected_extent[1] / 2 - .5
                    self.assertFalse(mesh.contains([[0, end_y, 5], [0, -end_y, 5]]).any())
                    self.assertFalse(mesh.contains([[0, 0, 1.5]])[0])
                    if adapter:
                        for y in (-45, -3.39, 56.6):
                            self.assertFalse(mesh.contains([[49, y, 6.35], [-49, y, 6.35]]).any())
                            self.assertTrue(mesh.contains([[49, y, 9]])[0])
                    else:
                        hx = 45 if small else 60
                        hy = 45 if small else 67.5
                        self.assertFalse(mesh.contains([[hx, hy, 1.5], [-hx, -hy, 1.5]]).any())
                        drive_top_z = 11 if small else 30.11
                        top_z = expected_extent[2] - .5
                        self.assertAlmostEqual(expected_extent[2] - drive_top_z, 10)
                        self.assertFalse(mesh.contains([[hx, hy - 7.5, top_z], [-hx, -hy + 7.5, top_z]]).any())
                        # M3 hole is narrow; material remains 2.2 mm from centre.
                        self.assertTrue(mesh.contains([[hx + 2.2, hy - 7.5, top_z]])[0])
                        # Full-height flange material remains between hole bores.
                        self.assertTrue(mesh.contains([[hx + 5, 0, top_z]])[0])
                        for row in range(part["height"]):
                            y = -hy + row * 15
                            self.assertFalse(mesh.contains([[hx, y, top_z], [-hx, y, top_z]]).any())
                        for row in range(part["height"] - 1):
                            y = -hy + 7.5 + row * 15
                            self.assertFalse(mesh.contains([[hx, y, top_z], [-hx, y, top_z]]).any())
                        # Solid end strip confirms no front/back OOBB hole row.
                        self.assertTrue(mesh.contains([[15, hy, 1.5], [-15, -hy, 1.5]]).all())
                        # The channel runs the full tray length above the drive.
                        air_z = drive_top_z + 5
                        drive_edge = part["drive"]["width_max_mm"] / 2
                        tray_length_samples = np.linspace(-end_y, end_y, 9)
                        channel = [[x, y, air_z] for x in (-drive_edge, 0, drive_edge)
                                   for y in tray_length_samples]
                        self.assertFalse(mesh.contains(channel).any())
                        # Longitudinal walls support the next tray along both sides.
                        for side in (-1, 1):
                            support_x = side * (hx + 4.5)
                            self.assertTrue(mesh.contains([[support_x, y, top_z]
                                                           for y in np.linspace(-hy, hy, 9)]).all())


if __name__ == "__main__":
    unittest.main()
