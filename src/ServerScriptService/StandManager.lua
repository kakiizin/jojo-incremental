--[[
    StandManager.lua
    Handles Stand Arrow pulls (gacha), Stand evolution, and Stand-related logic
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local StandData = require(ReplicatedStorage.Modules.StandData)
local GameConfig = require(ReplicatedStorage.Modules.GameConfig)

local StandManager = {}

---============================================
--- STAND ARROW PULL (GACHA SYSTEM)
---============================================
function StandManager.PullStand(playerData, pullType)
    -- pullType: "normal", "rare", "legendary"
    local luck = GameConfig.StandArrow.BaseLuck + (playerData.Upgrades.LuckBoost or 0) * GameConfig.StandArrow.LuckBonusScale
    local rebirthBonus = playerData.Rebirths * 0.01
    
    -- Determine rarity
    local roll = math.random() - luck - rebirthBonus
    local rarity = 1
    
    -- Check pity
    playerData.PityCounter = (playerData.PityCounter or 0) + 1
    if playerData.PityCounter >= GameConfig.StandArrow.PityCounter then
        rarity = GameConfig.StandArrow.PityRarity
        playerData.PityCounter = 0
    else
        -- Normal roll with rarity thresholds
        if pullType == "legendary" then
            -- Guaranteed Legendary+
            local legendaryRoll = math.random()
            if legendaryRoll < 0.2 then
                rarity = 7
            elseif legendaryRoll < 0.5 then
                rarity = 6
            else
                rarity = 5
            end
        elseif pullType == "rare" then
            -- Guaranteed Rare+
            if roll < 0.003 + luck then
                rarity = 7
            elseif roll < 0.015 + luck then
                rarity = 6
            elseif roll < 0.05 + luck then
                rarity = 5
            elseif roll < 0.15 + luck then
                rarity = 4
            else
                rarity = 3
            end
        else
            -- Normal pull
            if roll < 0.003 + luck then
                rarity = 7
            elseif roll < 0.012 + luck then
                rarity = 6
            elseif roll < 0.035 + luck then
                rarity = 5
            elseif roll < 0.07 + luck then
                rarity = 4
            elseif roll < 0.13 + luck then
                rarity = 3
            elseif roll < 0.25 + luck then
                rarity = 2
            else
                rarity = 1
            end
        end
        
        -- Reset pity on high rarity
        if rarity >= 5 then
            playerData.PityCounter = 0
        end
    end
    
    -- Get stands of this rarity
    local standsOfRarity = StandData.GetStandsByRarity(rarity)
    
    -- Filter out evolution-only stands (ones you can't get from arrows)
    local pullableStands = {}
    for _, standName in ipairs(standsOfRarity) do
        local stand = StandData.Stands[standName]
        -- Don't include stands that are evolutions of other stands
        local isEvolutionOnly = false
        for _, otherStand in pairs(StandData.Stands) do
            if otherStand.Evolution == standName then
                isEvolutionOnly = true
                break
            end
        end
        if not isEvolutionOnly then
            table.insert(pullableStands, standName)
        end
    end
    
    -- If no pullable stands at this rarity, fall back
    if #pullableStands == 0 then
        pullableStands = StandData.GetStandsByRarity(math.max(1, rarity - 1))
    end
    
    if #pullableStands == 0 then
        return nil, "no_stands_available"
    end
    
    -- Random selection
    local chosenStand = pullableStands[math.random(1, #pullableStands)]
    
    return chosenStand, rarity
end

---============================================
--- MULTI-PULL (10x)
---============================================
function StandManager.MultiPull(playerData)
    local results = {}
    
    for i = 1, 10 do
        local pullType = "normal"
        -- 10th pull is guaranteed rare+
        if i == 10 then
            pullType = "rare"
        end
        
        local standName, rarity = StandManager.PullStand(playerData, pullType)
        if standName then
            table.insert(results, {Stand = standName, Rarity = rarity})
        end
    end
    
    return results
end

---============================================
--- STAND EVOLUTION
---============================================
function StandManager.CanEvolve(playerData, standName)
    local standInfo = StandData.Stands[standName]
    if not standInfo then return false, "stand_not_found" end
    if not standInfo.Evolution then return false, "no_evolution" end
    
    -- Check if player has this stand
    local playerStand = playerData.Stands[standName]
    if not playerStand then return false, "not_owned" end
    
    -- Evolution requirements: Stand must be max level
    if playerStand.Level < GameConfig.Progression.MaxStandLevel then
        return false, "level_too_low"
    end
    
    -- Check for Requiem Arrow (special evolution item)
    local evolvedStand = StandData.Stands[standInfo.Evolution]
    if evolvedStand and evolvedStand.Rarity >= 6 then
        -- Need Requiem Shards for high-tier evolutions
        if playerData.RequiemShards < 10 then
            return false, "need_requiem_shards"
        end
    end
    
    return true, standInfo.Evolution
end

function StandManager.EvolveStand(playerData, standName)
    local canEvolve, result = StandManager.CanEvolve(playerData, standName)
    if not canEvolve then return false, result end
    
    local evolutionName = result
    local standInfo = StandData.Stands[standName]
    local evolvedStand = StandData.Stands[evolutionName]
    
    -- Deduct Requiem Shards if needed
    if evolvedStand and evolvedStand.Rarity >= 6 then
        playerData.RequiemShards = playerData.RequiemShards - 10
    end
    
    -- Remove old stand
    local oldLevel = playerData.Stands[standName].Level
    playerData.Stands[standName] = nil
    
    -- Add evolved stand (starts at half the old level, minimum 1)
    playerData.Stands[evolutionName] = {
        Level = math.max(1, math.floor(oldLevel / 2)),
        Exp = 0,
    }
    
    -- Update equipped stand
    if playerData.EquippedStand == standName then
        playerData.EquippedStand = evolutionName
    end
    
    return true, evolutionName
end

---============================================
--- STAND STAT CALCULATION
---============================================
function StandManager.GetStandPower(playerData)
    local equippedStand = playerData.EquippedStand
    if not equippedStand then return 0 end
    
    local standInfo = StandData.Stands[equippedStand]
    if not standInfo then return 0 end
    
    local standLevel = 1
    if playerData.Stands[equippedStand] then
        standLevel = playerData.Stands[equippedStand].Level
    end
    
    local stats = StandData.GetEffectiveStats(equippedStand, standLevel)
    if not stats then return 0 end
    
    -- Total power is sum of all stats
    local totalPower = 0
    for _, value in pairs(stats) do
        totalPower = totalPower + value
    end
    
    return totalPower
end

function StandManager.GetClickMultiplier(playerData)
    local equippedStand = playerData.EquippedStand
    local multiplier = 1.0
    
    if equippedStand then
        local standInfo = StandData.Stands[equippedStand]
        if standInfo and standInfo.PassiveBonus and standInfo.PassiveBonus.ClickMultiplier then
            multiplier = standInfo.PassiveBonus.ClickMultiplier
        end
    end
    
    -- Add upgrade multiplier
    local upgradeBonus = (playerData.Upgrades.ClickMultiplier or 0) * 0.1
    multiplier = multiplier + upgradeBonus
    
    -- Add rebirth bonus
    multiplier = multiplier * (1 + playerData.Rebirths * 0.1)
    
    return multiplier
end

function StandManager.GetAutoClickSpeed(playerData)
    local speed = playerData.Upgrades.AutoClick or 0
    
    -- Add stand bonus
    local equippedStand = playerData.EquippedStand
    if equippedStand then
        local standInfo = StandData.Stands[equippedStand]
        if standInfo and standInfo.PassiveBonus and standInfo.PassiveBonus.AutoClickSpeed then
            speed = speed + standInfo.PassiveBonus.AutoClickSpeed
        end
    end
    
    return speed
end

function StandManager.GetCritStats(playerData)
    local critChance = GameConfig.Combat.BaseCritChance
    local critDamage = GameConfig.Combat.BaseCritDamage
    
    -- Upgrade bonuses
    critChance = critChance + (playerData.Upgrades.CritChance or 0) * 0.01
    critDamage = critDamage + (playerData.Upgrades.CritDamage or 0) * 0.1
    
    -- Stand bonuses
    local equippedStand = playerData.EquippedStand
    if equippedStand then
        local standInfo = StandData.Stands[equippedStand]
        if standInfo and standInfo.PassiveBonus then
            critChance = critChance + (standInfo.PassiveBonus.CritChance or 0)
            critDamage = critDamage + (standInfo.PassiveBonus.CritDamage or 0)
        end
    end
    
    -- Precision stat bonus
    critChance = critChance + (playerData.Stats.Precision or 0) * GameConfig.Combat.PrecisionCritScale
    
    return math.min(critChance, 0.75), critDamage
end

---============================================
--- STAND COLLECTION STATS
---============================================
function StandManager.GetCollectionProgress(playerData)
    local owned = 0
    local total = StandData.GetStandCount()
    
    for _ in pairs(playerData.Stands) do
        owned = owned + 1
    end
    
    return owned, total
end

function StandManager.GetStandsByRarityOwned(playerData)
    local result = {}
    for i = 1, 7 do
        result[i] = 0
    end
    
    for standName, _ in pairs(playerData.Stands) do
        local standInfo = StandData.Stands[standName]
        if standInfo then
            result[standInfo.Rarity] = (result[standInfo.Rarity] or 0) + 1
        end
    end
    
    return result
end

return StandManager
