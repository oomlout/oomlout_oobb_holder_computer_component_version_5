"""Mounting-lattice, nut-clearance and exported-solid checks for NZXT plates."""
from contextlib import chdir
import math
from pathlib import Path
import shutil
import subprocess
from tempfile import TemporaryDirectory
import unittest

import numpy as np
import oobb
from oomp_populate_helper import build_oomp_id
import trimesh

import action_add_nzxt_grid
import working_nzxt_grid


ROOT = Path(__file__).resolve().parents[1]


class NzxtGridTests(unittest.TestCase):
    def test_largest_even_plate_and_independent_joining_hardware(self):
        part = working_nzxt_grid.plate(width=16, height=6)
        self.assertEqual((part["geometry"]["width_mm"], part["geometry"]["height_mm"]), (239, 89))
        self.assertGreater(18 * 15 - 1, 240)
        self.assertGreater(8 * 15 - 1, 110)
        joining = part["screw_together_geometry"]
        self.assertEqual(len(joining["fasteners"]), 8)
        self.assertEqual(len(part["geometry"]["nuts"]), 92)
        self.assertFalse(part["geometry"]["fasteners"])
        folder = ROOT / "parts" / build_oomp_id(part)
        for mode in ("true", "3dpr"):
            pause = trimesh.load_mesh(folder / f"{mode}.stl")
            base = trimesh.load_mesh(folder / f"{mode}_base.stl")
            face = trimesh.load_mesh(folder / f"{mode}_face.stl")
            for mesh, depth in ((pause, 12), (base, 9), (face, 3)):
                self.assertTrue(mesh.is_watertight)
                self.assertEqual(len(mesh.split()), 1)
                np.testing.assert_allclose(mesh.extents, [239, 89, depth], atol=.03)
            for x, y in joining["fasteners"]:
                self.assertTrue(pause.contains([[x, y, 11.8]])[0])
                self.assertFalse(base.contains([[x, y, 1.5], [x + 2.6, y, 1.5]]).any())
                self.assertFalse(face.contains([[x, y, 1.5], [x + 2.1, y, 2.9]]).any())
    def test_arbitrary_rectangles_remain_on_the_6_mm_lattice(self):
        for width in range(2, 18):
            for height in range(2, 13):
                for nut in ("m3", "m6"):
                    data = working_nzxt_grid.component().layout(width=width, height=height, radius_name=nut)
                    self.assertEqual(len(data["mounts"]), 4)
                    self.assertEqual(len({tuple(p) for p in data["mounts"]}), 4)
                    for span, units in ((data["mount_span_x_mm"], width), (data["mount_span_y_mm"], height)):
                        self.assertAlmostEqual(span % 6, 0)
                        self.assertLessEqual(span, (units - 1) * 15)
                        self.assertGreater(span, (units - 1) * 15 - 6)
                    self.assertFalse(any(p in data["nuts"] for p in data["removed_corner_nuts"]))
                    envelope = 5.92 if nut == "m6" else 3.70
                    self.assertTrue(all(math.dist(p, m) >= envelope + 2.25 + 1
                                        for p in data["nuts"] for m in data["mounts"]))
        data = working_nzxt_grid.component().layout(width=4, height=5)
        self.assertEqual((data["mount_span_x_mm"], data["mount_span_y_mm"]), (42, 60))

    def test_size_declarations_persist_and_reject_impossible_corners(self):
        with TemporaryDirectory() as directory, chdir(directory):
            action_add_nzxt_grid.main(width=4, height=5, radius_name="m3", build=False)
            action_add_nzxt_grid.main(width=4, height=5, radius_name="m3", build=False)
            action_add_nzxt_grid.main(width=7, height=3, radius_name="m6", build=False)
            parts = working_nzxt_grid.main()
            self.assertEqual(len(parts), 2)
            self.assertEqual(len({build_oomp_id(part) for part in parts}), 2)
            self.assertTrue(all(build_oomp_id(part).startswith(
                "oobb_part_holder_computer_component_adapter_plate_nzxt_grid_") for part in parts))
            before = Path("working_nzxt_grid.yaml").read_bytes()
            with self.assertRaises(ValueError):
                action_add_nzxt_grid.main(width=1, height=4, build=False)
            self.assertEqual(Path("working_nzxt_grid.yaml").read_bytes(), before)

    def test_published_default_retains_centre_nuts_and_replaces_corner_nuts(self):
        part = working_nzxt_grid.plate()
        folder = ROOT / "parts" / build_oomp_id(part)
        self.assertEqual(len(part["geometry"]["nuts"]), 5)
        for mode in ("true", "3dpr"):
            mesh = trimesh.load_mesh(folder / f"{mode}.stl")
            self.assertTrue(mesh.is_watertight)
            self.assertEqual(len(mesh.split()), 1)
            # The shared R5 plate's 50-segment circles undershoot one envelope
            # direction by 0.020 mm; allow tessellation, not mounting drift.
            np.testing.assert_allclose(mesh.extents, [44, 44, 12], atol=.03)
            for x in (-15, 15):
                for y in (-15, 15):
                    self.assertFalse(mesh.contains([[x, y, z] for z in (.2, 5, 8, 11.8)]).any())
                    self.assertTrue(mesh.contains([[x + 3, y, 6]])[0])  # No corner hex pocket.
                    self.assertFalse(mesh.contains([[x + 3, y, 11.8]])[0])  # M4 head entry.
            self.assertFalse(mesh.contains([[4, 0, 6]])[0])  # Central captive nut.
            self.assertTrue(mesh.contains([[4, 0, 11]])[0])  # Cover captures it.
            pair = trimesh.load_mesh(folder / f"{mode}_pair.stl")
            self.assertTrue(pair.is_watertight)
            self.assertEqual(len(pair.split()), 2)

    def test_non_square_m3_and_smallest_m6_meshes(self):
        api = working_nzxt_grid.component()
        for width, height, nut in ((4, 5, "m3"), (2, 2, "m6")):
            with self.subTest(size=(width, height, nut)), TemporaryDirectory() as directory:
                data = api.layout(width=width, height=height, radius_name=nut)
                thing = oobb.get_default_thing(type="nzxt_grid_adapter_plate")
                api.draw(thing, oobb, width=width, height=height, radius_name=nut)
                self.assertTrue(all(item["overhang"] is True for item in thing["components_objects"]))
                scad = Path(directory) / "part.scad"
                stl = Path(directory) / "part.stl"
                oobb.opsc_make_object(str(scad), thing["components"], mode="3dpr", save_type="none")
                result = subprocess.run([shutil.which("openscad"), "-o", str(stl), str(scad)],
                                        capture_output=True, text=True, timeout=120)
                self.assertEqual(result.returncode, 0, result.stderr)
                mesh = trimesh.load_mesh(stl)
                self.assertTrue(mesh.is_watertight)
                self.assertEqual(len(mesh.split()), 1)
                np.testing.assert_allclose(mesh.extents, [width * 15 - 1, height * 15 - 1,
                                                         data["assembly_depth"]], atol=.03)
                for x, y in data["mounts"]:
                    self.assertFalse(mesh.contains([[x, y, 1], [x, y, data["assembly_depth"] - .1]]).any())


if __name__ == "__main__":
    unittest.main()
