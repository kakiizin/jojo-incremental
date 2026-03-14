--[[
    MainServer.lua
    Main server-side script for JoJo Incremental
    Handles all RemoteEvent/RemoteFunction communication with clients
    Place this in ServerScriptService
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

-- Load modules
local StandData = require(ReplicatedStorage.Modules.StandData)
local GameConfig = require(ReplicatedStorage.Modules.GameConfig)
local EnemyData = require(ReplicatedStorage.Modules.EnemyData)
local QuestData = require(ReplicatedStorage.Modules.QuestData)

-- Load managers
local DataManager = require(script.Parent.DataManager)
local StandManager = require(script.Parent.StandManager)
local CombatManager = require(script.Parent.CombatManager)
local QuestManager = require(script.Parent.QuestManager)
local ShopManager = require(script.Parent.ShopManager)

---============================================
--- CREATE REMOTE EVENTS & FUNCTIONS
---============================================
local function CreateRemote(className, name)
    local remote = Instance.new(className)
    remote.Name = name
    remote.Parent = ReplicatedStorage
    return remote
end

-- Remote Events (fire and forget)
local Remotes = {
    -- Click
    Click = CreateRemote("RemoteEvent", "RE_Click"),
    
    -- Combat
    StartCombat = CreateRemote("RemoteEvent", "RE_StartCombat"),
    Attack = CreateRemote("RemoteEvent", "RE_Attack"),
    UseAbility = CreateRemote("RemoteEvent", "RE_UseAbility"),
    
    -- Upgrades
    BuyUpgrade = CreateRemote("RemoteEvent", "RE_BuyUpgrade"),
    BuyMaxUpgrade = CreateRemote("RemoteEvent", "RE_BuyMaxUpgrade"),
    UpgradeStat = CreateRemote("RemoteEvent", "RE_UpgradeStat"),
    
    -- Stands
    EquipStand = CreateRemote("RemoteEvent", "RE_EquipStand"),
    RemoveStand = CreateRemote("RemoteEvent", "RE_RemoveStand"),
    EvolveStand = CreateRemote("RemoteEvent", "RE_EvolveStand"),
    
    -- Area
    ChangeArea = CreateRemote("RemoteEvent", "RE_ChangeArea"),
    
    -- Rebirth / Prestige
    Rebirth = CreateRemote("RemoteEvent", "RE_Rebirth"),
    Prestige = CreateRemote("RemoteEvent", "RE_Prestige"),
    
    -- Quests
    ClaimDailyQuest = CreateRemote("RemoteEvent", "RE_ClaimDailyQuest"),
    CompleteStoryQuest = CreateRemote("RemoteEvent", "RE_CompleteStoryQuest"),
    
    -- Data sync (server -> client)
    SyncData = CreateRemote("RemoteEvent", "RE_SyncData"),
    Notification = CreateRemote("RemoteEvent", "RE_Notification"),
    CombatUpdate = CreateRemote("RemoteEvent", "RE_CombatUpdate"),
}

-- Remote Functions (request/response)
local Functions = {
    GetPlayerData = CreateRemote("RemoteFunction", "RF_GetPlayerData"),
    PullStandArrow = CreateRemote("RemoteFunction", "RF_PullStandArrow"),
    MultiPullStandArrow = CreateRemote("RemoteFunction", "RF_MultiPullStandArrow"),
    GetUpgradeInfo = CreateRemote("RemoteFunction", "RF_GetUpgradeInfo"),
    GetStatInfo = CreateRemote("RemoteFunction", "RF_GetStatInfo"),
    GetCombatState = CreateRemote("RemoteFunction", "RF_GetCombatState"),
    GetQuestInfo = CreateRemote("RemoteFunction", "RF_GetQuestInfo"),
    GetRebirthInfo = CreateRemote("RemoteFunction", "RF_GetRebirthInfo"),
    GetPrestigeInfo = CreateRemote("RemoteFunction", "RF_GetPrestigeInfo"),
    GetStandCollection = CreateRemote("RemoteFunction", "RF_GetStandCollection"),
}

---============================================
--- PLAYER JOINING
---============================================
Players.PlayerAdded:Connect(function(player)
    -- Load data
    local data = DataManager.LoadData(player)
    
    -- Check daily login
    local loginReward, streak = DataManager.CheckDailyLogin(player)
    
    -- Refresh daily quests
    QuestManager.RefreshDailyQuests(data)
    
    -- Send initial data to client
    wait(1) -- Brief wait for client to load
    Remotes.SyncData:FireClient(player, data)
    
    -- Send login reward notification
    if loginReward then
        Remotes.Notification:FireClient(player, {
            Type = "DailyLogin",
            Title = "Daily Login Reward! (Day " .. streak .. ")",
            Message = "+" .. loginReward.Power .. " Stand Power, +" .. loginReward.Arrows .. " Arrows!",
            Color = Color3.fromRGB(255, 215, 0),
        })
    end
    
    -- Send offline earnings notification
    if data._OfflineEarnings and data._OfflineEarnings > 0 then
        local hours = math.floor(data._OfflineTime / 3600)
        local minutes = math.floor((data._OfflineTime % 3600) / 60)
        Remotes.Notification:FireClient(player, {
            Type = "OfflineEarnings",
            Title = "Welcome Back!",
            Message = "You earned " .. tostring(data._OfflineEarnings) .. " Stand Power while offline (" .. hours .. "h " .. minutes .. "m)!",
            Color = Color3.fromRGB(100, 200, 255),
        })
        data._OfflineEarnings = nil
        data._OfflineTime = nil
    end
end)

---============================================
--- PLAYER LEAVING
---============================================
Players.PlayerRemoving:Connect(function(player)
    DataManager.PlayerLeaving(player)
end)

---============================================
--- CLICK HANDLER
---============================================
Remotes.Click.OnServerEvent:Connect(function(player)
    local data = DataManager.GetData(player)
    if not data then return end
    
    -- Calculate click value
    local baseClick = GameConfig.Economy.BaseClickPower
    local clickPowerUpgrade = data.Upgrades.ClickPower or 0
    local clickMultiplierUpgrade = data.Upgrades.ClickMultiplier or 0
    
    local clickValue = (baseClick + clickPowerUpgrade) * (1 + clickMultiplierUpgrade * 0.1)
    
    -- Stand multiplier
    clickValue = clickValue * StandManager.GetClickMultiplier(data)
    
    -- Rebirth bonus
    clickValue = clickValue * (1 + data.Rebirths * 0.1)
    
    -- Prestige bonus
    clickValue = clickValue * (1 + data.Prestiges * 0.5)
    
    clickValue = math.floor(math.max(1, clickValue))
    
    -- Apply
    data.StandPower = data.StandPower + clickValue
    data.TotalClicks = data.TotalClicks + 1
    data.TotalPowerEarned = data.TotalPowerEarned + clickValue
    
    -- Update quest progress
    QuestManager.UpdateDailyQuestProgress(data, QuestData.Types.CLICK, 1)
    QuestManager.UpdateStoryQuestProgress(data, QuestData.Types.CLICK, 1)
    
    -- Sync relevant data
    Remotes.SyncData:FireClient(player, {
        StandPower = data.StandPower,
        TotalClicks = data.TotalClicks,
        _ClickValue = clickValue,
    })
end)

---============================================
--- COMBAT HANDLERS
---============================================
Remotes.StartCombat.OnServerEvent:Connect(function(player)
    local data = DataManager.GetData(player)
    if not data then return end
    
    local combatState = CombatManager.StartCombat(data, player.UserId)
    Remotes.CombatUpdate:FireClient(player, {
        Type = "start",
        State = combatState,
    })
end)

Remotes.Attack.OnServerEvent:Connect(function(player)
    local data = DataManager.GetData(player)
    if not data then return end
    
    local result = CombatManager.PlayerAttack(data, player.UserId, nil)
    if result then
        Remotes.CombatUpdate:FireClient(player, result)
        
        -- Update quest progress on kill
        if result.Type == "victory" then
            QuestManager.UpdateDailyQuestProgress(data, QuestData.Types.KILL, 1)
            QuestManager.UpdateStoryQuestProgress(data, QuestData.Types.KILL, 1, result.EnemyName)
            
            -- Sync data after combat
            Remotes.SyncData:FireClient(player, data)
        end
    end
end)

Remotes.UseAbility.OnServerEvent:Connect(function(player, abilityIndex)
    local data = DataManager.GetData(player)
    if not data then return end
    
    if type(abilityIndex) ~= "number" then return end
    abilityIndex = math.clamp(math.floor(abilityIndex), 1, 10)
    
    local result = CombatManager.PlayerAttack(data, player.UserId, abilityIndex)
    if result then
        Remotes.CombatUpdate:FireClient(player, result)
        
        if result.Type == "victory" then
            QuestManager.UpdateDailyQuestProgress(data, QuestData.Types.KILL, 1)
            QuestManager.UpdateStoryQuestProgress(data, QuestData.Types.KILL, 1, result.EnemyName)
            Remotes.SyncData:FireClient(player, data)
        end
    end
end)

---============================================
--- STAND ARROW PULL
---============================================
Functions.PullStandArrow.OnServerInvoke = function(player)
    local data = DataManager.GetData(player)
    if not data then return {Success = false, Message = "Data not loaded"} end
    
    if data.StandArrows < GameConfig.StandArrow.SinglePullCost then
        return {Success = false, Message = "Not enough Stand Arrows!"}
    end
    
    data.StandArrows = data.StandArrows - GameConfig.StandArrow.SinglePullCost
    data.TotalArrowsUsed = data.TotalArrowsUsed + 1
    
    local standName, rarity = StandManager.PullStand(data, "normal")
    if not standName then
        return {Success = false, Message = "No stand available"}
    end
    
    local success, resultType = DataManager.AddStand(player, standName)
    
    -- Quest progress
    QuestManager.UpdateDailyQuestProgress(data, QuestData.Types.PULL, 1)
    QuestManager.UpdateStoryQuestProgress(data, QuestData.Types.PULL, 1)
    
    local standInfo = StandData.Stands[standName]
    local rarityInfo = StandData.RarityInfo[rarity]
    
    return {
        Success = true,
        StandName = standName,
        Rarity = rarity,
        RarityName = rarityInfo and rarityInfo.Name or "Unknown",
        RarityColor = rarityInfo and rarityInfo.Color or Color3.fromRGB(255, 255, 255),
        IsDuplicate = resultType == "duplicate",
        NoSlots = resultType == "no_slots",
        StandInfo = standInfo,
        ArrowsRemaining = data.StandArrows,
    }
end

Functions.MultiPullStandArrow.OnServerInvoke = function(player)
    local data = DataManager.GetData(player)
    if not data then return {Success = false, Message = "Data not loaded"} end
    
    if data.StandArrows < GameConfig.StandArrow.MultiPullCost then
        return {Success = false, Message = "Need " .. GameConfig.StandArrow.MultiPullCost .. " Stand Arrows!"}
    end
    
    data.StandArrows = data.StandArrows - GameConfig.StandArrow.MultiPullCost
    data.TotalArrowsUsed = data.TotalArrowsUsed + GameConfig.StandArrow.MultiPullCost
    
    local results = StandManager.MultiPull(data)
    local pullResults = {}
    
    for _, result in ipairs(results) do
        local success, resultType = DataManager.AddStand(player, result.Stand)
        local standInfo = StandData.Stands[result.Stand]
        local rarityInfo = StandData.RarityInfo[result.Rarity]
        
        table.insert(pullResults, {
            StandName = result.Stand,
            Rarity = result.Rarity,
            RarityName = rarityInfo and rarityInfo.Name or "Unknown",
            RarityColor = rarityInfo and rarityInfo.Color or Color3.fromRGB(255, 255, 255),
            IsDuplicate = resultType == "duplicate",
            StandInfo = standInfo,
        })
    end
    
    QuestManager.UpdateDailyQuestProgress(data, QuestData.Types.PULL, 10)
    QuestManager.UpdateStoryQuestProgress(data, QuestData.Types.PULL, 10)
    
    return {
        Success = true,
        Results = pullResults,
        ArrowsRemaining = data.StandArrows,
    }
end

---============================================
--- UPGRADE HANDLERS
---============================================
Remotes.BuyUpgrade.OnServerEvent:Connect(function(player, upgradeIndex)
    local data = DataManager.GetData(player)
    if not data then return end
    
    if type(upgradeIndex) ~= "number" then return end
    
    local success, message = ShopManager.BuyUpgrade(data, math.floor(upgradeIndex))
    
    if success then
        QuestManager.UpdateDailyQuestProgress(data, QuestData.Types.UPGRADE, 1)
        QuestManager.UpdateStoryQuestProgress(data, QuestData.Types.UPGRADE, 1)
    end
    
    Remotes.SyncData:FireClient(player, data)
    Remotes.Notification:FireClient(player, {
        Type = success and "Success" or "Error",
        Title = success and "Upgrade Purchased!" or "Purchase Failed",
        Message = message,
        Color = success and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(255, 50, 50),
    })
end)

Remotes.BuyMaxUpgrade.OnServerEvent:Connect(function(player, upgradeIndex)
    local data = DataManager.GetData(player)
    if not data then return end
    
    if type(upgradeIndex) ~= "number" then return end
    
    local success, message, count = ShopManager.BuyMaxUpgrade(data, math.floor(upgradeIndex))
    
    if success then
        QuestManager.UpdateDailyQuestProgress(data, QuestData.Types.UPGRADE, count)
    end
    
    Remotes.SyncData:FireClient(player, data)
    Remotes.Notification:FireClient(player, {
        Type = success and "Success" or "Error",
        Title = success and "Upgrades Purchased!" or "Purchase Failed",
        Message = message,
        Color = success and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(255, 50, 50),
    })
end)

Remotes.UpgradeStat.OnServerEvent:Connect(function(player, statName)
    local data = DataManager.GetData(player)
    if not data then return end
    
    if type(statName) ~= "string" then return end
    
    local success, message = ShopManager.UpgradeStat(data, statName)
    
    Remotes.SyncData:FireClient(player, data)
    Remotes.Notification:FireClient(player, {
        Type = success and "Success" or "Error",
        Title = success and "Stat Upgraded!" or "Upgrade Failed",
        Message = message,
        Color = success and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(255, 50, 50),
    })
end)

---============================================
--- STAND HANDLERS
---============================================
Remotes.EquipStand.OnServerEvent:Connect(function(player, standName)
    local data = DataManager.GetData(player)
    if not data then return end
    
    if type(standName) ~= "string" then return end
    
    local success = DataManager.EquipStand(player, standName)
    Remotes.SyncData:FireClient(player, data)
end)

Remotes.RemoveStand.OnServerEvent:Connect(function(player, standName)
    local data = DataManager.GetData(player)
    if not data then return end
    
    if type(standName) ~= "string" then return end
    
    DataManager.RemoveStand(player, standName)
    Remotes.SyncData:FireClient(player, data)
end)

Remotes.EvolveStand.OnServerEvent:Connect(function(player, standName)
    local data = DataManager.GetData(player)
    if not data then return end
    
    if type(standName) ~= "string" then return end
    
    local success, result = StandManager.EvolveStand(data, standName)
    
    Remotes.SyncData:FireClient(player, data)
    
    if success then
        Remotes.Notification:FireClient(player, {
            Type = "Evolution",
            Title = "STAND EVOLVED!",
            Message = standName .. " evolved into " .. result .. "!",
            Color = Color3.fromRGB(255, 215, 0),
        })
    else
        Remotes.Notification:FireClient(player, {
            Type = "Error",
            Title = "Evolution Failed",
            Message = result,
            Color = Color3.fromRGB(255, 50, 50),
        })
    end
end)

---============================================
--- AREA HANDLER
---============================================
Remotes.ChangeArea.OnServerEvent:Connect(function(player, areaIndex)
    local data = DataManager.GetData(player)
    if not data then return end
    
    if type(areaIndex) ~= "number" then return end
    areaIndex = math.clamp(math.floor(areaIndex), 1, #GameConfig.Areas)
    
    local area = GameConfig.Areas[areaIndex]
    if data.Level >= area.RequiredLevel then
        data.CurrentArea = areaIndex
        Remotes.SyncData:FireClient(player, data)
        
        QuestManager.UpdateStoryQuestProgress(data, QuestData.Types.REACH_AREA, areaIndex)
    else
        Remotes.Notification:FireClient(player, {
            Type = "Error",
            Title = "Area Locked",
            Message = "You need Level " .. area.RequiredLevel .. " to enter " .. area.Name,
            Color = Color3.fromRGB(255, 50, 50),
        })
    end
end)

---============================================
--- REBIRTH & PRESTIGE
---============================================
Remotes.Rebirth.OnServerEvent:Connect(function(player)
    local data = DataManager.GetData(player)
    if not data then return end
    
    local success, level = DataManager.DoRebirth(player)
    
    if success then
        Remotes.SyncData:FireClient(player, data)
        Remotes.Notification:FireClient(player, {
            Type = "Rebirth",
            Title = "REBIRTH #" .. level .. "!",
            Message = "You have been reborn! All bonuses increased!",
            Color = Color3.fromRGB(255, 100, 255),
        })
    end
end)

Remotes.Prestige.OnServerEvent:Connect(function(player)
    local data = DataManager.GetData(player)
    if not data then return end
    
    local success, level = ShopManager.DoPrestige(data)
    
    if success then
        Remotes.SyncData:FireClient(player, data)
        Remotes.Notification:FireClient(player, {
            Type = "Prestige",
            Title = "REQUIEM PRESTIGE #" .. level .. "!",
            Message = "You have achieved Requiem! Massive bonuses unlocked!",
            Color = Color3.fromRGB(255, 255, 100),
        })
    end
end)

---============================================
--- QUEST HANDLERS
---============================================
Remotes.ClaimDailyQuest.OnServerEvent:Connect(function(player, questIndex)
    local data = DataManager.GetData(player)
    if not data then return end
    
    if type(questIndex) ~= "number" then return end
    
    local success, rewards = QuestManager.ClaimDailyQuestReward(data, math.floor(questIndex))
    
    if success then
        Remotes.SyncData:FireClient(player, data)
        Remotes.Notification:FireClient(player, {
            Type = "QuestComplete",
            Title = "Quest Reward Claimed!",
            Message = "+" .. (rewards.Power or 0) .. " Power, +" .. (rewards.Exp or 0) .. " EXP",
            Color = Color3.fromRGB(100, 255, 100),
        })
    end
end)

Remotes.CompleteStoryQuest.OnServerEvent:Connect(function(player)
    local data = DataManager.GetData(player)
    if not data then return end
    
    local success, rewards, standReward = QuestManager.CompleteStoryQuest(data)
    
    if success then
        if standReward then
            DataManager.AddStand(player, standReward)
        end
        
        CombatManager.CheckLevelUp(data)
        Remotes.SyncData:FireClient(player, data)
        
        local rewardMsg = "+" .. (rewards.Power or 0) .. " Power"
        if rewards.Arrows and rewards.Arrows > 0 then
            rewardMsg = rewardMsg .. ", +" .. rewards.Arrows .. " Arrows"
        end
        if standReward then
            rewardMsg = rewardMsg .. ", Stand: " .. standReward
        end
        
        Remotes.Notification:FireClient(player, {
            Type = "StoryQuest",
            Title = "Story Quest Complete!",
            Message = rewardMsg,
            Color = Color3.fromRGB(255, 215, 0),
        })
    end
end)

---============================================
--- REMOTE FUNCTIONS (GET DATA)
---============================================
Functions.GetPlayerData.OnServerInvoke = function(player)
    local data = DataManager.GetData(player)
    return data
end

Functions.GetUpgradeInfo.OnServerInvoke = function(player)
    local data = DataManager.GetData(player)
    if not data then return {} end
    return ShopManager.GetUpgradeInfo(data)
end

Functions.GetStatInfo.OnServerInvoke = function(player)
    local data = DataManager.GetData(player)
    if not data then return {} end
    return ShopManager.GetStatUpgradeInfo(data)
end

Functions.GetCombatState.OnServerInvoke = function(player)
    return CombatManager.GetCombatState(player.UserId)
end

Functions.GetQuestInfo.OnServerInvoke = function(player)
    local data = DataManager.GetData(player)
    if not data then return {} end
    
    return {
        Story = QuestManager.GetStoryQuestProgress(data),
        Daily = QuestManager.GetDailyQuestsInfo(data),
    }
end

Functions.GetRebirthInfo.OnServerInvoke = function(player)
    local data = DataManager.GetData(player)
    if not data then return {} end
    return ShopManager.GetRebirthInfo(data)
end

Functions.GetPrestigeInfo.OnServerInvoke = function(player)
    local data = DataManager.GetData(player)
    if not data then return {} end
    return ShopManager.GetPrestigeInfo(data)
end

Functions.GetStandCollection.OnServerInvoke = function(player)
    local data = DataManager.GetData(player)
    if not data then return {} end
    
    local collection = {}
    for standName, standInfo in pairs(StandData.Stands) do
        local owned = data.Stands[standName] ~= nil
        local playerStand = data.Stands[standName]
        
        collection[standName] = {
            Info = standInfo,
            Owned = owned,
            Level = owned and playerStand.Level or 0,
            Exp = owned and playerStand.Exp or 0,
            Equipped = data.EquippedStand == standName,
            RarityInfo = StandData.RarityInfo[standInfo.Rarity],
        }
    end
    
    local owned, total = StandManager.GetCollectionProgress(data)
    
    return {
        Stands = collection,
        Owned = owned,
        Total = total,
    }
end

---============================================
--- AUTO-GENERATION LOOP
---============================================
spawn(function()
    while true do
        wait(1)
        for _, player in ipairs(Players:GetPlayers()) do
            local data = DataManager.GetData(player)
            if data then
                -- Auto click
                local autoClickSpeed = StandManager.GetAutoClickSpeed(data)
                if autoClickSpeed > 0 then
                    local baseClick = GameConfig.Economy.BaseClickPower
                    local clickPowerUpgrade = data.Upgrades.ClickPower or 0
                    local clickMultiplierUpgrade = data.Upgrades.ClickMultiplier or 0
                    
                    local clickValue = (baseClick + clickPowerUpgrade) * (1 + clickMultiplierUpgrade * 0.1)
                    clickValue = clickValue * StandManager.GetClickMultiplier(data)
                    clickValue = clickValue * (1 + data.Rebirths * 0.1)
                    clickValue = clickValue * (1 + data.Prestiges * 0.5)
                    
                    local autoValue = math.floor(clickValue * autoClickSpeed)
                    data.StandPower = data.StandPower + autoValue
                    data.TotalPowerEarned = data.TotalPowerEarned + autoValue
                end
                
                -- Auto power gen
                local autoPowerLevel = data.Upgrades.AutoPowerGen or 0
                if autoPowerLevel > 0 then
                    local autoValue = autoPowerLevel * 5 * (1 + data.Rebirths * 0.1) * (1 + data.Prestiges * 0.5)
                    autoValue = math.floor(autoValue)
                    data.StandPower = data.StandPower + autoValue
                    data.TotalPowerEarned = data.TotalPowerEarned + autoValue
                end
                
                -- Health regen
                if data.CurrentHP < data.MaxHP then
                    local regen = 1
                    if data.EquippedStand then
                        local standInfo = StandData.Stands[data.EquippedStand]
                        if standInfo and standInfo.PassiveBonus and standInfo.PassiveBonus.HealthRegen then
                            regen = regen + standInfo.PassiveBonus.HealthRegen
                        end
                    end
                    data.CurrentHP = math.min(data.MaxHP, data.CurrentHP + regen)
                end
                
                -- Track playtime
                data.TotalPlayTime = (data.TotalPlayTime or 0) + 1
                
                -- Quest: earn type
                QuestManager.UpdateStoryQuestProgress(data, QuestData.Types.EARN, 0)
                QuestManager.UpdateDailyQuestProgress(data, QuestData.Types.EARN, 0)
            end
        end
    end
end)

---============================================
--- PERIODIC DATA SYNC
---============================================
spawn(function()
    while true do
        wait(2)
        for _, player in ipairs(Players:GetPlayers()) do
            local data = DataManager.GetData(player)
            if data then
                Remotes.SyncData:FireClient(player, {
                    StandPower = data.StandPower,
                    StandArrows = data.StandArrows,
                    RequiemShards = data.RequiemShards,
                    Level = data.Level,
                    Exp = data.Exp,
                    CurrentHP = data.CurrentHP,
                    MaxHP = data.MaxHP,
                    Rebirths = data.Rebirths,
                    Prestiges = data.Prestiges,
                    Title = data.Title,
                    EquippedStand = data.EquippedStand,
                    TotalClicks = data.TotalClicks,
                })
            end
        end
    end
end)

---============================================
--- AUTO-SAVE
---============================================
DataManager.StartAutoSave()

---============================================
--- GAME SHUTDOWN
---============================================
game:BindToClose(function()
    for _, player in ipairs(Players:GetPlayers()) do
        DataManager.SaveData(player)
    end
    wait(3)
end)

print("[JoJo Incremental] Server loaded! Total Stands: " .. StandData.GetStandCount())
