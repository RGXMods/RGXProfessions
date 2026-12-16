<div align="center">

<img src="Media/RGXLogo.png" alt="RGX Professions logo" width="144">

# <span style="color:#8B1538">R</span><span style="color:#8B1538">G</span><span style="color:#8B1538">X</span> <span style="color:#3598db">|</span> <span style="color:#ED6B85">Professions</span>

### <span style="color:#e67e23">The profession leveling guide for WoW Forever</span>

[![Release](https://img.shields.io/github/v/release/RGXMods/RGXProfessions?style=for-the-badge&logo=github&color=8B1538)](https://github.com/RGXMods/RGXProfessions/releases)
[![WoW Forever](https://img.shields.io/badge/WoW-Forever-58be81?style=for-the-badge&logo=worldofwarcraft&logoColor=white)](https://worldofwarcraft.blizzard.com/)
[![License](https://img.shields.io/github/license/RGXMods/RGXProfessions?style=for-the-badge&color=2dc26b)](LICENSE)

[![CurseForge](https://img.shields.io/badge/CurseForge-Download-f16436?style=flat-square&logo=curseforge&logoColor=white)](https://www.curseforge.com/wow/addons/rgx-profession-leveling-guide)
[![Discord](https://img.shields.io/badge/Discord-RealmGX-5865f2?style=flat-square&logo=discord&logoColor=white)](https://discord.gg/N7kdKAHVVF)

**[Features](#features) | [Installation](#installation) | [Commands](#commands) | [Compatibility](#compatibility) | [Support](#support)**

</div>

---

## <span style="color:#8B1538">What Is RGX | Professions?</span>

Open the book, pick a profession, and see exactly what to craft or gather
next: how many, what it takes, and where to get it. Every route is built for
the current Forever data set, with live material counts pulled from your bags
and bank.

## <span style="color:#8B1538">Features</span>

| | Feature | What it provides |
|---|---|---|
| | **The book** | One window with a tile per profession, live skill, and a progress bar |
| | **Next Up** | The current step with remaining crafts, the one-line instruction, and skill-up range |
| | **Materials with live counts** | Every reagent against what you have, plus a total to the cap |
| | **Materials to Max** | A resizable overlay with a tab per rank, totals bar, and Have/Need list |
| | **Where to get it** | Nearest trainer or vendor for your faction, with a map waypoint |
| | **Step list and tooltips** | Every step with its skill range, recipe tooltip, and required materials |
| | **Live trade-window guide** | The step-by-step guide appears beside an open profession window |
| | **Settings and minimap** | Auto-open options, recipe selection, and a movable minimap button |
| | **Twelve client locales** | Native text for every supported WoW language, with English fallback |

> Fishing, Herbalism, Mining, and Skinning use gathering brackets with
> Alliance and Horde zones instead of craft counts.

## <span style="color:#8B1538">Commands</span>

```text
/prof                              # Open or close the book
/prof book                         # Open the book
/prof show                         # Open the trade-window guide or the profession menu
/prof show <profession>            # Open a profession's guide (partial names work)
/prof preview <profession> <skill> # Preview steps at a skill level
/prof tips <profession>            # Print Forever changes, tips, and kit
/prof settings                     # Open the settings window
/prof icon on | off                # Show or hide the minimap button
```

## <span style="color:#8B1538">Compatibility and Requirements</span>

- **WoW Forever** — `16001`
- [RGX-Framework](https://github.com/RGXMods/RGX-Framework) 2.20.0 or later is required.
- This build ships the Forever data set only; Classic, Cataclysm, and Mists are not packaged.

RGX | Professions draws nothing itself: windows, cards, headers, and buttons
come from the framework's Material Round style in this addon's own colours,
and no other addon's theme is touched.

## <span style="color:#8B1538">Installation</span>

1. Install [RGX-Framework](https://github.com/RGXMods/RGX-Framework) **2.20.0 or later**.
2. Install RGX | Professions from [CurseForge](https://www.curseforge.com/wow/addons/rgx-profession-leveling-guide), [Wago Addons](https://addons.wago.io/addons/rgx-professions), [GitHub Releases](https://github.com/RGXMods/RGXProfessions/releases), or copy the `RGXProfessions` folder into `Interface/AddOns`.
3. Restart the client or `/reload`, then enable both addons.
4. Type `/prof` to open the book.

## <span style="color:#8B1538">Configuration</span>

The gear in the book's header opens the settings window: toggle the minimap
icon, open the guide with a profession window, and select recipes when you
click them.

- **Materials to Max** resizes by dragging the corner, scales with Ctrl+scroll, and stays open on Escape when locked.
- **Minimap button:** left-click opens the book, drag moves it, right-click opens settings, Ctrl+right-click hides it.

## <span style="color:#8B1538">Troubleshooting</span>

- **Counts look wrong** — the totals read your bags and bank; open the bank once so the addon can cache it.
- **No route for a profession** — the Forever data set covers all twelve professions; recheck that the selected profession matches the open window.
- **Waypoint did not appear** — trainers and vendors are faction-specific; the route only pins the one available to your character.
- **Layout looks off** — update RGX-Framework; the interface style comes from the framework version.

## <span style="color:#8B1538">Support</span>

- **Discord:** [RealmGX](https://discord.gg/N7kdKAHVVF)
- **Issues and source:** [GitHub](https://github.com/RGXMods/RGXProfessions)
- **Development:** [GitLab](https://gitlab.dicematrix.cloud/rgxmods/warcraft/RGXProfessions)

## <span style="color:#8B1538">License</span>

See [`LICENSE`](LICENSE).

---

<div align="center">

**Part of the [RealmGX](https://realmgx.com) community project.**

</div>
