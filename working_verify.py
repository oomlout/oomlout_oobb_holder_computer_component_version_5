"""Fail release builds on incomplete CAD, documentation, assembly or print sets."""
import argparse
import base64
from collections import Counter, defaultdict
import csv
import json
from pathlib import Path
import re
from urllib.parse import unquote, urlsplit

import pymupdf
import yaml

from working_pieces import ROOT, selected
from working_printed_pieces import digest, links
from working_catalogue import SITE


def require(condition, message):
    if not condition:
        raise ValueError(str(message))


def present(path):
    require(path.is_file() and path.stat().st_size > 0, f"Missing or empty file: {path}")
    return path


def check_links(path):
    source = present(path).read_text(encoding="utf8")
    for target in re.findall(r'\]\(([^)\n]+)\)|\bsrc="([^"]+)"', source):
        href = urlsplit(target[0] or target[1])
        if href.scheme or not href.path:
            continue
        item = (path.parent / unquote(href.path)).resolve()
        require(item.is_relative_to(ROOT) and item.exists(), f"Broken link from {path}: {item}")
    return source


def print_rows(folder, sliced):
    data = yaml.safe_load(present(folder / "plates.yaml").read_bytes())
    checks = {item["file"]: item for item in data.get("slice_validation", [])}
    require(digest(ROOT / data["template"]) == data["template_sha256"], f"Changed printer template: {folder}")
    rows = []
    for volume in data["files"]:
        archive = present(folder / volume["file"])
        require(digest(archive) == volume["sha256"], archive)
        check = checks.get(volume["file"])
        if sliced or check:
            require(check and check["sha256"] == volume["sha256"], f"Missing slice evidence for {archive}")
            require(len(volume["plates"]) == len(check["plates"]), f"Slice count for {archive}")
        for idx, row in enumerate(volume["plates"], 1):
            require(row["plate"] == idx and row["catalogue_plate"] == len(rows)+1, f"Plate order in {archive}")
            count = row["printed_pieces"]
            require(count == len(row["objects"]) == len(row["source_stls"]), f"Object count for {archive}")
            for path, sha in zip(row["source_stls"], row["source_sha256"], strict=True):
                require(digest(ROOT / path) == sha, f"Stale print mesh: {path}")
            if check:
                result = check["plates"][idx-1]
                require(result["plate"] == idx and result["objects"] == count, f"Slice object count in {archive}")
                require(result["gcode_bytes"] and not result["warnings"], f"Slicer warning on {archive}")
                require(set(result["filament_slots"]) == {obj["filament"] for obj in row["objects"]}, archive)
                require(result["pause_after_mm"] == ([row["pause_after_mm"]] if "pause_after_mm" in row else []), archive)
            rows.append((row["part_id"], tuple(row["source_stls"]), tuple(o["name"] for o in row["objects"])))
    require(len(rows) == data["total_plates"], folder)
    return rows


def check_book(folder, part, readme, root_page):
    book = folder / "assembly"
    manifest = json.loads(present(book / "assembly_manifest.json").read_bytes())
    validation = json.loads(present(book / "validation.json").read_bytes())
    pdf = present(book / "assembly_instructions.pdf")
    html = present(book / "assembly_instructions.html")
    live = SITE + html.relative_to(ROOT).as_posix()
    require(live in readme.split("![", 1)[0] and (not root_page or live in root_page), html)
    require(validation["pdf_sha256"] == digest(pdf), f"Stale PDF: {pdf}")
    require(manifest["print_layout_sha256"] == digest(folder / "3dpr.stl"), f"Stale assembly: {folder}")
    for path in (pdf, html):
        url = path.relative_to(folder).as_posix()
        require(f"]({url})" in readme.split("![", 1)[0], f"Missing part link: {path}")
        if root_page:
            require(f"]({path.relative_to(ROOT).as_posix()})" in root_page, f"Missing catalogue link: {path}")
    markup = html.read_text(encoding="utf8")
    payload = json.loads(markup.split('<script id="viewer-data" type="application/json">', 1)[1].split("</script>", 1)[0])
    require(base64.b64decode(payload["downloads"][0]["base64"], validate=True) == pdf.read_bytes(), html)
    require(payload["start"] == "page-01", html)
    with pymupdf.open(pdf) as document:
        require(len(document) == validation["page_count"] == len(payload["slides"]), pdf)
        for n, (page, slide, spec) in enumerate(zip(document, payload["slides"], manifest["book_pages"], strict=True), 1):
            require(slide["id"] == f"page-{n:02d}" and slide["kind"] == spec["kind"], html)
            urls = [link["uri"] for link in page.get_links()]
            require(urls == [link["url"] for link in slide["links"]], html)
            if spec["kind"] == "cover":
                require(manifest["book"]["project_url"] in urls, html)
            elif spec["kind"] in ("parts", "instructions"):
                if spec["kind"] == "parts":
                    roles = manifest["parts"]
                else:
                    first = 4 * spec["group"]
                    roles = {role for step in manifest["steps"][first:first + 4] for role in step["loose_parts"]}
                for role in roles:
                    item = manifest["parts"][role]
                    require({item["identity_source"], item["short_url"]}.issubset(urls),
                            f"Missing {role} link on page {n} of {pdf}")
            image = pymupdf.Pixmap(base64.b64decode(payload["images"][slide["image"]].split(",", 1)[1]))
            published = pymupdf.Pixmap(str(present(book / "pages" / f"page_{n:02d}.png")))
            rendered = page.get_pixmap(dpi=144)
            require(image.digest == published.digest == rendered.digest, f"Page image {n}: {html}")
            require(image.irect == published.irect == rendered.irect, f"Page extent {n}: {html}")
    with present(book / "parts.csv").open(encoding="utf8", newline="") as stream:
        listed = {}
        for row in csv.DictReader(stream):
            key = row["key"]
            require(key not in listed, f"Duplicate inventory row {key} in {folder}")
            listed[key] = int(row["quantity"])
            item = manifest["parts"][key]
            for field in ("short_url", "identity_source", "md5_6_alpha", "id"):
                require(row[field] == item[field], f"Stale {field} in {folder}")
            if "index" in item:
                codes = links(part, item["index"])
                require(item["links"] == codes and item["short_url"] == codes["a"], folder)
                require(all(row[k] == codes[k] for k in ("md5", "bip", "oomp")), folder)
    require(listed == {k: r["quantity"] for k, r in manifest["parts"].items()}, folder)
    used = Counter()
    for spec, step in zip(part["guide"]["steps"], manifest["steps"], strict=True):
        require(all(step[k] == val for k, val in spec.items()), f"Stale action for {folder}")
        present(book / "cards" / (step["key"] + ".png"))
        used.update(step["loose_parts"])
    require(used == listed and sum(used.values()) == manifest["physical_item_count"], f"Inventory mismatch for {folder}")
    present(book / "contact_sheet.png")


