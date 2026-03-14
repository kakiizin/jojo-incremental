# JoJo's Bizarre Incremental - Roblox Game

A complete JoJo's Bizarre Adventure themed incremental/clicker game for Roblox with all Stands, combat system, quests, and deep progression mechanics.

## Features

### Stands (40+ Stands from all Parts)
- **Part 1-2**: Hamon, Ultimate Hamon
- **Part 3**: Star Platinum, The World, Magician's Red, Hierophant Green, Silver Chariot, Hermit Purple, The Fool, Cream
- **Part 4**: Crazy Diamond, Killer Queen, Heaven's Door, Echoes (ACT 1-3), The Hand, Red Hot Chili Pepper
- **Part 5**: Gold Experience, Sticky Fingers, King Crimson, Purple Haze, Aerosmith, Sex Pistols, Moody Blues
- **Part 6**: Stone Free, Weather Report, Made in Heaven, Whitesnake, C-Moon, Kiss
- **Part 7**: Tusk (ACT 1-4), D4C, D4C: Love Train, Ball Breaker, Scary Monsters
- **Part 8**: Soft & Wet, Soft & Wet: Go Beyond, Wonder of U, Speed King

### Rarity System (7 Tiers)
| Rarity | Chance | Examples |
|--------|--------|---------|
| Common | 50% | Hamon, Echoes ACT 1, Za Warudo |
| Uncommon | 25% | Hermit Purple, Tusk ACT 1, Aerosmith |
| Rare | 13% | Magician's Red, Silver Chariot, The Hand |
| Epic | 7% | Crazy Diamond, Heaven's Door, Stone Free |
| Legendary | 3.5% | Star Platinum, The World, Killer Queen |
| Mythical | 1.2% | King Crimson, D4C, Wonder of U |
| Heaven | 0.3% | Star Platinum: The World, Gold Experience Requiem, Made in Heaven, Tusk ACT 4, The World Over Heaven |

### Stand Evolution System
- Star Platinum → Star Platinum: The World
- The World → The World Over Heaven
- Gold Experience → Gold Experience Requiem
- Silver Chariot → Silver Chariot Requiem
- Killer Queen → Killer Queen: Bites The Dust
- Whitesnake → C-Moon → Made in Heaven
- Tusk ACT 1 → ACT 2 → ACT 3 → ACT 4
- D4C → D4C: Love Train
- Soft & Wet → Soft & Wet: Go Beyond
- And more!

### Stats System
- **Power** - Increases damage output
- **Speed** - Increases attack speed and dodge chance
- **Durability** - Increases HP and defense
- **Range** - Increases ability range
- **Precision** - Increases critical hit chance
- **Potential** - Increases leveling speed

### Incremental Mechanics
- Click to earn Stand Power
- Auto-clickers and auto-generators
- Click multipliers and power upgrades
- 10 different upgrade categories
- Rebirth system (reset for permanent bonuses)
- Requiem Prestige system (meta-progression)

### Combat System
- 40+ enemies from all JoJo Parts
- Normal enemies, Elites, Mini-Bosses, and Bosses
- Stand abilities with cooldowns
- Critical hits, dodging, and damage reduction
- Enemy scaling and area progression
- 10 different areas from Morioh to Over Heaven Dimension

### Quest System
- Main story quests following JoJo Parts 1-8
- Daily quests with rewards
- Quest types: Click, Kill, Earn, Level Up, Pull, and more

### Progression
- Player levels up to 1000
- Stand levels up to 100
- Offline progression (earn while away)
- Daily login rewards (7-day streak)
- Titles and milestones

## How to Install in Roblox Studio

### Method 1: Automatic Loader (Recommended)
1. Open Roblox Studio and create a new Baseplate
2. Go to **Game Settings > Security** and enable **"Allow HTTP Requests"**
3. Open the **Command Bar** (View > Command Bar)
4. Copy the entire contents of `LoaderScript.lua` from this repo
5. Paste it into the Command Bar and press **Enter**
6. The script will download and set up everything automatically!
7. Press **Play** to test the game

### Method 2: Manual Setup
1. Open Roblox Studio and create a new Baseplate
2. Run `ManualSetup.lua` in the Command Bar to create the folder structure
3. Copy each `.lua` file from the `src/` folder into the matching script:

```
src/ReplicatedStorage/Modules/    → ReplicatedStorage > Modules (ModuleScripts)
src/ServerScriptService/          → ServerScriptService (MainServer = Script, others = ModuleScripts)
src/StarterPlayerScripts/         → StarterPlayer > StarterPlayerScripts (LocalScript)
src/StarterGui/                   → StarterGui (LocalScript)
```

### Method 3: Copy Files Directly
1. Create the folder structure in Roblox Studio manually
2. Create each script with the correct type (Script, LocalScript, or ModuleScript)
3. Copy-paste the code from each file in the `src/` directory

## File Structure

```
jojo-incremental/
├── README.md
├── LoaderScript.lua              -- Auto-installer (paste in Command Bar)
├── ManualSetup.lua               -- Creates empty structure
└── src/
    ├── ReplicatedStorage/
    │   └── Modules/
    │       ├── StandData.lua     -- All 40+ Stands with stats & abilities
    │       ├── GameConfig.lua    -- Game balance & configuration
    │       ├── EnemyData.lua     -- All enemies & bosses
    │       ├── QuestData.lua     -- Quest templates & story quests
    │       └── ItemData.lua      -- Items, arrows, consumables
    ├── ServerScriptService/
    │   ├── MainServer.lua        -- Main server script (handles all remotes)
    │   ├── DataManager.lua       -- Player data saving/loading
    │   ├── StandManager.lua      -- Stand gacha, evolution, stats
    │   ├── CombatManager.lua     -- Combat logic & damage calculation
    │   ├── QuestManager.lua      -- Quest tracking & rewards
    │   └── ShopManager.lua       -- Upgrades, stats, rebirth, prestige
    ├── StarterPlayerScripts/
    │   └── MainClient.lua        -- Client-side input & UI logic
    └── StarterGui/
        └── GuiBuilder.lua        -- Builds the entire GUI programmatically
```

## Controls
- **Click / Space** - Earn Stand Power
- **F** - Start combat
- **1-4** - Use Stand abilities in combat
- **Bottom nav bar** - Switch between Shop, Stands, Combat, Quests, Stats, Arrow panels

## Game Flow
1. Start clicking to earn Stand Power
2. Use the Shop to buy upgrades (Click Power, Auto Click, etc.)
3. Use Stand Arrows to discover new Stands
4. Equip your best Stand and enter Combat
5. Defeat enemies to earn EXP, level up, and unlock new areas
6. Complete Story Quests to progress through JoJo Parts 1-8
7. Evolve your Stands to their ultimate forms
8. Rebirth for permanent bonuses
9. Prestige (Requiem) for even greater power
10. Defeat the final boss: Requiem of All Stands!

## Credits
- Based on JoJo's Bizarre Adventure by Hirohiko Araki
- Game created for Roblox
