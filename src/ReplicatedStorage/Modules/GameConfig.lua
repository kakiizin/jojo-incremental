--[[
    GameConfig.lua
    Central configuration for JoJo Incremental
    All game balance values, progression curves, and settings
]]

local GameConfig = {}

---============================================
--- INCREMENTAL / ECONOMY SETTINGS
---============================================
GameConfig.Economy = {
    -- Base click value
    BaseClickPower = 1,
    
    -- Currency names
    MainCurrency = "Stand Power",
    PremiumCurrency = "Stand Arrows",
    RebirthCurrency = "Requiem Shards",
    
    -- Auto-generation rate (per second base)
    BaseAutoRate = 0,
    
    -- Level up cost formula: BaseCost * (CostMultiplier ^ level)
    LevelUpBaseCost = 10,
    LevelUpCostMultiplier = 1.15,
    
    -- Stat upgrade cost formula
    StatUpgradeBaseCost = 50,
    StatUpgradeCostMultiplier = 1.25,
    
    -- Stand Arrow costs
    StandArrowBaseCost = 100,
    StandArrowCostMultiplier = 2.0,
    
    -- Rebirth requirements
    RebirthBaseCost = 1000000,    -- 1M Stand Power
    RebirthCostMultiplier = 10,
    RebirthBonusMultiplier = 1.5, -- Each rebirth gives 50% more of everything
    
    -- Prestige (Requiem) requirements
    PrestigeBaseCost = 100,       -- 100 Rebirth currency
    PrestigeBonusMultiplier = 3.0,
}

---============================================
--- PLAYER PROGRESSION
---============================================
GameConfig.Progression = {
    -- Max player level
    MaxLevel = 1000,
    
    -- EXP formula: BaseExp * (ExpMultiplier ^ level)
    BaseExpRequired = 100,
    ExpMultiplier = 1.12,
    
    -- Max stat level per individual stat
    MaxStatLevel = 500,
    
    -- Stats that can be upgraded
    UpgradeableStats = {"Power", "Speed", "Durability", "Range", "Precision", "Potential"},
    
    -- Stand inventory limit (base)
    BaseStandSlots = 5,
    MaxStandSlots = 50,
    
    -- Stand level cap
    MaxStandLevel = 100,
    
    -- Rebirth rewards
    RebirthRewards = {
        [1] = {Arrows = 1, StandSlots = 1, Title = "Stand Awakener"},
        [5] = {Arrows = 3, StandSlots = 2, Title = "Stand Master"},
        [10] = {Arrows = 5, StandSlots = 3, Title = "Stand Warrior"},
        [25] = {Arrows = 10, StandSlots = 5, Title = "Stand Legend"},
        [50] = {Arrows = 20, StandSlots = 10, Title = "Requiem Seeker"},
        [100] = {Arrows = 50, StandSlots = 15, Title = "Over Heaven"},
    },
}

---============================================
--- COMBAT SETTINGS
---============================================
GameConfig.Combat = {
    -- Base player HP
    BaseHP = 100,
    HPPerLevel = 10,
    HPPerDurability = 5,
    
    -- Damage formula multipliers
    BaseDamageMultiplier = 1.0,
    PowerDamageScale = 0.5,
    SpeedAttackSpeedScale = 0.01,
    PrecisionCritScale = 0.002,
    
    -- Defense
    DurabilityDefenseScale = 0.3,
    MaxDamageReduction = 0.75,
    
    -- Critical hits
    BaseCritChance = 0.05,
    BaseCritDamage = 1.5,
    
    -- Combat rewards
    EnemyKillExpBase = 50,
    EnemyKillPowerBase = 25,
    BossKillExpMultiplier = 5,
    BossKillPowerMultiplier = 10,
    
    -- Auto-combat tick rate (seconds)
    CombatTickRate = 1.0,
}

---============================================
--- STAND ARROW / GACHA SETTINGS
---============================================
GameConfig.StandArrow = {
    -- Pull costs
    SinglePullCost = 1,     -- 1 Arrow
    MultiPullCost = 10,     -- 10 Arrows (guaranteed Rare+)
    
    -- Luck formula: base + (LuckBonus * luckStat)
    BaseLuck = 0,
    LuckBonusScale = 0.001,
    
    -- Pity system
    PityCounter = 50,       -- Guaranteed Legendary every 50 pulls
    PityRarity = 5,         -- Legendary
    
    -- Duplicate handling
    DuplicateExpBonus = 0.5,  -- 50% of stand's level as exp to existing
    DuplicatePowerBonus = 100,
}

