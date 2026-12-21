# Skyrim VR — Mad God's Overhaul (2024 v0.0.1.0) Archival & Rescue Vault

Personal archival backup of the **82 unobtainable / custom mod folders**, **MO2 profile configurations** (load order / mod order / INIs, excluding save games), **Wabbajack compiler settings**, **helper scripts**, and **full 1,255-mod Nexus availability manifest** from an early-2024 **Mad God's Overhaul (`v0.0.1.0`)** Skyrim VR installation.

> **Archival Status & Feasibility Note:** This 2024 version was originally installed via **Wabbajack**, which can no longer install it today (the 2024 `.wabbajack` manifest is retired and 43 Nexus mod folders are hidden/removed/deleted). A byte-for-byte 1-click rebuild from scratch is **not practical** because MO2 does not store FOMOD wizard choices or Wabbajack's in-place binary diffs, and 27 replaced mods now have different `.esp` structures. Treat this repo primarily as an **archival & rescue project**, or follow [**INSTALL_GUIDE.md**](INSTALL_GUIDE.md) for a best-effort manual/semi-automated reconstruction.

## Helper Scripts & Instructions

- **Full feasibility analysis & step-by-step reconstruction guide:** [INSTALL_GUIDE.md](INSTALL_GUIDE.md)
- **Apply this archive to a portable MO2 folder** (automatically reassembles split files like `NAT-ENB - Textures.bsa` with SHA-256 verification and copies `mods/` + `profiles/`):
  ```bash
  python scripts/apply_archive.py --mo2-dir "D:\SkyrimVR_MGO_2024"
  ```
- **Fetch the 1,111 exact-version Nexus Mods archives** (975 active + 136 archived via `file_id`):
  ```bash
  # Free account — generates a clickable HTML checklist with direct Nexus & nxm:// links:
  python scripts/download_nexus_mods.py --mode free --out "D:\SkyrimVR_MGO_2024\downloads"

  # Premium account — downloads exact archives + writes MO2 .meta files via Nexus API:
  # (set NEXUS_API_KEY in your environment first)
  python scripts/download_nexus_mods.py --mode premium --out "D:\SkyrimVR_MGO_2024\downloads"
  ```
- **Standalone file reassembly only** (inside this repo):
  ```bash
  python restore_split_files.py
  ```

---

## Included in This Archive (82 Mod Folders, ~3.74 GB)

### A. Gone from Nexus — Truly Unobtainable Today (16 folders)
Deleted, wastebinned, or hidden on Nexus with no drop-in official re-upload:
- `Artisto - Textures Unification Project`
- `Artisto - Textures Unification Project - LANDSCAPE FOR ENB`
- `Azurite Weathers II - Expansion`
- `Heels Sound SSE (Sound Fix)`
- `More realistic fur and antlers for Hearthfire Elks`
- `NAT.ENB III - Bruma`
- `NAT.ENB III - Natural and Atmospheric Tamriel ENB 3.1.0`
- `NAT.ENB III - Wyrmstooth`
- `Paraphernalia - Magicka`
- `Paraphernalia - Magicka - Immersive Sounds Compendium Patch`
- `Paraphernalia - Magicka - Mysticism Patch`
- `Paraphernalia - Magicka - Remove Finger Shadow from Spell light`
- `QND SPID - Mage Pack`
- `Script Optimization and Fixes Compilation`
- `The Kids Are Alright Renewal - Dorthe's Blacksmiths Cloths Patch`
- `Whiterun 3D Trellis`

### B. Off-Nexus / Discord / Unattributed Mods & Patches (15 folders)
Hard-to-find or dead-link external mods, VR patches, and custom presets:
- `3BA Bodyslide Preset - God's Body`
- `3BA Bodyslide Preset - Small Town Girl`
- `ASLAL - Skyrim VR Patch`
- `Artisto - Hulking Horkers - Color Variants Shiny Horkers Mix`
- `Be Seated Skyrim VR Edition - Stool Patch`
- `Beyond Skyrim - Bruma High Poly NPC Patch`
- `CBBE 3BA - Werewolf FIX`
- `Cathedral - 3D Plants - Optimized for VR`
- `Leah Lilith Jewelry`
- `Schlongs of Skyrim - PapyrusUtil SexLab Tweaks`
- `SexLab VR Patch`
- `Terrain Noise`
- `Tullius Eyes Pack v6.1`
- `UIExtensions for VR patch`
- `UILIB - ShowTextInput with VR support`

