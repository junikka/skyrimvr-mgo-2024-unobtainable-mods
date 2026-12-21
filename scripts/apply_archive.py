#!/usr/bin/env python3
"""
Apply this archival repository to a portable Mod Organizer 2 directory:
  1. Reassembles any split files (>95 MB) and verifies SHA-256 checksums.
  2. Copies archived mods/ and profiles/ into the target MO2 directory.
  3. Prints a summary of remaining obtainable downloads required.
"""
import argparse
import hashlib
import json
import os
import shutil
import sys

REPO_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SPLIT_MANIFEST = os.path.join(REPO_ROOT, "manifest", "split_files.json")


def sha256_file(path: str) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for blk in iter(lambda: f.read(1024 * 1024), b""):
            h.update(blk)
    return h.hexdigest()


def copy_tree_merge(src: str, dst: str, overwrite: bool, skip_suffixes=(".part01", ".part02", ".part03")):
    copied = 0
    skipped = 0
    for root, _, files in os.walk(src):
        rel_root = os.path.relpath(root, src)
        dst_root = dst if rel_root == "." else os.path.join(dst, rel_root)
        os.makedirs(dst_root, exist_ok=True)
        for fn in files:
            if any(fn.endswith(sfx) for sfx in skip_suffixes):
                continue
            s = os.path.join(root, fn)
            d = os.path.join(dst_root, fn)
            if os.path.exists(d) and not overwrite:
                skipped += 1
                continue
            shutil.copy2(s, d)
            copied += 1
    return copied, skipped


def reassemble_into_target(mo2_dir: str, overwrite: bool):
    if not os.path.exists(SPLIT_MANIFEST):
        return
    with open(SPLIT_MANIFEST, "r", encoding="utf-8") as f:
        entries = json.load(f)
    for item in entries:
        rel_parts = item["target"].split("/")
        target_path = os.path.join(mo2_dir, *rel_parts)
        if os.path.exists(target_path) and not overwrite:
            if sha256_file(target_path) == item["sha256"]:
                print(f"  [skip] Already present & verified: {item['target']}")
                continue
        os.makedirs(os.path.dirname(target_path), exist_ok=True)
        h = hashlib.sha256()
        with open(target_path, "wb") as out:
            for rel_part in item["parts"]:
                part_path = os.path.join(REPO_ROOT, *rel_part.split("/"))
                with open(part_path, "rb") as inp:
                    while True:
                        buf = inp.read(1024 * 1024)
                        if not buf:
                            break
                        out.write(buf)
                        h.update(buf)
        got = h.hexdigest()
        if got != item["sha256"]:
            os.remove(target_path)
            raise RuntimeError(f"SHA-256 mismatch for {item['target']} (got {got}, expected {item['sha256']})")
        print(f"  [ok] Reassembled & verified: {item['target']} ({item['size_bytes']} bytes)")


def main():
    parser = argparse.ArgumentParser(description="Apply archived MGO 2024 unobtainable mods & profiles to an MO2 folder.")
    parser.add_argument("--mo2-dir", required=True, help="Path to target portable Mod Organizer 2 directory.")
    parser.add_argument("--overwrite", action="store_true", help="Overwrite existing files in target MO2 directory.")
    parser.add_argument("--skip-profiles", action="store_true", help="Do not copy profiles/ (copy mods/ only).")
    args = parser.parse_args()

    mo2_dir = os.path.abspath(args.mo2_dir)
    os.makedirs(mo2_dir, exist_ok=True)

    print(f"Applying archive to: {mo2_dir}")
    print("1/3 Copying 82 archived mod folders...")
    c_mods, s_mods = copy_tree_merge(os.path.join(REPO_ROOT, "mods"), os.path.join(mo2_dir, "mods"), args.overwrite)
    print(f"  Mods: copied {c_mods} files, skipped {s_mods} existing files.")

    print("2/3 Reassembling split files (>95 MB) into target...")
    reassemble_into_target(mo2_dir, args.overwrite)

    if not args.skip_profiles:
        print("3/3 Copying MO2 profile configurations (no save games)...")
        c_prof, s_prof = copy_tree_merge(
            os.path.join(REPO_ROOT, "profiles"),
            os.path.join(mo2_dir, "profiles"),
            args.overwrite,
        )
        print(f"  Profiles: copied {c_prof} files, skipped {s_prof} existing files.")
    else:
        print("3/3 Skipped profiles/ (--skip-profiles).")

    print("\nDone! Next steps (see INSTALL_GUIDE.md):")
    print("  - Run scripts/download_nexus_mods.py to fetch the 1,111 exact-version Nexus archives.")
    print("  - Install upstream binaries (SKSEVR, ENB DLL if using ENB, Steam Skyrim AE Update.esm/Resources).")
    print("  - Install external/replacement mods (LoversLab, Patreon, Xavbio/Mharlek1 AIOs, etc.).")
    print("  - Regenerate BodySlide, Nemesis, Synthesis, and DynDOLOD.")


if __name__ == "__main__":
    main()
