# Installing Mad God's Overhaul (2024 v0.0.1.0) Today — Feasibility & Guide

## Honest Feasibility Assessment

> **Short answer:** Treat this repository primarily as an **archival & rescue backup**. A 1-click Wabbajack install or byte-for-byte identical rebuild from scratch is **not feasible today**, though a **best-effort manual/semi-automated reconstruction** is possible if you are willing to invest several hours in FOMOD selections and regenerating patches.

### How Mad God's Overhaul 2024 Was Originally Installed
As recorded in `compiler_settings/Mad God's Overhaul NSFW - CS.compiler_settings` (`ModlistVersion: 0.0.1.0`, `Game: SkyrimVR`), this modlist was compiled and distributed via **Wabbajack** as a self-contained portable **Mod Organizer 2 (MO2)** setup. Wabbajack automated:
1. Downloading all ~1,200 exact archives by SHA-256 hash.
2. Extracting specific files / FOMOD choices and applying author binary diffs/patches inside mod folders.
3. Unpacking inline `NoMatchInclude` assets (MGO custom patches, LoversLab/external files, pre-generated outputs).

### Why Wabbajack Cannot Install This Version Today
1. **No hosted `.wabbajack` file:** Wabbajack's gallery only serves current MGO releases; the early 2024 `v0.0.1.0` `.wabbajack` manifest is retired.
2. **Strict hash aborts:** Even if you had the original `.wabbajack` file, Wabbajack refuses to proceed if *any* source archive is missing or changed—and **43 Nexus mod folders** in this list are now hidden, removed, or deleted, plus several external hosts changed.

### Why a Byte-for-Byte Rebuild From Scratch Is Not Practical
Even with this archive preserving the 82 unobtainable/custom mods and the manifest giving exact `file_id` links for **1,111 of 1,156** Nexus mods (975 active + 136 archived):
1. **FOMOD installer choices are not recorded by MO2:** Hundreds of Skyrim mods use interactive FOMOD wizards (resolution, 3BA/CBBE/VR patches, ESP options). MO2's `meta.ini` records `modid`/`fileid`, not the wizard answers.
2. **In-place Wabbajack edits are lost:** Wabbajack modlists commonly delete conflicting meshes/textures/ESPs or edit `.ini` files inside installed Nexus mod folders via binary diffs stored only inside the `.wabbajack` archive.
3. **27 superseded/consolidated Nexus mods changed structure:** For example, Xavbio's 12 hidden armor mods merged into `Faction Armors and Weapons Retexture SE` (`169281`), Mharlek1's 7 interior painting mods merged into `Classic Paintings Compilation` (`63325`), and NITHI Companions v2 was replaced by `NMZ'S NITHI 202X - The Companions` (`123631`). Different `.esp` names mean the archived `plugins.txt` and pre-built `Synthesis.esp` will have missing masters until updated and regenerated.

---

## Best-Effort Reconstruction Path (If You Still Want to Rebuild It)

If you want to rebuild a playable equivalent of this 2024 build—or use this repo to repair an existing install—follow the steps below.

### Prerequisites
- **Skyrim VR** installed via Steam (clean install, launched once to generate initial registry/INI paths).
- **Skyrim Special Edition / Anniversary Edition** (Steam) if you need `Skyrim AE - Update.esm` and `Skyrim AE - Resources` (excluded from this repo as proprietary Bethesda files).
- **Mod Organizer 2 (Portable instance for Skyrim VR)** — download from GitHub (`ModOrganizer2/modorganizer`).
- **Python 3.10+** (for the helper scripts in `scripts/`).
- *(Strongly recommended)* A **Nexus Mods Premium** account + API key if using `scripts/download_nexus_mods.py --mode premium` to download all 1,111 exact-version Nexus archives automatically.

### Step 1 — Clone & Apply This Archive to a Portable MO2 Folder
```bash
git clone https://github.com/junikka/skyrimvr-mgo-2024-unobtainable-mods.git
cd skyrimvr-mgo-2024-unobtainable-mods

# Reassembles NAT-ENB - Textures.bsa (SHA-256 verified) and copies all 82 archived
# mod folders + MO2 profiles (modlist.txt / plugins.txt / INIs) into your MO2 directory:
python scripts/apply_archive.py --mo2-dir "D:\SkyrimVR_MGO_2024"
```
*(You can also run `python restore_split_files.py` standalone if you only want to reassemble `NAT-ENB - Textures.bsa` inside this repo.)*

### Step 2 — Obtain Core Upstream Binaries (Excluded From Repo)
Install these into your MO2 `mods/` or game root folder as appropriate:
- **SKSEVR** (`skse.silverlock.org`) -> replaces `SKSE Scripts` + `Essential Boot Files` (`sksevr_loader.exe`, DLLs).
- **Skyrim VR DLL Loader / binkw64** & **Engine Fixes VR** (as needed by your SKSEVR setup).
- **ENB Series for Skyrim VR** (`enbdev.com`) -> replaces `Enable ENB - DLL` (only needed for the ENB profile, not the CS profile).
- **Skyrim AE `Update.esm` & AE Resources** -> extract from your own Steam copy of Skyrim SE/AE if replicating the AE-resource setup used by MGO.

