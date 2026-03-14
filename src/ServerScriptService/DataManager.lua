--[[
    DataManager.lua
    Handles player data saving/loading with DataStoreService
    Manages all persistent player data for JoJo Incremental
]]

local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local GameConfig = require(game.ReplicatedStorage.Modules.GameConfig)

local DataManager = {}
DataManager.__index = DataManager

-- DataStore references
local PlayerDataStore = DataStoreService:GetDataStore("JoJoIncremental_PlayerData_v1")
local BackupDataStore = DataStoreService:GetDataStore("JoJoIncremental_Backup_v1")

-- Session cache
local SessionData = {}
local DataLoaded = {}

---============================================
--- DEFAULT PLAYER DATA TEMPLATE
---============================================
local function GetDefaultData()
    return {
        -- Version for migration
        Version = 1,
        
        -- Basic info
        Level = 1,
        Exp = 0,
        Title = "New Stand User",
        
        -- Currencies
        StandPower = 0,
        StandArrows = 3,  -- Start with 3 arrows
        RequiemShards = 0,
        
        -- Stats (upgradeable)
        Stats = {
            Power = 1,
            Speed = 1,
            Durability = 1,
            Range = 1,
            Precision = 1,
            Potential = 1,
        },
        
        -- Stand inventory
        EquippedStand = nil,
        Stands = {},  -- {[standName] = {Level = 1, Exp = 0}}
        StandSlots = 5,
        
        -- Incremental upgrades
        Upgrades = {
            ClickPower = 0,
            AutoClick = 0,
            ClickMultiplier = 0,
            StandExpBoost = 0,
            LuckBoost = 0,
            CritChance = 0,
            CritDamage = 0,
            AutoPowerGen = 0,
            StandSlot = 0,
            ArrowFinder = 0,
        },
        
        -- Progression
        Rebirths = 0,
        Prestiges = 0,
        TotalClicks = 0,
        TotalPowerEarned = 0,
        TotalEnemiesDefeated = 0,
        TotalBossesDefeated = 0,
        TotalArrowsUsed = 0,
        HighestDamage = 0,
        
        -- Combat
        CurrentHP = 100,
        MaxHP = 100,
        CurrentArea = 1,
        AutoCombat = false,
        
        -- Quests
        CurrentStoryQuest = "story_1_1",
        DailyQuests = {},
        LastDailyRefresh = 0,
        CompletedStoryQuests = {},
        
        -- Daily login
        LastLoginDay = 0,
        LoginStreak = 0,
        TotalLogins = 0,
        
        -- Stand Arrow pity counter
        PityCounter = 0,
        
        -- Inventory
        Items = {},
        
        -- Settings
        Settings = {
            MusicEnabled = true,
            SFXEnabled = true,
            ShowDamageNumbers = true,
            AutoSave = true,
        },
        
        -- Timestamps
        LastSaveTime = 0,
        FirstJoinTime = 0,
        TotalPlayTime = 0,
    }
end

---============================================
--- DATA LOADING
---============================================
function DataManager.LoadData(player)
    local userId = player.UserId
    local key = "Player_" .. tostring(userId)
    
    local success, data = pcall(function()
        return PlayerDataStore:GetAsync(key)
    end)
    
    if success and data then
        -- Merge with defaults (handles new fields)
        local defaultData = GetDefaultData()
        for k, v in pairs(defaultData) do
            if data[k] == nil then
                data[k] = v
            end
        end
        -- Merge nested tables
        if type(defaultData.Stats) == "table" then
            for k, v in pairs(defaultData.Stats) do
                if data.Stats[k] == nil then
                    data.Stats[k] = v
                end
            end
        end
        if type(defaultData.Upgrades) == "table" then
            for k, v in pairs(defaultData.Upgrades) do
                if data.Upgrades[k] == nil then
                    data.Upgrades[k] = v
                end
            end
        end
        if type(defaultData.Settings) == "table" then
            for k, v in pairs(defaultData.Settings) do
                if data.Settings[k] == nil then
                    data.Settings[k] = v
                end
            end
        end
        
        SessionData[userId] = data
    else
        -- New player
        local newData = GetDefaultData()
        newData.FirstJoinTime = os.time()
        SessionData[userId] = newData
    end
    
    -- Calculate offline progress
    DataManager.CalculateOfflineProgress(player)
    
    -- Mark data as loaded
    DataLoaded[userId] = true
    
    return SessionData[userId]
end

---============================================
--- DATA SAVING
---============================================
function DataManager.SaveData(player)
    local userId = player.UserId
    local data = SessionData[userId]
    
    if not data then return false end
    
    data.LastSaveTime = os.time()
    
    local success, err = pcall(function()
        PlayerDataStore:SetAsync("Player_" .. tostring(userId), data)
    end)
    
    if not success then
        warn("[DataManager] Failed to save data for " .. player.Name .. ": " .. tostring(err))
        -- Try backup
        pcall(function()
            BackupDataStore:SetAsync("Backup_" .. tostring(userId), data)
        end)
        return false
    end
    
    return true
