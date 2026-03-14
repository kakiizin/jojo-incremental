--[[
    StandData.lua
    Complete Stand database for JoJo Incremental
    All Stands from Parts 1-8 with stats, abilities, and rarity
    
    Rarity Tiers:
    1 = Common (50%)
    2 = Uncommon (25%)
    3 = Rare (13%)
    4 = Epic (7%)
    5 = Legendary (3.5%)
    6 = Mythical (1.2%)
    7 = Heaven/Requiem (0.3%)
]]

local StandData = {}

-- Stand stat template: {Power, Speed, Durability, Range, Precision, Potential}
-- Stats range from 1-100 base, scaling with level

StandData.Stands = {
    ---============================================
    --- PART 1 & 2 - HAMON / PHANTOM BLOOD & BATTLE TENDENCY
    ---============================================
    ["Hamon"] = {
        Name = "Hamon",
        Part = 1,
        Rarity = 1, -- Common
        Description = "The ancient Ripple energy technique used by the Joestar lineage.",
        BaseStats = {Power = 15, Speed = 12, Durability = 10, Range = 5, Precision = 10, Potential = 20},
        Abilities = {
            {Name = "Sunlight Yellow Overdrive", Damage = 25, Cooldown = 3, Type = "Melee"},
            {Name = "Sendo Hamon Overdrive", Damage = 40, Cooldown = 6, Type = "Melee"},
            {Name = "Zoom Punch", Damage = 15, Cooldown = 2, Type = "Ranged"},
        },
        PassiveBonus = {HealthRegen = 2, ClickMultiplier = 1.2},
        Color = Color3.fromRGB(255, 215, 0),
        Evolution = "Ultimate Hamon",
    },
    ["Ultimate Hamon"] = {
        Name = "Ultimate Hamon",
        Part = 2,
        Rarity = 3, -- Rare
        Description = "Perfected Hamon mastery, as used by Caesar and Joseph.",
        BaseStats = {Power = 35, Speed = 30, Durability = 25, Range = 15, Precision = 25, Potential = 40},
        Abilities = {
            {Name = "Caesar's Bubble Launcher", Damage = 50, Cooldown = 4, Type = "Ranged"},
            {Name = "Hamon Bubble Cutter", Damage = 65, Cooldown = 6, Type = "Ranged"},
            {Name = "Overdrive Barrage", Damage = 80, Cooldown = 8, Type = "Melee"},
            {Name = "Rebuff Overdrive", Damage = 30, Cooldown = 3, Type = "Defense"},
        },
        PassiveBonus = {HealthRegen = 5, ClickMultiplier = 1.8, DamageReduction = 0.1},
        Color = Color3.fromRGB(255, 235, 59),
        Evolution = nil,
    },

    ---============================================
    --- PART 3 - STARDUST CRUSADERS
    ---============================================
    ["Star Platinum"] = {
        Name = "Star Platinum",
        Part = 3,
        Rarity = 5, -- Legendary
        Description = "Jotaro Kujo's Stand. Incredible power, speed, and precision.",
        BaseStats = {Power = 85, Speed = 90, Durability = 80, Range = 15, Precision = 95, Potential = 70},
        Abilities = {
            {Name = "ORA ORA ORA!", Damage = 120, Cooldown = 5, Type = "Melee"},
            {Name = "Star Finger", Damage = 60, Cooldown = 3, Type = "Ranged"},
            {Name = "Time Stop (2s)", Damage = 200, Cooldown = 30, Type = "Ultimate"},
            {Name = "Precision Strike", Damage = 80, Cooldown = 4, Type = "Melee"},
        },
        PassiveBonus = {ClickMultiplier = 3.0, CritChance = 0.15, CritDamage = 2.5},
        Color = Color3.fromRGB(128, 0, 255),
        Evolution = "Star Platinum: The World",
    },
    ["Star Platinum: The World"] = {
        Name = "Star Platinum: The World",
        Part = 3,
        Rarity = 7, -- Heaven
        Description = "Star Platinum awakened with The World's time-stop ability.",
        BaseStats = {Power = 95, Speed = 95, Durability = 90, Range = 20, Precision = 100, Potential = 90},
        Abilities = {
            {Name = "ORA ORA ORA!", Damage = 180, Cooldown = 4, Type = "Melee"},
            {Name = "Star Finger", Damage = 90, Cooldown = 3, Type = "Ranged"},
            {Name = "Time Stop (5s)", Damage = 400, Cooldown = 25, Type = "Ultimate"},
            {Name = "Star Breaker", Damage = 150, Cooldown = 6, Type = "Melee"},
        },
        PassiveBonus = {ClickMultiplier = 5.0, CritChance = 0.25, CritDamage = 3.0, AutoClickSpeed = 2},
        Color = Color3.fromRGB(180, 0, 255),
        Evolution = nil,
    },
    ["The World"] = {
        Name = "The World",
        Part = 3,
        Rarity = 5, -- Legendary
        Description = "DIO's Stand. Ability to stop time.",
        BaseStats = {Power = 90, Speed = 85, Durability = 85, Range = 15, Precision = 80, Potential = 75},
        Abilities = {
            {Name = "MUDA MUDA MUDA!", Damage = 115, Cooldown = 5, Type = "Melee"},
            {Name = "Knife Barrage", Damage = 70, Cooldown = 4, Type = "Ranged"},
            {Name = "Time Stop (3s)", Damage = 250, Cooldown = 28, Type = "Ultimate"},
            {Name = "Road Roller DA!", Damage = 300, Cooldown = 35, Type = "Ultimate"},
        },
        PassiveBonus = {ClickMultiplier = 3.0, CritChance = 0.12, VampireHeal = 0.05},
        Color = Color3.fromRGB(255, 215, 0),
        Evolution = "The World Over Heaven",
    },
    ["The World Over Heaven"] = {
        Name = "The World Over Heaven",
        Part = 3,
        Rarity = 7, -- Heaven
        Description = "DIO's Stand ascended to Heaven. Reality overwrite ability.",
        BaseStats = {Power = 100, Speed = 100, Durability = 100, Range = 100, Precision = 100, Potential = 100},
        Abilities = {
            {Name = "Reality Overwrite Barrage", Damage = 500, Cooldown = 5, Type = "Melee"},
            {Name = "Heaven's Knives", Damage = 200, Cooldown = 3, Type = "Ranged"},
            {Name = "Infinite Time Stop", Damage = 800, Cooldown = 40, Type = "Ultimate"},
            {Name = "Reality Overwrite", Damage = 1000, Cooldown = 60, Type = "Ultimate"},
        },
        PassiveBonus = {ClickMultiplier = 10.0, CritChance = 0.3, CritDamage = 5.0, AutoClickSpeed = 5, DamageReduction = 0.3},
        Color = Color3.fromRGB(255, 255, 255),
        Evolution = nil,
    },
    ["Magician's Red"] = {
        Name = "Magician's Red",
        Part = 3,
        Rarity = 3, -- Rare
        Description = "Avdol's fire-controlling Stand.",
        BaseStats = {Power = 55, Speed = 45, Durability = 50, Range = 40, Precision = 45, Potential = 45},
        Abilities = {
            {Name = "Crossfire Hurricane", Damage = 70, Cooldown = 5, Type = "Ranged"},
            {Name = "Crossfire Hurricane Special", Damage = 100, Cooldown = 8, Type = "Ranged"},
            {Name = "Red Bind", Damage = 40, Cooldown = 4, Type = "Utility"},
        },
        PassiveBonus = {ClickMultiplier = 1.8, BurnDamage = 5},
        Color = Color3.fromRGB(255, 69, 0),
        Evolution = nil,
    },
    ["Hierophant Green"] = {
        Name = "Hierophant Green",
        Part = 3,
        Rarity = 3, -- Rare
        Description = "Kakyoin's long-range Stand with emerald attacks.",
        BaseStats = {Power = 40, Speed = 45, Durability = 40, Range = 75, Precision = 55, Potential = 50},
        Abilities = {
            {Name = "Emerald Splash", Damage = 65, Cooldown = 4, Type = "Ranged"},
            {Name = "20m Emerald Splash", Damage = 120, Cooldown = 10, Type = "Ultimate"},
            {Name = "Tentacle Bind", Damage = 30, Cooldown = 3, Type = "Utility"},
        },
        PassiveBonus = {ClickMultiplier = 1.7, RangeBonus = 20},
        Color = Color3.fromRGB(0, 200, 83),
        Evolution = nil,
    },
    ["Silver Chariot"] = {
        Name = "Silver Chariot",
        Part = 3,
        Rarity = 3, -- Rare
        Description = "Polnareff's swift swordsman Stand.",
        BaseStats = {Power = 50, Speed = 70, Durability = 45, Range = 15, Precision = 65, Potential = 55},
        Abilities = {
            {Name = "Rapid Thrust", Damage = 55, Cooldown = 2, Type = "Melee"},
            {Name = "Armor Off", Damage = 90, Cooldown = 8, Type = "Melee"},
            {Name = "Chariot Barrage", Damage = 75, Cooldown = 5, Type = "Melee"},
        },
        PassiveBonus = {ClickMultiplier = 1.9, AttackSpeed = 1.5},
        Color = Color3.fromRGB(192, 192, 192),
        Evolution = "Silver Chariot Requiem",
    },
    ["Silver Chariot Requiem"] = {
        Name = "Silver Chariot Requiem",
        Part = 5,
        Rarity = 6, -- Mythical
        Description = "Silver Chariot pierced by the Requiem Arrow. Controls souls.",
        BaseStats = {Power = 30, Speed = 20, Durability = 90, Range = 100, Precision = 10, Potential = 100},
        Abilities = {
            {Name = "Soul Manipulation", Damage = 150, Cooldown = 10, Type = "Ultimate"},
            {Name = "Sleep Aura", Damage = 0, Cooldown = 15, Type = "Utility"},
            {Name = "Shadow Strike", Damage = 80, Cooldown = 5, Type = "Melee"},
        },
        PassiveBonus = {ClickMultiplier = 3.5, AutoClickSpeed = 3, DamageReduction = 0.2},
        Color = Color3.fromRGB(40, 40, 60),
        Evolution = nil,
    },
    ["Hermit Purple"] = {
        Name = "Hermit Purple",
        Part = 3,
        Rarity = 2, -- Uncommon
        Description = "Joseph Joestar's vine-like Stand with divination powers.",
        BaseStats = {Power = 25, Speed = 35, Durability = 30, Range = 55, Precision = 20, Potential = 35},
        Abilities = {
            {Name = "Vine Whip", Damage = 30, Cooldown = 2, Type = "Melee"},
            {Name = "Hamon Infusion", Damage = 50, Cooldown = 5, Type = "Melee"},
            {Name = "Spirit Photography", Damage = 0, Cooldown = 10, Type = "Utility"},
        },
        PassiveBonus = {ClickMultiplier = 1.4, LuckBonus = 10},
        Color = Color3.fromRGB(128, 0, 128),
        Evolution = nil,
    },
    ["The Fool"] = {
        Name = "The Fool",
        Part = 3,
        Rarity = 2, -- Uncommon
        Description = "Iggy's sand-based Stand.",
        BaseStats = {Power = 35, Speed = 40, Durability = 50, Range = 30, Precision = 30, Potential = 40},
        Abilities = {
            {Name = "Sand Storm", Damage = 45, Cooldown = 4, Type = "Ranged"},
            {Name = "Sand Dome", Damage = 0, Cooldown = 8, Type = "Defense"},
            {Name = "Sand Crush", Damage = 60, Cooldown = 6, Type = "Melee"},
        },
        PassiveBonus = {ClickMultiplier = 1.5, DamageReduction = 0.08},
        Color = Color3.fromRGB(194, 178, 128),
        Evolution = nil,
    },
    ["Cream"] = {
        Name = "Cream",
        Part = 3,
        Rarity = 4, -- Epic
        Description = "Vanilla Ice's void-devouring Stand.",
        BaseStats = {Power = 75, Speed = 60, Durability = 65, Range = 10, Precision = 25, Potential = 50},
        Abilities = {
            {Name = "Void Chomp", Damage = 100, Cooldown = 6, Type = "Melee"},
            {Name = "Dark Space", Damage = 80, Cooldown = 5, Type = "Melee"},
            {Name = "Dimension Erase", Damage = 150, Cooldown = 12, Type = "Ultimate"},
        },
        PassiveBonus = {ClickMultiplier = 2.2, VoidDamage = 10},
        Color = Color3.fromRGB(20, 20, 40),
        Evolution = nil,
    },

    ---============================================
    --- PART 4 - DIAMOND IS UNBREAKABLE
    ---============================================
    ["Crazy Diamond"] = {
        Name = "Crazy Diamond",
        Part = 4,
        Rarity = 4, -- Epic
        Description = "Josuke Higashikata's Stand. Can fix and restore anything.",
        BaseStats = {Power = 80, Speed = 70, Durability = 75, Range = 15, Precision = 60, Potential = 65},
        Abilities = {
            {Name = "DORA DORA DORA!", Damage = 100, Cooldown = 5, Type = "Melee"},
            {Name = "Restoration Punch", Damage = 60, Cooldown = 4, Type = "Melee"},
            {Name = "Heal", Damage = -80, Cooldown = 8, Type = "Heal"},
            {Name = "Trap Restoration", Damage = 90, Cooldown = 7, Type = "Utility"},
        },
        PassiveBonus = {ClickMultiplier = 2.5, HealthRegen = 8, RepairBonus = 1.5},
        Color = Color3.fromRGB(255, 105, 180),
        Evolution = nil,
    },
    ["Killer Queen"] = {
        Name = "Killer Queen",
        Part = 4,
        Rarity = 5, -- Legendary
        Description = "Kira Yoshikage's bomb Stand. Anything it touches becomes a bomb.",
        BaseStats = {Power = 75, Speed = 60, Durability = 70, Range = 15, Precision = 65, Potential = 70},
        Abilities = {
            {Name = "Primary Bomb", Damage = 110, Cooldown = 5, Type = "Ranged"},
            {Name = "Sheer Heart Attack", Damage = 80, Cooldown = 8, Type = "Ranged"},
            {Name = "Bites The Dust", Damage = 300, Cooldown = 45, Type = "Ultimate"},
            {Name = "Bomb Barrage", Damage = 90, Cooldown = 4, Type = "Melee"},
        },
        PassiveBonus = {ClickMultiplier = 2.8, ExplosionDamage = 15, CritChance = 0.1},
        Color = Color3.fromRGB(255, 192, 203),
        Evolution = "Killer Queen: Bites The Dust",
    },
    ["Killer Queen: Bites The Dust"] = {
        Name = "Killer Queen: Bites The Dust",
        Part = 4,
        Rarity = 6, -- Mythical
        Description = "Killer Queen's evolved form with time-reversal bomb.",
        BaseStats = {Power = 85, Speed = 70, Durability = 80, Range = 40, Precision = 75, Potential = 85},
        Abilities = {
            {Name = "Primary Bomb", Damage = 150, Cooldown = 4, Type = "Ranged"},
            {Name = "Sheer Heart Attack", Damage = 120, Cooldown = 7, Type = "Ranged"},
            {Name = "Bites The Dust", Damage = 500, Cooldown = 35, Type = "Ultimate"},
            {Name = "Bomb Transmutation", Damage = 130, Cooldown = 5, Type = "Melee"},
        },
        PassiveBonus = {ClickMultiplier = 4.0, ExplosionDamage = 25, CritChance = 0.18, TimeRewind = true},
        Color = Color3.fromRGB(255, 150, 180),
        Evolution = nil,
    },
    ["Heaven's Door"] = {
        Name = "Heaven's Door",
        Part = 4,
        Rarity = 4, -- Epic
        Description = "Rohan Kishibe's Stand. Can read and write into people like books.",
        BaseStats = {Power = 20, Speed = 50, Durability = 30, Range = 25, Precision = 80, Potential = 75},
        Abilities = {
            {Name = "Read Command", Damage = 40, Cooldown = 3, Type = "Utility"},
            {Name = "Write Command", Damage = 80, Cooldown = 6, Type = "Utility"},
            {Name = "Safety Lock", Damage = 0, Cooldown = 10, Type = "Defense"},
            {Name = "Memory Erase", Damage = 60, Cooldown = 5, Type = "Utility"},
        },
        PassiveBonus = {ClickMultiplier = 2.0, LuckBonus = 25, ExpBonus = 1.5},
        Color = Color3.fromRGB(0, 191, 255),
        Evolution = nil,
    },
    ["Echoes ACT 1"] = {
        Name = "Echoes ACT 1",
        Part = 4,
        Rarity = 1, -- Common
        Description = "Koichi's sound Stand - first evolution.",
        BaseStats = {Power = 10, Speed = 20, Durability = 15, Range = 40, Precision = 20, Potential = 80},
        Abilities = {
            {Name = "Sound Effect", Damage = 15, Cooldown = 2, Type = "Ranged"},
        },
        PassiveBonus = {ClickMultiplier = 1.1},
        Color = Color3.fromRGB(144, 238, 144),
        Evolution = "Echoes ACT 2",
    },
    ["Echoes ACT 2"] = {
        Name = "Echoes ACT 2",
        Part = 4,
        Rarity = 2, -- Uncommon
        Description = "Koichi's sound Stand - second evolution with sound effects.",
        BaseStats = {Power = 25, Speed = 35, Durability = 25, Range = 50, Precision = 35, Potential = 70},
        Abilities = {
            {Name = "Tail Effect", Damage = 35, Cooldown = 3, Type = "Ranged"},
            {Name = "Sizzle Effect", Damage = 50, Cooldown = 5, Type = "Ranged"},
        },
        PassiveBonus = {ClickMultiplier = 1.4},
        Color = Color3.fromRGB(0, 200, 120),
        Evolution = "Echoes ACT 3",
    },
    ["Echoes ACT 3"] = {
        Name = "Echoes ACT 3",
        Part = 4,
        Rarity = 4, -- Epic
        Description = "Koichi's Stand final form. 3 FREEZE!",
        BaseStats = {Power = 55, Speed = 50, Durability = 45, Range = 15, Precision = 55, Potential = 50},
        Abilities = {
            {Name = "3 Freeze!", Damage = 75, Cooldown = 5, Type = "Utility"},
            {Name = "ACT 3 Barrage", Damage = 60, Cooldown = 4, Type = "Melee"},
            {Name = "Gravity Slam", Damage = 90, Cooldown = 7, Type = "Melee"},
        },
        PassiveBonus = {ClickMultiplier = 2.2, GravityBonus = 10},
        Color = Color3.fromRGB(0, 150, 100),
        Evolution = nil,
    },
    ["The Hand"] = {
        Name = "The Hand",
        Part = 4,
        Rarity = 3, -- Rare
        Description = "Okuyasu's Stand. Can erase space itself with its right hand.",
        BaseStats = {Power = 70, Speed = 40, Durability = 55, Range = 10, Precision = 30, Potential = 50},
        Abilities = {
            {Name = "Space Erasure", Damage = 90, Cooldown = 6, Type = "Melee"},
            {Name = "Scraping Strike", Damage = 60, Cooldown = 4, Type = "Melee"},
            {Name = "Dimensional Pull", Damage = 40, Cooldown = 3, Type = "Utility"},
        },
        PassiveBonus = {ClickMultiplier = 2.0, EraseBonus = 1.3},
        Color = Color3.fromRGB(0, 0, 200),
        Evolution = nil,
    },
    ["Red Hot Chili Pepper"] = {
        Name = "Red Hot Chili Pepper",
        Part = 4,
        Rarity = 3, -- Rare
        Description = "Akira Otoishi's electric Stand.",
        BaseStats = {Power = 60, Speed = 80, Durability = 40, Range = 60, Precision = 50, Potential = 45},
        Abilities = {
            {Name = "Electric Rush", Damage = 70, Cooldown = 4, Type = "Melee"},
            {Name = "Power Absorption", Damage = 50, Cooldown = 5, Type = "Utility"},
            {Name = "Lightning Strike", Damage = 95, Cooldown = 7, Type = "Ranged"},
        },
        PassiveBonus = {ClickMultiplier = 2.0, SpeedBonus = 15, ElectricDamage = 8},
        Color = Color3.fromRGB(255, 255, 0),
        Evolution = nil,
    },

    ---============================================
    --- PART 5 - GOLDEN WIND / VENTO AUREO
    ---============================================
    ["Gold Experience"] = {
        Name = "Gold Experience",
        Part = 5,
        Rarity = 5, -- Legendary
        Description = "Giorno Giovanna's Stand. Can create and manipulate life.",
        BaseStats = {Power = 70, Speed = 65, Durability = 60, Range = 20, Precision = 70, Potential = 90},
        Abilities = {
            {Name = "Life Giver Barrage", Damage = 90, Cooldown = 5, Type = "Melee"},
            {Name = "Life Shot", Damage = 70, Cooldown = 4, Type = "Melee"},
            {Name = "Sensory Overload", Damage = 100, Cooldown = 8, Type = "Utility"},
            {Name = "Heal (Life)", Damage = -100, Cooldown = 10, Type = "Heal"},
        },
        PassiveBonus = {ClickMultiplier = 2.8, HealthRegen = 6, LifeCreation = true},
        Color = Color3.fromRGB(255, 215, 0),
        Evolution = "Gold Experience Requiem",
    },
    ["Gold Experience Requiem"] = {
        Name = "Gold Experience Requiem",
        Part = 5,
        Rarity = 7, -- Heaven
        Description = "Gold Experience pierced by Requiem Arrow. Can revert any action to zero.",
        BaseStats = {Power = 100, Speed = 100, Durability = 100, Range = 100, Precision = 100, Potential = 100},
        Abilities = {
            {Name = "Infinite Death Loop", Damage = 999, Cooldown = 50, Type = "Ultimate"},
            {Name = "Return to Zero", Damage = 0, Cooldown = 20, Type = "Defense"},
            {Name = "Requiem Barrage", Damage = 250, Cooldown = 5, Type = "Melee"},
            {Name = "Life Overwrite", Damage = 400, Cooldown = 12, Type = "Melee"},
        },
        PassiveBonus = {ClickMultiplier = 8.0, CritChance = 0.25, CritDamage = 4.0, AutoClickSpeed = 4, Invincibility = 0.05},
        Color = Color3.fromRGB(255, 255, 150),
        Evolution = nil,
    },
    ["Sticky Fingers"] = {
        Name = "Sticky Fingers",
        Part = 5,
        Rarity = 3, -- Rare
        Description = "Bucciarati's zipper Stand. Can create zippers on any surface.",
        BaseStats = {Power = 60, Speed = 65, Durability = 55, Range = 15, Precision = 60, Potential = 55},
        Abilities = {
            {Name = "ARI ARI ARI!", Damage = 75, Cooldown = 4, Type = "Melee"},
            {Name = "Zipper Punch", Damage = 55, Cooldown = 3, Type = "Melee"},
            {Name = "Zipper Escape", Damage = 0, Cooldown = 8, Type = "Utility"},
        },
        PassiveBonus = {ClickMultiplier = 1.9, SpeedBonus = 10},
        Color = Color3.fromRGB(100, 149, 237),
        Evolution = nil,
    },
    ["King Crimson"] = {
        Name = "King Crimson",
        Part = 5,
        Rarity = 6, -- Mythical
        Description = "Diavolo's Stand. Can erase time and see the future with Epitaph.",
        BaseStats = {Power = 90, Speed = 80, Durability = 75, Range = 15, Precision = 70, Potential = 80},
        Abilities = {
            {Name = "Chop", Damage = 120, Cooldown = 5, Type = "Melee"},
            {Name = "Time Erasure", Damage = 200, Cooldown = 20, Type = "Ultimate"},
            {Name = "Epitaph", Damage = 0, Cooldown = 12, Type = "Defense"},
            {Name = "King Crimson Barrage", Damage = 100, Cooldown = 4, Type = "Melee"},
        },
        PassiveBonus = {ClickMultiplier = 4.0, CritChance = 0.2, DodgeChance = 0.15},
        Color = Color3.fromRGB(220, 20, 60),
        Evolution = nil,
    },
    ["Purple Haze"] = {
        Name = "Purple Haze",
        Part = 5,
        Rarity = 4, -- Epic
        Description = "Fugo's virus Stand. Extremely destructive.",
        BaseStats = {Power = 85, Speed = 55, Durability = 35, Range = 10, Precision = 20, Potential = 60},
        Abilities = {
            {Name = "Virus Capsule", Damage = 110, Cooldown = 6, Type = "Ranged"},
            {Name = "Rage Punch", Damage = 90, Cooldown = 4, Type = "Melee"},
            {Name = "Virus Spread", Damage = 70, Cooldown = 8, Type = "AOE"},
        },
        PassiveBonus = {ClickMultiplier = 2.5, PoisonDamage = 12},
        Color = Color3.fromRGB(128, 0, 128),
        Evolution = nil,
    },
    ["Aerosmith"] = {
        Name = "Aerosmith",
        Part = 5,
        Rarity = 2, -- Uncommon
        Description = "Narancia's miniature fighter plane Stand.",
        BaseStats = {Power = 45, Speed = 70, Durability = 30, Range = 80, Precision = 40, Potential = 40},
        Abilities = {
            {Name = "Machine Gun", Damage = 50, Cooldown = 3, Type = "Ranged"},
            {Name = "Bomb Drop", Damage = 80, Cooldown = 6, Type = "Ranged"},
            {Name = "CO2 Radar", Damage = 0, Cooldown = 5, Type = "Utility"},
        },
        PassiveBonus = {ClickMultiplier = 1.6, RangeBonus = 15},
        Color = Color3.fromRGB(255, 165, 0),
        Evolution = nil,
    },
    ["Sex Pistols"] = {
        Name = "Sex Pistols",
        Part = 5,
        Rarity = 2, -- Uncommon
        Description = "Mista's colony Stand. Six bullet-riding Stands.",
        BaseStats = {Power = 40, Speed = 55, Durability = 35, Range = 60, Precision = 70, Potential = 40},
        Abilities = {
            {Name = "Redirect Bullet", Damage = 55, Cooldown = 3, Type = "Ranged"},
            {Name = "Multi-Bullet Barrage", Damage = 80, Cooldown = 6, Type = "Ranged"},
            {Name = "Pistol Kick", Damage = 35, Cooldown = 2, Type = "Melee"},
        },
        PassiveBonus = {ClickMultiplier = 1.6, PrecisionBonus = 15},
        Color = Color3.fromRGB(255, 200, 50),
        Evolution = nil,
    },
    ["Moody Blues"] = {
        Name = "Moody Blues",
        Part = 5,
        Rarity = 2, -- Uncommon
        Description = "Abbacchio's replay Stand.",
        BaseStats = {Power = 35, Speed = 40, Durability = 50, Range = 30, Precision = 45, Potential = 35},
        Abilities = {
            {Name = "Replay Punch", Damage = 40, Cooldown = 3, Type = "Melee"},
            {Name = "Replay Mode", Damage = 0, Cooldown = 10, Type = "Utility"},
            {Name = "Mimic Strike", Damage = 65, Cooldown = 5, Type = "Melee"},
        },
        PassiveBonus = {ClickMultiplier = 1.4, ExpBonus = 1.3},
        Color = Color3.fromRGB(100, 100, 200),
        Evolution = nil,
    },

    ---============================================
    --- PART 6 - STONE OCEAN
    ---============================================
    ["Stone Free"] = {
        Name = "Stone Free",
        Part = 6,
        Rarity = 4, -- Epic
        Description = "Jolyne Cujoh's string Stand. Can unravel into threads.",
        BaseStats = {Power = 65, Speed = 60, Durability = 60, Range = 35, Precision = 55, Potential = 70},
        Abilities = {
            {Name = "ORA ORA Rush!", Damage = 85, Cooldown = 5, Type = "Melee"},
            {Name = "String Barrier", Damage = 0, Cooldown = 8, Type = "Defense"},
            {Name = "String Whip", Damage = 55, Cooldown = 3, Type = "Ranged"},
            {Name = "Mobius Strip", Damage = 100, Cooldown = 10, Type = "Melee"},
        },
        PassiveBonus = {ClickMultiplier = 2.3, DamageReduction = 0.1, RangeBonus = 10},
        Color = Color3.fromRGB(0, 200, 200),
        Evolution = nil,
    },
    ["Weather Report"] = {
        Name = "Weather Report",
        Part = 6,
        Rarity = 4, -- Epic
        Description = "Weather's atmosphere-controlling Stand.",
        BaseStats = {Power = 60, Speed = 55, Durability = 55, Range = 70, Precision = 45, Potential = 75},
        Abilities = {
            {Name = "Weather Control", Damage = 70, Cooldown = 5, Type = "Ranged"},
            {Name = "Fog Cover", Damage = 0, Cooldown = 6, Type = "Utility"},
            {Name = "Lightning Bolt", Damage = 100, Cooldown = 8, Type = "Ranged"},
            {Name = "Heavy Weather", Damage = 150, Cooldown = 15, Type = "Ultimate"},
        },
        PassiveBonus = {ClickMultiplier = 2.2, ElementalDamage = 10},
        Color = Color3.fromRGB(135, 206, 235),
        Evolution = nil,
    },
    ["Made in Heaven"] = {
        Name = "Made in Heaven",
        Part = 6,
        Rarity = 7, -- Heaven
        Description = "Pucci's ultimate Stand. Can accelerate time to reset the universe.",
        BaseStats = {Power = 70, Speed = 100, Durability = 60, Range = 100, Precision = 50, Potential = 100},
        Abilities = {
            {Name = "Time Acceleration", Damage = 200, Cooldown = 15, Type = "Ultimate"},
            {Name = "Infinite Speed Slash", Damage = 150, Cooldown = 4, Type = "Melee"},
            {Name = "Universe Reset", Damage = 600, Cooldown = 60, Type = "Ultimate"},
            {Name = "Speed Blitz", Damage = 100, Cooldown = 3, Type = "Melee"},
        },
        PassiveBonus = {ClickMultiplier = 6.0, AutoClickSpeed = 5, SpeedBonus = 50, TimeAcceleration = true},
        Color = Color3.fromRGB(255, 255, 255),
        Evolution = nil,
    },
    ["Whitesnake"] = {
        Name = "Whitesnake",
        Part = 6,
        Rarity = 4, -- Epic
        Description = "Pucci's first Stand. Can extract memories and Stand discs.",
        BaseStats = {Power = 55, Speed = 50, Durability = 55, Range = 40, Precision = 60, Potential = 80},
        Abilities = {
            {Name = "Disc Extract", Damage = 70, Cooldown = 6, Type = "Utility"},
            {Name = "Acid Punch", Damage = 65, Cooldown = 4, Type = "Melee"},
            {Name = "Memory Disc", Damage = 50, Cooldown = 5, Type = "Utility"},
            {Name = "Illusion", Damage = 40, Cooldown = 8, Type = "Utility"},
        },
        PassiveBonus = {ClickMultiplier = 2.0, LuckBonus = 15, StealChance = 0.05},
        Color = Color3.fromRGB(200, 200, 255),
        Evolution = "C-Moon",
    },
    ["C-Moon"] = {
        Name = "C-Moon",
        Part = 6,
        Rarity = 6, -- Mythical
        Description = "Pucci's evolved Stand. Controls gravity.",
        BaseStats = {Power = 80, Speed = 75, Durability = 70, Range = 50, Precision = 65, Potential = 90},
        Abilities = {
            {Name = "Gravity Inversion", Damage = 120, Cooldown = 6, Type = "Ranged"},
            {Name = "Surface Inversion Punch", Damage = 100, Cooldown = 5, Type = "Melee"},
            {Name = "Gravitational Shift", Damage = 80, Cooldown = 4, Type = "Utility"},
        },
        PassiveBonus = {ClickMultiplier = 3.5, GravityBonus = 20, SpeedBonus = 20},
        Color = Color3.fromRGB(100, 200, 100),
        Evolution = "Made in Heaven",
    },
    ["Kiss"] = {
        Name = "Kiss",
        Part = 6,
        Rarity = 2, -- Uncommon
        Description = "Ermes Costello's duplication Stand with stickers.",
        BaseStats = {Power = 50, Speed = 45, Durability = 55, Range = 10, Precision = 40, Potential = 40},
        Abilities = {
            {Name = "Sticker Punch", Damage = 55, Cooldown = 3, Type = "Melee"},
            {Name = "Duplicate Strike", Damage = 80, Cooldown = 6, Type = "Melee"},
            {Name = "Sticker Barrage", Damage = 65, Cooldown = 4, Type = "Melee"},
        },
        PassiveBonus = {ClickMultiplier = 1.5, DuplicateChance = 0.1},
        Color = Color3.fromRGB(255, 105, 180),
        Evolution = nil,
    },

    ---============================================
    --- PART 7 - STEEL BALL RUN
    ---============================================
    ["Tusk ACT 1"] = {
        Name = "Tusk ACT 1",
        Part = 7,
        Rarity = 2, -- Uncommon
        Description = "Johnny Joestar's nail-spinning Stand. First Act.",
        BaseStats = {Power = 15, Speed = 20, Durability = 15, Range = 30, Precision = 25, Potential = 90},
        Abilities = {
            {Name = "Nail Shot", Damage = 20, Cooldown = 2, Type = "Ranged"},
        },
        PassiveBonus = {ClickMultiplier = 1.3},
        Color = Color3.fromRGB(255, 182, 193),
        Evolution = "Tusk ACT 2",
    },
    ["Tusk ACT 2"] = {
        Name = "Tusk ACT 2",
        Part = 7,
        Rarity = 3, -- Rare
        Description = "Tusk evolved with the Golden Spin.",
        BaseStats = {Power = 40, Speed = 45, Durability = 35, Range = 50, Precision = 50, Potential = 85},
        Abilities = {
            {Name = "Golden Nail Shot", Damage = 50, Cooldown = 3, Type = "Ranged"},
            {Name = "Nail Barrage", Damage = 70, Cooldown = 5, Type = "Ranged"},
        },
        PassiveBonus = {ClickMultiplier = 1.8, SpinBonus = 10},
        Color = Color3.fromRGB(255, 150, 170),
        Evolution = "Tusk ACT 3",
    },
    ["Tusk ACT 3"] = {
        Name = "Tusk ACT 3",
        Part = 7,
        Rarity = 5, -- Legendary
        Description = "Tusk with spatial wormhole nail shots.",
        BaseStats = {Power = 70, Speed = 65, Durability = 55, Range = 80, Precision = 70, Potential = 80},
        Abilities = {
            {Name = "Wormhole Nail", Damage = 90, Cooldown = 4, Type = "Ranged"},
            {Name = "Spatial Barrage", Damage = 110, Cooldown = 6, Type = "Ranged"},
            {Name = "Dimension Hop", Damage = 0, Cooldown = 8, Type = "Utility"},
        },
        PassiveBonus = {ClickMultiplier = 2.8, SpinBonus = 20, RangeBonus = 20},
        Color = Color3.fromRGB(255, 120, 150),
        Evolution = "Tusk ACT 4",
    },
    ["Tusk ACT 4"] = {
        Name = "Tusk ACT 4",
        Part = 7,
        Rarity = 7, -- Heaven
        Description = "The ultimate Tusk. Infinite Rotation transcends dimensions.",
        BaseStats = {Power = 100, Speed = 80, Durability = 85, Range = 100, Precision = 85, Potential = 100},
        Abilities = {
            {Name = "Infinite Rotation", Damage = 500, Cooldown = 15, Type = "Ultimate"},
            {Name = "Nail Barrage ACT 4", Damage = 180, Cooldown = 5, Type = "Ranged"},
            {Name = "Golden Spin Punch", Damage = 200, Cooldown = 6, Type = "Melee"},
            {Name = "Dimensional Wormhole", Damage = 300, Cooldown = 12, Type = "Ranged"},
        },
        PassiveBonus = {ClickMultiplier = 7.0, SpinBonus = 50, CritChance = 0.2, CritDamage = 3.5, InfiniteRotation = true},
        Color = Color3.fromRGB(255, 80, 120),
        Evolution = nil,
    },
    ["Dirty Deeds Done Dirt Cheap"] = {
        Name = "Dirty Deeds Done Dirt Cheap",
        Part = 7,
        Rarity = 6, -- Mythical
        Description = "Funny Valentine's Stand. D4C can travel between parallel dimensions.",
        BaseStats = {Power = 80, Speed = 75, Durability = 85, Range = 60, Precision = 60, Potential = 85},
        Abilities = {
            {Name = "Dimension Hop", Damage = 100, Cooldown = 6, Type = "Utility"},
            {Name = "Parallel Barrage", Damage = 130, Cooldown = 5, Type = "Melee"},
            {Name = "Love Train", Damage = 0, Cooldown = 20, Type = "Defense"},
            {Name = "Dimension Crush", Damage = 180, Cooldown = 10, Type = "Ultimate"},
        },
        PassiveBonus = {ClickMultiplier = 4.0, DamageReduction = 0.2, DodgeChance = 0.15, DimensionTravel = true},
        Color = Color3.fromRGB(255, 0, 100),
        Evolution = "D4C: Love Train",
    },
    ["D4C: Love Train"] = {
        Name = "D4C: Love Train",
        Part = 7,
        Rarity = 7, -- Heaven
        Description = "D4C empowered by the Holy Corpse. Misfortune redirection.",
        BaseStats = {Power = 90, Speed = 85, Durability = 100, Range = 80, Precision = 70, Potential = 95},
        Abilities = {
            {Name = "Love Train Barrier", Damage = 0, Cooldown = 15, Type = "Defense"},
            {Name = "Misfortune Redirect", Damage = 200, Cooldown = 8, Type = "Ultimate"},
            {Name = "Dimension Barrage", Damage = 160, Cooldown = 5, Type = "Melee"},
            {Name = "Parallel World Crush", Damage = 350, Cooldown = 15, Type = "Ultimate"},
        },
        PassiveBonus = {ClickMultiplier = 6.5, DamageReduction = 0.35, DodgeChance = 0.25, Invincibility = 0.08},
        Color = Color3.fromRGB(255, 50, 120),
        Evolution = nil,
    },
    ["Ball Breaker"] = {
        Name = "Ball Breaker",
        Part = 7,
        Rarity = 5, -- Legendary
        Description = "Gyro Zeppeli's Stand born from the Golden Spin.",
        BaseStats = {Power = 85, Speed = 60, Durability = 50, Range = 30, Precision = 60, Potential = 70},
        Abilities = {
            {Name = "Golden Spin", Damage = 110, Cooldown = 5, Type = "Ranged"},
            {Name = "Aging Acceleration", Damage = 150, Cooldown = 10, Type = "Ranged"},
            {Name = "Steel Ball Barrage", Damage = 80, Cooldown = 4, Type = "Ranged"},
        },
        PassiveBonus = {ClickMultiplier = 3.0, SpinBonus = 30, AgingDamage = 10},
        Color = Color3.fromRGB(218, 165, 32),
        Evolution = nil,
    },

    ---============================================
    --- PART 8 - JOJOLION
    ---============================================
    ["Soft & Wet"] = {
        Name = "Soft & Wet",
        Part = 8,
        Rarity = 4, -- Epic
        Description = "Josuke (Part 8) Higashikata's Stand. Can steal properties with bubbles.",
        BaseStats = {Power = 55, Speed = 60, Durability = 55, Range = 30, Precision = 65, Potential = 85},
        Abilities = {
            {Name = "Bubble Barrage", Damage = 70, Cooldown = 4, Type = "Ranged"},
            {Name = "Property Steal", Damage = 50, Cooldown = 5, Type = "Utility"},
            {Name = "Plunder Bubble", Damage = 85, Cooldown = 6, Type = "Ranged"},
            {Name = "ORA Rush", Damage = 80, Cooldown = 5, Type = "Melee"},
        },
        PassiveBonus = {ClickMultiplier = 2.3, StealChance = 0.08, LuckBonus = 10},
        Color = Color3.fromRGB(100, 200, 255),
        Evolution = "Soft & Wet: Go Beyond",
    },
    ["Soft & Wet: Go Beyond"] = {
        Name = "Soft & Wet: Go Beyond",
        Part = 8,
        Rarity = 7, -- Heaven
        Description = "The ultimate evolution. Invisible spinning bubbles that transcend logic.",
        BaseStats = {Power = 95, Speed = 85, Durability = 80, Range = 90, Precision = 80, Potential = 100},
        Abilities = {
            {Name = "Go Beyond Bubble", Damage = 350, Cooldown = 8, Type = "Ranged"},
            {Name = "Invisible Spin", Damage = 200, Cooldown = 5, Type = "Ranged"},
            {Name = "Logic Transcendence", Damage = 500, Cooldown = 20, Type = "Ultimate"},
            {Name = "Bubble Barrage Beyond", Damage = 150, Cooldown = 4, Type = "Ranged"},
        },
        PassiveBonus = {ClickMultiplier = 7.5, CritChance = 0.22, CritDamage = 3.5, Invincibility = 0.06},
        Color = Color3.fromRGB(150, 220, 255),
        Evolution = nil,
    },
    ["Wonder of U"] = {
        Name = "Wonder of U",
        Part = 8,
        Rarity = 6, -- Mythical
        Description = "Tooru's Stand. Anyone who pursues its user will suffer calamity.",
        BaseStats = {Power = 30, Speed = 40, Durability = 100, Range = 100, Precision = 50, Potential = 95},
        Abilities = {
            {Name = "Calamity", Damage = 200, Cooldown = 10, Type = "Passive"},
            {Name = "Pursuit Punishment", Damage = 150, Cooldown = 6, Type = "Defense"},
            {Name = "Flow of Calamity", Damage = 250, Cooldown = 15, Type = "Ultimate"},
            {Name = "Rock Insect Swarm", Damage = 80, Cooldown = 4, Type = "Ranged"},
        },
        PassiveBonus = {ClickMultiplier = 4.5, DamageReduction = 0.3, CounterDamage = 25, CalamityAura = true},
        Color = Color3.fromRGB(100, 50, 150),
        Evolution = nil,
    },
    ["Speed King"] = {
        Name = "Speed King",
        Part = 8,
        Rarity = 4, -- Epic
        Description = "Jobin Higashikata's heat-storing Stand.",
        BaseStats = {Power = 70, Speed = 45, Durability = 60, Range = 10, Precision = 55, Potential = 55},
        Abilities = {
            {Name = "Heat Transfer", Damage = 85, Cooldown = 5, Type = "Melee"},
            {Name = "Thermal Explosion", Damage = 120, Cooldown = 8, Type = "Melee"},
            {Name = "Heat Store", Damage = 0, Cooldown = 4, Type = "Utility"},
        },
        PassiveBonus = {ClickMultiplier = 2.3, BurnDamage = 10, HeatStorage = true},
        Color = Color3.fromRGB(255, 100, 0),
        Evolution = nil,
    },

    ---============================================
    --- BONUS / SPECIAL STANDS
    ---============================================
    ["Za Warudo"] = {
        Name = "Za Warudo",
        Part = 3,
        Rarity = 1, -- Common (weaker version)
        Description = "A weakened manifestation of time-stopping power.",
        BaseStats = {Power = 20, Speed = 20, Durability = 20, Range = 5, Precision = 15, Potential = 30},
        Abilities = {
            {Name = "Weak Time Stop", Damage = 30, Cooldown = 15, Type = "Ultimate"},
            {Name = "Punch Rush", Damage = 20, Cooldown = 3, Type = "Melee"},
        },
        PassiveBonus = {ClickMultiplier = 1.2},
        Color = Color3.fromRGB(200, 200, 0),
        Evolution = "The World",
    },
    ["Scary Monsters"] = {
        Name = "Scary Monsters",
        Part = 7,
        Rarity = 3, -- Rare
        Description = "Diego Brando's dinosaur transformation Stand.",
        BaseStats = {Power = 65, Speed = 70, Durability = 65, Range = 15, Precision = 45, Potential = 50},
        Abilities = {
            {Name = "Dino Bite", Damage = 75, Cooldown = 3, Type = "Melee"},
            {Name = "Raptor Rush", Damage = 90, Cooldown = 5, Type = "Melee"},
            {Name = "Dinosaur Army", Damage = 110, Cooldown = 10, Type = "Ultimate"},
        },
        PassiveBonus = {ClickMultiplier = 2.0, SpeedBonus = 15, HealthRegen = 3},
        Color = Color3.fromRGB(0, 100, 0),
        Evolution = nil,
    },
    ["Kraft Work"] = {
        Name = "Kraft Work",
        Part = 5,
        Rarity = 2, -- Uncommon
        Description = "Sale's Stand. Can lock objects in place by adding kinetic energy.",
        BaseStats = {Power = 45, Speed = 40, Durability = 50, Range = 10, Precision = 55, Potential = 35},
        Abilities = {
            {Name = "Lock Punch", Damage = 50, Cooldown = 3, Type = "Melee"},
            {Name = "Kinetic Release", Damage = 75, Cooldown = 6, Type = "Melee"},
            {Name = "Object Lock", Damage = 0, Cooldown = 5, Type = "Utility"},
        },
        PassiveBonus = {ClickMultiplier = 1.5, DamageReduction = 0.05},
        Color = Color3.fromRGB(150, 150, 150),
        Evolution = nil,
    },
    ["Notorious B.I.G."] = {
        Name = "Notorious B.I.G.",
        Part = 5,
        Rarity = 3, -- Rare
        Description = "An automatic Stand that grows by absorbing energy.",
        BaseStats = {Power = 50, Speed = 60, Durability = 100, Range = 100, Precision = 5, Potential = 30},
        Abilities = {
            {Name = "Energy Absorb", Damage = 60, Cooldown = 4, Type = "Melee"},
            {Name = "Grow", Damage = 40, Cooldown = 3, Type = "Utility"},
            {Name = "Pursuit", Damage = 80, Cooldown = 6, Type = "Melee"},
        },
        PassiveBonus = {ClickMultiplier = 1.7, HealthRegen = 10, AbsorbDamage = 0.1},
        Color = Color3.fromRGB(80, 0, 80),
        Evolution = nil,
    },
    ["Metallica"] = {
        Name = "Metallica",
        Part = 5,
        Rarity = 3, -- Rare
        Description = "Risotto Nero's iron-manipulating Stand.",
        BaseStats = {Power = 55, Speed = 45, Durability = 45, Range = 40, Precision = 50, Potential = 45},
        Abilities = {
            {Name = "Iron Extraction", Damage = 70, Cooldown = 5, Type = "Ranged"},
            {Name = "Razor Blade Rain", Damage = 90, Cooldown = 7, Type = "Ranged"},
            {Name = "Invisibility Cloak", Damage = 0, Cooldown = 10, Type = "Utility"},
        },
        PassiveBonus = {ClickMultiplier = 1.8, BleedDamage = 8, Stealth = true},
        Color = Color3.fromRGB(100, 100, 100),
        Evolution = nil,
    },
    ["The Grateful Dead"] = {
        Name = "The Grateful Dead",
        Part = 5,
        Rarity = 3, -- Rare
        Description = "Prosciutto's aging Stand.",
        BaseStats = {Power = 40, Speed = 30, Durability = 40, Range = 60, Precision = 20, Potential = 45},
        Abilities = {
            {Name = "Aging Touch", Damage = 60, Cooldown = 4, Type = "Melee"},
            {Name = "Aging Aura", Damage = 80, Cooldown = 8, Type = "AOE"},
            {Name = "Rapid Aging", Damage = 100, Cooldown = 10, Type = "Ranged"},
        },
        PassiveBonus = {ClickMultiplier = 1.7, AgingDamage = 8},
        Color = Color3.fromRGB(180, 120, 60),
        Evolution = nil,
    },
}