### C. Mad God's Overhaul (2024) Custom Patches, Presets, Bodyslides & Configs (42 folders)
MGO-specific custom fixes, Moyse/Jepster patches, ENB/VRPerfKit/Grass presets, SPID/MCM/Obody configs, and pre-built Synthesis patches:
- `Bathing Beauties or Beefcake Luxury Suite (BBLS) - Coldsun's Pantheon - 3BA - SFW Patch`
- `Brighter Template for Community Shaders (Chose One from the right panel ESP)`
- `Divine Wardrobe - Integration - SPID Preset`
- `Dragonborn Speaks Naturally - Skyvoice Reloaded Integration`
- `ENB Light & Ember XD - Woodfire Patch`
- `ENB Preset - NAT3 Cabbage - Bright`
- `ENB Preset - NAT3 HOSE - Bright`
- `ENB Preset - NAT3 HOSE - Dark`
- `ENB Preset - NAT3 HOSE - Normal`
- `ENB Preset - NAT3 Rudy - Dark`
- `ENB Preset - NAT3 Rudy - VR Fix`
- `ENB Preset - Rudy Cathedral ENB With VR Tweaks`
- `Faster HDT-SMP - Better SMP Physic - 90FPS Config (Heavy)`
- `Fur Shader 3BA Bodyslides`
- `Grass Density INI - High`
- `Grass Density INI - Low`
- `Grass Density INI - Medium`
- `Himbo Presets`
- `Irileth Replacer - Vera - Patch`
- `Jepster - Jars of Skyrim - Purple Mesh Fix`
- `Lux Orbis - Rock patch by Last Post`
- `MCM Settings - NSFW`
- `Maid Outfits - 3BA BodySlides`
- `Maid Outfits - 3BA Bodyslides - Moyse Fix`
- `Mantella - Root Folder Configuration`
- `NAT.ENB III - VR Patch`
- `NoDelete - Wabbajack.Customizer`
- `Obody NG - Distribution Exception list & BD's Armor Obody NG Refit Masterlist`
- `QND Spid Mage Pack - SPID Preset`
- `Scenery ENB - Reduced Bloom Saturation - Border Fix`
- `Sentinel - 3BA Bodyslides by Moyse`
- `Synthesis Patch - NSFW CS`
- `Synthesis Patch - NSFW ENB`
- `Synthesis Patch - SFW CS`
- `Synthesis Patch - SFW ENB`
- `VR Performance Kit - Enable - Always Enable with ENB`
- `VR Performance Kit Preset - CAS Sharpening Only`
- `VR Performance Kit Preset - FSR Balanced`
- `VR Performance Kit Preset - FSR Quality`
- `Witcher 3 Bodyslides 3BA By Moyse`
- `jepsters Community Shaders - User Config`
- `jepsters Grass Cache Helper Config`

### D. Feb 2024 Community Shaders Discord BETA Builds (9 folders)
Exact Feb 16, 2024 Discord test builds used by this modlist (newer official versions exist on Nexus, but these exact beta builds are no longer hosted):
- `Community Shaders BETA`
- `Complex Parallax Materials`
- `Dynamic Cubemaps`
- `Dynamic Cubemaps - Metals`
- `Grass Collision`
- `Grass Lighting`
- `Light Limit Fix`
- `Light Limit Fix - Candle Glow`
- `Wetness Effects`

### E. Reconstruction Metadata
- `profiles/` — MO2 `modlist.txt`, `plugins.txt`, `loadorder.txt`, `archives.txt`, `skyrimvr.ini`, `skyrimprefs.ini` for both profiles (`Mad God's Overhaul NSFW` and `Mad God's Overhaul NSFW - CS`), **no save games**.
- `compiler_settings/` — Original Wabbajack `*.compiler_settings`.
- `manifest/` — Full audit of all 1,255 mods (`nexus_availability_report.csv`, `nexus_availability_report.md`, `available_same_version_mods.md`, `split_files.json`).

---

## Excluded (Obtainable Today or Re-Generatable)

- **975 active same-version Nexus mods** & **136 archived Nexus files** (direct `?tab=files&file_id=...` links in `manifest/`)
- **Consolidated / re-uploaded formerly-hidden Nexus mods:**
  - 12 Xavbio standalone armor retextures -> Nexus `Faction Armors and Weapons Retexture SE` (`169281`) & expanded sets
  - 7 Mharlek1 `Paintings for ...` mods -> Nexus `Classic Paintings - A Compilation for Skyrim Interiors` (`63325`)
  - `Amorous Adventures Revoiced` -> Nexus `Amorous Adventures Revoiced Complete` (`127289`)
  - `NITHI NPC Enhancement - The Companions` -> Nexus `NMZ'S NITHI 202X - The Companions` (`123631`)
  - `Pantheon - Sofia - 3BA` -> Nexus `ColdSun's Visions - Sofia` (`125206`)
  - `ERM - Enhanced Rocks and Mountains` -> Relocated on Nexus (`121336` / `142493`)
  - `NVIDIA Reflex Support` -> GitHub `doodlum/skyrim-nvidia-reflex`
  - `AddItemMenu - NG` -> Removed for malware/DLL concerns; use Nexus `Open AddItemMenu NG` (`199048`)
  - `Nether's Eola` -> Nether's Patreon (`patreon.com/c/netherworks`)
- **Active external sites:** LoversLab (`SexLab`, `SLAL`, `Billyy`, `Nibbles`, `Devious Devices`, `SOS VR`, `AmorousAdventures`, `SexLab Aroused NG`, `SexLab Eager NPCs`, `SexLab Tools`, `Mass Match Maker`), VectorPlexis/mirror (`High Poly Head SE`), Skyrim Guild (`Attack MCO-DXP`), GitHub (`epinter/fisses-ng`), GitLab (`OpenComposite`), Patreons (`SC Horse Replacer`, `GrimRings SE`, `Modpocalypse NPCs v4` [10.25 GB]).
- **Base game / upstream binaries / re-generatable:** `Skyrim AE - Resources` & `Skyrim AE - Update.esm` (Steam Skyrim SE/AE), `SKSE Scripts` (`skse.silverlock.org`), `Enable ENB - DLL` (`enbdev.com`), `Essential Boot Files` (SKSEVR / DLL Loader), `Bodyslide and Nemesis Output` (re-generate locally).
