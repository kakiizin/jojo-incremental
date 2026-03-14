--[[
    QuestData.lua
    Quest templates for JoJo Incremental
    Daily quests, story quests, and special challenges
]]

local QuestData = {}

---============================================
--- QUEST TYPES
---============================================
QuestData.Types = {
    CLICK = "Click",
    KILL = "Kill",
    EARN = "Earn",
    LEVEL_UP = "LevelUp",
    EVOLVE = "Evolve",
    PULL = "Pull",
    REBIRTH = "Rebirth",
    REACH_AREA = "ReachArea",
    UPGRADE = "Upgrade",
}

---============================================
--- DAILY QUEST TEMPLATES
---============================================
QuestData.DailyTemplates = {
    -- Click quests
    {
        Type = QuestData.Types.CLICK,
        NameTemplate = "Click {amount} times",
        Amounts = {100, 250, 500, 1000, 2500, 5000, 10000},
        RewardMultiplier = 1.0,
        Difficulty = "Easy",
    },
    {
        Type = QuestData.Types.CLICK,
        NameTemplate = "Power Click: Click {amount} times",
        Amounts = {500, 1000, 2500, 5000, 10000, 25000},
        RewardMultiplier = 1.5,
        Difficulty = "Medium",
    },
    
    -- Kill quests
    {
        Type = QuestData.Types.KILL,
        NameTemplate = "Defeat {amount} enemies",
        Amounts = {5, 10, 25, 50, 100},
        RewardMultiplier = 2.0,
        Difficulty = "Medium",
    },
    {
        Type = QuestData.Types.KILL,
        NameTemplate = "Defeat {amount} bosses",
        Amounts = {1, 3, 5, 10},
        RewardMultiplier = 5.0,
        Difficulty = "Hard",
    },
    
    -- Earn quests
    {
        Type = QuestData.Types.EARN,
        NameTemplate = "Earn {amount} Stand Power",
        Amounts = {1000, 5000, 25000, 100000, 500000},
        RewardMultiplier = 0.5,
        Difficulty = "Easy",
    },
    
    -- Level up quests
    {
        Type = QuestData.Types.LEVEL_UP,
        NameTemplate = "Gain {amount} levels",
        Amounts = {1, 3, 5, 10},
        RewardMultiplier = 3.0,
        Difficulty = "Medium",
    },
    
    -- Pull quests
    {
        Type = QuestData.Types.PULL,
        NameTemplate = "Use {amount} Stand Arrows",
        Amounts = {1, 3, 5, 10},
        RewardMultiplier = 2.0,
        Difficulty = "Medium",
    },
    
    -- Upgrade quests
    {
        Type = QuestData.Types.UPGRADE,
        NameTemplate = "Buy {amount} upgrades",
        Amounts = {1, 3, 5, 10, 25},
        RewardMultiplier = 1.5,
        Difficulty = "Easy",
    },
}