def main(**kwargs):
    part_filter = kwargs.get("part_filter", kwargs.get("filter", ""))
    sliced = kwargs.get("slice_profiles", False)
    root_page = None
    if not part_filter:
        root_page = check_links(ROOT / "README.md")
        check_links(ROOT / "README_AI.md")
        check_links(ROOT / "source_file/assembly/README.md")
        for path in (ROOT / "navigation_oobb").rglob("README.md"):
            check_links(path)
    expected = []
    count = 0
    for folder, part in selected(part_filter=part_filter):
        count += 1
        definition = yaml.safe_load((ROOT / "config/part_details" / folder.name / "working.yaml").read_bytes())
        source = yaml.safe_load((ROOT / "parts_source" / folder.name / "working.yaml").read_bytes())
        for key in ("guide", "oobb_details", "assembly_required", "cut_stock"):
            require(definition[key] == source[key] == part[key], f"Stale {key}: {folder}")
        leaf = ROOT / "navigation_oobb"
        for i in range(1, 16):
            if key := part.get(f"taxonomy_{i}"):
                leaf /= key
        require((leaf / "oomp_id.txt").read_text().strip() == folder.name, leaf)
        require(digest(leaf / "3dpr.stl") == digest(folder / "3dpr.stl"), leaf)
        check_links(leaf / "README.md")
        readme = check_links(folder / "README.md")
        check_links(folder / "README_AI.md")
        if part["assembly_required"]:
            check_book(folder, part, readme, root_page)
        groups = defaultdict(list)
        rows = json.loads((folder / "pieces.json").read_bytes())
        for spec, item in zip(part["oobb_details"]["printed_pieces"], rows, strict=True):
            child = folder / f"part_{spec['index']}"
            require(item["links"] == links(part, spec["index"]) and item["role"] == spec["role"], child)
            require(yaml.safe_load((child / "piece.yaml").read_bytes()) == item, child)
            require(f"]({child.name}/)" in readme, child)
            piece_page = check_links(child / "README.md")
            require(all(url in piece_page for url in item["links"].values()), child)
            require(item["links"]["a"] in readme, child)
            for ext in ("stl", "scad"):
                require(digest(child / f"3dpr.{ext}") == digest(folder / (spec["source"] + "." + ext)), child)
            source = (child / "3dpr.scad").read_text(encoding="utf8")
            require(not re.search(r"\b(use|include)\s*<", source), f"External dependency in {child}")
            groups[spec["plate"]].append(((child / "3dpr.stl").relative_to(ROOT).as_posix(), spec["name"]))
        local = []
        for number in sorted(groups):
            paths, names = zip(*groups[number])
            local.append((folder.name, paths, names))
        require(local == print_rows(folder, sliced), folder)
        expected.extend(local)
    require(count, "No matching designs")
    if not part_filter:
        require(expected == print_rows(ROOT / "output/main", sliced), "Combined print manifest mismatch")
        check_links(ROOT / "output/main/README.md")
    print(f"Verified {count} designs, {len(expected)} print plates and {sum(len(p[1]) for p in expected)} pieces.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--filter", default="")
    parser.add_argument("--slice", action="store_true", dest="slice_profiles")
    main(**vars(parser.parse_args()))
