--[[
    ItemData.lua
    Items, consumables, and collectibles for JoJo Incremental
]]

local ItemData = {}

---============================================
--- ITEM TYPES
---============================================
ItemData.Types = {
    ARROW = "Arrow",
    CONSUMABLE = "Consumable",
    MATERIAL = "Material",
    SPECIAL = "Special",
}

---============================================
--- ITEMS
---============================================
ItemData.Items = {
    -- Arrows
    ["Stand Arrow"] = {
        Name = "Stand Arrow",
        Type = ItemData.Types.ARROW,
        Rarity = 3,
        Description = "A mysterious arrow that can awaken a Stand. Use to pull a random Stand.",
        Effect = "StandPull",
        Value = 0,
    },
    ["Requiem Arrow"] = {
        Name = "Requiem Arrow",
        Type = ItemData.Types.ARROW,
        Rarity = 6,
        Description = "A special arrow that can evolve a Stand to its Requiem form.",
        Effect = "StandEvolve",
        Value = 0,
    },
    ["Beetle Arrow"] = {
        Name = "Beetle Arrow",
        Type = ItemData.Types.ARROW,
        Rarity = 4,
        Description = "An ancient arrow with increased chance for rare Stands.",
        Effect = "StandPullRare",
        Value = 0,
    },
    ["Heaven Arrow"] = {
        Name = "Heaven Arrow",
        Type = ItemData.Types.ARROW,
        Rarity = 7,
        Description = "An arrow from Over Heaven. Guaranteed Legendary+ Stand.",
        Effect = "StandPullLegendary",
        Value = 0,
    },

    -- Consumables
    ["Hamon Cola"] = {
        Name = "Hamon Cola",
        Type = ItemData.Types.CONSUMABLE,
        Rarity = 1,
        Description = "A refreshing drink infused with Hamon energy. Heals 25% HP.",
        Effect = "Heal",
        Value = 0.25,
    },
    ["Speedwagon Foundation Kit"] = {
        Name = "Speedwagon Foundation Kit",
        Type = ItemData.Types.CONSUMABLE,
        Rarity = 2,
        Description = "A medical kit from the Speedwagon Foundation. Heals 50% HP.",
        Effect = "Heal",
        Value = 0.50,
    },
    ["DIO's Blood"] = {
        Name = "DIO's Blood",
        Type = ItemData.Types.CONSUMABLE,
        Rarity = 4,
        Description = "A vial of DIO's vampire blood. Full heal + 2x damage for 60s.",
        Effect = "FullHealAndBuff",
        Value = 60,
    },
    ["Red Stone of Aja"] = {
        Name = "Red Stone of Aja",
        Type = ItemData.Types.CONSUMABLE,
        Rarity = 5,
        Description = "The Super Aja. 3x click power for 120 seconds.",
        Effect = "ClickBuff",
        Value = 3.0,
        Duration = 120,
    },
    ["Rokakaka Fruit"] = {
        Name = "Rokakaka Fruit",
        Type = ItemData.Types.CONSUMABLE,
        Rarity = 3,
        Description = "A mysterious fruit. Removes your current Stand and gives full refund.",
        Effect = "StandRemove",
        Value = 0,
    },
    ["Locacaca Fruit"] = {
        Name = "Locacaca Fruit",
        Type = ItemData.Types.CONSUMABLE,
        Rarity = 5,
        Description = "New Locacaca. Allows you to fuse two Stands temporarily.",
        Effect = "StandFuse",
        Value = 300,
    },

    -- Materials
    ["Stone Mask Fragment"] = {
        Name = "Stone Mask Fragment",
        Type = ItemData.Types.MATERIAL,
        Rarity = 2,
        Description = "A fragment of the Stone Mask. Collect 10 to craft a Stone Mask.",
        Effect = "Craft",
        Value = 10,
    },
    ["Corpse Part"] = {
        Name = "Corpse Part",
        Type = ItemData.Types.MATERIAL,
        Rarity = 5,
        Description = "A part of the Holy Corpse from SBR. Very valuable.",
        Effect = "Craft",
        Value = 100,
    },
    ["Stand Disc"] = {
        Name = "Stand Disc",
        Type = ItemData.Types.MATERIAL,
        Rarity = 3,
        Description = "A disc containing Stand data. Used to upgrade Stands.",
        Effect = "StandUpgrade",
        Value = 1,
    },
    ["Memory Disc"] = {
        Name = "Memory Disc",
        Type = ItemData.Types.MATERIAL,
        Rarity = 2,
        Description = "A disc containing memories. Gives bonus EXP when used.",
        Effect = "ExpBoost",
        Value = 500,
    },

    -- Special
    ["Green Baby"] = {
        Name = "Green Baby",
        Type = ItemData.Types.SPECIAL,
        Rarity = 6,
        Description = "A mysterious baby born from DIO's bone. Required for Heaven evolution.",
        Effect = "HeavenEvolution",
        Value = 0,
    },
    ["Holy Corpse (Complete)"] = {
        Name = "Holy Corpse (Complete)",
        Type = ItemData.Types.SPECIAL,
        Rarity = 7,
        Description = "The complete Holy Corpse. Grants Love Train ability.",
        Effect = "LoveTrain",
        Value = 0,
    },
    ["Requiem Shard"] = {
        Name = "Requiem Shard",
        Type = ItemData.Types.SPECIAL,
        Rarity = 4,
        Description = "A shard of Requiem energy. Used in prestige system.",
        Effect = "Prestige",
        Value = 1,
    },
}

---============================================
--- HELPER FUNCTIONS
---============================================

function ItemData.GetItemsByType(itemType)
    local result = {}
    for name, data in pairs(ItemData.Items) do
        if data.Type == itemType then
            result[name] = data
        end
    end
    return result
end

function ItemData.GetItemsByRarity(rarity)
    local result = {}
    for name, data in pairs(ItemData.Items) do
        if data.Rarity == rarity then
            result[name] = data
        end
    end
    return result
end

return ItemData
