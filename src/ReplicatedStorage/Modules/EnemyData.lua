--[[
    EnemyData.lua
    All enemies and bosses for JoJo Incremental
    Enemies from each Part of JoJo's Bizarre Adventure
]]

local EnemyData = {}

EnemyData.Enemies = {
    ---============================================
    --- PART 1 - PHANTOM BLOOD
    ---============================================
    {
        Name = "Zombie",
        Part = 1,
        Type = "Normal",
        BaseLevel = 1,
        BaseHP = 50,
        BaseDamage = 5,
        BaseDefense = 2,
        ExpReward = 10,
        PowerReward = 5,
        Description = "An undead minion created by the Stone Mask.",
    },
    {
        Name = "Jack the Ripper",
        Part = 1,
        Type = "Elite",
        BaseLevel = 5,
        BaseHP = 200,
        BaseDamage = 15,
        BaseDefense = 5,
        ExpReward = 50,
        PowerReward = 30,
        Description = "The infamous serial killer, now a vampire.",
    },
    {
        Name = "Bruford",
        Part = 1,
        Type = "Elite",
        BaseLevel = 8,
        BaseHP = 350,
        BaseDamage = 25,
        BaseDefense = 10,
        ExpReward = 80,
        PowerReward = 50,
        Description = "A noble knight resurrected by Dio.",
    },
    {
        Name = "Tarkus",
        Part = 1,
        Type = "MiniBoss",
        BaseLevel = 10,
        BaseHP = 600,
        BaseDamage = 35,
        BaseDefense = 15,
        ExpReward = 150,
        PowerReward = 100,
        Description = "A massive armored knight zombie.",
    },
    {
        Name = "Dio Brando (Vampire)",
        Part = 1,
        Type = "Boss",
        BaseLevel = 15,
        BaseHP = 1500,
        BaseDamage = 50,
        BaseDefense = 25,
        ExpReward = 500,
        PowerReward = 300,
        ArrowReward = 1,
        Description = "Dio after using the Stone Mask. A powerful vampire!",
    },

    ---============================================
    --- PART 2 - BATTLE TENDENCY
    ---============================================
    {
        Name = "Vampire Minion",
        Part = 2,
        Type = "Normal",
        BaseLevel = 12,
        BaseHP = 100,
        BaseDamage = 12,
        BaseDefense = 5,
        ExpReward = 25,
        PowerReward = 15,
        Description = "A lesser vampire serving the Pillar Men.",
    },
    {
        Name = "Santana",
        Part = 2,
        Type = "Elite",
        BaseLevel = 18,
        BaseHP = 800,
        BaseDamage = 40,
        BaseDefense = 20,
        ExpReward = 200,
        PowerReward = 120,
        Description = "The weakest Pillar Man, but incredibly powerful.",
    },
    {
        Name = "Wamuu",
        Part = 2,
        Type = "Boss",
        BaseLevel = 25,
        BaseHP = 2000,
        BaseDamage = 60,
        BaseDefense = 30,
        ExpReward = 600,
        PowerReward = 400,
        ArrowReward = 1,
        Description = "The honorable Pillar Man warrior. Divine Sandstorm!",
    },
    {
        Name = "Esidisi",
        Part = 2,
        Type = "Boss",
        BaseLevel = 28,
        BaseHP = 1800,
        BaseDamage = 65,
        BaseDefense = 25,
        ExpReward = 550,
        PowerReward = 380,
        ArrowReward = 1,
        Description = "The Pillar Man of boiling blood.",
    },
    {
        Name = "Kars (Ultimate Life Form)",
        Part = 2,
        Type = "Boss",
        BaseLevel = 35,
        BaseHP = 5000,
        BaseDamage = 100,
        BaseDefense = 50,
        ExpReward = 1500,
        PowerReward = 1000,
        ArrowReward = 2,
        Description = "The Ultimate Life Form. Nearly invincible!",
    },

    ---============================================
    --- PART 3 - STARDUST CRUSADERS
    ---============================================
    {
        Name = "Stand User Thug",
        Part = 3,
        Type = "Normal",
        BaseLevel = 20,
        BaseHP = 150,
        BaseDamage = 18,
        BaseDefense = 8,
        ExpReward = 35,
        PowerReward = 20,
        Description = "A minor Stand user working for DIO.",
    },
    {
        Name = "Hol Horse",
        Part = 3,
        Type = "Elite",
        BaseLevel = 30,
        BaseHP = 500,
        BaseDamage = 45,
        BaseDefense = 15,
        ExpReward = 150,
        PowerReward = 100,
        Description = "The 'Emperor' Stand user. Whole horse!",
    },
    {
        Name = "N'Doul",
        Part = 3,
        Type = "Elite",
        BaseLevel = 35,
        BaseHP = 400,
        BaseDamage = 55,
        BaseDefense = 10,
        ExpReward = 180,
        PowerReward = 120,
        Description = "Blind assassin with the water Stand 'Geb'.",
    },
    {
        Name = "Pet Shop",
        Part = 3,
        Type = "Elite",
        BaseLevel = 40,
        BaseHP = 350,
        BaseDamage = 60,
        BaseDefense = 20,
        ExpReward = 200,
        PowerReward = 140,
        Description = "DIO's guard falcon with the ice Stand 'Horus'.",
    },
    {
        Name = "Vanilla Ice",
        Part = 3,
        Type = "MiniBoss",
        BaseLevel = 45,
        BaseHP = 1200,
        BaseDamage = 70,
        BaseDefense = 35,
        ExpReward = 400,
        PowerReward = 250,
        Description = "DIO's most loyal servant with 'Cream'.",
    },
    {
        Name = "DIO (The World)",
        Part = 3,
        Type = "Boss",
        BaseLevel = 50,
        BaseHP = 8000,
        BaseDamage = 120,
        BaseDefense = 60,
        ExpReward = 3000,
        PowerReward = 2000,
        ArrowReward = 3,
        Description = "DIO with The World! ZA WARUDO! TOKI WO TOMARE!",
    },

    ---============================================
    --- PART 4 - DIAMOND IS UNBREAKABLE
    ---============================================
    {
        Name = "Angelo",
        Part = 4,
        Type = "Elite",
        BaseLevel = 55,
        BaseHP = 600,
        BaseDamage = 50,
        BaseDefense = 25,
        ExpReward = 250,
        PowerReward = 160,
        Description = "The water Stand user Aqua Necklace.",
    },
    {
        Name = "Akira Otoishi",
        Part = 4,
        Type = "Elite",
        BaseLevel = 60,
        BaseHP = 800,
        BaseDamage = 65,
        BaseDefense = 25,
        ExpReward = 300,
        PowerReward = 200,
        Description = "The electric guitarist with Red Hot Chili Pepper.",
    },
    {
        Name = "Kira Yoshikage",
        Part = 4,
        Type = "Boss",
        BaseLevel = 70,
        BaseHP = 6000,
        BaseDamage = 90,
        BaseDefense = 45,
        ExpReward = 2500,
        PowerReward = 1800,
        ArrowReward = 3,
        Description = "The serial killer with Killer Queen. My name is Yoshikage Kira...",
    },
    {
        Name = "Kira (Bites The Dust)",
        Part = 4,
        Type = "Boss",
        BaseLevel = 80,
        BaseHP = 10000,
        BaseDamage = 130,
        BaseDefense = 65,
        ExpReward = 4000,
        PowerReward = 3000,
        ArrowReward = 5,
        Description = "Kira's ultimate form with Bites The Dust activated!",
    },

    ---============================================
    --- PART 5 - GOLDEN WIND
    ---============================================
    {
        Name = "Passione Grunt",
        Part = 5,
        Type = "Normal",
        BaseLevel = 40,
        BaseHP = 200,
        BaseDamage = 25,
        BaseDefense = 12,
        ExpReward = 50,
        PowerReward = 35,
        Description = "A low-ranking member of Passione.",
    },
    {
        Name = "Polpo",
        Part = 5,
        Type = "Elite",
        BaseLevel = 50,
        BaseHP = 700,
        BaseDamage = 55,
        BaseDefense = 30,
        ExpReward = 250,
        PowerReward = 170,
        Description = "The Capo with Black Sabbath.",
    },
    {
        Name = "La Squadra Assassin",
        Part = 5,
        Type = "Elite",
        BaseLevel = 65,
        BaseHP = 900,
        BaseDamage = 70,
        BaseDefense = 30,
        ExpReward = 350,
        PowerReward = 230,
        Description = "Member of the assassination squad.",
    },
    {
        Name = "Risotto Nero",
        Part = 5,
        Type = "MiniBoss",
        BaseLevel = 75,
        BaseHP = 1500,
        BaseDamage = 85,
        BaseDefense = 40,
        ExpReward = 500,
        PowerReward = 350,
        Description = "Leader of La Squadra with Metallica.",
    },
    {
        Name = "Cioccolata",
        Part = 5,
        Type = "Elite",
        BaseLevel = 85,
        BaseHP = 1000,
        BaseDamage = 75,
        BaseDefense = 30,
        ExpReward = 400,
        PowerReward = 280,
        Description = "The twisted doctor with Green Day.",
    },
    {
        Name = "Diavolo",
        Part = 5,
        Type = "Boss",
        BaseLevel = 100,
        BaseHP = 15000,
        BaseDamage = 150,
        BaseDefense = 75,
        ExpReward = 6000,
        PowerReward = 5000,
        ArrowReward = 5,
        Description = "The Boss of Passione with King Crimson!",
    },

    ---============================================
    --- PART 6 - STONE OCEAN
    ---============================================
    {
        Name = "Prison Guard Stand User",
        Part = 6,
        Type = "Normal",
        BaseLevel = 65,
        BaseHP = 250,
        BaseDamage = 30,
        BaseDefense = 15,
        ExpReward = 60,
        PowerReward = 45,
        Description = "A Stand-using prison guard.",
    },
    {
        Name = "Thunder McQueen",
        Part = 6,
        Type = "Elite",
        BaseLevel = 70,
        BaseHP = 500,
        BaseDamage = 50,
        BaseDefense = 15,
        ExpReward = 200,
        PowerReward = 140,
        Description = "Highway to Hell user.",
    },
    {
        Name = "Rikiel",
        Part = 6,
        Type = "Elite",
        BaseLevel = 90,
        BaseHP = 1000,
        BaseDamage = 80,
        BaseDefense = 35,
        ExpReward = 400,
        PowerReward = 280,
        Description = "DIO's son with Sky High.",
    },
    {
        Name = "Enrico Pucci (Whitesnake)",
        Part = 6,
        Type = "MiniBoss",
        BaseLevel = 110,
        BaseHP = 3000,
        BaseDamage = 100,
        BaseDefense = 50,
        ExpReward = 1500,
        PowerReward = 1000,
        Description = "The priest with Whitesnake.",
    },
    {
        Name = "Enrico Pucci (C-Moon)",
        Part = 6,
        Type = "Boss",
        BaseLevel = 130,
        BaseHP = 8000,
        BaseDamage = 140,
        BaseDefense = 70,
        ExpReward = 4000,
        PowerReward = 3000,
        ArrowReward = 4,
        Description = "Pucci evolved with C-Moon's gravity!",
    },
    {
        Name = "Enrico Pucci (Made in Heaven)",
        Part = 6,
        Type = "Boss",
        BaseLevel = 160,
        BaseHP = 20000,
        BaseDamage = 200,
        BaseDefense = 80,
        ExpReward = 8000,
        PowerReward = 6000,
        ArrowReward = 8,
        Description = "Pucci's ultimate form! Time is accelerating!",
    },

    ---============================================
    --- PART 7 - STEEL BALL RUN
    ---============================================
    {
        Name = "SBR Racer",
        Part = 7,
        Type = "Normal",
        BaseLevel = 90,
        BaseHP = 300,
        BaseDamage = 35,
        BaseDefense = 18,
        ExpReward = 70,
        PowerReward = 55,
        Description = "A competitor in the Steel Ball Run race.",
    },
    {
        Name = "Ringo Roadagain",
        Part = 7,
        Type = "Elite",
        BaseLevel = 100,
        BaseHP = 1200,
        BaseDamage = 90,
        BaseDefense = 40,
        ExpReward = 500,
        PowerReward = 350,
        Description = "The True Man's World Stand user.",
    },
    {
        Name = "Diego Brando",
        Part = 7,
        Type = "MiniBoss",
        BaseLevel = 120,
        BaseHP = 3500,
        BaseDamage = 110,
        BaseDefense = 55,
        ExpReward = 1800,
        PowerReward = 1200,
        Description = "The competitive racer with Scary Monsters.",
    },
    {
        Name = "Alternate Diego (The World)",
        Part = 7,
        Type = "Boss",
        BaseLevel = 140,
        BaseHP = 12000,
        BaseDamage = 160,
        BaseDefense = 75,
        ExpReward = 5000,
        PowerReward = 4000,
        ArrowReward = 5,
        Description = "Diego from another dimension with THE WORLD!",
    },
    {
        Name = "Funny Valentine",
        Part = 7,
        Type = "Boss",
        BaseLevel = 170,
        BaseHP = 25000,
        BaseDamage = 220,
        BaseDefense = 100,
        ExpReward = 10000,
        PowerReward = 8000,
        ArrowReward = 10,
        Description = "The 23rd President with D4C: Love Train!",
    },

    ---============================================
    --- PART 8 - JOJOLION
    ---============================================
    {
        Name = "Rock Human",
        Part = 8,
        Type = "Normal",
        BaseLevel = 130,
        BaseHP = 400,
        BaseDamage = 45,
        BaseDefense = 25,
        ExpReward = 90,
        PowerReward = 70,
        Description = "A silicon-based life form.",
    },
    {
        Name = "Damo Tamaki",
        Part = 8,
        Type = "Elite",
        BaseLevel = 140,
        BaseHP = 1500,
        BaseDamage = 100,
        BaseDefense = 45,
        ExpReward = 600,
        PowerReward = 420,
        Description = "Vitamin C user. Softens everything.",
    },
    {
        Name = "Jobin Higashikata",
        Part = 8,
        Type = "MiniBoss",
        BaseLevel = 160,
        BaseHP = 4000,
        BaseDamage = 130,
        BaseDefense = 60,
        ExpReward = 2000,
        PowerReward = 1500,
        Description = "Speed King user. Stores and releases heat.",
    },
    {
        Name = "Tooru (Wonder of U)",
        Part = 8,
        Type = "Boss",
        BaseLevel = 200,
        BaseHP = 30000,
        BaseDamage = 250,
        BaseDefense = 120,
        ExpReward = 15000,
        PowerReward = 12000,
        ArrowReward = 12,
        Description = "The head doctor with Wonder of U. Calamity awaits pursuers!",
    },

    ---============================================
    --- ENDGAME BOSSES
    ---============================================
    {
        Name = "Heaven DIO",
        Part = 3,
        Type = "Boss",
        BaseLevel = 300,
        BaseHP = 50000,
        BaseDamage = 350,
        BaseDefense = 150,
        ExpReward = 25000,
        PowerReward = 20000,
        ArrowReward = 15,
        Description = "DIO who achieved Heaven. The World Over Heaven!",
    },
    {
        Name = "Ultimate Kars (Awakened)",
        Part = 2,
        Type = "Boss",
        BaseLevel = 500,
        BaseHP = 100000,
        BaseDamage = 500,
        BaseDefense = 250,
        ExpReward = 50000,
        PowerReward = 40000,
        ArrowReward = 25,
        Description = "Kars who surpassed all life forms. The ultimate being!",
    },
    {
        Name = "The World Over Heaven (Final)",
        Part = 3,
        Type = "Boss",
        BaseLevel = 750,
        BaseHP = 250000,
        BaseDamage = 800,
        BaseDefense = 400,
        ExpReward = 100000,
        PowerReward = 80000,
        ArrowReward = 50,
        Description = "The final challenge. Reality itself bends!",
    },
    {
        Name = "Requiem of All Stands",
        Part = 0,
        Type = "Boss",
        BaseLevel = 1000,
        BaseHP = 999999,
        BaseDamage = 1500,
        BaseDefense = 600,
        ExpReward = 500000,
        PowerReward = 500000,
        ArrowReward = 100,
        Description = "The ultimate entity born from all Stand power. The final boss!",
    },
}

