# Xeroc's Minecraft Mods

A collection of lightweight, **client-side** quality-of-life mods and utilities for **Minecraft 1.20.1** and **1.21.1** across **Forge**, **Fabric**, and **NeoForge**.

---

## 1. Mob Highlight (`mobhighlight`)

### What is it?
**Mob Highlight** is a lightweight client-side utility mod that lets you highlight nearby mobs, bosses, players, or custom-named entities with a glowing outline through walls—without needing any server-side installation. It comes with a clean in-game GUI so you can search and pick exact mobs from any modpack on the fly.

### Key Features
- **One-Key Toggle (`H`)** — Instantly turn entity glowing highlights on or off anytime.
- **In-Game Whitelist & Config GUI (`Y`)** — Browse every registered entity across vanilla and all installed mods, search by name or mod ID, and click to toggle them in your whitelist.
- **Wildcard & Exact Filtering** — Supports exact IDs (e.g. `minecraft:creeper`, `cataclysm:ignis`) as well as mod-wide wildcards (e.g. `alexscaves:*`).
- **Look-at Quick Add** — Easily target/filter specific mobs, custom-named entities, or other players.
- **Adjustable Detection Range** — Customize the scan radius from `1` to `256` blocks.
- **Multi-Language Support** — Includes English (`en_us`) and Thai (`th_th`) translations.