end

---============================================
--- DATA ACCESS
---============================================
function DataManager.GetData(player)
    local userId = player.UserId
    return SessionData[userId]
end

function DataManager.IsDataLoaded(player)
    return DataLoaded[player.UserId] == true
end

function DataManager.SetValue(player, key, value)
    local data = SessionData[player.UserId]
    if data then
        data[key] = value
    end
end

function DataManager.GetValue(player, key)
    local data = SessionData[player.UserId]
    if data then
        return data[key]
    end
    return nil
end

function DataManager.IncrementValue(player, key, amount)
    local data = SessionData[player.UserId]
    if data and type(data[key]) == "number" then
        data[key] = data[key] + amount
    end
end

---============================================
--- STAND MANAGEMENT
---============================================
function DataManager.AddStand(player, standName)
    local data = SessionData[player.UserId]
    if not data then return false end
    
    -- Check if already has this stand
    if data.Stands[standName] then
        -- Duplicate: give exp bonus
        data.Stands[standName].Exp = data.Stands[standName].Exp + (data.Stands[standName].Level * 50)
        data.StandPower = data.StandPower + 100
        return true, "duplicate"
    end
    
    -- Check slots
    local standCount = 0
    for _ in pairs(data.Stands) do standCount = standCount + 1 end
    if standCount >= data.StandSlots then
        return false, "no_slots"
    end
    
    data.Stands[standName] = {Level = 1, Exp = 0}
    
    -- Auto-equip if no stand equipped
    if not data.EquippedStand then
        data.EquippedStand = standName
    end
    
    return true, "new"
end

function DataManager.RemoveStand(player, standName)
    local data = SessionData[player.UserId]
    if not data then return false end
    
    if data.Stands[standName] then
        data.Stands[standName] = nil
        if data.EquippedStand == standName then
            data.EquippedStand = nil
            -- Auto-equip first available
            for name, _ in pairs(data.Stands) do
                data.EquippedStand = name
                break
            end
        end
        return true
    end
    return false
end

function DataManager.EquipStand(player, standName)
    local data = SessionData[player.UserId]
    if not data then return false end
    
    if data.Stands[standName] then
        data.EquippedStand = standName
        return true
    end
    return false
end

function DataManager.LevelUpStand(player, standName, expAmount)
    local data = SessionData[player.UserId]
    if not data or not data.Stands[standName] then return false end
    
    local stand = data.Stands[standName]
    stand.Exp = stand.Exp + expAmount
    
    -- Check level up
    local maxLevel = GameConfig.Progression.MaxStandLevel
    while stand.Level < maxLevel do
        local required = stand.Level * 100 * (1 + stand.Level * 0.1)
        if stand.Exp >= required then
            stand.Exp = stand.Exp - required
            stand.Level = stand.Level + 1
        else
            break
        end
    end
    
    return true
end

---============================================
--- UPGRADE SYSTEM
---============================================
function DataManager.GetUpgradeLevel(player, upgradeName)
    local data = SessionData[player.UserId]
    if data and data.Upgrades[upgradeName] then
        return data.Upgrades[upgradeName]
    end
    return 0
end

function DataManager.BuyUpgrade(player, upgradeIndex)
    local data = SessionData[player.UserId]
    if not data then return false, "no_data" end
    
    local upgradeConfig = GameConfig.Shop.Upgrades[upgradeIndex]
    if not upgradeConfig then return false, "invalid_upgrade" end
    
    local currentLevel = data.Upgrades[upgradeConfig.Effect] or 0
    if currentLevel >= upgradeConfig.MaxLevel then return false, "max_level" end
    
    local cost = GameConfig.CalculateCost(upgradeConfig.BaseCost, upgradeConfig.CostMultiplier, currentLevel)
    if data.StandPower < cost then return false, "not_enough" end
    
    data.StandPower = data.StandPower - cost
    data.Upgrades[upgradeConfig.Effect] = currentLevel + 1
    
    -- Apply immediate effects
    if upgradeConfig.Effect == "StandSlot" then
        data.StandSlots = data.StandSlots + 1
    end
    
    return true, "success"
end

---============================================
--- REBIRTH SYSTEM
---============================================
function DataManager.CanRebirth(player)
    local data = SessionData[player.UserId]
    if not data then return false end
    
    local cost = GameConfig.Economy.RebirthBaseCost * (GameConfig.Economy.RebirthCostMultiplier ^ data.Rebirths)
    return data.StandPower >= cost, cost
