# WoW Forever Tome Exporter (`/wft` v1.2.0)

Lightweight, 100% read-only Lua addon for **World of Warcraft: Forever (Build 1.60.1)**.

- **CurseForge (1-Click Install)**: https://www.curseforge.com/wow/addons/wow-forever-tome-exporter
- **Wago Addons**: https://addons.wago.io/addons/wow-forever-tome-exporter
- **Live 40-Man Officer Roster Demo (Zero Install)**: https://wowforevertome.com/addon?demo=roster

## What It Does
Type `/wft` in-game to copy a compact 1-line text string containing:
- Your character name, realm, class, and level
- Your current Fire Resistance (`FR`) + Onyxia attunement checks (`Drakefire Amulet` & `Onyxia Scale Cloak`)
- **Core Combat Stats (v1.2)**: Max HP (updated for Dec 1 `15 HP/Stamina`), Armor, Attack Power (Melee/Ranged), Physical Crit & Hit, Spell Power, Healing Power, Spell Crit, and Defense
- All 17 equipped gear slots (Item ID, Enchant ID, iLvl, quality, and item name)

Paste the exported string at **[wowforevertome.com/addon](https://wowforevertome.com/addon)** for an instant, login-free **Dec 9 Raid Readiness Audit**:
- **17-Slot Armory Paperdoll**: Role combat stat benchmarks (Tank / Healer / Melee / Caster) + S–D grade + 1200×630 Solo PNG Scorecard
- **Officer Missing Checklist (10 / 20 / 40-Man Batch Audit)**: 4 clickable filters flagging missing Drakefire Amulet, Onyxia Scale Cloak, Role Fire Resistance targets, and unenchanted slots + **1-Click Copy Missing Callout** for Discord + **Guild PNG Leaderboard**
- **Interactive Slot Upgrade Comparator**: Compare any weak/missing slot against 1.60.1 dungeon & crafted BiS

## Companion 1.60.1 Dec 9 Command Suite (100% Free, Zero Login)
All tools below are compiled directly from live `1.60.1.71139` client DB2 tables:
- **Dec 9 Raid Cheat Sheets & `/rw` Macros** (Onyxia 40p, Barrow Deeps 10p, Hyjal 20p): https://db.wowforevertome.com/raids/
- **Live 1.60.1 AH Crafting Profit Terminal** (685 recipes, Auctionator/TSM paste import): https://db.wowforevertome.com/profit/
- **1.60.1 Enchanting & Craftable Relics Cost Board** (126 enchants + 10 relics): https://db.wowforevertome.com/enchants/
- **1.60.1 Professions 1–340 & Live Kit Costs**: https://db.wowforevertome.com/professions/
- **4 New Zones, 9 Dungeons & 3 Raids (1-Click TomTom `/way`)**: https://db.wowforevertome.com/zones/
- **Level 60 Talent & 16-Point Legacy Calculator**: https://wowforevertome.com/talent-calculator

## Installation
1. Install in 1 click via **[CurseForge](https://www.curseforge.com/wow/addons/wow-forever-tome-exporter)** or **[Wago Addons](https://addons.wago.io/addons/wow-forever-tome-exporter)**, OR unzip `WoWForeverTome_Export-v1.2.0.zip` into `World of Warcraft/_forever_/Interface/AddOns/WoWForeverTome_Export/`.
2. Restart WoW or type `/reload`.
3. Type `/wft` in chat, press `Ctrl+C`, and paste at `https://wowforevertome.com/addon`.

## Privacy & Safety
- **Zero saved variables, zero network calls, zero automation.**
- Plain-text Lua — inspect `WoWForeverTome_Export.lua` directly.
- License: MIT
