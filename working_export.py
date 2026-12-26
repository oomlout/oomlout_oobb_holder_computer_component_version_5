"""Wait for each exporter and publish individual files beside their full IDs."""
from concurrent.futures import ThreadPoolExecutor
import hashlib
import json
from pathlib import Path
import shutil
import subprocess

import yaml


def standalone_scad(folder):
    """Keep the shared roundover module with each independently downloaded file."""
    module = "oobb_rounded_rectangle_edges.scad"
    reference = f"use <../scad_reference/{module}>;"
    for path in folder.glob("*.scad"):
        source = path.read_text(encoding="utf8")
        if reference in source:
            definition = (folder.parent / "scad_reference" / module).read_text(encoding="utf8")
            path.write_text(source.replace(reference, definition.strip()), encoding="utf8")


def main(**kwargs):
    parts_root = Path(kwargs.get("parts_root", "parts"))
    part_filter = kwargs.get("part_filter", "")
    modes = kwargs.get("modes", ["3dpr", "true"])
    render_previews = kwargs.get("render_previews", True)
    openscad = kwargs.get("openscad", shutil.which("openscad"))
    oobb_root = Path(kwargs.get("oobb_root", "C:/gh/oomlout_oobb_version_5"))
    blender = kwargs.get("blender", shutil.which("blender"))
    if not openscad:
        raise FileNotFoundError("OpenSCAD must be on PATH")
    if not blender:
        candidates = sorted(Path("C:/Program Files/Blender Foundation").glob("Blender */blender.exe"))
        blender = str(candidates[-1]) if candidates else None
    workers = kwargs.get("export_workers", 3)

    def export_design(path):
        ddict_jobs = []
        ddict_records = []
        part = yaml.safe_load(path.read_text(encoding="utf-8"))
        part_type = part.get("oobb_type")
        if part_filter not in path.parent.name or part_type not in (
            "drive_tray", "drive_adapter", "nzxt_grid_adapter_plate", "graphics_card_support",
            "fan_plate", "mother_board_plate", "expansion_card_adapter", "power_supply_face_plate"
        ):
            return ddict_jobs, ddict_records
        gpu_pair = part_type == "graphics_card_support" and part["oobb_details"].get("piece") == "pair"
        board_plate = part_type == "mother_board_plate"
        fan_plate = part_type == "fan_plate"
        standalone_scad(path.parent)
        for mode in modes:
            expected_bodies = 4 if board_plate else (2 if gpu_pair else 1)
            if fan_plate and mode == "3dpr":
                expected_bodies = 13
            scad = path.parent / f"{mode}.scad"
            stl = path.parent / f"{mode}.stl"
            if not scad.is_file():
                raise FileNotFoundError(f"Missing {scad}; regenerate working_scad first")
            result = subprocess.run([openscad, "--export-format", "binstl", "-o", str(stl), str(scad)],
                                    capture_output=True, text=True, timeout=900)
            if result.returncode or not stl.is_file() or stl.stat().st_size < 100:
                raise RuntimeError(f"OpenSCAD failed for {scad}: {result.stderr}")
            import trimesh
            mesh = trimesh.load_mesh(stl)
            # STL precision can collapse triangles at tangent roundovers and
            # coincident nut flats. Discard only zero-area faces, then verify the file.
            if part_type == "power_supply_face_plate" and (mesh.area_faces == 0).any():
                mesh.update_faces(mesh.area_faces > 0)
                mesh.export(stl)
                mesh = trimesh.load_mesh(stl)
            bodies = mesh.split()
            if not mesh.is_watertight or len(bodies) != expected_bodies or any(body.volume <= 0 for body in bodies):
                raise ValueError(f"Expected {expected_bodies} closed printable bodies: {stl}")
            record = {
                "part_id": path.parent.name,
                "mode": mode,
                "extent_mm": mesh.extents.tolist(),
                "volume_mm3": float(mesh.volume),
                "watertight": bool(mesh.is_watertight),
                "body_count": len(bodies),
                "stl_sha256": hashlib.sha256(stl.read_bytes()).hexdigest(),
            }
            ddict_records.append(record)
            print(f"Exported and checked {stl}", flush=True)
            if board_plate:
                from working_mother_board_plate import QUADRANTS
                if any(max(body.extents[:2]) > part["geometry"]["bed_size_mm"] for body in bodies):
                    raise ValueError(f"A motherboard plate quadrant exceeds the printer bed: {stl}")
                record["exports"] = {}
                for piece in ("assembled", *QUADRANTS):
                    piece_scad = path.parent / f"{mode}_{piece}.scad"
                    piece_stl = piece_scad.with_suffix(".stl")
                    result = subprocess.run([openscad, "--export-format", "binstl", "-o", str(piece_stl), str(piece_scad)],
                                            capture_output=True, text=True, timeout=900)
                    if result.returncode or not piece_stl.is_file():
                        raise RuntimeError(f"OpenSCAD failed for {piece_scad}: {result.stderr}")
                    piece_mesh = trimesh.load_mesh(piece_stl)
                    body_count = 4 if piece == "assembled" else 1
                    piece_bodies = piece_mesh.split()
                    if not piece_mesh.is_watertight or len(piece_bodies) != body_count or any(body.volume <= 0 for body in piece_bodies):
                        raise ValueError(f"Expected {body_count} closed bodies: {piece_stl}")
                    if body_count == 1 and max(piece_mesh.extents[:2]) > part["geometry"]["bed_size_mm"]:
                        raise ValueError(f"Motherboard plate quadrant exceeds the printer bed: {piece_stl}")
                    record["exports"][piece] = {
                        "extent_mm": piece_mesh.extents.tolist(),
                        "body_count": body_count,
                        "stl_sha256": hashlib.sha256(piece_stl.read_bytes()).hexdigest(),
                    }
                    print(f"Exported and checked {piece_stl}", flush=True)
            if fan_plate:
                kit_scad = path.parent / f"{mode}_mounting_adapters.scad"
                kit_stl = kit_scad.with_suffix(".stl")
                result = subprocess.run([openscad, "--export-format", "binstl", "-o", str(kit_stl), str(kit_scad)],
                                        capture_output=True, text=True, timeout=900)
                if result.returncode or not kit_stl.is_file():
                    raise RuntimeError(f"OpenSCAD failed for {kit_scad}: {result.stderr}")
                kit_mesh = trimesh.load_mesh(kit_stl)
                kit_bodies = kit_mesh.split()
                if not kit_mesh.is_watertight or len(kit_bodies) != 12 or any(body.volume <= 0 for body in kit_bodies):
                    raise ValueError(f"Expected four each of countersunk, socket-cap and nut adapters in {kit_stl}")
                record["mounting_adapters_body_count"] = len(kit_bodies)
                record["mounting_adapters_stl_sha256"] = hashlib.sha256(kit_stl.read_bytes()).hexdigest()
                print(f"Exported and checked {kit_stl}", flush=True)
            if part_type == "nzxt_grid_adapter_plate":
                for piece in ("pair", "base", "face"):
                    extra_scad = path.parent / f"{mode}_{piece}.scad"
                    extra_stl = path.parent / f"{mode}_{piece}.stl"
                    result = subprocess.run([openscad, "--export-format", "binstl", "-o", str(extra_stl), str(extra_scad)],
                                            capture_output=True, text=True, timeout=900)
                    if result.returncode or not extra_stl.is_file():
                        raise RuntimeError(f"OpenSCAD failed for {extra_scad}: {result.stderr}")
                    extra_mesh = trimesh.load_mesh(extra_stl)
                    expected_bodies = 2 if piece == "pair" else 1
                    if not extra_mesh.is_watertight or len(extra_mesh.split()) != expected_bodies:
                        raise ValueError(f"Expected {expected_bodies} closed printed bodies: {extra_stl}")
        if render_previews:
            preview_mode = "true" if gpu_pair or part_type in ("expansion_card_adapter", "power_supply_face_plate") else (
                "3dpr_assembled" if board_plate else "3dpr")
            label = "Print geometry: angled and top views"
            if gpu_pair:
                label = "Inner piece and wide sleeve with bolt-retaining base"
            elif board_plate:
                board_name = "ATX and MicroATX" if part.get("micro_board_oomp_id") else "MicroATX"
                label = f"Assembled {board_name} motherboard mounting plate"
            elif part_type == "expansion_card_adapter":
                label = "MicroATX expansion card adapter in installed orientation"
            elif part_type == "power_supply_face_plate":
                label = "ATX power supply faceplate in installed orientation"
            ddict_jobs.append({
                "key": path.parent.name,
                "source": str((path.parent / f"{preview_mode}.stl").resolve()),
                "label": label,
                "directory": str((Path("temporary/render") / path.parent.name).resolve()),
            })
        return ddict_jobs, ddict_records

    ddict_jobs = []
    ddict_records = []
    with ThreadPoolExecutor(max_workers=workers) as pool:
        for jobs, records in pool.map(export_design, sorted(parts_root.glob("*/working.yaml"))):
            ddict_jobs.extend(jobs)
            ddict_records.extend(records)
    if ddict_jobs:
        if not blender:
            raise FileNotFoundError("Blender is required for shared OOBB studio previews")
        worker = oobb_root / "presentation/scripts/render_catalogue.py"
        for job in ddict_jobs:
            Path(job["directory"]).mkdir(parents=True, exist_ok=True)
        jobs_path = Path("temporary/render/jobs.json")
        jobs_path.write_text(json.dumps(ddict_jobs, indent=2), encoding="utf-8")
        log_path = jobs_path.with_suffix(".log")
        with log_path.open("w", encoding="utf-8") as log:
            result = subprocess.run([blender, "--background", "--python", str(worker), "--", str(jobs_path.resolve())],
                                    stdout=log, stderr=subprocess.STDOUT, timeout=max(900, 120 * len(ddict_jobs)))
        if result.returncode:
            raise RuntimeError(f"Shared OOBB studio render failed; inspect {log_path}")
        from PIL import Image, ImageDraw, ImageFont
        font = ImageFont.truetype("C:/Windows/Fonts/segoeui.ttf", 24)
        for job in ddict_jobs:
            sheet = Image.new("RGB", (1600, 900), "#f6f4ef")
            for index, view in enumerate(("angle", "top")):
                with Image.open(Path(job["directory"]) / f"{view}.png") as source:
                    source = source.convert("RGBA").resize((780, 780), Image.Resampling.LANCZOS)
                    sheet.paste(source, (10 + 800 * index, 5), source)
            draw = ImageDraw.Draw(sheet)
            draw.text((35, 800), job["label"], font=font, fill="#243a3b")
            draw.text((35, 845), "OOBB teal PLA | AI-generated CAD illustration. Errors possible.", font=font, fill="#616966")
            sheet.save(parts_root / job["key"] / "3dpr.png")
    report = parts_root / "build.json"
    if part_filter and report.is_file():
        records = {(record["part_id"], record["mode"]): record
                   for record in json.loads(report.read_text(encoding="utf-8"))}
        records.update({(record["part_id"], record["mode"]): record for record in ddict_records})
        ddict_records = list(records.values())
    report.write_text(json.dumps(ddict_records, indent=2) + "\n", encoding="utf-8")
    drive_records = [record for record in ddict_records if "hard_drive" in record["part_id"]]
    (parts_root / "drive_build.json").write_text(json.dumps(drive_records, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
