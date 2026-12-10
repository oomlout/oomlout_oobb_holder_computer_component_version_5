"""Wait for each exporter and publish individual files beside their full IDs."""
import hashlib
import json
from pathlib import Path
import shutil
import subprocess

import yaml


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
    ddict_jobs = []
    ddict_records = []
    for path in sorted(parts_root.glob("*/working.yaml")):
        part = yaml.safe_load(path.read_text(encoding="utf-8"))
        part_type = part.get("oobb_type")
        if part_filter not in path.parent.name or part_type not in ("drive_tray", "drive_adapter", "nzxt_grid_adapter_plate", "graphics_card_support"):
            continue
        gpu_pair = part_type == "graphics_card_support" and part["oobb_details"].get("piece") == "pair"
        expected_bodies = 2 if gpu_pair else 1
        for mode in modes:
            scad = path.parent / f"{mode}.scad"
            stl = path.parent / f"{mode}.stl"
            if not scad.is_file():
                raise FileNotFoundError(f"Missing {scad}; regenerate working_scad first")
            result = subprocess.run([openscad, "--export-format", "binstl", "-o", str(stl), str(scad)],
                                    capture_output=True, text=True, timeout=300)
            if result.returncode or not stl.is_file() or stl.stat().st_size < 100:
                raise RuntimeError(f"OpenSCAD failed for {scad}: {result.stderr}")
            import trimesh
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
            if part_type == "nzxt_grid_adapter_plate":
                for piece in ("pair", "base", "face"):
                    extra_scad = path.parent / f"{mode}_{piece}.scad"
                    extra_stl = path.parent / f"{mode}_{piece}.stl"
                    result = subprocess.run([openscad, "--export-format", "binstl", "-o", str(extra_stl), str(extra_scad)],
                                            capture_output=True, text=True, timeout=300)
                    if result.returncode or not extra_stl.is_file():
                        raise RuntimeError(f"OpenSCAD failed for {extra_scad}: {result.stderr}")
                    extra_mesh = trimesh.load_mesh(extra_stl)
                    expected_bodies = 2 if piece == "pair" else 1
                    if not extra_mesh.is_watertight or len(extra_mesh.split()) != expected_bodies:
                        raise ValueError(f"Expected {expected_bodies} closed printed bodies: {extra_stl}")
        if render_previews:
            ddict_jobs.append({
                "key": path.parent.name,
                "source": str((path.parent / ("true.stl" if part_type == "graphics_card_support" else "3dpr.stl")).resolve()),
                "label": "Inner and outer pieces with plates on top" if gpu_pair else "Print geometry: angled and top views",
                "directory": str((Path("temporary/render") / path.parent.name).resolve()),
            })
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
                                    stdout=log, stderr=subprocess.STDOUT, timeout=900)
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
    report.write_text(json.dumps(ddict_records, indent=2) + "\n", encoding="utf-8")
    drive_records = [record for record in ddict_records if "hard_drive" in record["part_id"]]
    (parts_root / "drive_build.json").write_text(json.dumps(drive_records, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
