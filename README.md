# WoW Forever Tome Exporter (`/wft`)

Lightweight, 100% read-only Lua addon for **World of Warcraft: Forever (Build 1.60.1)**.

## What It Does
Type `/wft` in-game to copy a compact text string containing:
- Your character name, realm, class, and level
- Your current Fire Resistance (for Mount Hyjal / Onyxia prep)
- All 17 equipped gear slots (Item ID, Enchant ID, iLvl, quality, and item name)

Paste the exported string at **[wowforevertome.com/addon](https://wowforevertome.com/addon)** for an instant, login-free **Dec 9 Raid Readiness Audit**:
- Missing enchant scanner
- Fire Resistance threshold check
- Pre-Raid BiS gap highlights linked to the live **[1.60.1 Static DB](https://db.wowforevertome.com/)**
- 1-click Discord raid-officer report export

## Installation
1. Unzip `WoWForeverTome_Export-v1.0.0.zip` into your `World of Warcraft/_forever_/Interface/AddOns/` folder so the path is:
   `Interface/AddOns/WoWForeverTome_Export/WoWForeverTome_Export.toc`
2. Restart WoW or type `/reload`.
3. Type `/wft` in chat, press `Ctrl+C`, and paste at `https://wowforevertome.com/addon`.

## Privacy & Safety
- **Zero saved variables, zero network calls, zero automation.**
- 95 lines of plain-text Lua — inspect `WoWForeverTome_Export.lua` directly.
- License: MIT