---============================================
--- STORY QUESTS (Main Progression)
---============================================
QuestData.StoryQuests = {
    -- Part 1: Phantom Blood
    {
        Id = "story_1_1",
        Name = "The Stone Mask",
        Description = "Begin your journey. Earn your first 100 Stand Power.",
        Part = 1,
        Type = QuestData.Types.EARN,
        RequiredAmount = 100,
        RequiredLevel = 1,
        Rewards = {Power = 200, Exp = 100},
        NextQuest = "story_1_2",
    },
    {
        Id = "story_1_2",
        Name = "Hamon Training",
        Description = "Click 500 times to master the Ripple.",
        Part = 1,
        Type = QuestData.Types.CLICK,
        RequiredAmount = 500,
        RequiredLevel = 3,
        Rewards = {Power = 500, Exp = 250, Stand = "Hamon"},
        NextQuest = "story_1_3",
    },
    {
        Id = "story_1_3",
        Name = "Defeat Dio!",
        Description = "Defeat the vampire Dio Brando.",
        Part = 1,
        Type = QuestData.Types.KILL,
        RequiredEnemy = "Dio Brando (Vampire)",
        RequiredAmount = 1,
        RequiredLevel = 10,
        Rewards = {Power = 1000, Exp = 500, Arrows = 2},
        NextQuest = "story_2_1",
    },

    -- Part 2: Battle Tendency
    {
        Id = "story_2_1",
        Name = "Pillar Men Awaken",
        Description = "Reach level 15 to face the Pillar Men.",
        Part = 2,
        Type = QuestData.Types.LEVEL_UP,
        RequiredAmount = 15,
        RequiredLevel = 12,
        Rewards = {Power = 2000, Exp = 800},
        NextQuest = "story_2_2",
    },
    {
        Id = "story_2_2",
        Name = "The Ultimate Being",
        Description = "Defeat Kars in his Ultimate Life Form.",
        Part = 2,
        Type = QuestData.Types.KILL,
        RequiredEnemy = "Kars (Ultimate Life Form)",
        RequiredAmount = 1,
        RequiredLevel = 25,
        Rewards = {Power = 5000, Exp = 2000, Arrows = 3, Stand = "Ultimate Hamon"},
        NextQuest = "story_3_1",
    },

    -- Part 3: Stardust Crusaders
    {
        Id = "story_3_1",
        Name = "Stand Awakening",
        Description = "Use a Stand Arrow for the first time.",
        Part = 3,
        Type = QuestData.Types.PULL,
        RequiredAmount = 1,
        RequiredLevel = 20,
        Rewards = {Power = 3000, Exp = 1200, Arrows = 2},
        NextQuest = "story_3_2",
    },
    {
        Id = "story_3_2",
        Name = "Journey to Egypt",
        Description = "Defeat 50 enemies on your way to DIO.",
        Part = 3,
        Type = QuestData.Types.KILL,
        RequiredAmount = 50,
        RequiredLevel = 30,
        Rewards = {Power = 8000, Exp = 3000},
        NextQuest = "story_3_3",
    },
    {
        Id = "story_3_3",
        Name = "DIO's World",
        Description = "Defeat DIO and his Stand The World!",
        Part = 3,
        Type = QuestData.Types.KILL,
        RequiredEnemy = "DIO (The World)",
        RequiredAmount = 1,
        RequiredLevel = 45,
        Rewards = {Power = 20000, Exp = 8000, Arrows = 5},
        NextQuest = "story_4_1",
    },

    -- Part 4: Diamond is Unbreakable
    {
        Id = "story_4_1",
        Name = "Morioh Mystery",
        Description = "Earn 100,000 Stand Power to investigate Morioh.",
        Part = 4,
        Type = QuestData.Types.EARN,
        RequiredAmount = 100000,
        RequiredLevel = 50,
        Rewards = {Power = 30000, Exp = 10000},
        NextQuest = "story_4_2",
    },
    {
        Id = "story_4_2",
        Name = "Kira Must Be Stopped",
        Description = "Defeat Yoshikage Kira!",
        Part = 4,
        Type = QuestData.Types.KILL,
        RequiredEnemy = "Kira Yoshikage",
        RequiredAmount = 1,
        RequiredLevel = 65,
        Rewards = {Power = 50000, Exp = 15000, Arrows = 5},
        NextQuest = "story_4_3",
    },
    {
        Id = "story_4_3",
        Name = "Bites The Dust",
        Description = "Defeat Kira in his Bites The Dust form!",
        Part = 4,
        Type = QuestData.Types.KILL,
        RequiredEnemy = "Kira (Bites The Dust)",
        RequiredAmount = 1,
        RequiredLevel = 75,
        Rewards = {Power = 100000, Exp = 25000, Arrows = 8},
        NextQuest = "story_5_1",
    },

    -- Part 5: Golden Wind
    {
        Id = "story_5_1",
        Name = "Joining Passione",
        Description = "Reach level 85 to join the gang.",
        Part = 5,
        Type = QuestData.Types.LEVEL_UP,
        RequiredAmount = 85,
        RequiredLevel = 80,
        Rewards = {Power = 80000, Exp = 20000},
        NextQuest = "story_5_2",
    },
    {
        Id = "story_5_2",
        Name = "The Boss's Identity",
        Description = "Defeat Diavolo and King Crimson!",
        Part = 5,
        Type = QuestData.Types.KILL,
        RequiredEnemy = "Diavolo",
        RequiredAmount = 1,
        RequiredLevel = 95,
        Rewards = {Power = 200000, Exp = 50000, Arrows = 10},
        NextQuest = "story_6_1",
    },

    -- Part 6: Stone Ocean
    {
        Id = "story_6_1",
        Name = "Prison Break",
        Description = "Click 50,000 times to escape prison.",
        Part = 6,
        Type = QuestData.Types.CLICK,
        RequiredAmount = 50000,
        RequiredLevel = 100,
        Rewards = {Power = 150000, Exp = 40000},
        NextQuest = "story_6_2",
    },
    {
        Id = "story_6_2",
        Name = "Heaven's Plan",
        Description = "Defeat Made in Heaven Pucci!",
        Part = 6,
        Type = QuestData.Types.KILL,
        RequiredEnemy = "Enrico Pucci (Made in Heaven)",
        RequiredAmount = 1,
        RequiredLevel = 150,
        Rewards = {Power = 500000, Exp = 100000, Arrows = 15},
        NextQuest = "story_7_1",
    },

    -- Part 7: Steel Ball Run
    {
        Id = "story_7_1",
        Name = "The Race Begins",
        Description = "Earn 1,000,000 Stand Power during the race.",
        Part = 7,
        Type = QuestData.Types.EARN,
        RequiredAmount = 1000000,
        RequiredLevel = 160,
        Rewards = {Power = 300000, Exp = 80000},
        NextQuest = "story_7_2",
    },
    {
        Id = "story_7_2",
        Name = "Dojyaaan!",
        Description = "Defeat President Funny Valentine!",
        Part = 7,
        Type = QuestData.Types.KILL,
        RequiredEnemy = "Funny Valentine",
        RequiredAmount = 1,
        RequiredLevel = 170,
        Rewards = {Power = 1000000, Exp = 200000, Arrows = 20},
        NextQuest = "story_8_1",
    },

    -- Part 8: Jojolion
    {
        Id = "story_8_1",
        Name = "Who Am I?",
        Description = "Reach level 200.",
        Part = 8,
        Type = QuestData.Types.LEVEL_UP,
        RequiredAmount = 200,
        RequiredLevel = 180,
        Rewards = {Power = 500000, Exp = 150000},
        NextQuest = "story_8_2",
    },
    {
        Id = "story_8_2",
        Name = "Go Beyond",
        Description = "Defeat Tooru and Wonder of U!",
        Part = 8,
        Type = QuestData.Types.KILL,
        RequiredEnemy = "Tooru (Wonder of U)",
        RequiredAmount = 1,
        RequiredLevel = 200,
        Rewards = {Power = 2000000, Exp = 500000, Arrows = 30},
        NextQuest = "story_final",
    },

    -- Final
    {
        Id = "story_final",
        Name = "Over Heaven",
        Description = "Defeat the ultimate boss: Requiem of All Stands!",
        Part = 0,
        Type = QuestData.Types.KILL,
        RequiredEnemy = "Requiem of All Stands",
        RequiredAmount = 1,
        RequiredLevel = 500,
        Rewards = {Power = 10000000, Exp = 2000000, Arrows = 100, Title = "JoJo Legend"},
        NextQuest = nil,
    },
}

