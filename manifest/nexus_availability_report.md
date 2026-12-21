# Mad God's Overhaul (circa 2024) — Nexus Mods Availability Report

Complete audit of all **1,317** folders in `f:/SKYRIMVR_MADGODS/mods` (**1,255** mod folders + **62** `_separator` folders), verified directly against the Nexus Mods GraphQL v2 API (`skyrimspecialedition`, game ID `1704`) on **2026-12-21**.

> [!IMPORTANT]
> **Companion files** (full 1,255-row spreadsheet & full 975-mod active list):
> - Full searchable CSV (all 1,255 mods): [nexus_availability_report.csv](file:///C:/Users/mikkel/.gemini/antigravity/brain/f3c0270e-d1c3-4193-99ff-caa8922d49b5/nexus_availability_report.csv)
> - Full list of all 975 active same-version Nexus mods: [available_same_version_mods.md](file:///C:/Users/mikkel/.gemini/antigravity/brain/f3c0270e-d1c3-4193-99ff-caa8922d49b5/available_same_version_mods.md)

## Summary

| Availability Category | Folders | Notes |
|---|---:|---|
| **Available — Same Version on Disk (Active on Nexus)** | **975** | **734** in Main/Optional/Update/Misc + **241** in Old Files tab (newer also exists). See [available_same_version_mods.md](file:///C:/Users/mikkel/.gemini/antigravity/brain/f3c0270e-d1c3-4193-99ff-caa8922d49b5/available_same_version_mods.md). |
| **Only Newer Version Listed (Exact Disk Version Archived)** | **136** | **135** superseded by newer active files + **1** archived optional patch (`JK's Skyrim - RWT Patch`). Hidden from main Files tab, **still downloadable via direct `file_id` archive URL below**. |
| **Gone from Nexus (Hidden / Removed / Deleted)** | **43** | Across **37** unique Nexus mod IDs: **21** `hidden`, **17** `removed`, **5** `wastebinned`. (**0** published mods had their exact file `REMOVED`.) |
| **No Nexus ID in `meta.ini` — Found on Nexus** | **14** | Installed manually without `modid` (incl. 9 Feb-2024 Community Shaders Discord beta modules, ASLAL, Glamur, Scenery ENB VR, The Sharper Eye, JK's Ragged Flagon Water Fix). |
| **No Nexus ID — External / Non-Nexus Mods** | **39** | LoversLab, VectorPlexis, Skyrim Guild, Patreon/Discord/GitHub, Tullius, or unlinked mods not found on Nexus. |
| **No Nexus ID — Local / MGO Custom Patches, Outputs & Presets** | **48** | Synthesis/Bodyslide/Nemesis outputs, ENB/VRPerfKit/Grass presets, Moyse/Jepster/NoDelete patches, SKSE/AE base files (incl. 2 custom fixes carrying parent mod IDs). |
| **Total Non-Separator Mod Folders** | **1,255** | *(Plus 62 `_separator` folders = 1,317 total directories in `mods/`)* |

> [!NOTE]
> **Why `ARCHIVED` is separated from `Gone`:** Since Nexus's archive policy, when authors update a mod their older file moves to `ARCHIVED`—hidden from the normal Files tab (so browsing Nexus only shows the **newer version**), yet still downloadable if you use the direct `?tab=files&file_id=<id>` link. All 136 direct links are included in Section 2 below.

## 1. Gone from Nexus — Hidden, Removed, or Deleted (43 folders / 37 unique mod IDs)

These are the primary candidates for **Phase 2** (checking availability in other places / re-uploads / AIO packs, version-dependent).

| # | Mod Folder | Nexus ID | Nexus Status | Original Nexus Name | Disk Version | Profiles | Disk Archive Filename |
|---:|---|---:|---|---|---|---|---|
| 1 | AddItemMenu - NG | [71409](https://www.nexusmods.com/skyrimspecialedition/mods/71409) | `wastebinned` | AddItemMenu - NG - DELETED | `1.4.0.0` | Both | `AddItemMenu - NG-71409-1-4-1663769145.7z` |
| 2 | Amorous Adventures Revoiced | [103308](https://www.nexusmods.com/skyrimspecialedition/mods/103308) | `hidden` | Amorous Adventures Revoiced | `.81` | Both | `Amorous Adventures Revoiced-103308--81-1700174116.7z` |
| 3 | Ancient Falmer Armors and Weapons Retexture SE 2K | [95292](https://www.nexusmods.com/skyrimspecialedition/mods/95292) | `hidden` | Ancient Falmer Armors and Weapons Retexture SE | `1.0.0.0` | Both | `Ancient Falmer Armors and Weapons Retexture-Half-95292-1-0-1688757188.rar` |
| 4 | Artisto - Textures Unification Project | [104567](https://www.nexusmods.com/skyrimspecialedition/mods/104567) | `wastebinned` | Artisto Texture Unification Project - DELETED | `0.89.0.0` | Both | `Artisto Texture Unification Project-104567-0-89-1708942674.zip` |
| 5 | Artisto - Textures Unification Project - LANDSCAPE FOR ENB | [104567](https://www.nexusmods.com/skyrimspecialedition/mods/104567) | `wastebinned` | Artisto Texture Unification Project - DELETED | `0.88.0.0` | ENB only | `Artisto Texture Unification Project-104567-0-88-1708056270.zip` |
| 6 | Azurite Weathers II - Expansion | [111269](https://www.nexusmods.com/skyrimspecialedition/mods/111269) | `removed` | Azurite Weathers II Expansion - DELETED | `1.2.6.0` | CS only | `Azurite Weathers II - Expansion-111269-1-2-6-1708174565.7z` |
| 7 | Blades Armors and Weapons Retexture SE 2K | [86568](https://www.nexusmods.com/skyrimspecialedition/mods/86568) | `hidden` | Blades Armors and Weapons Retexture SE | `f1.01` | Both | `Blades Armors and Weapons Retexture SE - Half res-86568-1-01-1686692768.rar` |
| 8 | Bonemold Armors and Weapons Retexture SE 2K | [94859](https://www.nexusmods.com/skyrimspecialedition/mods/94859) | `hidden` | Bonemold Armors and Weapons Retexture SE | `1.0.0.0` | Both | `Bonemold Armors and Weapons Retexture SE- Half Res-94859-1-0-1688311624.rar` |
| 9 | Dark Brotherhood Armors Retexture SE 2K | [93890](https://www.nexusmods.com/skyrimspecialedition/mods/93890) | `hidden` | Dark Brotherhood Armors Retexture SE | `1.0.0.0` | Both | `Dark Brotherhood Armors Retexture SE - Half Res-93890-1-0-1687267159.rar` |
| 10 | Dawnguard Armors and Weapons Retexture SE 2K | [92161](https://www.nexusmods.com/skyrimspecialedition/mods/92161) | `hidden` | Dawnguard Armors and Weapons Retexture SE | `1.0.0.0` | Both | `Dawnguard Armors and Weapons Retexture SE-Half Res-92161-1-0-1685046171.rar` |
| 11 | ERM - Enhanced Rocks and Mountains - Parallax | [85196](https://www.nexusmods.com/skyrimspecialedition/mods/85196) | `removed` | ERM - Enhanced Rocks and Mountains - DELETED | `1.11.0.0` | CS only | `ERM - Enhanced Rocks and Mountains Parallax-85196-1-11-1680892735.7z` |
| 12 | Falmer Armors and Weapons Retexture SE 2K | [90711](https://www.nexusmods.com/skyrimspecialedition/mods/90711) | `hidden` | Falmer Armors and Weapons Retexture SE | `1.0.0.0` | Both | `Falmer Armors and Weapons Retexture SE - Half Res-90711-1-0-1683300113.rar` |
| 13 | Forsworn Armors and Weapons Retexture SE 2K | [99610](https://www.nexusmods.com/skyrimspecialedition/mods/99610) | `hidden` | Forsworn Armors and Weapons Retexture SE | `1.0.0.0` | Both | `Forsworn Armors and Weapons Retexture SE - HalfRes-99610-1-0-1693428732.rar` |
| 14 | Heels Sound SSE (Sound Fix) | [62502](https://www.nexusmods.com/skyrimspecialedition/mods/62502) | `wastebinned` | Heels Sound 1.6 SSE - AE - DELETED | `1.6.0.0` | Both | `Heels Sound 1.6 SSE-AE-62502-1-6-1679478010.rar` |
| 15 | More realistic fur and antlers for Hearthfire Elks | [110479](https://www.nexusmods.com/skyrimspecialedition/mods/110479) | `hidden` | More realistic fur and antlers for Hearthfire Elks | `1.0.0.0` | Both | `More Realistic Fur and Antlers for Hearthfire Elks-110479-1-0-1706616257.rar` |
| 16 | NAT.ENB III - Bruma | [92662](https://www.nexusmods.com/skyrimspecialedition/mods/92662) | `removed` | NAT.ENB III - CENTRAL PATCHES - DELETED | `1.1.0.0` | ENB only | `NAT-ENB - BEYOND SKYRIM BRUMA patch 1.1-92662-1-1-1685899658.zip` |
| 17 | NAT.ENB III - Natural and Atmospheric Tamriel ENB 3.1.0 | [27141](https://www.nexusmods.com/skyrimspecialedition/mods/27141) | `removed` | NAT.ENB III - Natural and Atmospheric Tamriel ENB 3.1.1C - DELETED | `3.1.1.0C-F` | ENB only | `NAT.ENB - ESP WEATHER PLUGIN v3.1.1C - Fixed-27141-3-1-1C-F-1685872331.zip` |
| 18 | NAT.ENB III - Wyrmstooth | [92662](https://www.nexusmods.com/skyrimspecialedition/mods/92662) | `removed` | NAT.ENB III - CENTRAL PATCHES - DELETED | `1.1.0.0` | ENB only | `NAT-ENB - WYRMSTOOTH patch 1.1-92662-1-1-1685899634.zip` |
| 19 | NITHI NPC Enhancement - The Companions | [83270](https://www.nexusmods.com/skyrimspecialedition/mods/83270) | `removed` | NITHI NPC Enhancement - The Companions - DELETED | `2.0.0.0` | Both | `FOMOD - NITHI NPC Enhancement - The Companions-83270-2-0-1684608101.rar` |
| 20 | NITHI NPC Enhancement - The Companions - Complete - 2k Face Tint | [83270](https://www.nexusmods.com/skyrimspecialedition/mods/83270) | `removed` | NITHI NPC Enhancement - The Companions - DELETED | `1.0.0.0` | Both | `2K Facetints - NITHI NPCs - The Companions-83270-1-0-1674479221.7z` |
| 21 | NVIDIA Reflex Support - Nvidia Only | [74498](https://www.nexusmods.com/skyrimspecialedition/mods/74498) | `hidden` | NVIDIA Reflex Support | `1.1.2.0` | ENB only | `NVIDIA Reflex Support-74498-1-1-2-1674832681.zip` |
| 22 | Nether's Eola | [57250](https://www.nexusmods.com/skyrimspecialedition/mods/57250) | `removed` | Nether's Eola - DELETED | `1.0.2.0` | Both | `Nether's Eola FOMOD Installer-57250-1-0-2-1637602282.zip` |
| 23 | Nightingale Armor and Weapons Retexture SE 2K | [91723](https://www.nexusmods.com/skyrimspecialedition/mods/91723) | `hidden` | Nightingale Armor and Weapons Retexture SE | `1.0.0.0` | Both | `Nightingale Armor and Weapons Retexture SE-HalfRes-91723-1-0-1684545978.rar` |
| 24 | Nordic Carved Armors and Weapons Retexture SE 2K | [88116](https://www.nexusmods.com/skyrimspecialedition/mods/88116) | `hidden` | Carved Nordic Armors and Weapons Retexture SE | `1.0.0.0` | Both | `Carved Nordic Armors and Weapons Retexture SE - Half res-88116-1-0-1680202730.rar` |
| 25 | Paintings for Cities of the North - Winterhold | [56741](https://www.nexusmods.com/skyrimspecialedition/mods/56741) | `removed` | Paintings for Cities of the North (COTN) - DELETED | `1.4.0.0` | Both | `Paintings - COTN Winterhold-56741-1-4-1644583318.zip` |
| 26 | Paintings for Dragonsreach JK | [63205](https://www.nexusmods.com/skyrimspecialedition/mods/63205) | `removed` | Paintings for Dragonsreach - DELETED | `0.4.0.0` | Both | `Paintings for JKs Dragonsreach-63205-0-4-1644551220.zip` |
| 27 | Paintings for Jorrvaskr JK | [63346](https://www.nexusmods.com/skyrimspecialedition/mods/63346) | `removed` | Paintings for Jorrvaskr - DELETED | `1.0.0.0` | Both | `Paintings for JKs Jorrvaskr-63346-1-0-1644583711.zip` |
| 28 | Paintings for Temple of Dibella JK | [56392](https://www.nexusmods.com/skyrimspecialedition/mods/56392) | `removed` | Paintings for the Temple of Dibella - JKs - Distinct interiors - Vanilla - DELETED | `1.4.0.0` | Both | `Paintings for JKs Temple of Dibella-56392-1-4-1644550259.zip` |
| 29 | Paintings for The Bannered Mare JK | [56293](https://www.nexusmods.com/skyrimspecialedition/mods/56293) | `removed` | Paintings for the Bannered Mare - JK - Distinct interiors - EEks Whiterun - Vanilla - DELETED | `1.6.0.0` | Both | `Paintings - The Bannered Mare - JKs version-56293-1-6-1644550048.zip` |
| 30 | Paintings for the Palace of Kings JK | [63206](https://www.nexusmods.com/skyrimspecialedition/mods/63206) | `removed` | Paintings for the Palace of Kings - DELETED | `0.3.0.0` | Both | `Paintings for JKs Palace of Kings-63206-0-3-1645091824.zip` |
| 31 | Paintings for the Thieves Guild JK | [67697](https://www.nexusmods.com/skyrimspecialedition/mods/67697) | `removed` | Paintings for the Thieves Guild - DELETED | `1.0.0.0` | Both | `Paintings for the Thieves Guild - JKs Ragged Flagon-67697-1-0-1651969603.zip` |
| 32 | Pantheon - Sofia - 3BA | [88791](https://www.nexusmods.com/skyrimspecialedition/mods/88791) | `hidden` | ColdSun's Pantheon - Legends - Sofia - Replacer | `1.0.0.0` | Both | `ColdSun's Pantheon - Legends - Sofia Replacer - 3BA-88791-1-0-1680971188.7z` |
| 33 | Paraphernalia - Magicka | [75742](https://www.nexusmods.com/skyrimspecialedition/mods/75742) | `hidden` | Paraphernalia - Magicka | `7.2.0.0` | Both | `Paraphernalia Magicka - Spell and Summons ESL-75742-v7-2-1703679414.7z` |
| 34 | Paraphernalia - Magicka - Immersive Sounds Compendium Patch | [75742](https://www.nexusmods.com/skyrimspecialedition/mods/75742) | `hidden` | Paraphernalia - Magicka | `1.1.0.0` | Both | `Paraphernalia - Immersive Sounds Comp ESL Patch-75742-v1-1-1703680235.7z` |
| 35 | Paraphernalia - Magicka - Mysticism Patch | [75742](https://www.nexusmods.com/skyrimspecialedition/mods/75742) | `hidden` | Paraphernalia - Magicka | `1.1.0.0` | Both | `Mysticism Patch-75742-v1-1-1689500254.7z` |
| 36 | Paraphernalia - Magicka - Remove Finger Shadow from Spell light | [75742](https://www.nexusmods.com/skyrimspecialedition/mods/75742) | `hidden` | Paraphernalia - Magicka | `1.2.0.0` | Disabled | `Hand Magic Light and Shadows Back to Vanilla-75742-v1-2-1689439321.7z` |
| 37 | QND SPID - Mage Pack | [95050](https://www.nexusmods.com/skyrimspecialedition/mods/95050) | `wastebinned` | QND SPID Mage Pack - DELETED | `1.0.0.0-1` | Both | `QND SPID Mage Pack-95050-1-1-1689017101.zip` |
| 38 | Script Optimization and Fixes Compilation | [105144](https://www.nexusmods.com/skyrimspecialedition/mods/105144) | `hidden` | Script Optimization and Fixes Compilation | `1.3.3.0` | Both | `Script Optimizations and Fixes Compilation-105144-1-3-3-1701219209.rar` |
| 39 | The Kids Are Alright Renewal - Dorthe's Blacksmiths Cloths Patch | [68281](https://www.nexusmods.com/skyrimspecialedition/mods/68281) | `removed` | IA Collection Fixes - Dorthe's BlacksmithsCloths Patch - DELETED | `1.0.0.0` | Both | `IA Collection Patch - Dorthe Blacksmith Apron-68281-1-1652910060.rar` |
| 40 | Thieves Guild Armors Retexture SE 2K | [98561](https://www.nexusmods.com/skyrimspecialedition/mods/98561) | `hidden` | Thieves Guild Armors Retexture SE | `1.0.0.0` | Both | `Thieves Guild Armors Retexture SE - Half Res-98561-1-0-1692363044.rar` |
| 41 | Vampire Armors and Weapons Retexture SE 2K | [96855](https://www.nexusmods.com/skyrimspecialedition/mods/96855) | `hidden` | Vampire Armors and Weapons Retexture SE | `1.0.0.0` | Both | `Vampire Armors and Weapons Retexture SE - Half Res-96855-1-0-1690493055.rar` |
| 42 | Whiterun 3D Trellis | [41801](https://www.nexusmods.com/skyrimspecialedition/mods/41801) | `removed` | 3D Whiterun Trellis - DELETED | `1.1.0.0` | Both | `3D Whiterun Trellis v1.1-41801-1-1-1605406717.7z` |
| 43 | Wolf Armor and Weapons Retexture SE 2K | [87926](https://www.nexusmods.com/skyrimspecialedition/mods/87926) | `hidden` | Wolf Armors and Weapons Retexture SE | `f1.01` | Both | `Wolf Armors and Weapons Retexture SE - Half Res-87926-1-01-1686697927.rar` |

## 2. Only Newer Version Listed on Nexus — Exact Version Archived (136 folders)

On Nexus's normal Files tab, only a newer version is shown (except `#53 JK's Skyrim - Realistic Water Two Patch`, which was archived without a replacement on that page). Click the **Direct Archive Link** to fetch the exact disk version via Nexus's `file_id` archive URL.

| # | Mod Folder | Nexus ID | Disk File Ver | Latest Active Ver | Profiles | Direct Archive Link |
|---:|---|---:|---|---|---|---|
| 1 | AI Overhaul | [21654](https://www.nexusmods.com/skyrimspecialedition/mods/21654) | `1.8.5` | `1.9.5` | Both | [File 450659](https://www.nexusmods.com/skyrimspecialedition/mods/21654?tab=files&file_id=450659) |
| 2 | Adamant - A Perk Overhaul | [30191](https://www.nexusmods.com/skyrimspecialedition/mods/30191) | `5.9.1` | `6.0.9` | Both | [File 452992](https://www.nexusmods.com/skyrimspecialedition/mods/30191?tab=files&file_id=452992) |
| 3 | Aetherius - A Race Overhaul | [26686](https://www.nexusmods.com/skyrimspecialedition/mods/26686) | `2.12.1` | `2.15.1` | Both | [File 471207](https://www.nexusmods.com/skyrimspecialedition/mods/26686?tab=files&file_id=471207) |
| 4 | Animated Ice Floes | [90634](https://www.nexusmods.com/skyrimspecialedition/mods/90634) | `4.6` | `6.3` | Both | [File 475037](https://www.nexusmods.com/skyrimspecialedition/mods/90634?tab=files&file_id=475037) |
| 5 | Animated Ships - Patches FOMOD | [111556](https://www.nexusmods.com/skyrimspecialedition/mods/111556) | `4.2` | `4.3` | Both | [File 477355](https://www.nexusmods.com/skyrimspecialedition/mods/111556?tab=files&file_id=477355) |
| 6 | Apachii Divine Elegance Iris Dress Textures Fix | [9213](https://www.nexusmods.com/skyrimspecialedition/mods/9213) | `2.0` | `2.1` | Both | [File 449020](https://www.nexusmods.com/skyrimspecialedition/mods/9213?tab=files&file_id=449020) |
| 7 | Apachii Divine Elegance Store - CBBE Physics | [9213](https://www.nexusmods.com/skyrimspecialedition/mods/9213) | `2.0` | `2.1` | Both | [File 278059](https://www.nexusmods.com/skyrimspecialedition/mods/9213?tab=files&file_id=278059) |
| 8 | Apachii Divine Elegance Store Dawnguard Patch | [9213](https://www.nexusmods.com/skyrimspecialedition/mods/9213) | `2.0` | `2.1` | Both | [File 269149](https://www.nexusmods.com/skyrimspecialedition/mods/9213?tab=files&file_id=269149) |
| 9 | Apothecary - An Alchemy Overhaul | [52130](https://www.nexusmods.com/skyrimspecialedition/mods/52130) | `1.3.9` | `1.4.0` | Both | [File 447818](https://www.nexusmods.com/skyrimspecialedition/mods/52130?tab=files&file_id=447818) |
| 10 | Artificer - Xavbio Textures Addon | [99619](https://www.nexusmods.com/skyrimspecialedition/mods/99619) | `1.0.3` | `1.0.13` | Both | [File 444786](https://www.nexusmods.com/skyrimspecialedition/mods/99619?tab=files&file_id=444786) |
| 11 | Atlantean Landscape | [89542](https://www.nexusmods.com/skyrimspecialedition/mods/89542) | `1.7.1` | `2.0` | CS only | [File 466676](https://www.nexusmods.com/skyrimspecialedition/mods/89542?tab=files&file_id=466676) |
| 12 | Auto Parallax | [79473](https://www.nexusmods.com/skyrimspecialedition/mods/79473) | `1.0.27` | `1.0.28` | Both | [File 336006](https://www.nexusmods.com/skyrimspecialedition/mods/79473?tab=files&file_id=336006) |
| 13 | B.O.O.B.I.E.S (aka Immersive Icons) | [89241](https://www.nexusmods.com/skyrimspecialedition/mods/89241) | `2.1.1` | `1.0` | Disabled | [File 426652](https://www.nexusmods.com/skyrimspecialedition/mods/89241?tab=files&file_id=426652) |
| 14 | Bathing Beauties or Beefcake Luxury Suite (BBLS) - Coldsun's Pantheon - 3BA | [78585](https://www.nexusmods.com/skyrimspecialedition/mods/78585) | `1.1` | `2.0` | Both | [File 389214](https://www.nexusmods.com/skyrimspecialedition/mods/78585?tab=files&file_id=389214) |
| 15 | Behavior Data Injector Universal Support | [78159](https://www.nexusmods.com/skyrimspecialedition/mods/78159) | `v0.13.0.1` | `v0.13.0.4` | Both | [File 371751](https://www.nexusmods.com/skyrimspecialedition/mods/78159?tab=files&file_id=371751) |
| 16 | Beyond Skyrim - Assets | [10917](https://www.nexusmods.com/skyrimspecialedition/mods/10917) | `1.6.3` | `2.0.1` | Both | [File 378830](https://www.nexusmods.com/skyrimspecialedition/mods/10917?tab=files&file_id=378830) |
| 17 | Beyond Skyrim - Bruma | [10917](https://www.nexusmods.com/skyrimspecialedition/mods/10917) | `1.6.3` | `2.0.1` | Both | [File 378831](https://www.nexusmods.com/skyrimspecialedition/mods/10917?tab=files&file_id=378831) |
| 18 | Beyond Skyrim - Bruma CBBE 3BA and HIMBO Patch | [110888](https://www.nexusmods.com/skyrimspecialedition/mods/110888) | `1.0.2` | `1.0.3` | Both | [File 468438](https://www.nexusmods.com/skyrimspecialedition/mods/110888?tab=files&file_id=468438) |
| 19 | Beyond Skyrim - DLC Integration Patch 1.6.2 | [10917](https://www.nexusmods.com/skyrimspecialedition/mods/10917) | `1.6.3` | `2.0.1` | Both | [File 375845](https://www.nexusmods.com/skyrimspecialedition/mods/10917?tab=files&file_id=375845) |
| 20 | Blade and Blunt - A Combat Overhaul | [34549](https://www.nexusmods.com/skyrimspecialedition/mods/34549) | `1.4.1` | `4.0.6` | Both | [File 291283](https://www.nexusmods.com/skyrimspecialedition/mods/34549?tab=files&file_id=291283) |
| 21 | Cathedral - Armory | [20199](https://www.nexusmods.com/skyrimspecialedition/mods/20199) | `3.19` | `3.21` | Both | [File 295873](https://www.nexusmods.com/skyrimspecialedition/mods/20199?tab=files&file_id=295873) |
| 22 | Coins and Coin Purses Resized | [44773](https://www.nexusmods.com/skyrimspecialedition/mods/44773) | `1.1` | `1.3` | Both | [File 181573](https://www.nexusmods.com/skyrimspecialedition/mods/44773?tab=files&file_id=181573) |
| 23 | ColdSun's Pantheon - Assets - 3BA-CBBE | [77700](https://www.nexusmods.com/skyrimspecialedition/mods/77700) | `2.0` | `3.0` | Both | [File 371920](https://www.nexusmods.com/skyrimspecialedition/mods/77700?tab=files&file_id=371920) |
| 24 | ColdSun's Vision NPCs - Update 1.01 | [109529](https://www.nexusmods.com/skyrimspecialedition/mods/109529) | `1.01` | `2.1` | Both | [File 467875](https://www.nexusmods.com/skyrimspecialedition/mods/109529?tab=files&file_id=467875) |
| 25 | ColdSun's Visions - Asset Pack | [109528](https://www.nexusmods.com/skyrimspecialedition/mods/109528) | `1.0` | `3.0` | Both | [File 462664](https://www.nexusmods.com/skyrimspecialedition/mods/109528?tab=files&file_id=462664) |
| 26 | ColdSun's Visions - NPCs AIO | [109529](https://www.nexusmods.com/skyrimspecialedition/mods/109529) | `1.0` | `2.1` | Both | [File 463917](https://www.nexusmods.com/skyrimspecialedition/mods/109529?tab=files&file_id=463917) |
| 27 | ColdSun's Visions NPCs - NWS Eola Patch | [109529](https://www.nexusmods.com/skyrimspecialedition/mods/109529) | `1.0` | `2.1` | Both | [File 463922](https://www.nexusmods.com/skyrimspecialedition/mods/109529?tab=files&file_id=463922) |
| 28 | Conditional Tavern Cheering (DAR) | [63029](https://www.nexusmods.com/skyrimspecialedition/mods/63029) | `1.1.0` | `1.3.0` | Both | [File 403931](https://www.nexusmods.com/skyrimspecialedition/mods/63029?tab=files&file_id=403931) |
| 29 | Deadeye - Bow SFX | [80648](https://www.nexusmods.com/skyrimspecialedition/mods/80648) | `1.2` | `1.3` | Both | [File 397643](https://www.nexusmods.com/skyrimspecialedition/mods/80648?tab=files&file_id=397643) |
| 30 | Dialogue Movement Enabler VR | [59816](https://www.nexusmods.com/skyrimspecialedition/mods/59816) | `2.2.0` | `2.3.0` | Both | [File 290122](https://www.nexusmods.com/skyrimspecialedition/mods/59816?tab=files&file_id=290122) |
| 31 | Diverse Catches - Base Object Swapper - INI update | [98989](https://www.nexusmods.com/skyrimspecialedition/mods/98989) | `1.8` | `2.1` | Both | [File 471264](https://www.nexusmods.com/skyrimspecialedition/mods/98989?tab=files&file_id=471264) |
| 32 | Diverse Farm Fences - BOS 1.5b Fix | [104990](https://www.nexusmods.com/skyrimspecialedition/mods/104990) | `1.5b` | `1.6` | Both | [File 475226](https://www.nexusmods.com/skyrimspecialedition/mods/104990?tab=files&file_id=475226) |
| 33 | Diverse Farm Fences - Base Object Swapper | [104990](https://www.nexusmods.com/skyrimspecialedition/mods/104990) | `1.5b` | `1.6` | Both | [File 475220](https://www.nexusmods.com/skyrimspecialedition/mods/104990?tab=files&file_id=475220) |
| 34 | Diverse Foods - Base Object Swapper | [91599](https://www.nexusmods.com/skyrimspecialedition/mods/91599) | `1.5` | `1.6` | Both | [File 391991](https://www.nexusmods.com/skyrimspecialedition/mods/91599?tab=files&file_id=391991) |
| 35 | Dragon War - A Dragon Overhaul | [51310](https://www.nexusmods.com/skyrimspecialedition/mods/51310) | `3.2.1` | `4.1.6` | Both | [File 448565](https://www.nexusmods.com/skyrimspecialedition/mods/51310?tab=files&file_id=448565) |
| 36 | DynDOLOD DLL NG | [97720](https://www.nexusmods.com/skyrimspecialedition/mods/97720) | `Alpha-14` | `Alpha-43` | Both | [File 472720](https://www.nexusmods.com/skyrimspecialedition/mods/97720?tab=files&file_id=472720) |
| 37 | DynDOLOD High Output - CS | [107333](https://www.nexusmods.com/skyrimspecialedition/mods/107333) | `1.8.6` | `3.8.8.1` | CS only | [File 477651](https://www.nexusmods.com/skyrimspecialedition/mods/107333?tab=files&file_id=477651) |
| 38 | DynDOLOD High Output - ENB | [107333](https://www.nexusmods.com/skyrimspecialedition/mods/107333) | `1.8.6` | `3.8.8.1` | ENB only | [File 477657](https://www.nexusmods.com/skyrimspecialedition/mods/107333?tab=files&file_id=477657) |
| 39 | DynDOLOD Low Output - ENB | [107333](https://www.nexusmods.com/skyrimspecialedition/mods/107333) | `1.8.6` | `3.8.8.1` | Disabled | [File 477642](https://www.nexusmods.com/skyrimspecialedition/mods/107333?tab=files&file_id=477642) |
| 40 | DynDOLOD Resources SE | [52897](https://www.nexusmods.com/skyrimspecialedition/mods/52897) | `Alpha-47` | `Alpha-60` | Both | [File 452435](https://www.nexusmods.com/skyrimspecialedition/mods/52897?tab=files&file_id=452435) |
| 41 | Dyndolod Low Output - CS | [107333](https://www.nexusmods.com/skyrimspecialedition/mods/107333) | `1.8.6` | `3.8.8.1` | Disabled | [File 477643](https://www.nexusmods.com/skyrimspecialedition/mods/107333?tab=files&file_id=477643) |
| 42 | Dyndolod Medium Output - CS | [107333](https://www.nexusmods.com/skyrimspecialedition/mods/107333) | `1.8.6` | `3.8.8.1` | Disabled | [File 477644](https://www.nexusmods.com/skyrimspecialedition/mods/107333?tab=files&file_id=477644) |
| 43 | Dyndolod Medium Output - ENB | [107333](https://www.nexusmods.com/skyrimspecialedition/mods/107333) | `1.8.6` | `3.8.8.1` | Disabled | [File 477646](https://www.nexusmods.com/skyrimspecialedition/mods/107333?tab=files&file_id=477646) |
| 44 | ECPLW - ENB Complex Particle Lights for Windows | [85416](https://www.nexusmods.com/skyrimspecialedition/mods/85416) | `1.1` | `1.3` | CS only | [File 362246](https://www.nexusmods.com/skyrimspecialedition/mods/85416?tab=files&file_id=362246) |
| 45 | ENB Helper Plus | [62743](https://www.nexusmods.com/skyrimspecialedition/mods/62743) | `1.0.4` | `1.7.99` | ENB only | [File 327653](https://www.nexusmods.com/skyrimspecialedition/mods/62743?tab=files&file_id=327653) |
| 46 | EVG Conditionals Extended | [85691](https://www.nexusmods.com/skyrimspecialedition/mods/85691) | `1.3` | `1.6` | Both | [File 385473](https://www.nexusmods.com/skyrimspecialedition/mods/85691?tab=files&file_id=385473) |
| 47 | Elana - ColdSun's Pantheon Replacer | [97115](https://www.nexusmods.com/skyrimspecialedition/mods/97115) | `1.0` | `2.0` | Both | [File 412076](https://www.nexusmods.com/skyrimspecialedition/mods/97115?tab=files&file_id=412076) |
| 48 | Embers XD & Lux Orbis Patch - 2K | [37085](https://www.nexusmods.com/skyrimspecialedition/mods/37085) | `2.9.5` | `3.3.1` | Both | [File 472826](https://www.nexusmods.com/skyrimspecialedition/mods/37085?tab=files&file_id=472826) |
| 49 | Fabled Forests - Floating Trees fix BOS version | [107635](https://www.nexusmods.com/skyrimspecialedition/mods/107635) | `3.1.0` | `3.10` | Both | [File 474891](https://www.nexusmods.com/skyrimspecialedition/mods/107635?tab=files&file_id=474891) |
| 50 | Falmer Huts - Animated | [101539](https://www.nexusmods.com/skyrimspecialedition/mods/101539) | `2.0` | `2.0.1` | Both | [File 430849](https://www.nexusmods.com/skyrimspecialedition/mods/101539?tab=files&file_id=430849) |
| 51 | Feminine Khajiit Textures (Grey Cat) [CBBE] | [183](https://www.nexusmods.com/skyrimspecialedition/mods/183) | `3.2` | `4.0` | Both | [File 276959](https://www.nexusmods.com/skyrimspecialedition/mods/183?tab=files&file_id=276959) |
| 52 | Fluffy Beds and Bedrolls | [93201](https://www.nexusmods.com/skyrimspecialedition/mods/93201) | `1.0` | `1.5` | Both | [File 396495](https://www.nexusmods.com/skyrimspecialedition/mods/93201?tab=files&file_id=396495) |
| 53 | Fluffy Wall Mounted Dead Animals | [90369](https://www.nexusmods.com/skyrimspecialedition/mods/90369) | `1.1` | `1.3` | Both | [File 440335](https://www.nexusmods.com/skyrimspecialedition/mods/90369?tab=files&file_id=440335) |
| 54 | Folkvangr rocks, twigs and leaves remover | [111772](https://www.nexusmods.com/skyrimspecialedition/mods/111772) | `1.0.2` | `1.1.0` | CS only | [File 472297](https://www.nexusmods.com/skyrimspecialedition/mods/111772?tab=files&file_id=472297) |
| 55 | Fur Shader Armors | [74118](https://www.nexusmods.com/skyrimspecialedition/mods/74118) | `1.9.2` | `1.24` | Both | [File 469018](https://www.nexusmods.com/skyrimspecialedition/mods/74118?tab=files&file_id=469018) |
| 56 | Fur Shader Armors - HIMBO Bodyslides | [74118](https://www.nexusmods.com/skyrimspecialedition/mods/74118) | `1.9.2` | `1.24` | Both | [File 469019](https://www.nexusmods.com/skyrimspecialedition/mods/74118?tab=files&file_id=469019) |
| 57 | Gildergreen Regrown | [348](https://www.nexusmods.com/skyrimspecialedition/mods/348) | `2.0.1` | `2.0.5` | Both | [File 91328](https://www.nexusmods.com/skyrimspecialedition/mods/348?tab=files&file_id=91328) |
| 58 | Gourmet - A Cooking Overhaul | [96876](https://www.nexusmods.com/skyrimspecialedition/mods/96876) | `1.1.6` | `1.2.0` | Both | [File 445671](https://www.nexusmods.com/skyrimspecialedition/mods/96876?tab=files&file_id=445671) |
| 59 | Grass Sampler Fix | [91285](https://www.nexusmods.com/skyrimspecialedition/mods/91285) | `1.0.1` | `1.0.2` | CS only | [File 391641](https://www.nexusmods.com/skyrimspecialedition/mods/91285?tab=files&file_id=391641) |
| 60 | Immersive Laundry replacer - JK's Skyrim | [6289](https://www.nexusmods.com/skyrimspecialedition/mods/6289) | `1` | `1.7` | Both | [File 54952](https://www.nexusmods.com/skyrimspecialedition/mods/6289?tab=files&file_id=54952) |
| 61 | Improved Solitude Walls | [111956](https://www.nexusmods.com/skyrimspecialedition/mods/111956) | `1.21` | `1.35` | Both | [File 475553](https://www.nexusmods.com/skyrimspecialedition/mods/111956?tab=files&file_id=475553) |
| 62 | JK's Dragonsreach | [34000](https://www.nexusmods.com/skyrimspecialedition/mods/34000) | `1.1.2` | `1.1.3` | Both | [File 413242](https://www.nexusmods.com/skyrimspecialedition/mods/34000?tab=files&file_id=413242) |
| 63 | JK's Sinderion's Field Laboratory | [68154](https://www.nexusmods.com/skyrimspecialedition/mods/68154) | `1.1.2` | `1.2.0` | Both | [File 339213](https://www.nexusmods.com/skyrimspecialedition/mods/68154?tab=files&file_id=339213) |
| 64 | JK's Skyrim - Realistic Water Two Patch *(no newer on page)* | [6289](https://www.nexusmods.com/skyrimspecialedition/mods/6289) | `1.8` | `1.7` | Both | [File 241660](https://www.nexusmods.com/skyrimspecialedition/mods/6289?tab=files&file_id=241660) |
| 65 | JK's Sleeping Giant Inn | [35806](https://www.nexusmods.com/skyrimspecialedition/mods/35806) | `1.1.0` | `1.1.1` | Both | [File 203724](https://www.nexusmods.com/skyrimspecialedition/mods/35806?tab=files&file_id=203724) |
| 66 | JK's Windhelm Outskirts | [86975](https://www.nexusmods.com/skyrimspecialedition/mods/86975) | `1.1.2` | `1.1.4` | Both | [File 438629](https://www.nexusmods.com/skyrimspecialedition/mods/86975?tab=files&file_id=438629) |
| 67 | JS Dragon Claws | [57038](https://www.nexusmods.com/skyrimspecialedition/mods/57038) | `1.3` | `1.01` | Both | [File 277543](https://www.nexusmods.com/skyrimspecialedition/mods/57038?tab=files&file_id=277543) |
| 68 | JS Helm of Yngol 2K | [51346](https://www.nexusmods.com/skyrimspecialedition/mods/51346) | `1.0` | `1.1` | Both | [File 209764](https://www.nexusmods.com/skyrimspecialedition/mods/51346?tab=files&file_id=209764) |
| 69 | JS Knapsacks SE | [85447](https://www.nexusmods.com/skyrimspecialedition/mods/85447) | `1.2` | `1.01` | Both | [File 365664](https://www.nexusmods.com/skyrimspecialedition/mods/85447?tab=files&file_id=365664) |
| 70 | JS Rumpled Rugs SE | [70534](https://www.nexusmods.com/skyrimspecialedition/mods/70534) | `1.42` | `1.44` | Both | [File 451998](https://www.nexusmods.com/skyrimspecialedition/mods/70534?tab=files&file_id=451998) |
| 71 | JS Unique Utopia SE - Rings | [102226](https://www.nexusmods.com/skyrimspecialedition/mods/102226) | `1.2` | `1.0` | Both | [File 437630](https://www.nexusmods.com/skyrimspecialedition/mods/102226?tab=files&file_id=437630) |
| 72 | Jepster - Texture and mesh improvements for VR | [110157](https://www.nexusmods.com/skyrimspecialedition/mods/110157) | `1.1.0` | `1.3.0` | Both | [File 471960](https://www.nexusmods.com/skyrimspecialedition/mods/110157?tab=files&file_id=471960) |
| 73 | Just Blood - Dirt and Blood Lite (Use this ALONE, OR All Dirt and Blood above) | [46501](https://www.nexusmods.com/skyrimspecialedition/mods/46501) | `1.2` | `1.3` | Both | [File 462545](https://www.nexusmods.com/skyrimspecialedition/mods/46501?tab=files&file_id=462545) |
| 74 | King's Pawns Armor Pack | [54044](https://www.nexusmods.com/skyrimspecialedition/mods/54044) | `1.00` | `1.1` | Both | [File 221953](https://www.nexusmods.com/skyrimspecialedition/mods/54044?tab=files&file_id=221953) |
| 75 | Landscape Fixes For Grass Mods | [9005](https://www.nexusmods.com/skyrimspecialedition/mods/9005) | `5.2` | `5.9` | Both | [File 446739](https://www.nexusmods.com/skyrimspecialedition/mods/9005?tab=files&file_id=446739) |
| 76 | Landscape Fixes For Grass Mods - Alternate Start - Live Another Life patch | [9005](https://www.nexusmods.com/skyrimspecialedition/mods/9005) | `1.0.8` | `5.9` | Both | [File 406496](https://www.nexusmods.com/skyrimspecialedition/mods/9005?tab=files&file_id=406496) |
| 77 | Lightened Skyrim - Base Object Swapper edition | [111475](https://www.nexusmods.com/skyrimspecialedition/mods/111475) | `1.07b` | `1.13` | Both | [File 473973](https://www.nexusmods.com/skyrimspecialedition/mods/111475?tab=files&file_id=473973) |
| 78 | Lively Children Animations (DAR) | [67557](https://www.nexusmods.com/skyrimspecialedition/mods/67557) | `1.0.0` | `2.2.1` | Both | [File 297441](https://www.nexusmods.com/skyrimspecialedition/mods/67557?tab=files&file_id=297441) |
| 79 | Lux - Via | [63588](https://www.nexusmods.com/skyrimspecialedition/mods/63588) | `2.1` | `2.2` | Both | [File 450139](https://www.nexusmods.com/skyrimspecialedition/mods/63588?tab=files&file_id=450139) |
| 80 | Lux Orbis - Parallax Meshes | [56095](https://www.nexusmods.com/skyrimspecialedition/mods/56095) | `4.0` | `4.5` | ENB only | [File 450069](https://www.nexusmods.com/skyrimspecialedition/mods/56095?tab=files&file_id=450069) |
| 81 | Lux Orbis - Split meshes Deactivated | [56095](https://www.nexusmods.com/skyrimspecialedition/mods/56095) | `4.0` | `4.5` | CS only | [File 450069](https://www.nexusmods.com/skyrimspecialedition/mods/56095?tab=files&file_id=450069) |
| 82 | MCO Universal Support | [85491](https://www.nexusmods.com/skyrimspecialedition/mods/85491) | `1.0` | `1.0.1` | Both | [File 362012](https://www.nexusmods.com/skyrimspecialedition/mods/85491?tab=files&file_id=362012) |
| 83 | Mantella - Bring NPCs to Life with AI | [98631](https://www.nexusmods.com/skyrimspecialedition/mods/98631) | `0.10.1` | `0.14` | ENB only | [File 464436](https://www.nexusmods.com/skyrimspecialedition/mods/98631?tab=files&file_id=464436) |
| 84 | Markarth Fixed AF | [82728](https://www.nexusmods.com/skyrimspecialedition/mods/82728) | `1.4.1` | `1.4.1` | Both | [File 354601](https://www.nexusmods.com/skyrimspecialedition/mods/82728?tab=files&file_id=354601) |
| 85 | Masculine Khajiit Textures (Grey Cat & Furry) 2K | [186](https://www.nexusmods.com/skyrimspecialedition/mods/186) | `2.1` | `3.0` | Both | [File 299836](https://www.nexusmods.com/skyrimspecialedition/mods/186?tab=files&file_id=299836) |
| 86 | Maximum Carnage | [43494](https://www.nexusmods.com/skyrimspecialedition/mods/43494) | `8.0` | `10.5` | Both | [File 420209](https://www.nexusmods.com/skyrimspecialedition/mods/43494?tab=files&file_id=420209) |
| 87 | Maximum Carnage & Destruction - Remove notes | [105436](https://www.nexusmods.com/skyrimspecialedition/mods/105436) | `1.4.2` | `2.3.6` | Both | [File 454042](https://www.nexusmods.com/skyrimspecialedition/mods/105436?tab=files&file_id=454042) |
| 88 | Maximum Skeletons D-Won Edition | [75307](https://www.nexusmods.com/skyrimspecialedition/mods/75307) | `1.5` | `4.4` | Both | [File 438616](https://www.nexusmods.com/skyrimspecialedition/mods/75307?tab=files&file_id=438616) |
| 89 | Mundus - A Standing Stone Overhaul | [33411](https://www.nexusmods.com/skyrimspecialedition/mods/33411) | `1.12.2` | `1.15.2` | Both | [File 471549](https://www.nexusmods.com/skyrimspecialedition/mods/33411?tab=files&file_id=471549) |
| 90 | Mundus - A Standing Stone Overhaul - USSEP Tower Stone Patch | [33411](https://www.nexusmods.com/skyrimspecialedition/mods/33411) | `1.0.1` | `1.15.2` | Both | [File 389887](https://www.nexusmods.com/skyrimspecialedition/mods/33411?tab=files&file_id=389887) |
| 91 | Mysticism - A Magic Overhaul | [27839](https://www.nexusmods.com/skyrimspecialedition/mods/27839) | `2.4.1` | `2.5.0` | Both | [File 472998](https://www.nexusmods.com/skyrimspecialedition/mods/27839?tab=files&file_id=472998) |
| 92 | NITHI NPC Enhancement - Eastmarch | [106705](https://www.nexusmods.com/skyrimspecialedition/mods/106705) | `1.1` | `1.1a` | Both | [File 473685](https://www.nexusmods.com/skyrimspecialedition/mods/106705?tab=files&file_id=473685) |
| 93 | NL MCM - A Modular MCM Framework | [49127](https://www.nexusmods.com/skyrimspecialedition/mods/49127) | `1.1.2` | `1.1.4` | Both | [File 296291](https://www.nexusmods.com/skyrimspecialedition/mods/49127?tab=files&file_id=296291) |
| 94 | Nemesis Armor Set | [50385](https://www.nexusmods.com/skyrimspecialedition/mods/50385) | `v1.5.2` | `V2.0` | Both | [File 394633](https://www.nexusmods.com/skyrimspecialedition/mods/50385?tab=files&file_id=394633) |
| 95 | Nordic Stonewalls | [57686](https://www.nexusmods.com/skyrimspecialedition/mods/57686) | `2.09` | `2.12` | Both | [File 441218](https://www.nexusmods.com/skyrimspecialedition/mods/57686?tab=files&file_id=441218) |
| 96 | OBody NG | [77016](https://www.nexusmods.com/skyrimspecialedition/mods/77016) | `4.2.0` | `5.3.3` | Both | [File 423864](https://www.nexusmods.com/skyrimspecialedition/mods/77016?tab=files&file_id=423864) |
| 97 | Paintings for the College of Winterhold - JK | [63325](https://www.nexusmods.com/skyrimspecialedition/mods/63325) | `1.0` | `7.5` | Both | [File 279479](https://www.nexusmods.com/skyrimspecialedition/mods/63325?tab=files&file_id=279479) |
| 98 | Pandorable's NPCs - Males 3 | [110533](https://www.nexusmods.com/skyrimspecialedition/mods/110533) | `1.0.1` | `1.0.4` | Both | [File 466410](https://www.nexusmods.com/skyrimspecialedition/mods/110533?tab=files&file_id=466410) |
| 99 | Particle Patch for ENB | [65720](https://www.nexusmods.com/skyrimspecialedition/mods/65720) | `1.2.8` | `1.0.1` | Both | [File 467619](https://www.nexusmods.com/skyrimspecialedition/mods/65720?tab=files&file_id=467619) |
| 100 | Pilgrim - A Religion Overhaul | [54099](https://www.nexusmods.com/skyrimspecialedition/mods/54099) | `1.2.2` | `1.3.1` | Both | [File 469333](https://www.nexusmods.com/skyrimspecialedition/mods/54099?tab=files&file_id=469333) |
| 101 | RUGNAROK - Special Edition | [5436](https://www.nexusmods.com/skyrimspecialedition/mods/5436) | `1.1` | `1.1.1` | Both | [File 21652](https://www.nexusmods.com/skyrimspecialedition/mods/5436?tab=files&file_id=21652) |
| 102 | Rally's Celestial Canvas | [110869](https://www.nexusmods.com/skyrimspecialedition/mods/110869) | `1.0` | `1.0` | Both | [File 469180](https://www.nexusmods.com/skyrimspecialedition/mods/110869?tab=files&file_id=469180) |
| 103 | Rally's Orc Furniture 2K Desaturated | [111457](https://www.nexusmods.com/skyrimspecialedition/mods/111457) | `1.0` | `1.0` | Both | [File 470173](https://www.nexusmods.com/skyrimspecialedition/mods/111457?tab=files&file_id=470173) |
| 104 | Rally's Upper Furniture | [112256](https://www.nexusmods.com/skyrimspecialedition/mods/112256) | `1.0` | `1.3` | Both | [File 473837](https://www.nexusmods.com/skyrimspecialedition/mods/112256?tab=files&file_id=473837) |
| 105 | Realistic Water Two SE | [2182](https://www.nexusmods.com/skyrimspecialedition/mods/2182) | `5.6.0` | `5.6.1` | Both | [File 336235](https://www.nexusmods.com/skyrimspecialedition/mods/2182?tab=files&file_id=336235) |
| 106 | Relationship Dialogue Overhaul Lite | [42068](https://www.nexusmods.com/skyrimspecialedition/mods/42068) | `1.65SE` | `1.0` | Both | [File 429493](https://www.nexusmods.com/skyrimspecialedition/mods/42068?tab=files&file_id=429493) |
| 107 | Remove Glows - Remove body, Armor & Weapon Magic Glow | [108483](https://www.nexusmods.com/skyrimspecialedition/mods/108483) | `v2.0` | `v3.9` | Both | [File 461173](https://www.nexusmods.com/skyrimspecialedition/mods/108483?tab=files&file_id=461173) |
| 108 | RemoveAllItems Freeze Fix | [90734](https://www.nexusmods.com/skyrimspecialedition/mods/90734) | `1.1.0` | `1.1.1` | Both | [File 408042](https://www.nexusmods.com/skyrimspecialedition/mods/90734?tab=files&file_id=408042) |
| 109 | Security Overhaul SKSE - Some More Locks | [59961](https://www.nexusmods.com/skyrimspecialedition/mods/59961) | `1.0.7` | `1.0.14` | Both | [File 463235](https://www.nexusmods.com/skyrimspecialedition/mods/59961?tab=files&file_id=463235) |
| 110 | Serana Dialogue Add-On (SDA) | [32161](https://www.nexusmods.com/skyrimspecialedition/mods/32161) | `4.1.0.1` | `4.4.1` | Both | [File 468241](https://www.nexusmods.com/skyrimspecialedition/mods/32161?tab=files&file_id=468241) |
| 111 | Serana Dialogue Add-On (SDA) - Patch Hub SE (NSFW Edition) | [70782](https://www.nexusmods.com/skyrimspecialedition/mods/70782) | `2.9.2` | `3.0.0` | Both | [File 466659](https://www.nexusmods.com/skyrimspecialedition/mods/70782?tab=files&file_id=466659) |
| 112 | Serana Dialogue Add-On (SDA) - Patch Hub SE (SFW Edition) | [70782](https://www.nexusmods.com/skyrimspecialedition/mods/70782) | `2.9.2` | `3.0.0` | Disabled | [File 466659](https://www.nexusmods.com/skyrimspecialedition/mods/70782?tab=files&file_id=466659) |
| 113 | Shrubbry Symphony - Enhanced Greenery | [108442](https://www.nexusmods.com/skyrimspecialedition/mods/108442) | `2.0.1` | `5.0.0` | Both | [File 461698](https://www.nexusmods.com/skyrimspecialedition/mods/108442?tab=files&file_id=461698) |
| 114 | Sky Reflection Fix | [110604](https://www.nexusmods.com/skyrimspecialedition/mods/110604) | `1.0.1` | `1.0.2` | CS only | [File 466782](https://www.nexusmods.com/skyrimspecialedition/mods/110604?tab=files&file_id=466782) |
| 115 | SkyTEST - Patch Collection - Lite | [84683](https://www.nexusmods.com/skyrimspecialedition/mods/84683) | `1.3` | `1.5.1` | Both | [File 465924](https://www.nexusmods.com/skyrimspecialedition/mods/84683?tab=files&file_id=465924) |
| 116 | Skyrim 202X - 2K | [68307](https://www.nexusmods.com/skyrimspecialedition/mods/68307) | `9.6` | `x` | Both | [File 413562](https://www.nexusmods.com/skyrimspecialedition/mods/68307?tab=files&file_id=413562) |
| 117 | Skyrim 202X Update - 2K | [68307](https://www.nexusmods.com/skyrimspecialedition/mods/68307) | `9.9.1` | `x` | Both | [File 464126](https://www.nexusmods.com/skyrimspecialedition/mods/68307?tab=files&file_id=464126) |
| 118 | Skyrim Landscape and Water Fixes | [26138](https://www.nexusmods.com/skyrimspecialedition/mods/26138) | `v8.5.2` | `v10.6` | Both | [File 473393](https://www.nexusmods.com/skyrimspecialedition/mods/26138?tab=files&file_id=473393) |
| 119 | Sons of Skyrim V2.0 - SE by Xtudo - Fixes - RMB SPIDified | [104126](https://www.nexusmods.com/skyrimspecialedition/mods/104126) | `2.0` | `3.9` | Both | [File 448163](https://www.nexusmods.com/skyrimspecialedition/mods/104126?tab=files&file_id=448163) |
| 120 | Sons of Skyrim V2.0 - SE by Xtudo - LOTD patch | [104126](https://www.nexusmods.com/skyrimspecialedition/mods/104126) | `1.1` | `3.9` | Both | [File 440268](https://www.nexusmods.com/skyrimspecialedition/mods/104126?tab=files&file_id=440268) |
| 121 | Sounds of Skyrim Complete SE | [8286](https://www.nexusmods.com/skyrimspecialedition/mods/8286) | `2.1` | `5` | Both | [File 309524](https://www.nexusmods.com/skyrimspecialedition/mods/8286?tab=files&file_id=309524) |
| 122 | Subdivide and Smooth - Unique Trees | [81309](https://www.nexusmods.com/skyrimspecialedition/mods/81309) | `3.2` | `3.22` | Both | [File 355604](https://www.nexusmods.com/skyrimspecialedition/mods/81309?tab=files&file_id=355604) |
| 123 | TexGen Output - CS | [107333](https://www.nexusmods.com/skyrimspecialedition/mods/107333) | `1.8.6.1` | `3.8.8.1` | CS only | [File 478145](https://www.nexusmods.com/skyrimspecialedition/mods/107333?tab=files&file_id=478145) |
| 124 | TexGen Output - ENB | [107333](https://www.nexusmods.com/skyrimspecialedition/mods/107333) | `1.8.6` | `3.8.8.1` | ENB only | [File 477683](https://www.nexusmods.com/skyrimspecialedition/mods/107333?tab=files&file_id=477683) |
| 125 | Unofficial Skyrim Special Edition Patch | [266](https://www.nexusmods.com/skyrimspecialedition/mods/266) | `4.2.5b` | `4.4.0` | Both | [File 209150](https://www.nexusmods.com/skyrimspecialedition/mods/266?tab=files&file_id=209150) |
| 126 | VIGILANT - SE HiRes Pack | [11849](https://www.nexusmods.com/skyrimspecialedition/mods/11849) | `1.7.0b` | `1.0.0` | Both | [File 323587](https://www.nexusmods.com/skyrimspecialedition/mods/11849?tab=files&file_id=323587) |
| 127 | VIGILANT - SE HiRes Pack 170b - Lost Textures | [11849](https://www.nexusmods.com/skyrimspecialedition/mods/11849) | `1.7.0b` | `1.0.0` | Both | [File 323587](https://www.nexusmods.com/skyrimspecialedition/mods/11849?tab=files&file_id=323587) |
| 128 | VIGILANT SE | [11849](https://www.nexusmods.com/skyrimspecialedition/mods/11849) | `1.7.3` | `1.0.0` | Both | [File 430142](https://www.nexusmods.com/skyrimspecialedition/mods/11849?tab=files&file_id=430142) |
| 129 | WiZkiD Signs | [30481](https://www.nexusmods.com/skyrimspecialedition/mods/30481) | `2.4` | `2.6` | Both | [File 272289](https://www.nexusmods.com/skyrimspecialedition/mods/30481?tab=files&file_id=272289) |
| 130 | Wind Ruler Armor - Female weight sliders - More feminine version SE | [60893](https://www.nexusmods.com/skyrimspecialedition/mods/60893) | `1.2` | `2.0` | Both | [File 252647](https://www.nexusmods.com/skyrimspecialedition/mods/60893?tab=files&file_id=252647) |
| 131 | Wind Ruler Armor - Unenchanted Helmet SE and UPDATE 1.7 | [60893](https://www.nexusmods.com/skyrimspecialedition/mods/60893) | `1.7` | `2.0` | Both | [File 377105](https://www.nexusmods.com/skyrimspecialedition/mods/60893?tab=files&file_id=377105) |
| 132 | XLODGEN Output - CS | [107333](https://www.nexusmods.com/skyrimspecialedition/mods/107333) | `1.8.6` | `3.8.8.1` | CS only | [File 477679](https://www.nexusmods.com/skyrimspecialedition/mods/107333?tab=files&file_id=477679) |
| 133 | XLODGEN Output - ENB | [107333](https://www.nexusmods.com/skyrimspecialedition/mods/107333) | `1.8.6` | `3.8.8.1` | ENB only | [File 477681](https://www.nexusmods.com/skyrimspecialedition/mods/107333?tab=files&file_id=477681) |
| 134 | [RMB SPIDified] Sons of Skyrim | [83340](https://www.nexusmods.com/skyrimspecialedition/mods/83340) | `5.0.5` | `6.2.12` | Both | [File 448294](https://www.nexusmods.com/skyrimspecialedition/mods/83340?tab=files&file_id=448294) |
| 135 | kryptopyr's Automated Patches | [19518](https://www.nexusmods.com/skyrimspecialedition/mods/19518) | `4.0.4` | `4.4.2` | Both | [File 470973](https://www.nexusmods.com/skyrimspecialedition/mods/19518?tab=files&file_id=470973) |
| 136 | zzjay Skyrim Attire - SE | [92105](https://www.nexusmods.com/skyrimspecialedition/mods/92105) | `1.1.2` | `1.3` | Both | [File 432368](https://www.nexusmods.com/skyrimspecialedition/mods/92105?tab=files&file_id=432368) |

## 3. Manually Installed (No Nexus ID in `meta.ini`) — Found on Nexus (14 folders)

These had `modid=0` or `-1` in `meta.ini`, but were matched to published Nexus pages.

| # | Mod Folder | Matched Nexus ID | Nexus Mod Name | Disk Ver | Latest Nexus Ver | Profiles | Notes |
|---:|---|---:|---|---|---|---|---|
| 1 | Alternate Start - Live Another Life - SSE | [272](https://www.nexusmods.com/skyrimspecialedition/mods/272) | Alternate Start - Live Another Life - SSE | — | `4.2.7` | Both | Only newer version likely on Nexus (disk unversioned 2024 vs Nexus 4.2.7) |
| 2 | Community Shaders BETA | [86492](https://www.nexusmods.com/skyrimspecialedition/mods/86492) | Community Shaders | `d2024.2.16.0` | `2.0.8` | CS only | Disk is Feb 2024 Discord CS BETA; newer official releases on Nexus |
| 3 | Complex Parallax Materials | [95134](https://www.nexusmods.com/skyrimspecialedition/mods/95134) | Complex Parallax Materials | `d2024.2.16.0` | `1.0.3` | CS only | Disk is Feb 2024 Discord CS BETA; official release on Nexus |
| 4 | Dynamic Cubemaps | [112763](https://www.nexusmods.com/skyrimspecialedition/mods/112763) | Dynamic Cubemaps | `d2024.2.16.0` | `1.0.4` | CS only | Disk is Feb 2024 Discord CS BETA; official release on Nexus |
| 5 | Dynamic Cubemaps - Metals | [114119](https://www.nexusmods.com/skyrimspecialedition/mods/114119) | Dynamic Cubemaps - Metals | `d2024.2.16.0` | `1.0.1` | CS only | Disk is Feb 2024 Discord CS BETA; official release on Nexus |
| 6 | Glamur Reshade | [61434](https://www.nexusmods.com/skyrimspecialedition/mods/61434) | Glamur Reshade VR / OpenXR (112421) | — | `2.5.1 / 1.0.0` | Disabled | Available on Nexus (no modid/version stored in meta.ini) |
| 7 | Grass Collision | [87816](https://www.nexusmods.com/skyrimspecialedition/mods/87816) | Grass Collision - Community Shaders | `d2024.2.16.0` | `3.0.1` | CS only | Disk is Feb 2024 Discord CS BETA; newer official releases on Nexus |
| 8 | Grass Lighting | [86502](https://www.nexusmods.com/skyrimspecialedition/mods/86502) | Grass Lighting - Community Shaders | `d2024.2.16.0` | `2.0.0` | CS only | Disk is Feb 2024 Discord CS BETA; newer official releases on Nexus |
| 9 | JK's Ragged Flagon Water Fix | [108787](https://www.nexusmods.com/skyrimspecialedition/mods/108787) | JKs Ragged Flagon Water Fix | `d2024.1.8` | `1.0` | Both | Available on Nexus by jepster (same v1.0, manually installed) |
| 10 | Light Limit Fix | [99548](https://www.nexusmods.com/skyrimspecialedition/mods/99548) | Light Limit Fix - Community Shaders (Pre-1.4 Only) | `d2024.2.16.0` | `2.3.0` | CS only | Disk is Feb 2024 Discord CS BETA; newer official releases on Nexus |
| 11 | Light Limit Fix - Candle Glow | [99548](https://www.nexusmods.com/skyrimspecialedition/mods/99548) | Light Limit Fix - Community Shaders (Pre-1.4 Only) | `d2024.2.16.0` | `2.3.0` | CS only | Disk is Feb 2024 Discord CS BETA addon; on Nexus |
| 12 | Scenery ENB VR - LUX Edition | [35545](https://www.nexusmods.com/skyrimspecialedition/mods/35545) | Scenery ENB VR | — | `11.3-BETA` | Disabled | Available on Nexus (newer 11.3-BETA; no version stored in meta.ini) |
| 13 | The Sharper Eye | [46999](https://www.nexusmods.com/skyrimspecialedition/mods/46999) | The Sharper Eye - a lightweight VR ReShade preset | — | `1.0` | Disabled | Available on Nexus (v1.0; no modid/version stored in meta.ini) |
| 14 | Wetness Effects | [112739](https://www.nexusmods.com/skyrimspecialedition/mods/112739) | Wetness Effects - Community Shaders | `d2024.2.16.0` | `4.0.1` | CS only | Disk is Feb 2024 Discord CS BETA; newer official releases on Nexus |

## 4. Non-Nexus / External Mods — Not Hosted on Nexus (39 folders)

Mods without a valid Nexus ID that originate from LoversLab, VectorPlexis, Skyrim Guild, Patreon/Discord/GitHub, Tullius, or could not be found on Nexus (also eligible for Phase 2 off-Nexus verification).

| # | Mod Folder | Disk Ver | Profiles | Source / Notes | Disk Archive / Recorded URL |
|---:|---|---|---|---|---|
| 1 | 3BA Bodyslide Preset - God's Body | — | Both | Not found on Nexus (likely Patreon/Discord/deleted preset) |  |
| 2 | 3BA Bodyslide Preset - Small Town Girl | — | Both | Not found on Nexus (likely Patreon/Discord/deleted preset) |  |
| 3 | ASLAL - Skyrim VR Patch | `d2023.3.24.0` | Both | Not on Nexus (VR patch for ASLAL, typically Discord/Reddit/GitHub) | `ASLAL - Skyrim VR Patch.7z` |
| 4 | AmorousAdventures - SexLab | `3.4.0.0` | Both | LoversLab (url recorded in meta.ini) | `AmorousAdventures-v3_4-SexLab.7z` / https://www.loverslab.com/files/file/984-amorous-adventures-v34-20180602/?do=download |
| 5 | Artisto - Hulking Horkers - Color Variants Shiny Horkers Mix | `d2024.3.5` | Both | Not on Nexus (Artisto Patreon/Discord; Artisto's Nexus mods deleted) | `Artisto_-_Hulking_Horkers_-_Color_Variants__Shiny_Horkers_Mix (1).zip` |
| 6 | Attack MCO-DXP | `1.6.0.6` | Both | Skyrim Guild (url recorded in meta.ini) | `Attack+MCO-DXP+v1.6.0.6.zip` / https://www.skyrim-guild.com/mods/attack |
| 7 | Be Seated Skyrim VR Edition - Stool Patch | — | Both | Not on Nexus (custom/Discord patch for Nexus #16613) |  |
| 8 | Beyond Skyrim - Bruma High Poly NPC Patch | — | Both | Not on Nexus (custom/external patch) |  |
| 9 | Billyy's SLAL Animations 6.4 | `6.4.0.0` | Both | LoversLab (SLAL animation pack) | `1085039791_SLAL_Billyy_Animationsv6.4SE.7z` |
| 10 | CBBE 3BA - Werewolf FIX | — | Both | Not found on Nexus (external/Discord fix) |  |
| 11 | Cathedral - 3D Plants - Optimized for VR | `d2024.2.4` | Both | Not found on Nexus (VR texture optimization, likely Discord/Wabbajack) | `Cathedral_3D_Plats_-_Optimized_for_VR.7z` |
| 12 | Devious Devices Assets | `5.2.0.0` | Both | LoversLab (url recorded in meta.ini) | `Devious Devices [SE][AE][VR] 5.2.7z` / https://www.loverslab.com/files/file/5878-devious-devices-se/ |
| 13 | FileAccess Interface for Skyrim SE Scripts NG (FISSES) | `d2024.1.29` | Both | Disk has FISSES NG v1.4.2 (GitHub/external; Nexus #13956 only has 1.4.1-beta) | `FileAccess.Interface.for.Skyrim.SE.Scripts.NG-1.4.2.zip` |
| 14 | GrimRings SE | `d2024.1.6.0` | Both | Not on Nexus (external armor/jewelry mod) | `GrimRings SE.7z` |
| 15 | High Poly Head SE | `1.4.0.0` | Both | VectorPlexis (url recorded in meta.ini) | `High_Poly_Head_v1.4_(SE).zip` / https://vectorplexis.com/files/file/283-high-poly-head/?do=download |
| 16 | Leah Lilith Jewelry | `d2024.1.6.0` | Both | Not on Nexus (external jewelry mod) | `Leah Lilith Jewelry.7z` |
| 17 | Mass Match Maker SE | `d2023.3.10.0` | Both | LoversLab (SexLab addon) | `MassMatchMakerSE_SE_1.2.7z` |
| 18 | Modpocalypse NPCs (v4) SSE - Patch FOMOD | `"\n        1.2.3\n    "` | Both | Modpocalypse v4 (Patreon/Discord; v4 not hosted on Nexus) | `Modpocalypse NPCs (v4) SSE - FOMOD.7z` / \n |
| 19 | Modpocalypse NPCs - 3DNPC (V4) | `d2024.3.6` | Both | Modpocalypse v4 (Patreon/Discord; v4 not hosted on Nexus) | `Modpocalypse NPCs (v4) 3DNPC.7z` |
| 20 | Modpocalypse NPCs - All Vanilla NPCs (v4) | `d2024.3.5.0` | Both | Modpocalypse v4 (Patreon/Discord; v4 not hosted on Nexus) | `Modpocalypse NPCs (v4) SSE.7z` |
| 21 | Modpocalypse NPCs - Ressources V4 | `d2024.3.5.0` | Both | Modpocalypse v4 (Patreon/Discord; v4 not hosted on Nexus) | `Modpocalypse NPCs - Resources.7z` |
| 22 | Nibbles SLAL Animations | `5.5.0.0` | Both | LoversLab (url recorded in meta.ini) | `SLAL NibblesAnims 5.52SE.7z` / https://www.loverslab.com/files/file/2585-nibbles-animations/ |
| 23 | Oculus Open Composite - Meta Link Legacy Version | — | Disabled | GitLab/OpenComposite (external VR runtime) |  |
| 24 | Open Composite XR - ENB Support | `d2023.10.29.0` | Disabled | GitLab/OpenComposite (external VR runtime) | `Open Composite XR - VDXR and Airlink.zip` |
| 25 | Open Composite XR - VDXR and Meta Link | `d2023.10.29.0` | Disabled | GitLab/OpenComposite (external VR runtime) | `Open Composite XR - VDXR and Airlink.zip` |
| 26 | SC Horse Replacer | `d2023.12.26.0` | Both | Patreon (ShinglesCat's SC Horse Replacer, off-Nexus) | `SC_HorseReplacer.7z` |
| 27 | Schlongs of Skyrim - PapyrusUtil SexLab Tweaks | `d2024.2.22.0` | Both | LoversLab / Discord tweak | `SOS_-_Schlongs_of_Skyrim_with_PapyrusUtil__SexLab_Tweaks_20231226.7z` |
| 28 | Schlongs of Skyrim VR | `f1.07` | Both | LoversLab (url recorded in meta.ini) | `Schlongs_of_Skyrim_SE_VR - v1.0.7z` / https://www.loverslab.com/files/file/5355-schlongs-of-skyrim-se/ |
| 29 | SexLab Animation Loader | `d2023.3.10.0` | Both | LoversLab | `SLAL_SE.7z` |
| 30 | SexLab Eager NPCs - Voice Files | `d2024.2.26.0` | Both | LoversLab | `SexLab Eager NPCs 1.0.0 Voice Files.zip` |
| 31 | SexLab Eager NPCs ERev | `d2024.1.8.0` | Both | LoversLab | `SexLab EagerNPCSERev2.7z` |
| 32 | SexLab Framework SE | `0.0.0.0` | Both | LoversLab | `SexLabFrameworkSE_v163.7z` |
| 33 | SexLab VR Patch | `0.0.0.0` | Both | LoversLab / Discord (SexLab VR patch) | `SL VRpatch Beta8 38 - test.7z` |
| 34 | Sexlab Aroused NG | `0.2.2.0` | Both | LoversLab (url recorded in meta.ini) | `Sexlab Aroused NG v0.2.2.7z` / https://www.loverslab.com/files/file/27713-alpha-sexlab-aroused-ng/ |
| 35 | Sexlab Tools SE | `d2023.3.10.0` | Both | LoversLab | `Patched SE SL TOOLS Updated.zip` |
| 36 | Terrain Noise | — | Both | Not matched on Nexus (generic texture folder without meta.ini) |  |
| 37 | Tullius Eyes Pack v6.1 | `0.0.0.0` | Both | Tullius Channel / external Korean mod (fake modid=1 in meta.ini) | `Tullius Eyes Pack v6.1.7z` |
| 38 | UIExtensions for VR patch | — | Both | Not on Nexus (GitHub/Discord VR patch) |  |
| 39 | UILIB - ShowTextInput with VR support | `d2024.1.10` | Both | Not on Nexus (GitHub/Discord VR patch) | `UILIB_1_ShowTextInput_with_VR_support.7z` |

## 5. Local / Mad God's Overhaul Custom Patches, Outputs & Presets (48 folders)

Modlist-generated outputs (Synthesis, Bodyslide/Nemesis), MGO-authored fixes/configs, ENB/ReShade/VRPerfKit presets, and base game/SKSE files.

| # | Mod Folder | Disk Ver | Profiles | Notes |
|---:|---|---|---|---|
| 1 | Bathing Beauties or Beefcake Luxury Suite (BBLS) - Coldsun's Pantheon - 3BA - SFW Patch | — | Disabled | Local/MGO custom patch, generated output, ENB preset, or config |
| 2 | Bodyslide and Nemesis Output | — | Both | Local/MGO custom patch, generated output, ENB preset, or config |
| 3 | Brighter Template for Community Shaders (Chose One from the right panel ESP) | — | CS only | Local/MGO custom patch, generated output, ENB preset, or config |
| 4 | Divine Wardrobe - Integration - SPID Preset | — | Both | Local/MGO custom patch, generated output, ENB preset, or config |
| 5 | Dragonborn Speaks Naturally - Skyvoice Reloaded Integration | — | Both | Local/MGO custom patch, generated output, ENB preset, or config |
| 6 | ENB Light & Ember XD - Woodfire Patch | — | CS only | Local/MGO custom patch, generated output, ENB preset, or config |
| 7 | ENB Preset - NAT3 Cabbage - Bright | — | Disabled | Local/MGO custom patch, generated output, ENB preset, or config |
| 8 | ENB Preset - NAT3 HOSE - Bright | `d2024.1.31` | Disabled | Local/MGO custom patch, generated output, ENB preset, or config |
| 9 | ENB Preset - NAT3 HOSE - Dark | `d2024.1.31` | Disabled | Local/MGO custom patch, generated output, ENB preset, or config |
| 10 | ENB Preset - NAT3 HOSE - Normal | `d2024.1.31` | Disabled | Local/MGO custom patch, generated output, ENB preset, or config |
| 11 | ENB Preset - NAT3 Rudy - Dark | — | ENB only | Local/MGO custom patch, generated output, ENB preset, or config |
| 12 | ENB Preset - NAT3 Rudy - VR Fix | — | ENB only | Local/MGO custom patch, generated output, ENB preset, or config |
| 13 | ENB Preset - Rudy Cathedral ENB With VR Tweaks | — | Disabled | Local/MGO custom patch, generated output, ENB preset, or config |
| 14 | Enable ENB - DLL | — | ENB only | Local/MGO custom patch, generated output, ENB preset, or config |
| 15 | Essential Boot Files | — | Both | Local/MGO custom patch, generated output, ENB preset, or config |
| 16 | Faster HDT-SMP - Better SMP Physic - 90FPS Config (Heavy) | — | Disabled | Local/MGO custom patch, generated output, ENB preset, or config |
| 17 | Fur Shader 3BA Bodyslides | `d2023.12.8.0` | Both | Local/MGO custom patch, generated output, ENB preset, or config |
| 18 | Grass Density INI - High | — | Disabled | Local/MGO custom patch, generated output, ENB preset, or config |
| 19 | Grass Density INI - Low | — | Both | Local/MGO custom patch, generated output, ENB preset, or config |
| 20 | Grass Density INI - Medium | — | Disabled | Local/MGO custom patch, generated output, ENB preset, or config |
| 21 | Himbo Presets | — | Both | Local/MGO custom patch, generated output, ENB preset, or config |
| 22 | Irileth Replacer - Vera - Patch | — | Both | Local/MGO custom patch, generated output, ENB preset, or config |
| 23 | Jepster - Jars of Skyrim - Purple Mesh Fix | `d2024.2.12.0` | Both | Custom MGO/Jepster fix (meta.ini carries parent modid 84235 'TMD Jars of Skyrim') |
| 24 | Lux Orbis - Rock patch by Last Post | `d2024.1.17.0` | Both | Local/MGO custom patch, generated output, ENB preset, or config |
| 25 | MCM Settings - NSFW | — | Both | Local/MGO custom patch, generated output, ENB preset, or config |
| 26 | Maid Outfits - 3BA BodySlides | `d2023.12.8.0` | Both | Custom/external 3BA BodySlides (meta.ini carries parent modid 43472 'Maid Outfits - SSE CBBE BodySlide') |
| 27 | Maid Outfits - 3BA Bodyslides - Moyse Fix | — | Both | Local/MGO custom patch, generated output, ENB preset, or config |
| 28 | Mantella - Root Folder Configuration | — | ENB only | Local/MGO custom patch, generated output, ENB preset, or config |
| 29 | NAT.ENB III - VR Patch | — | ENB only | Local/MGO custom patch, generated output, ENB preset, or config |
| 30 | NoDelete - Wabbajack.Customizer | `d2024.1.25.0` | Both | Local/MGO custom patch, generated output, ENB preset, or config |
| 31 | Obody NG - Distribution Exception list & BD's Armor Obody NG Refit Masterlist | — | Both | Local/MGO custom patch, generated output, ENB preset, or config |
| 32 | QND Spid Mage Pack - SPID Preset | — | Both | Local/MGO custom patch, generated output, ENB preset, or config |
| 33 | SKSE Scripts | — | Both | Local/MGO custom patch, generated output, ENB preset, or config |
| 34 | Scenery ENB - Reduced Bloom Saturation - Border Fix | — | Disabled | Local/MGO custom patch, generated output, ENB preset, or config |
| 35 | Sentinel - 3BA Bodyslides by Moyse | `d2023.12.4.0` | Both | Local/MGO custom patch, generated output, ENB preset, or config |
| 36 | Skyrim AE - Resources | `0.0.0.0` | Both | Local/MGO custom patch, generated output, ENB preset, or config |
| 37 | Skyrim AE - Update.esm | `0.0.0.0` | Both | Local/MGO custom patch, generated output, ENB preset, or config |
| 38 | Synthesis Patch - NSFW CS | — | CS only | Local/MGO custom patch, generated output, ENB preset, or config |
| 39 | Synthesis Patch - NSFW ENB | — | ENB only | Local/MGO custom patch, generated output, ENB preset, or config |
| 40 | Synthesis Patch - SFW CS | — | Disabled | Local/MGO custom patch, generated output, ENB preset, or config |
| 41 | Synthesis Patch - SFW ENB | — | Disabled | Local/MGO custom patch, generated output, ENB preset, or config |
| 42 | VR Performance Kit - Enable - Always Enable with ENB | — | ENB only | Local/MGO custom patch, generated output, ENB preset, or config |
| 43 | VR Performance Kit Preset - CAS Sharpening Only | — | ENB only | Local/MGO custom patch, generated output, ENB preset, or config |
| 44 | VR Performance Kit Preset - FSR Balanced | — | Disabled | Local/MGO custom patch, generated output, ENB preset, or config |
| 45 | VR Performance Kit Preset - FSR Quality | — | Disabled | Local/MGO custom patch, generated output, ENB preset, or config |
| 46 | Witcher 3 Bodyslides 3BA By Moyse | `d2023.12.11.0` | Both | Local/MGO custom patch, generated output, ENB preset, or config |
| 47 | jepsters Community Shaders - User Config | `d2024.2.16` | CS only | Local/MGO custom patch, generated output, ENB preset, or config |
| 48 | jepsters Grass Cache Helper Config | `d2024.2.16.0` | CS only | Local/MGO custom patch, generated output, ENB preset, or config |
