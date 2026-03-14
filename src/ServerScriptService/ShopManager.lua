--[[
    ShopManager.lua
    Handles the upgrade shop, stat upgrades, and purchases
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local GameConfig = require(ReplicatedStorage.Modules.GameConfig)

local ShopManager = {}

---============================================
--- UPGRADE SHOP
---============================================
function ShopManager.GetUpgradeInfo(playerData)
    local upgrades = {}
    
    for i, upgradeConfig in ipairs(GameConfig.Shop.Upgrades) do
        local currentLevel = playerData.Upgrades[upgradeConfig.Effect] or 0
        local cost = GameConfig.CalculateCost(upgradeConfig.BaseCost, upgradeConfig.CostMultiplier, currentLevel)
        local maxed = currentLevel >= upgradeConfig.MaxLevel
        
        table.insert(upgrades, {
            Index = i,
            Name = upgradeConfig.Name,
            CurrentLevel = currentLevel,
            MaxLevel = upgradeConfig.MaxLevel,
            Cost = cost,
            Maxed = maxed,
            CanAfford = playerData.StandPower >= cost and not maxed,
            Effect = upgradeConfig.Effect,
            Value = upgradeConfig.Value,
        })
    end
    
    return upgrades
end

function ShopManager.BuyUpgrade(playerData, upgradeIndex)
    local upgradeConfig = GameConfig.Shop.Upgrades[upgradeIndex]
    if not upgradeConfig then return false, "Invalid upgrade" end
    
    local currentLevel = playerData.Upgrades[upgradeConfig.Effect] or 0
    
    if currentLevel >= upgradeConfig.MaxLevel then
        return false, "Already maxed!"
    end
    
    local cost = GameConfig.CalculateCost(upgradeConfig.BaseCost, upgradeConfig.CostMultiplier, currentLevel)
    
    if playerData.StandPower < cost then
        return false, "Not enough Stand Power! Need: " .. tostring(cost)
    end
    
    -- Purchase
    playerData.StandPower = playerData.StandPower - cost
    playerData.Upgrades[upgradeConfig.Effect] = currentLevel + 1
    
    -- Apply immediate effects
    if upgradeConfig.Effect == "StandSlot" then
        playerData.StandSlots = (playerData.StandSlots or 5) + 1
    end
    
    return true, "Purchased " .. upgradeConfig.Name .. " (Level " .. (currentLevel + 1) .. ")"
end

function ShopManager.BuyMaxUpgrade(playerData, upgradeIndex)
    local upgradeConfig = GameConfig.Shop.Upgrades[upgradeIndex]
    if not upgradeConfig then return false, "Invalid upgrade", 0 end
    
    local purchased = 0
    local currentLevel = playerData.Upgrades[upgradeConfig.Effect] or 0
    
    while currentLevel < upgradeConfig.MaxLevel do
        local cost = GameConfig.CalculateCost(upgradeConfig.BaseCost, upgradeConfig.CostMultiplier, currentLevel)
        
        if playerData.StandPower < cost then break end
        
        playerData.StandPower = playerData.StandPower - cost
        currentLevel = currentLevel + 1
        playerData.Upgrades[upgradeConfig.Effect] = currentLevel
        purchased = purchased + 1
        
        if upgradeConfig.Effect == "StandSlot" then
            playerData.StandSlots = (playerData.StandSlots or 5) + 1
        end
    end
    
    if purchased > 0 then
        return true, "Purchased " .. purchased .. "x " .. upgradeConfig.Name, purchased
    else
        return false, "Can't afford any", 0
    end
end

---============================================
--- STAT UPGRADES
---============================================
function ShopManager.GetStatUpgradeInfo(playerData)
    local stats = {}
    
    for _, statName in ipairs(GameConfig.Progression.UpgradeableStats) do
        local currentLevel = playerData.Stats[statName] or 1
        local cost = GameConfig.CalculateCost(
            GameConfig.Economy.StatUpgradeBaseCost,
            GameConfig.Economy.StatUpgradeCostMultiplier,
            currentLevel
        )
        local maxed = currentLevel >= GameConfig.Progression.MaxStatLevel
        
        table.insert(stats, {
            Name = statName,
            CurrentLevel = currentLevel,
            MaxLevel = GameConfig.Progression.MaxStatLevel,
            Cost = cost,
            Maxed = maxed,
            CanAfford = playerData.StandPower >= cost and not maxed,
        })
    end
    
    return stats
end

function ShopManager.UpgradeStat(playerData, statName)
    -- Validate stat name
    local validStat = false
    for _, name in ipairs(GameConfig.Progression.UpgradeableStats) do
        if name == statName then
            validStat = true
            break
        end
    end
    if not validStat then return false, "Invalid stat" end
    
    local currentLevel = playerData.Stats[statName] or 1
    if currentLevel >= GameConfig.Progression.MaxStatLevel then
        return false, "Stat already maxed!"
    end
    
    local cost = GameConfig.CalculateCost(
        GameConfig.Economy.StatUpgradeBaseCost,
        GameConfig.Economy.StatUpgradeCostMultiplier,
        currentLevel
    )
    
    if playerData.StandPower < cost then
        return false, "Not enough Stand Power! Need: " .. tostring(cost)
    end
    
    playerData.StandPower = playerData.StandPower - cost
    playerData.Stats[statName] = currentLevel + 1
    
    -- Update HP if durability was upgraded
    if statName == "Durability" then
        local newMaxHP = GameConfig.CalculateHP(playerData.Level, playerData.Stats.Durability)
        local hpDiff = newMaxHP - playerData.MaxHP
        playerData.MaxHP = newMaxHP
        playerData.CurrentHP = playerData.CurrentHP + hpDiff
    end
    
    return true, statName .. " upgraded to " .. (currentLevel + 1)
end

---============================================
--- REBIRTH
---============================================
function ShopManager.GetRebirthInfo(playerData)
    local cost = math.floor(GameConfig.Economy.RebirthBaseCost * (GameConfig.Economy.RebirthCostMultiplier ^ playerData.Rebirths))
    local canRebirth = playerData.StandPower >= cost
    
    local nextRebirthBonus = {
        Multiplier = GameConfig.Economy.RebirthBonusMultiplier ^ (playerData.Rebirths + 1),
        Arrows = playerData.Rebirths + 1,
        Slots = 1,
    }
    
    -- Check milestone
    local milestoneReward = GameConfig.Progression.RebirthRewards[playerData.Rebirths + 1]
    
    return {
        CurrentRebirths = playerData.Rebirths,
        Cost = cost,
        CanRebirth = canRebirth,
        NextBonus = nextRebirthBonus,
        MilestoneReward = milestoneReward,
    }
end

---============================================
--- PRESTIGE (REQUIEM)
---============================================
function ShopManager.GetPrestigeInfo(playerData)
    local cost = math.floor(GameConfig.Economy.PrestigeBaseCost * (2 ^ playerData.Prestiges))
    local canPrestige = playerData.RequiemShards >= cost and playerData.Rebirths >= 10
    
    return {
        CurrentPrestiges = playerData.Prestiges,
        Cost = cost,
        CanPrestige = canPrestige,
        RequiemShards = playerData.RequiemShards,
        BonusMultiplier = GameConfig.Economy.PrestigeBonusMultiplier ^ (playerData.Prestiges + 1),
        RequiredRebirths = 10,
    }
end

function ShopManager.DoPrestige(playerData)
    local info = ShopManager.GetPrestigeInfo(playerData)
    if not info.CanPrestige then return false end
    
    playerData.RequiemShards = playerData.RequiemShards - info.Cost
    playerData.Prestiges = playerData.Prestiges + 1
    
    -- Reset rebirths but keep stands
    playerData.Rebirths = 0
    playerData.Level = 1
    playerData.Exp = 0
    playerData.StandPower = 0
    playerData.StandArrows = 5 + playerData.Prestiges * 3
    
    for stat, _ in pairs(playerData.Stats) do
        playerData.Stats[stat] = 1
    end
    for upgrade, _ in pairs(playerData.Upgrades) do
        playerData.Upgrades[upgrade] = 0
    end
    
    playerData.CurrentHP = GameConfig.Combat.BaseHP
    playerData.MaxHP = GameConfig.Combat.BaseHP
    playerData.CurrentArea = 1
    playerData.StandSlots = GameConfig.Progression.BaseStandSlots + playerData.Prestiges * 5
    
    return true, playerData.Prestiges
end

return ShopManager
