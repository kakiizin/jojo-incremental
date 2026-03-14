--[[
    CombatManager.lua
    Handles all combat logic: PvE battles, damage calculation, abilities
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local StandData = require(ReplicatedStorage.Modules.StandData)
local GameConfig = require(ReplicatedStorage.Modules.GameConfig)
local EnemyData = require(ReplicatedStorage.Modules.EnemyData)

local CombatManager = {}

---============================================
--- COMBAT STATE
---============================================
local ActiveCombats = {} -- [userId] = combatState

function CombatManager.GetCombatState(userId)
    return ActiveCombats[userId]
end

---============================================
--- START COMBAT
---============================================
function CombatManager.StartCombat(playerData, userId)
    -- Get enemy for current area
    local area = GameConfig.Areas[playerData.CurrentArea] or GameConfig.Areas[1]
    local minLevel, maxLevel = area.EnemyLevelRange[1], area.EnemyLevelRange[2]
    
    local enemy = EnemyData.GetRandomEnemy(playerData.Level)
    
    -- Ensure player HP
    local maxHP = GameConfig.CalculateHP(playerData.Level, playerData.Stats.Durability)
    playerData.MaxHP = maxHP
    if playerData.CurrentHP <= 0 then
        playerData.CurrentHP = maxHP
    end
    
    local combatState = {
        Enemy = enemy,
        PlayerHP = playerData.CurrentHP,
        PlayerMaxHP = maxHP,
        EnemyHP = enemy.HP,
        EnemyMaxHP = enemy.MaxHP,
        Turn = 0,
        Log = {},
        Active = true,
        AbilityCooldowns = {},
    }
    
    ActiveCombats[userId] = combatState
    return combatState
end

---============================================
--- DAMAGE CALCULATION
---============================================
function CombatManager.CalculatePlayerDamage(playerData, abilityIndex)
    local baseDamage = playerData.Stats.Power * 2
    local equippedStand = playerData.EquippedStand
    
    if equippedStand then
        local standInfo = StandData.Stands[equippedStand]
        local standLevel = 1
        if playerData.Stands[equippedStand] then
            standLevel = playerData.Stands[equippedStand].Level
        end
        
        local stats = StandData.GetEffectiveStats(equippedStand, standLevel)
        
        if abilityIndex and standInfo.Abilities[abilityIndex] then
            baseDamage = standInfo.Abilities[abilityIndex].Damage
            -- Scale with stand level
            baseDamage = baseDamage * (1 + (standLevel - 1) * 0.05)
        end
        
        -- Add power stat
        baseDamage = baseDamage + stats.Power * GameConfig.Combat.PowerDamageScale
    end
    
    -- Add player power stat
    baseDamage = baseDamage + playerData.Stats.Power * GameConfig.Combat.PowerDamageScale
    
    -- Rebirth bonus
    baseDamage = baseDamage * (1 + playerData.Rebirths * 0.15)
    
    -- Prestige bonus
    baseDamage = baseDamage * (1 + playerData.Prestiges * 0.5)
    
    -- Check critical hit
    local critChance = GameConfig.Combat.BaseCritChance + (playerData.Stats.Precision * GameConfig.Combat.PrecisionCritScale)
    local critDamage = GameConfig.Combat.BaseCritDamage
    
    -- Stand crit bonuses
    if equippedStand then
        local standInfo = StandData.Stands[equippedStand]
        if standInfo and standInfo.PassiveBonus then
            critChance = critChance + (standInfo.PassiveBonus.CritChance or 0)
            critDamage = critDamage + (standInfo.PassiveBonus.CritDamage or 0)
        end
    end
    
    -- Upgrade crit bonuses
    critChance = critChance + (playerData.Upgrades.CritChance or 0) * 0.01
    critDamage = critDamage + (playerData.Upgrades.CritDamage or 0) * 0.1
    
    local isCrit = math.random() < critChance
    if isCrit then
        baseDamage = baseDamage * critDamage
    end
    
    -- Random variance (±10%)
    local variance = 0.9 + math.random() * 0.2
    baseDamage = baseDamage * variance
    
    return math.floor(math.max(1, baseDamage)), isCrit
end

function CombatManager.CalculateEnemyDamage(enemy, playerData)
    local baseDamage = enemy.Damage
    
    -- Player defense
    local defense = playerData.Stats.Durability * GameConfig.Combat.DurabilityDefenseScale
    
    -- Stand defense bonus
    local equippedStand = playerData.EquippedStand
    if equippedStand then
        local standInfo = StandData.Stands[equippedStand]
        if standInfo and standInfo.PassiveBonus and standInfo.PassiveBonus.DamageReduction then
            baseDamage = baseDamage * (1 - standInfo.PassiveBonus.DamageReduction)
        end
    end
    
    -- Apply defense
    baseDamage = baseDamage - defense
    
    -- Minimum damage
    baseDamage = math.max(1, baseDamage)
    
    -- Dodge check
    local dodgeChance = 0
    if equippedStand then
        local standInfo = StandData.Stands[equippedStand]
        if standInfo and standInfo.PassiveBonus and standInfo.PassiveBonus.DodgeChance then
            dodgeChance = standInfo.PassiveBonus.DodgeChance
        end
    end
    dodgeChance = dodgeChance + playerData.Stats.Speed * 0.001
    
    if math.random() < dodgeChance then
        return 0, true -- Dodged
    end
    
    -- Random variance
    local variance = 0.9 + math.random() * 0.2
    baseDamage = baseDamage * variance
    
    return math.floor(math.max(1, baseDamage)), false
end

---============================================
--- COMBAT ACTIONS
---============================================
function CombatManager.PlayerAttack(playerData, userId, abilityIndex)
    local combat = ActiveCombats[userId]
    if not combat or not combat.Active then return nil end
    
    -- Check ability cooldown
    if abilityIndex then
        local equippedStand = playerData.EquippedStand
        if equippedStand then
            local standInfo = StandData.Stands[equippedStand]
            if standInfo and standInfo.Abilities[abilityIndex] then
                local ability = standInfo.Abilities[abilityIndex]
                local cooldownKey = "ability_" .. abilityIndex
                local currentCooldown = combat.AbilityCooldowns[cooldownKey] or 0
                
                if currentCooldown > 0 then
                    return {Type = "cooldown", Message = ability.Name .. " is on cooldown! (" .. currentCooldown .. " turns)"}
                end
                
                -- Set cooldown
                combat.AbilityCooldowns[cooldownKey] = ability.Cooldown
            end
        end
    end
    
    local damage, isCrit = CombatManager.CalculatePlayerDamage(playerData, abilityIndex)
    
    -- Apply damage to enemy
    combat.EnemyHP = combat.EnemyHP - damage
    combat.Turn = combat.Turn + 1
    
    -- Update highest damage
    if damage > playerData.HighestDamage then
        playerData.HighestDamage = damage
    end
    
    -- Build attack message
    local abilityName = "Basic Attack"
    if abilityIndex and playerData.EquippedStand then
        local standInfo = StandData.Stands[playerData.EquippedStand]
        if standInfo and standInfo.Abilities[abilityIndex] then
            abilityName = standInfo.Abilities[abilityIndex].Name
        end
    end
    
    local logEntry = {
        Type = "player_attack",
        Ability = abilityName,
        Damage = damage,
        IsCrit = isCrit,
        EnemyHP = math.max(0, combat.EnemyHP),
        EnemyMaxHP = combat.EnemyMaxHP,
    }
    table.insert(combat.Log, logEntry)
    
    -- Check enemy defeated
    if combat.EnemyHP <= 0 then
        return CombatManager.EnemyDefeated(playerData, userId)
    end
    
    -- Enemy counter-attack
    return CombatManager.EnemyAttack(playerData, userId)
end

function CombatManager.EnemyAttack(playerData, userId)
    local combat = ActiveCombats[userId]
    if not combat or not combat.Active then return nil end
    
    local damage, dodged = CombatManager.CalculateEnemyDamage(combat.Enemy, playerData)
    
    if dodged then
        local logEntry = {
            Type = "dodge",
            Message = "You dodged " .. combat.Enemy.Name .. "'s attack!",
            PlayerHP = combat.PlayerHP,
            PlayerMaxHP = combat.PlayerMaxHP,
        }
        table.insert(combat.Log, logEntry)
        
        -- Reduce cooldowns
        CombatManager.ReduceCooldowns(combat)
        
        return logEntry
    end
    
    combat.PlayerHP = combat.PlayerHP - damage
    playerData.CurrentHP = combat.PlayerHP
    
    local logEntry = {
        Type = "enemy_attack",
        EnemyName = combat.Enemy.Name,
        Damage = damage,
        PlayerHP = math.max(0, combat.PlayerHP),
        PlayerMaxHP = combat.PlayerMaxHP,
    }
    table.insert(combat.Log, logEntry)
    
    -- Health regen from stand
    local equippedStand = playerData.EquippedStand
    if equippedStand then
        local standInfo = StandData.Stands[equippedStand]
        if standInfo and standInfo.PassiveBonus and standInfo.PassiveBonus.HealthRegen then
            combat.PlayerHP = math.min(combat.PlayerMaxHP, combat.PlayerHP + standInfo.PassiveBonus.HealthRegen)
            playerData.CurrentHP = combat.PlayerHP
        end
    end
    
    -- Check player defeated
    if combat.PlayerHP <= 0 then
        return CombatManager.PlayerDefeated(playerData, userId)
    end
    
    -- Reduce cooldowns
    CombatManager.ReduceCooldowns(combat)
    
    return logEntry
end

function CombatManager.ReduceCooldowns(combat)
    for key, cooldown in pairs(combat.AbilityCooldowns) do
        if cooldown > 0 then
            combat.AbilityCooldowns[key] = cooldown - 1
        end
    end
end

---============================================
--- COMBAT RESOLUTION
---============================================
function CombatManager.EnemyDefeated(playerData, userId)
    local combat = ActiveCombats[userId]
    if not combat then return nil end
    
    local enemy = combat.Enemy
    combat.Active = false
    
    -- Calculate rewards
    local expReward = enemy.ExpReward
    local powerReward = enemy.PowerReward
    local arrowReward = enemy.ArrowReward or 0
    
    -- Boss multiplier
    if enemy.Type == "Boss" then
        playerData.TotalBossesDefeated = playerData.TotalBossesDefeated + 1
    end
    
    -- Arrow finder bonus
    local arrowFinderLevel = playerData.Upgrades.ArrowFinder or 0
    if arrowFinderLevel > 0 and math.random() < arrowFinderLevel * 0.01 then
        arrowReward = arrowReward + 1
    end
    
    -- Apply rewards
    playerData.Exp = playerData.Exp + expReward
    playerData.StandPower = playerData.StandPower + powerReward
    playerData.StandArrows = playerData.StandArrows + arrowReward
    playerData.TotalPowerEarned = playerData.TotalPowerEarned + powerReward
    playerData.TotalEnemiesDefeated = playerData.TotalEnemiesDefeated + 1
    
    -- Stand EXP
    if playerData.EquippedStand and playerData.Stands[playerData.EquippedStand] then
        local standExpBoost = 1 + (playerData.Upgrades.StandExpBoost or 0) * 0.05
        local standExp = math.floor(expReward * 0.5 * standExpBoost)
        local stand = playerData.Stands[playerData.EquippedStand]
        stand.Exp = stand.Exp + standExp
        
        -- Check stand level up
        while stand.Level < GameConfig.Progression.MaxStandLevel do
            local required = stand.Level * 100 * (1 + stand.Level * 0.1)
            if stand.Exp >= required then
                stand.Exp = stand.Exp - required
                stand.Level = stand.Level + 1
            else
                break
            end
        end
    end
    
    -- Check player level up
    CombatManager.CheckLevelUp(playerData)
    
    local result = {
        Type = "victory",
        EnemyName = enemy.Name,
        EnemyType = enemy.Type,
        ExpReward = expReward,
        PowerReward = powerReward,
        ArrowReward = arrowReward,
        PlayerLevel = playerData.Level,
        TotalExp = playerData.Exp,
    }
    
    table.insert(combat.Log, result)
    
    -- Clean up combat
    ActiveCombats[userId] = nil
    
    return result
end

function CombatManager.PlayerDefeated(playerData, userId)
    local combat = ActiveCombats[userId]
    if not combat then return nil end
    
    combat.Active = false
    
    -- Restore some HP
    local maxHP = GameConfig.CalculateHP(playerData.Level, playerData.Stats.Durability)
    playerData.CurrentHP = math.floor(maxHP * 0.5)
    playerData.MaxHP = maxHP
    
    -- Small consolation reward
    local consolationPower = math.floor(combat.Enemy.PowerReward * 0.1)
    playerData.StandPower = playerData.StandPower + consolationPower
    
    local result = {
        Type = "defeat",
        EnemyName = combat.Enemy.Name,
        ConsolationPower = consolationPower,
        Message = "You were defeated by " .. combat.Enemy.Name .. "! You recover with half HP.",
    }
    
    table.insert(combat.Log, result)
    
    -- Clean up combat
    ActiveCombats[userId] = nil
    
    return result
end

---============================================
--- LEVEL UP CHECK
---============================================
function CombatManager.CheckLevelUp(playerData)
    local maxLevel = GameConfig.Progression.MaxLevel
    local leveled = false
    
    while playerData.Level < maxLevel do
        local required = GameConfig.Progression.BaseExpRequired * (GameConfig.Progression.ExpMultiplier ^ (playerData.Level - 1))
        required = math.floor(required)
        
        if playerData.Exp >= required then
            playerData.Exp = playerData.Exp - required
            playerData.Level = playerData.Level + 1
            leveled = true
            
            -- Update max HP
            playerData.MaxHP = GameConfig.CalculateHP(playerData.Level, playerData.Stats.Durability)
            playerData.CurrentHP = playerData.MaxHP
            
            -- Update title
            playerData.Title = GameConfig.GetTitleForLevel(playerData.Level)
        else
            break
        end
    end
    
    return leveled
end

---============================================
--- HEAL
---============================================
function CombatManager.HealPlayer(playerData, amount)
    local maxHP = GameConfig.CalculateHP(playerData.Level, playerData.Stats.Durability)
    playerData.MaxHP = maxHP
    playerData.CurrentHP = math.min(maxHP, playerData.CurrentHP + amount)
    return playerData.CurrentHP
end

function CombatManager.FullHeal(playerData)
    local maxHP = GameConfig.CalculateHP(playerData.Level, playerData.Stats.Durability)
    playerData.MaxHP = maxHP
    playerData.CurrentHP = maxHP
    return maxHP
end

---============================================
--- USE ABILITY (Heal type)
---============================================
function CombatManager.UseHealAbility(playerData, userId, abilityIndex)
    local equippedStand = playerData.EquippedStand
    if not equippedStand then return nil end
    
    local standInfo = StandData.Stands[equippedStand]
    if not standInfo or not standInfo.Abilities[abilityIndex] then return nil end
    
    local ability = standInfo.Abilities[abilityIndex]
    if ability.Type ~= "Heal" then return nil end
    
    local healAmount = math.abs(ability.Damage)
    local standLevel = playerData.Stands[equippedStand] and playerData.Stands[equippedStand].Level or 1
    healAmount = healAmount * (1 + (standLevel - 1) * 0.05)
    
    return CombatManager.HealPlayer(playerData, math.floor(healAmount))
end

return CombatManager