---============================================
--- QUEST REWARD CALCULATION
---============================================
function QuestData.CalculateDailyReward(playerLevel, difficulty)
    local baseReward = playerLevel * 100
    local diffMultiplier = 1.0
    
    if difficulty == "Easy" then diffMultiplier = 1.0
    elseif difficulty == "Medium" then diffMultiplier = 1.5
    elseif difficulty == "Hard" then diffMultiplier = 2.5
    elseif difficulty == "Extreme" then diffMultiplier = 5.0
    elseif difficulty == "Impossible" then diffMultiplier = 10.0
    end
    
    return {
        Power = math.floor(baseReward * diffMultiplier),
        Exp = math.floor(baseReward * diffMultiplier * 0.5),
        Arrows = (difficulty == "Hard" or difficulty == "Extreme" or difficulty == "Impossible") and 1 or 0,
    }
end

-- Generate a random daily quest for player level
function QuestData.GenerateDailyQuest(playerLevel)
    local template = QuestData.DailyTemplates[math.random(1, #QuestData.DailyTemplates)]
    local amount = template.Amounts[math.random(1, #template.Amounts)]
    
    -- Scale amount to player level
    local scaledAmount = math.floor(amount * (1 + playerLevel * 0.02))
    
    local quest = {
        Name = string.gsub(template.NameTemplate, "{amount}", tostring(scaledAmount)),
        Type = template.Type,
        RequiredAmount = scaledAmount,
        CurrentAmount = 0,
        Difficulty = template.Difficulty,
        Rewards = QuestData.CalculateDailyReward(playerLevel, template.Difficulty),
        Completed = false,
    }
    
    return quest
end

-- Get story quest by ID
function QuestData.GetStoryQuest(questId)
    for _, quest in ipairs(QuestData.StoryQuests) do
        if quest.Id == questId then
            return quest
        end
    end
    return nil
end

return QuestData