-- Get enemies by area level range
function EnemyData.GetEnemiesForLevel(minLevel, maxLevel)
    local result = {}
    for _, enemy in ipairs(EnemyData.Enemies) do
        if enemy.BaseLevel >= minLevel and enemy.BaseLevel <= maxLevel then
            table.insert(result, enemy)
        end
    end
    return result
end

-- Get enemies by type
function EnemyData.GetEnemiesByType(enemyType)
    local result = {}
    for _, enemy in ipairs(EnemyData.Enemies) do
        if enemy.Type == enemyType then
            table.insert(result, enemy)
        end
    end
    return result
end

-- Scale enemy to player level
function EnemyData.ScaleEnemy(enemy, playerLevel)
    local scaleFactor = 1 + (playerLevel - enemy.BaseLevel) * 0.05
    if scaleFactor < 1 then scaleFactor = 1 end
    
    return {
        Name = enemy.Name,
        Part = enemy.Part,
        Type = enemy.Type,
        Level = math.max(enemy.BaseLevel, playerLevel),
        HP = math.floor(enemy.BaseHP * scaleFactor),
        MaxHP = math.floor(enemy.BaseHP * scaleFactor),
        Damage = math.floor(enemy.BaseDamage * scaleFactor),
        Defense = math.floor(enemy.BaseDefense * scaleFactor),
        ExpReward = math.floor(enemy.ExpReward * scaleFactor),
        PowerReward = math.floor(enemy.PowerReward * scaleFactor),
        ArrowReward = enemy.ArrowReward or 0,
        Description = enemy.Description,
    }
end

-- Get random enemy for level
function EnemyData.GetRandomEnemy(playerLevel)
    local suitable = {}
    for _, enemy in ipairs(EnemyData.Enemies) do
        if enemy.BaseLevel <= playerLevel + 10 and enemy.BaseLevel >= playerLevel - 20 then
            table.insert(suitable, enemy)
        end
    end
    
    if #suitable == 0 then
        -- Fallback: get closest enemy
        local closest = EnemyData.Enemies[1]
        local closestDiff = math.abs(closest.BaseLevel - playerLevel)
        for _, enemy in ipairs(EnemyData.Enemies) do
            local diff = math.abs(enemy.BaseLevel - playerLevel)
            if diff < closestDiff then
                closest = enemy
                closestDiff = diff
            end
        end
        return EnemyData.ScaleEnemy(closest, playerLevel)
    end
    
    local chosen = suitable[math.random(1, #suitable)]
    return EnemyData.ScaleEnemy(chosen, playerLevel)
end

return EnemyData
