# BiggerStacks + Sophisticated Core/Storage Patcher

A one-click Windows autorun script that patches `biggerstacks*.jar` (`transformers/sophisticated_core.xml`) so **Bigger Stacks** works properly with **Sophisticated Core / Sophisticated Storage / Sophisticated Backpacks** on Forge 1.20.1.

## Quick Download
- [fix_biggerstacks_sophisticated.bat (Windows)](https://github.com/Mightycgm/XerocMCMods/releases/download/biggerstacks-sophisticated-patcher-v1.0.0/fix_biggerstacks_sophisticated.bat)
- 📦 Release Page: [biggerstacks-sophisticated-patcher-v1.0.0](https://github.com/Mightycgm/XerocMCMods/releases/tag/biggerstacks-sophisticated-patcher-v1.0.0)

## Usage
1. Download `fix_biggerstacks_sophisticated.bat`.
2. Drop it into your modpack's **`mods/`** folder (or the modpack root folder).
3. Double-click to run it. It automatically creates a `.bak` backup and patches `transformers/sophisticated_core.xml` inside `biggerstacks*.jar`.
4. Launch Minecraft.

## What It Patches
- Adds SRG method `m_280092_` (`renderSlot`) to `StorageScreenBase` so stack counts render properly.
- Adds descriptor `(Lnet/minecraft/world/item/ItemStack;)Z` to `CookingLogic.canSmelt`.
- Adds `getInventorySlotLimit(IStorageWrapper, double)` to `StackUpgradeItem` so stack upgrades scale properly with Bigger Stacks.