end

function DataManager.DoRebirth(player)
    local data = SessionData[player.UserId]
    if not data then return false end
    
    local canRebirth, cost = DataManager.CanRebirth(player)
    if not canRebirth then return false end
    
    -- Calculate rebirth bonuses
    local rebirthLevel = data.Rebirths + 1
    local bonusMultiplier = GameConfig.Economy.RebirthBonusMultiplier ^ rebirthLevel
    
    -- Award rebirth currency
    data.RequiemShards = data.RequiemShards + rebirthLevel
    
    -- Reset progress but keep stands and some upgrades
    data.Level = 1
    data.Exp = 0
    data.StandPower = 0
    data.CurrentHP = GameConfig.Combat.BaseHP
    data.MaxHP = GameConfig.Combat.BaseHP
    data.CurrentArea = 1
    
    -- Reset stats
    for stat, _ in pairs(data.Stats) do
        data.Stats[stat] = 1
    end
    
    -- Reset upgrades
    for upgrade, _ in pairs(data.Upgrades) do
        data.Upgrades[upgrade] = 0
    end
    
    -- Keep stands, arrows, and certain things
    data.Rebirths = rebirthLevel
    data.StandArrows = data.StandArrows + rebirthLevel
    data.StandSlots = GameConfig.Progression.BaseStandSlots + rebirthLevel
    
    -- Check rebirth milestone rewards
    local rewards = GameConfig.Progression.RebirthRewards[rebirthLevel]
    if rewards then
        data.StandArrows = data.StandArrows + (rewards.Arrows or 0)
        data.StandSlots = data.StandSlots + (rewards.StandSlots or 0)
        if rewards.Title then
            data.Title = rewards.Title
        end
    end
    
    return true, rebirthLevel
end

---============================================
--- OFFLINE PROGRESS
---============================================
function DataManager.CalculateOfflineProgress(player)
    local data = SessionData[player.UserId]
    if not data or data.LastSaveTime == 0 then return end
    
    local currentTime = os.time()
    local offlineTime = currentTime - data.LastSaveTime
    
    -- Cap offline time
    offlineTime = math.min(offlineTime, GameConfig.Time.MaxOfflineTime)
    
    if offlineTime < 60 then return end -- At least 1 minute
    
    local efficiency = GameConfig.Time.OfflineEfficiency
    local autoClickLevel = data.Upgrades.AutoClick or 0
    local autoPowerLevel = data.Upgrades.AutoPowerGen or 0
    
    -- Calculate offline earnings
    local clicksPerSecond = autoClickLevel
    local powerPerSecond = autoPowerLevel * 5
    
    -- Get stand bonuses
    local standBonus = 1
    -- (Simplified - in full version this would check equipped stand passives)
    
    local totalOfflinePower = math.floor((clicksPerSecond + powerPerSecond) * offlineTime * efficiency * standBonus)
    
    if totalOfflinePower > 0 then
        data.StandPower = data.StandPower + totalOfflinePower
        data.TotalPowerEarned = data.TotalPowerEarned + totalOfflinePower
    end
    
    -- Store for UI notification
    data._OfflineEarnings = totalOfflinePower
    data._OfflineTime = offlineTime
end

---============================================
--- DAILY LOGIN
---============================================
function DataManager.CheckDailyLogin(player)
    local data = SessionData[player.UserId]
    if not data then return nil end
    
    local currentDay = math.floor(os.time() / 86400)
    
    if currentDay > data.LastLoginDay then
        -- Check streak
        if currentDay == data.LastLoginDay + 1 then
            data.LoginStreak = math.min(data.LoginStreak + 1, 7)
        else
            data.LoginStreak = 1
        end
        
        data.LastLoginDay = currentDay
        data.TotalLogins = data.TotalLogins + 1
        
        -- Get reward
        local rewardIndex = data.LoginStreak
        local reward = GameConfig.Time.DailyRewards[rewardIndex]
        
        if reward then
            data.StandPower = data.StandPower + reward.Power
            data.StandArrows = data.StandArrows + reward.Arrows
            return reward, data.LoginStreak
        end
    end
    
    return nil
end

---============================================
--- CLEANUP
---============================================
function DataManager.PlayerLeaving(player)
    DataManager.SaveData(player)
    
    local userId = player.UserId
    SessionData[userId] = nil
    DataLoaded[userId] = nil
end

---============================================
--- AUTO-SAVE LOOP
---============================================
function DataManager.StartAutoSave()
    spawn(function()
        while true do
            wait(GameConfig.Time.AutoSaveInterval)
            for _, player in ipairs(Players:GetPlayers()) do
                if DataLoaded[player.UserId] then
                    DataManager.SaveData(player)
                end
            end
        end
    end)
end

return DataManager
