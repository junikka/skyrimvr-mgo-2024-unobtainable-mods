#!/usr/bin/env python3
"""
Helper script to fetch the 1,111 exact-version Nexus Mods archives recorded in
manifest/nexus_availability_report.csv (975 active + 136 archived via file_id).

Modes:
  --mode free     Generates a clickable HTML page (nexus_download_links.html) with
                  direct ?tab=files&file_id=... and nxm:// links (no API key needed).
  --mode premium  Uses NEXUS_API_KEY (Nexus Mods Premium account required by Nexus API)
                  to download each exact archive into --out and write MO2 .meta files.
"""
import argparse
import csv
import html
import json
import os
import sys
import time
import urllib.error
import urllib.request

REPO_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CSV_PATH = os.path.join(REPO_ROOT, "manifest", "nexus_availability_report.csv")
GAME_DOMAIN = "skyrimspecialedition"

ELIGIBLE_CATS = {"AVAILABLE_SAME_VERSION", "ONLY_NEWER_LISTED_EXACT_ARCHIVED"}


def load_targets(include_archived: bool = True, profile_filter: str = "all"):
    targets = []
    seen_pairs = set()
    with open(CSV_PATH, "r", encoding="utf-8-sig", newline="") as f:
        for row in csv.DictReader(f):
            cat = row.get("status_category", "")
            if cat not in ELIGIBLE_CATS:
                continue
            if not include_archived and cat == "ONLY_NEWER_LISTED_EXACT_ARCHIVED":
                continue
            if profile_filter == "enb" and row.get("enabled_enb_profile") != "True":
                continue
            if profile_filter == "cs" and row.get("enabled_cs_profile") != "True":
                continue
            mid = row.get("nexus_mod_id", "").strip()
            fid = row.get("disk_file_id", "").strip()
            if not (mid.isdigit() and fid.isdigit()):
                continue
            key = (int(mid), int(fid))
            if key in seen_pairs:
                continue
            seen_pairs.add(key)
            targets.append(row)
    return targets


def write_free_html(targets, out_dir: str):
    os.makedirs(out_dir, exist_ok=True)
    html_path = os.path.join(out_dir, "nexus_download_links.html")
    active = [r for r in targets if r["status_category"] == "AVAILABLE_SAME_VERSION"]
    archived = [r for r in targets if r["status_category"] == "ONLY_NEWER_LISTED_EXACT_ARCHIVED"]

    def render_rows(items):
        out = []
        for idx, r in enumerate(items, 1):
            mid = r["nexus_mod_id"]
            fid = r["disk_file_id"]
            web_url = f"https://www.nexusmods.com/{GAME_DOMAIN}/mods/{mid}?tab=files&file_id={fid}"
            nxm_url = f"nxm://{GAME_DOMAIN}/mods/{mid}/files/{fid}"
            out.append(
                f"<tr><td>{idx}</td>"
                f"<td>{html.escape(r['folder'])}</td>"
                f"<td>{mid}</td><td>{fid}</td>"
                f"<td><code>{html.escape(r['matched_file_version'] or r['disk_version'])}</code></td>"
                f"<td><a href='{web_url}' target='_blank'>Nexus Page</a> | "
                f"<a href='{nxm_url}'>MO2 (nxm://)</a></td></tr>"
            )
        return "\n".join(out)

    doc = f"""<!doctype html>
<html lang="en"><head><meta charset="utf-8">
<title>MGO 2024 Nexus Mods Download Links ({len(targets)} unique files)</title>
<style>
  body {{ font-family: system-ui, sans-serif; margin: 24px; background: #111; color: #eee; }}
  a {{ color: #6cf; }}
  table {{ border-collapse: collapse; width: 100%; margin: 16px 0 32px; font-size: 13px; }}
  th, td {{ border: 1px solid #333; padding: 6px 8px; text-align: left; }}
  th {{ background: #222; position: sticky; top: 0; }}
  tr:nth-child(even) {{ background: #181818; }}
</style></head><body>
<h1>Mad God's Overhaul (2024) — Exact Nexus File Links ({len(targets)} unique files)</h1>
<p>Active files: <b>{len(active)}</b> | Archived files (direct <code>file_id</code> links): <b>{len(archived)}</b></p>
<h2>1. Archived Files ({len(archived)}) — Direct <code>file_id</code> Links Required</h2>
<table><thead><tr><th>#</th><th>MO2 Folder</th><th>Mod ID</th><th>File ID</th><th>Version</th><th>Links</th></tr></thead>
<tbody>{render_rows(archived)}</tbody></table>
<h2>2. Active Same-Version Files ({len(active)})</h2>
<table><thead><tr><th>#</th><th>MO2 Folder</th><th>Mod ID</th><th>File ID</th><th>Version</th><th>Links</th></tr></thead>
<tbody>{render_rows(active)}</tbody></table>
</body></html>
"""
    with open(html_path, "w", encoding="utf-8") as f:
        f.write(doc)
    print(f"Wrote clickable download sheet ({len(targets)} unique files): {html_path}")


