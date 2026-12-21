#!/usr/bin/env python3
"""Reassemble files split for GitHub's 100 MB file-size limit and verify SHA-256."""
import hashlib
import json
import os
import sys

ROOT = os.path.dirname(os.path.abspath(__file__))
MANIFEST = os.path.join(ROOT, "manifest", "split_files.json")

def main():
    with open(MANIFEST, "r", encoding="utf-8") as f:
        entries = json.load(f)
    if not entries:
        print("No split files to reassemble.")
        return
    for item in entries:
        target = os.path.join(ROOT, *item["target"].split("/"))
        h = hashlib.sha256()
        with open(target, "wb") as out:
            for rel_part in item["parts"]:
                part_path = os.path.join(ROOT, *rel_part.split("/"))
                with open(part_path, "rb") as inp:
                    while True:
                        buf = inp.read(1024 * 1024)
                        if not buf:
                            break
                        out.write(buf)
                        h.update(buf)
        got = h.hexdigest()
        if got != item["sha256"]:
            print(f"ERROR: SHA-256 mismatch for {item['target']} (got {got}, expected {item['sha256']})")
            sys.exit(1)
        print(f"OK: Reassembled {item['target']} ({item['size_bytes']} bytes, SHA-256 verified)")

if __name__ == "__main__":
    main()
