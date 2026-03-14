--[[
    QuestManager.lua
    Handles daily quests, story quest progression, and quest rewards
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local QuestData = require(ReplicatedStorage.Modules.QuestData)
local GameConfig = require(ReplicatedStorage.Modules.GameConfig)

local QuestManager = {}

---============================================
--- DAILY QUESTS
---============================================
function QuestManager.RefreshDailyQuests(playerData)
    local currentTime = os.time()
    local refreshInterval = GameConfig.Quests.QuestRefreshTime * 3600
    
    if currentTime - playerData.LastDailyRefresh >= refreshInterval then
        playerData.DailyQuests = {}
        
        for i = 1, GameConfig.Quests.DailyQuestCount do
            local quest = QuestData.GenerateDailyQuest(playerData.Level)
            quest.Id = "daily_" .. i
            table.insert(playerData.DailyQuests, quest)
        end
        
        playerData.LastDailyRefresh = currentTime
        return true
    end
    
    return false
end

function QuestManager.UpdateDailyQuestProgress(playerData, questType, amount)
    if not playerData.DailyQuests then return end
    
    for _, quest in ipairs(playerData.DailyQuests) do
        if quest.Type == questType and not quest.Completed then
            quest.CurrentAmount = (quest.CurrentAmount or 0) + amount
            
            if quest.CurrentAmount >= quest.RequiredAmount then
                quest.Completed = true
            end
        end
    end
end

function QuestManager.ClaimDailyQuestReward(playerData, questIndex)
    if not playerData.DailyQuests then return false end
    
    local quest = playerData.DailyQuests[questIndex]
    if not quest or not quest.Completed then return false end
    if quest.Claimed then return false end
    
    -- Apply rewards
    local rewards = quest.Rewards
    playerData.StandPower = playerData.StandPower + (rewards.Power or 0)
    playerData.Exp = playerData.Exp + (rewards.Exp or 0)
    playerData.StandArrows = playerData.StandArrows + (rewards.Arrows or 0)
    
    quest.Claimed = true
    
    return true, rewards
end

---============================================
--- STORY QUESTS
---============================================
function QuestManager.GetCurrentStoryQuest(playerData)
    local questId = playerData.CurrentStoryQuest
    if not questId then return nil end
    
    return QuestData.GetStoryQuest(questId)
end

function QuestManager.UpdateStoryQuestProgress(playerData, questType, amount, specificTarget)
    local currentQuest = QuestManager.GetCurrentStoryQuest(playerData)
    if not currentQuest then return false end
    
    -- Check if quest type matches
    if currentQuest.Type ~= questType then return false end
    
    -- Check specific enemy target for kill quests
    if currentQuest.RequiredEnemy and specificTarget ~= currentQuest.RequiredEnemy then
        return false
    end
    
    -- For level-up quests, check current level
    if questType == QuestData.Types.LEVEL_UP then
        return playerData.Level >= currentQuest.RequiredAmount
    end
    
    -- For earn quests, check total earned
    if questType == QuestData.Types.EARN then
        return playerData.TotalPowerEarned >= currentQuest.RequiredAmount
    end
    
    -- Track progress in a separate field
    if not playerData._storyProgress then
        playerData._storyProgress = {}
    end
    
    local progressKey = currentQuest.Id
    playerData._storyProgress[progressKey] = (playerData._storyProgress[progressKey] or 0) + amount
    
    return playerData._storyProgress[progressKey] >= currentQuest.RequiredAmount
end

function QuestManager.CheckStoryQuestComplete(playerData)
    local currentQuest = QuestManager.GetCurrentStoryQuest(playerData)
    if not currentQuest then return false end
    
    -- Level-up type
    if currentQuest.Type == QuestData.Types.LEVEL_UP then
        return playerData.Level >= currentQuest.RequiredAmount
    end
    
    -- Earn type
    if currentQuest.Type == QuestData.Types.EARN then
        return playerData.TotalPowerEarned >= currentQuest.RequiredAmount
    end
    
    -- Other types use progress tracking
    if not playerData._storyProgress then return false end
    local progress = playerData._storyProgress[currentQuest.Id] or 0
    
    return progress >= currentQuest.RequiredAmount
end

function QuestManager.CompleteStoryQuest(playerData)
    local currentQuest = QuestManager.GetCurrentStoryQuest(playerData)
    if not currentQuest then return false end
    
    if not QuestManager.CheckStoryQuestComplete(playerData) then
        return false
    end
    
    -- Apply rewards
    local rewards = currentQuest.Rewards
    playerData.StandPower = playerData.StandPower + (rewards.Power or 0)
    playerData.Exp = playerData.Exp + (rewards.Exp or 0)
    playerData.StandArrows = playerData.StandArrows + (rewards.Arrows or 0)
    
    -- Grant stand reward if applicable
    local standReward = rewards.Stand
    
    -- Grant title
    if rewards.Title then
        playerData.Title = rewards.Title
    end
    
    -- Mark as completed
    if not playerData.CompletedStoryQuests then
        playerData.CompletedStoryQuests = {}
    end
    table.insert(playerData.CompletedStoryQuests, currentQuest.Id)
    
    -- Advance to next quest
    playerData.CurrentStoryQuest = currentQuest.NextQuest
    
    -- Clean up progress
    if playerData._storyProgress then
        playerData._storyProgress[currentQuest.Id] = nil
    end
    
    return true, rewards, standReward
end

---============================================
--- QUEST PROGRESS GETTERS
---============================================
function QuestManager.GetStoryQuestProgress(playerData)
    local currentQuest = QuestManager.GetCurrentStoryQuest(playerData)
    if not currentQuest then return nil end
    
    local current = 0
    local required = currentQuest.RequiredAmount
    
    if currentQuest.Type == QuestData.Types.LEVEL_UP then
        current = playerData.Level
    elseif currentQuest.Type == QuestData.Types.EARN then
        current = playerData.TotalPowerEarned
    else
        current = (playerData._storyProgress and playerData._storyProgress[currentQuest.Id]) or 0
    end
    
    return {
        Quest = currentQuest,
        Current = math.min(current, required),
        Required = required,
        Progress = math.min(1, current / required),
        Complete = current >= required,
    }
end

function QuestManager.GetDailyQuestsInfo(playerData)
    local quests = {}
    
    if playerData.DailyQuests then
        for i, quest in ipairs(playerData.DailyQuests) do
            table.insert(quests, {
                Index = i,
                Name = quest.Name,
                Type = quest.Type,
                Current = quest.CurrentAmount or 0,
                Required = quest.RequiredAmount,
                Progress = math.min(1, (quest.CurrentAmount or 0) / quest.RequiredAmount),
                Completed = quest.Completed or false,
                Claimed = quest.Claimed or false,
                Rewards = quest.Rewards,
                Difficulty = quest.Difficulty,
            })
        end
    end
    
    return quests
end

return QuestManager
