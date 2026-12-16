#!/usr/bin/env python3
"""Copy selected pet manifests and sprite sheets from a committed hatch-pet-plus revision."""

import argparse
import json
from pathlib import Path
import re
import subprocess


def git(source: Path, *args: str) -> bytes:
    return subprocess.check_output(["git", "-C", str(source), *args])


def read_pack(source: Path, revision: str, pet_id: str) -> dict[str, bytes]:
    if not re.fullmatch(r"[a-z0-9][a-z0-9-]*", pet_id):
        raise ValueError(f"Invalid pet ID: {pet_id}")

    pack = f"{revision}:pets/{pet_id}"
    manifest_bytes = git(source, "show", f"{pack}/pet.json")
    manifest = json.loads(manifest_bytes)
    if manifest["id"] != pet_id:
        raise ValueError(f"Pet ID does not match its directory: {pet_id}")

    sheets = {manifest["spritesheetPath"], *(stage["spritesheetPath"] for stage in manifest.get("stages", []))}
    contents = {}
    for filename in sorted(sheets):
        if not re.fullmatch(r"[A-Za-z0-9][A-Za-z0-9_-]*\.(png|webp)", filename):
            raise ValueError(f"Invalid sprite filename for {pet_id}: {filename}")
        contents[filename] = git(source, "show", f"{pack}/{filename}")
    contents["pet.json"] = manifest_bytes
    return contents


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path, help="hatch-pet-plus checkout")
    parser.add_argument("pet_ids", nargs="+", help="manifest IDs to bundle")
    parser.add_argument("--revision", default="HEAD", help="committed hatch-pet-plus revision")
    args = parser.parse_args()

    destination = Path(__file__).resolve().parents[1] / "Sources/App/Resources/pets"
    revision = git(args.source, "rev-parse", "--verify", f"{args.revision}^{{commit}}").decode().strip()
    packs = {pet_id: read_pack(args.source, revision, pet_id) for pet_id in args.pet_ids}
    for pet_id, pack in packs.items():
        directory = destination / pet_id
        directory.mkdir(parents=True, exist_ok=True)
        for filename, data in pack.items():
            (directory / filename).write_bytes(data)
    print(f"Synced {', '.join(packs)} from hatch-pet-plus {revision}")


if __name__ == "__main__":
    main()