### Step 3 — Download the 1,111 Exact-Version Nexus Mods (975 Active + 136 Archived)
Use the included script driven by `manifest/nexus_availability_report.csv`:

- **With Nexus Premium API key** (downloads exact `file_id`s—including the 136 `ARCHIVED` files—directly into MO2's `downloads/` folder with MO2 `.meta` files):
  ```powershell
  $env:NEXUS_API_KEY = "YOUR_API_KEY"
  python scripts/download_nexus_mods.py --mode premium --out "D:\SkyrimVR_MGO_2024\downloads"
  ```
- **Without Nexus Premium (Free account):** Generates a clickable HTML page (`nexus_download_links.html`) with direct `?tab=files&file_id=...` URLs and `nxm://` links:
  ```bash
  python scripts/download_nexus_mods.py --mode free --out "D:\SkyrimVR_MGO_2024\downloads"
  ```

### Step 4 — Download the Obtainable Replacements & External Mods
1. **Consolidated / re-uploaded Nexus mods (27 folders):**
   - Xavbio's 12 hidden armors -> `Faction Armors and Weapons Retexture SE` (Nexus `169281`) & expanded sets
   - Mharlek1's 7 `Paintings for ...` mods -> `Classic Paintings - A Compilation for Skyrim Interiors` (Nexus `63325`)
   - `Amorous Adventures Revoiced` -> `Amorous Adventures Revoiced Complete` (Nexus `127289`)
   - `NITHI NPC Enhancement - The Companions` -> `NMZ'S NITHI 202X - The Companions` (Nexus `123631`)
   - `Pantheon - Sofia - 3BA` -> `ColdSun's Visions - Sofia` (Nexus `125206`)
   - `ERM - Enhanced Rocks and Mountains` -> Relocated Nexus pages (`121336` / `142493`)
   - `NVIDIA Reflex Support` -> GitHub `doodlum/skyrim-nvidia-reflex`
   - `AddItemMenu - NG` -> **Do not use old `71409`**; use `Open AddItemMenu NG` (Nexus `199048`)
   - `Nether's Eola` -> Nether's Patreon (`patreon.com/c/netherworks`)
2. **Unlinked Nexus mods (5 non-CS-beta folders in `manifest/nexus_availability_report.md` Section 3):**
   - `Alternate Start - Live Another Life - SSE` (`272`), `JKs Ragged Flagon Water Fix` (`108787`), `The Sharper Eye` (`46999`), `Glamur Reshade VR` (`61434` / `112421`), `Scenery ENB VR` (`35545`).
3. **External sites (see `manifest/nexus_availability_report.md` Section 4 for exact versions/URLs):**
   - **LoversLab:** `SexLab Framework SE` (v1.63), `SexLab Animation Loader`, `SexLab Tools SE`, `SexLab Aroused NG`, `SexLab Eager NPCs` (+ Voice Files), `AmorousAdventures - SexLab`, `Devious Devices Assets` (5.2), `Billyy's SLAL Animations`, `Nibbles SLAL Animations`, `Schlongs of Skyrim VR`, `Mass Match Maker SE`.
   - **VectorPlexis / Google Drive mirror:** `High Poly Head SE` (v1.4).
   - **Skyrim Guild:** `Attack MCO-DXP` (v1.6.0.6).
   - **GitHub / GitLab:** `epinter/fisses-ng` (`FISSES NG` 1.4.2), `OpenComposite` (if using OpenXR/Meta).
   - **Patreon:** `SC Horse Replacer` (ShinglesCat), `GrimRings SE` (Orimagen), `Modpocalypse NPCs v4` (All Vanilla + 3DNPC + Resources + Patch FOMOD; ~10.25 GB).

### Step 5 — Install Archives in MO2 & Regenerate Outputs
1. Install the downloaded archives in MO2 matching the folder names in `profiles/*/modlist.txt` (watch for FOMOD choices—pick CBBE 3BA, Skyrim VR, Lux/Embers XD/CS or ENB options matching your chosen profile).
2. Remove or replace any missing-master plugins in `plugins.txt` caused by the consolidated replacements in Step 4.
3. Re-run the dynamic tool outputs from MO2:
   - **BodySlide** (build 3BA/HIMBO outfits into a new `Bodyslide and Nemesis Output` mod)
   - **Nemesis Unlimited Behavior Engine** (update engine + launch behavior)
   - **Synthesis** (rebuild `Synthesis.esp` to match your actual installed plugin names)
   - **TexGen + DynDOLOD** (if you changed landscape/tree/mountain mods such as ERM)

---

## Recommendation
If your goal is simply **playing Skyrim VR with Mad God's Overhaul today**, installing the **current official Mad God's Overhaul** via Wabbajack is vastly faster and better supported. Use this repository primarily as a **historical archive and recovery vault** for the 2024 v0.0.1.0 era mods that have disappeared from the web.