---============================================
--- QUEST SETTINGS
---============================================
GameConfig.Quests = {
    -- Daily quest count
    DailyQuestCount = 3,
    
    -- Quest refresh time (hours)
    QuestRefreshTime = 24,
    
    -- Quest difficulty multipliers
    DifficultyMultipliers = {
        Easy = 1.0,
        Medium = 1.5,
        Hard = 2.5,
        Extreme = 5.0,
        Impossible = 10.0,
    },
}

---============================================
--- SHOP SETTINGS
---============================================
GameConfig.Shop = {
    -- Upgrade prices
    Upgrades = {
        {Name = "Click Power +1", BaseCost = 50, CostMultiplier = 1.2, MaxLevel = 500, Effect = "ClickPower", Value = 1},
        {Name = "Auto Click", BaseCost = 500, CostMultiplier = 1.5, MaxLevel = 100, Effect = "AutoClick", Value = 1},
        {Name = "Click Multiplier x1.1", BaseCost = 1000, CostMultiplier = 2.0, MaxLevel = 50, Effect = "ClickMultiplier", Value = 0.1},
        {Name = "Stand EXP Boost", BaseCost = 2000, CostMultiplier = 1.8, MaxLevel = 100, Effect = "StandExpBoost", Value = 0.05},
        {Name = "Luck Boost", BaseCost = 5000, CostMultiplier = 2.5, MaxLevel = 50, Effect = "LuckBoost", Value = 1},
        {Name = "Critical Chance", BaseCost = 3000, CostMultiplier = 2.0, MaxLevel = 30, Effect = "CritChance", Value = 0.01},
        {Name = "Critical Damage", BaseCost = 4000, CostMultiplier = 2.2, MaxLevel = 30, Effect = "CritDamage", Value = 0.1},
        {Name = "Auto Power Gen", BaseCost = 10000, CostMultiplier = 1.8, MaxLevel = 200, Effect = "AutoPowerGen", Value = 5},
        {Name = "Stand Slot +1", BaseCost = 50000, CostMultiplier = 3.0, MaxLevel = 45, Effect = "StandSlot", Value = 1},
        {Name = "Arrow Finder", BaseCost = 100000, CostMultiplier = 5.0, MaxLevel = 10, Effect = "ArrowFinder", Value = 0.01},
    },
}

---============================================
--- AREAS / ZONES
---============================================
GameConfig.Areas = {
    {
        Name = "Morioh Town",
        Part = 4,
        RequiredLevel = 1,
        EnemyLevelRange = {1, 15},
        Background = Color3.fromRGB(135, 206, 235),
        Description = "A peaceful town with a dark secret...",
    },
    {
        Name = "Cairo, Egypt",
        Part = 3,
        RequiredLevel = 15,
        EnemyLevelRange = {15, 35},
        Background = Color3.fromRGB(255, 200, 100),
        Description = "The final destination of the Stardust Crusaders.",
    },
    {
        Name = "Naples, Italy",
        Part = 5,
        RequiredLevel = 35,
        EnemyLevelRange = {35, 60},
        Background = Color3.fromRGB(100, 200, 100),
        Description = "The streets ruled by Passione.",
    },
    {
        Name = "Green Dolphin Prison",
        Part = 6,
        RequiredLevel = 60,
        EnemyLevelRange = {60, 85},
        Background = Color3.fromRGB(100, 150, 200),
        Description = "A maximum security prison in Florida.",
    },
    {
        Name = "Steel Ball Run Race",
        Part = 7,
        RequiredLevel = 85,
        EnemyLevelRange = {85, 120},
        Background = Color3.fromRGB(200, 150, 100),
        Description = "A cross-country horse race across America.",
    },
    {
        Name = "Morioh (Jojolion)",
        Part = 8,
        RequiredLevel = 120,
        EnemyLevelRange = {120, 160},
        Background = Color3.fromRGB(180, 180, 220),
        Description = "The town rebuilt after the earthquake.",
    },
    {
        Name = "DIO's Mansion",
        Part = 3,
        RequiredLevel = 160,
        EnemyLevelRange = {160, 220},
        Background = Color3.fromRGB(50, 0, 80),
        Description = "The dark fortress of DIO.",
    },
    {
        Name = "Cape Canaveral",
        Part = 6,
        RequiredLevel = 220,
        EnemyLevelRange = {220, 300},
        Background = Color3.fromRGB(255, 255, 200),
        Description = "Where heaven is achieved...",
    },
    {
        Name = "Colosseum (Rome)",
        Part = 5,
        RequiredLevel = 300,
        EnemyLevelRange = {300, 500},
        Background = Color3.fromRGB(200, 100, 50),
        Description = "The ancient arena. Requiem awaits.",
    },
    {
        Name = "Over Heaven Dimension",
        Part = 3,
        RequiredLevel = 500,
        EnemyLevelRange = {500, 1000},
        Background = Color3.fromRGB(255, 255, 255),
        Description = "The realm beyond reality itself.",
    },
}