### Requirements
- **Minecraft:** `1.20.1` or `1.21.1`
- **Mod Loader:** `Forge`, `Fabric`, or `NeoForge`
- **Side:** Client-side only (works on both singleplayer and multiplayer servers without server installation)
- **Dependencies:**
  - **Forge / NeoForge:** None
  - **Fabric:** [Fabric API](https://modrinth.com/mod/fabric-api) (matching your Minecraft version)

### Quick download links:

| Forge | Fabric | NeoForge |
| :--- | :--- | :--- |
| [1.20.1 Forge](https://github.com/Mightycgm/XerocMCMods/releases/download/mob-highlight-1.20.1/mobhighlight-1.20.1-forge-1.1.0.jar) | [1.20.1 Fabric](https://github.com/Mightycgm/XerocMCMods/releases/download/mob-highlight-1.20.1/mobhighlight-1.20.1-fabric-1.1.0.jar) | [1.20.1 NeoForge](https://github.com/Mightycgm/XerocMCMods/releases/download/mob-highlight-1.20.1/mobhighlight-1.20.1-neoforge-1.1.0.jar) |
| [1.21.1 Forge](https://github.com/Mightycgm/XerocMCMods/releases/download/mob-highlight-1.21.1/mobhighlight-1.21.1-forge-1.1.0.jar) | [1.21.1 Fabric](https://github.com/Mightycgm/XerocMCMods/releases/download/mob-highlight-1.21.1/mobhighlight-1.21.1-fabric-1.1.0.jar) | [1.21.1 NeoForge](https://github.com/Mightycgm/XerocMCMods/releases/download/mob-highlight-1.21.1/mobhighlight-1.21.1-neoforge-1.1.0.jar) |

📁 Source & Details: [`mob-highlight/`](./mob-highlight) · 📦 Releases: [1.20.1](https://github.com/Mightycgm/XerocMCMods/releases/tag/mob-highlight-1.20.1) · [1.21.1](https://github.com/Mightycgm/XerocMCMods/releases/tag/mob-highlight-1.21.1)

---

## 2. Baritone Mine GUI (`baritoneminegui`)

### What is it?
**Baritone Mine GUI** is a client-side graphical interface for **Baritone's** `#mine` command. Instead of typing long modded block IDs in chat every time, you can visually browse, search, multi-select blocks (with icons), and start or stop mining with a single click.

### Key Features
- **Visual Block Browser** — Displays block icons, localized names, and full registry IDs (`modid:block_name`) for every vanilla and modded block in your pack.
- **Fast Search & Filtering** — Search by block name or mod ID (e.g., `diamond`, `ancient_debris`, `terramity`).
- **Multi-Select & Tabs** — Switch between **All Blocks** and **Selected** tabs to manage your mining list cleanly.
- **Add Targeted Block** — One-click button to add the exact block you are currently looking at in-game.
- **Persistent Selection** — Automatically saves your selected block list to `config/baritoneminegui_selected.txt`.
- **One-Click Start / Stop** — Start mining all selected blocks or cancel Baritone's current mining/pathing task directly from the GUI (`-` / `MINUS` by default).

### Requirements
- **Minecraft:** `1.20.1` or `1.21.1`
- **Mod Loader:** `Forge`, `Fabric`, or `NeoForge`
- **Side:** Client-side only
- **Dependencies:**
  - **Required:** [Baritone](https://github.com/cabaletta/baritone/releases) installed for your matching Minecraft version and mod loader
  - **Fabric only:** [Fabric API](https://modrinth.com/mod/fabric-api) (matching your Minecraft version)

### Quick download links:

| Forge | Fabric | NeoForge |
| :--- | :--- | :--- |
| [1.20.1 Forge](https://github.com/Mightycgm/XerocMCMods/releases/download/baritone-mine-gui-1.20.1/baritoneminegui-1.20.1-forge-1.0.0.jar) | [1.20.1 Fabric](https://github.com/Mightycgm/XerocMCMods/releases/download/baritone-mine-gui-1.20.1/baritoneminegui-1.20.1-fabric-1.0.0.jar) | [1.20.1 NeoForge](https://github.com/Mightycgm/XerocMCMods/releases/download/baritone-mine-gui-1.20.1/baritoneminegui-1.20.1-neoforge-1.0.0.jar) |
| [1.21.1 Forge](https://github.com/Mightycgm/XerocMCMods/releases/download/baritone-mine-gui-1.21.1/baritoneminegui-1.21.1-forge-1.0.0.jar) | [1.21.1 Fabric](https://github.com/Mightycgm/XerocMCMods/releases/download/baritone-mine-gui-1.21.1/baritoneminegui-1.21.1-fabric-1.0.0.jar) | [1.21.1 NeoForge](https://github.com/Mightycgm/XerocMCMods/releases/download/baritone-mine-gui-1.21.1/baritoneminegui-1.21.1-neoforge-1.0.0.jar) |

📁 Source & Details: [`baritone-mine-gui/`](./baritone-mine-gui) · 📦 Releases: [1.20.1](https://github.com/Mightycgm/XerocMCMods/releases/tag/baritone-mine-gui-1.20.1) · [1.21.1](https://github.com/Mightycgm/XerocMCMods/releases/tag/baritone-mine-gui-1.21.1)

---

## 3. Universal Enchants Unlocker (`tools/universal-enchants-unlocker`)

### What is it?
A one-click autorun utility for the **Universal Enchants** mod. When playing a new modpack with Universal Enchants, simply drop this script into `config/universalenchants/` and run it—it automatically clears `"incompatible": []` in every enchantment `.json` file across all mods so incompatible enchantments can be combined freely.

### Requirements
- **Mod:** [Universal Enchants](https://modrinth.com/mod/universal-enchants) (run the game once so `config/universalenchants/` is generated)
- **Runtime:**
  - `unlock_all_enchants.bat` — Windows 10/11 (uses built-in PowerShell; no Python required)
  - `unlock_all_enchants.py` — Python 3 (Windows / macOS / Linux)

- **Quick Download:** [unlock_all_enchants.bat (Windows)](https://github.com/Mightycgm/XerocMCMods/releases/download/universal-enchants-unlocker-v1.0.0/unlock_all_enchants.bat) · [unlock_all_enchants.py (Python)](https://github.com/Mightycgm/XerocMCMods/releases/download/universal-enchants-unlocker-v1.0.0/unlock_all_enchants.py)
- 📁 Guide: [`tools/universal-enchants-unlocker/`](./tools/universal-enchants-unlocker) · 📦 Release: [v1.0.0](https://github.com/Mightycgm/XerocMCMods/releases/tag/universal-enchants-unlocker-v1.0.0)

---

## 4. BiggerStacks + Sophisticated Patcher (`tools/biggerstacks-sophisticated-patcher`)

### What is it?
A one-click autorun patcher for **Forge 1.20.1** modpacks using both **Bigger Stacks** and **Sophisticated Core / Storage / Backpacks**. Drop it into `mods/` (or the modpack root) and double-click to patch `transformers/sophisticated_core.xml` inside `biggerstacks*.jar` automatically (adds `m_280092_`, `CookingLogic.canSmelt`, and `StackUpgradeItem.getInventorySlotLimit(IStorageWrapper, double)`).

### Requirements
- **Minecraft:** `1.20.1` (`Forge`) with `biggerstacks*.jar` and `sophisticatedcore`
- **Runtime:** Windows 10/11 (uses built-in PowerShell; no Python required)

- **Quick Download:** [fix_biggerstacks_sophisticated.bat (Windows)](https://github.com/Mightycgm/XerocMCMods/releases/download/biggerstacks-sophisticated-patcher-v1.0.0/fix_biggerstacks_sophisticated.bat)
- 📁 Guide: [`tools/biggerstacks-sophisticated-patcher/`](./tools/biggerstacks-sophisticated-patcher) · 📦 Release: [v1.0.0](https://github.com/Mightycgm/XerocMCMods/releases/tag/biggerstacks-sophisticated-patcher-v1.0.0)

---

## Building from Source

Each mod target has its own standalone Gradle project under `<mod>/<mc_version>/<loader>/`:
- **Minecraft 1.20.1** (Java 17): `gradle build`
- **Minecraft 1.21.1** (Java 21): `gradle build`