-- Rarity names and colors
StandData.RarityInfo = {
    [1] = {Name = "Common", Color = Color3.fromRGB(200, 200, 200), Chance = 0.50},
    [2] = {Name = "Uncommon", Color = Color3.fromRGB(0, 200, 0), Chance = 0.25},
    [3] = {Name = "Rare", Color = Color3.fromRGB(0, 100, 255), Chance = 0.13},
    [4] = {Name = "Epic", Color = Color3.fromRGB(160, 32, 240), Chance = 0.07},
    [5] = {Name = "Legendary", Color = Color3.fromRGB(255, 215, 0), Chance = 0.035},
    [6] = {Name = "Mythical", Color = Color3.fromRGB(255, 0, 100), Chance = 0.012},
    [7] = {Name = "Heaven", Color = Color3.fromRGB(255, 255, 255), Chance = 0.003},
}

-- Get stands by rarity
function StandData.GetStandsByRarity(rarity)
    local result = {}
    for name, data in pairs(StandData.Stands) do
        if data.Rarity == rarity then
            table.insert(result, name)
        end
    end
    return result
end

-- Get stands by part
function StandData.GetStandsByPart(part)
    local result = {}
    for name, data in pairs(StandData.Stands) do
        if data.Part == part then
            table.insert(result, name)
        end
    end
    return result
end

-- Get total stand count
function StandData.GetStandCount()
    local count = 0
    for _ in pairs(StandData.Stands) do
        count = count + 1
    end
    return count
end

-- Calculate effective stats with level
function StandData.GetEffectiveStats(standName, level)
    local stand = StandData.Stands[standName]
    if not stand then return nil end
    
    local stats = {}
    for stat, baseValue in pairs(stand.BaseStats) do
        stats[stat] = math.floor(baseValue * (1 + (level - 1) * 0.1))
    end
    return stats
end

return StandData
