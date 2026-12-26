"""Check the flat M3 socket-cap seat in the printable fan kits."""
from pathlib import Path
import unittest

import numpy as np
import trimesh

from oomp_populate_helper import build_oomp_id
import working_populate_fan_plate


class FanPlateTests(unittest.TestCase):
    def test_socket_cap_inserts_in_plate_and_adapter_exports(self):
        parts = Path(__file__).resolve().parents[1] / "parts"
        for part in working_populate_fan_plate.main():
            folder = parts / build_oomp_id(part)
            for filename in ("3dpr.stl", "3dpr_mounting_adapters.stl", "true_mounting_adapters.stl"):
                with self.subTest(part=folder.name, file=filename):
                    mesh = trimesh.load_mesh(folder / filename)
                    bodies = mesh.split()
                    self.assertEqual(len(bodies), 13 if filename == "3dpr.stl" else 12)
                    inserts = [body for body in bodies if np.isclose(body.extents[0], 8.0)]
                    self.assertEqual(len(inserts), 4)
                    for insert in inserts:
                        np.testing.assert_allclose(insert.extents, [8, 8, 4.2], atol=.02)
                        x, y, _ = insert.bounds.mean(axis=0)
                        # The M3 bore runs straight through the bearing face and pilot.
                        bore = 1.5 if filename.startswith("true") else 1.8
                        levels = (.05, 1.45, 1.55, 4.15)
                        probes = [[x + r, y, z] for z in levels for r in (bore - .05, bore + .05, 2.5, 2.65)]
                        expected = [[False, True, True, z < 1.5] for z in levels]
                        np.testing.assert_array_equal(insert.contains(probes).reshape(4, 4), expected)