def get_download_link(api_key: str, mod_id: str, file_id: str):
    url = f"https://api.nexusmods.com/v1/games/{GAME_DOMAIN}/mods/{mod_id}/files/{file_id}/download_link.json"
    req = urllib.request.Request(
        url,
        headers={
            "apikey": api_key,
            "User-Agent": "MGO2024ArchiveDownloader/1.0",
            "Accept": "application/json",
        },
    )
    with urllib.request.urlopen(req, timeout=30) as resp:
        rem_daily = resp.headers.get("X-RL-Daily-Remaining")
        rem_hourly = resp.headers.get("X-RL-Hourly-Remaining")
        data = json.loads(resp.read().decode("utf-8"))
        return data[0]["URI"], rem_daily, rem_hourly


def write_mo2_meta(archive_path: str, row: dict):
    meta_path = archive_path + ".meta"
    content = (
        "[General]\n"
        f"gameName=SkyrimSE\n"
        f"modID={row['nexus_mod_id']}\n"
        f"fileID={row['disk_file_id']}\n"
        f"version={row['matched_file_version'] or row['disk_version']}\n"
        f"modName={row['nexus_mod_name']}\n"
        f"fileName={os.path.basename(archive_path)}\n"
        "repository=Nexus\n"
    )
    with open(meta_path, "w", encoding="utf-8") as f:
        f.write(content)


def download_premium(targets, out_dir: str, api_key: str, dry_run: bool = False):
    os.makedirs(out_dir, exist_ok=True)
    ok = 0
    skipped = 0
    failed = []
    for idx, r in enumerate(targets, 1):
        mid = r["nexus_mod_id"]
        fid = r["disk_file_id"]
        fname = os.path.basename(r.get("installation_file") or "") or f"mod_{mid}_file_{fid}.7z"
        dst = os.path.join(out_dir, fname)
        if os.path.exists(dst) and os.path.getsize(dst) > 0:
            skipped += 1
            continue
        if dry_run:
            print(f"[dry-run {idx}/{len(targets)}] Would download mod={mid} file={fid} -> {fname}")
            continue
        try:
            dl_url, rem_d, rem_h = get_download_link(api_key, mid, fid)
            tmp_dst = dst + ".part"
            req = urllib.request.Request(dl_url, headers={"User-Agent": "MGO2024ArchiveDownloader/1.0"})
            with urllib.request.urlopen(req, timeout=120) as resp, open(tmp_dst, "wb") as out:
                while True:
                    chunk = resp.read(1024 * 1024)
                    if not chunk:
                        break
                    out.write(chunk)
            os.replace(tmp_dst, dst)
            write_mo2_meta(dst, r)
            ok += 1
            print(f"[{idx}/{len(targets)}] Downloaded {fname} (API remaining: hourly={rem_h}, daily={rem_d})", flush=True)
            time.sleep(0.4)
        except urllib.error.HTTPError as e:
            body = e.read().decode("utf-8", errors="replace")[:200]
            print(f"[{idx}/{len(targets)}] HTTP {e.code} for mod={mid} file={fid} ({r['folder']}): {body}", flush=True)
            failed.append((mid, fid, r["folder"], f"HTTP {e.code}"))
            if e.code == 429:
                print("Hit Nexus API rate limit (429). Re-run later to resume (existing files are skipped).")
                break
        except Exception as e:
            print(f"[{idx}/{len(targets)}] ERROR for mod={mid} file={fid} ({r['folder']}): {e}", flush=True)
            failed.append((mid, fid, r["folder"], str(e)))

    print(f"\nSummary: downloaded={ok}, skipped_existing={skipped}, failed={len(failed)}")
    if failed:
        fail_log = os.path.join(out_dir, "failed_downloads.json")
        with open(fail_log, "w", encoding="utf-8") as f:
            json.dump(failed, f, indent=2)
        print(f"Wrote failure list to {fail_log}")


def main():
    parser = argparse.ArgumentParser(description="Download or generate links for exact-version MGO 2024 Nexus mods.")
    parser.add_argument("--mode", choices=["free", "premium"], default="free",
                        help="'free' writes clickable HTML links; 'premium' downloads via NEXUS_API_KEY.")
    parser.add_argument("--out", required=True, help="Output directory (e.g., MO2 downloads/ folder).")
    parser.add_argument("--profile", choices=["all", "enb", "cs"], default="all",
                        help="Filter by enabled profile (default: all).")
    parser.add_argument("--no-archived", action="store_true", help="Exclude the 136 archived Nexus files.")
    parser.add_argument("--dry-run", action="store_true", help="In premium mode, list files without downloading.")
    args = parser.parse_args()

    targets = load_targets(include_archived=not args.no_archived, profile_filter=args.profile)
    print(f"Loaded {len(targets)} unique Nexus (mod_id, file_id) targets (profile={args.profile}).")

    if args.mode == "free":
        write_free_html(targets, args.out)
    else:
        api_key = os.environ.get("NEXUS_API_KEY", "").strip()
        if not api_key and not args.dry_run:
            print("ERROR: Set NEXUS_API_KEY environment variable for --mode premium.", file=sys.stderr)
            sys.exit(2)
        download_premium(targets, args.out, api_key, dry_run=args.dry_run)


if __name__ == "__main__":
    main()