---============================================
--- TITLES
---============================================
GameConfig.Titles = {
    {Name = "New Stand User", RequiredLevel = 1},
    {Name = "Stand Apprentice", RequiredLevel = 10},
    {Name = "Stand Fighter", RequiredLevel = 25},
    {Name = "Stand Warrior", RequiredLevel = 50},
    {Name = "Stand Master", RequiredLevel = 100},
    {Name = "Stand Champion", RequiredLevel = 200},
    {Name = "Stand Legend", RequiredLevel = 350},
    {Name = "Requiem Seeker", RequiredLevel = 500},
    {Name = "Heaven Ascended", RequiredLevel = 750},
    {Name = "Over Heaven", RequiredLevel = 1000},
}

---============================================
--- TIME SETTINGS
---============================================
GameConfig.Time = {
    -- Offline progression
    MaxOfflineTime = 43200,        -- 12 hours in seconds
    OfflineEfficiency = 0.5,       -- 50% efficiency while offline
    
    -- Save interval (seconds)
    AutoSaveInterval = 60,
    
    -- Daily login rewards
    DailyRewards = {
        {Day = 1, Power = 1000, Arrows = 1},
        {Day = 2, Power = 2500, Arrows = 1},
        {Day = 3, Power = 5000, Arrows = 2},
        {Day = 4, Power = 10000, Arrows = 2},
        {Day = 5, Power = 25000, Arrows = 3},
        {Day = 6, Power = 50000, Arrows = 5},
        {Day = 7, Power = 100000, Arrows = 10},
    },
}

---============================================
--- HELPER FUNCTIONS
---============================================

-- Calculate cost for any level-based purchase
function GameConfig.CalculateCost(baseCost, multiplier, currentLevel)
    return math.floor(baseCost * (multiplier ^ currentLevel))
end

-- Calculate total stats from level
function GameConfig.CalculateHP(level, durability)
    return GameConfig.Combat.BaseHP + (level * GameConfig.Combat.HPPerLevel) + (durability * GameConfig.Combat.HPPerDurability)
end

-- Calculate damage
function GameConfig.CalculateDamage(power, baseDamage, multipliers)
    local damage = baseDamage * GameConfig.Combat.BaseDamageMultiplier
    damage = damage + (power * GameConfig.Combat.PowerDamageScale)
    if multipliers then
        for _, mult in ipairs(multipliers) do
            damage = damage * mult
        end
    end
    return math.floor(damage)
end

-- Get area by level
function GameConfig.GetAreaForLevel(level)
    local bestArea = GameConfig.Areas[1]
    for _, area in ipairs(GameConfig.Areas) do
        if level >= area.RequiredLevel then
            bestArea = area
        end
    end
    return bestArea
end

-- Get title by level
function GameConfig.GetTitleForLevel(level)
    local bestTitle = GameConfig.Titles[1]
    for _, title in ipairs(GameConfig.Titles) do
        if level >= title.RequiredLevel then
            bestTitle = title
        end
    end
    return bestTitle.Name
end

return GameConfig
