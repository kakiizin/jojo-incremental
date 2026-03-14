--[[
    MainClient.lua
    Main client-side script for JoJo Incremental
    Handles UI updates, input, and communication with server
    Place this in StarterPlayerScripts
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Wait for remotes
local function WaitForRemote(className, name)
    return ReplicatedStorage:WaitForChild(name, 30)
end

-- Remote Events
local RE_Click = WaitForRemote("RemoteEvent", "RE_Click")
local RE_StartCombat = WaitForRemote("RemoteEvent", "RE_StartCombat")
local RE_Attack = WaitForRemote("RemoteEvent", "RE_Attack")
local RE_UseAbility = WaitForRemote("RemoteEvent", "RE_UseAbility")
local RE_BuyUpgrade = WaitForRemote("RemoteEvent", "RE_BuyUpgrade")
local RE_BuyMaxUpgrade = WaitForRemote("RemoteEvent", "RE_BuyMaxUpgrade")
local RE_UpgradeStat = WaitForRemote("RemoteEvent", "RE_UpgradeStat")
local RE_EquipStand = WaitForRemote("RemoteEvent", "RE_EquipStand")
local RE_RemoveStand = WaitForRemote("RemoteEvent", "RE_RemoveStand")
local RE_EvolveStand = WaitForRemote("RemoteEvent", "RE_EvolveStand")
local RE_ChangeArea = WaitForRemote("RemoteEvent", "RE_ChangeArea")
local RE_Rebirth = WaitForRemote("RemoteEvent", "RE_Rebirth")
local RE_Prestige = WaitForRemote("RemoteEvent", "RE_Prestige")
local RE_ClaimDailyQuest = WaitForRemote("RemoteEvent", "RE_ClaimDailyQuest")
local RE_CompleteStoryQuest = WaitForRemote("RemoteEvent", "RE_CompleteStoryQuest")
local RE_SyncData = WaitForRemote("RemoteEvent", "RE_SyncData")
local RE_Notification = WaitForRemote("RemoteEvent", "RE_Notification")
local RE_CombatUpdate = WaitForRemote("RemoteEvent", "RE_CombatUpdate")

-- Remote Functions
local RF_GetPlayerData = WaitForRemote("RemoteFunction", "RF_GetPlayerData")
local RF_PullStandArrow = WaitForRemote("RemoteFunction", "RF_PullStandArrow")
local RF_MultiPullStandArrow = WaitForRemote("RemoteFunction", "RF_MultiPullStandArrow")
local RF_GetUpgradeInfo = WaitForRemote("RemoteFunction", "RF_GetUpgradeInfo")
local RF_GetStatInfo = WaitForRemote("RemoteFunction", "RF_GetStatInfo")
local RF_GetCombatState = WaitForRemote("RemoteFunction", "RF_GetCombatState")
local RF_GetQuestInfo = WaitForRemote("RemoteFunction", "RF_GetQuestInfo")
local RF_GetRebirthInfo = WaitForRemote("RemoteFunction", "RF_GetRebirthInfo")
local RF_GetPrestigeInfo = WaitForRemote("RemoteFunction", "RF_GetPrestigeInfo")
local RF_GetStandCollection = WaitForRemote("RemoteFunction", "RF_GetStandCollection")

---============================================
--- LOCAL STATE
---============================================
local LocalData = {}
local CurrentPanel = "Main"
local NotificationQueue = {}

---============================================
--- FORMAT NUMBERS
---============================================
local function FormatNumber(n)
    if n == nil then return "0" end
    if n >= 1e15 then return string.format("%.2fQ", n / 1e15)
    elseif n >= 1e12 then return string.format("%.2fT", n / 1e12)
    elseif n >= 1e9 then return string.format("%.2fB", n / 1e9)
    elseif n >= 1e6 then return string.format("%.2fM", n / 1e6)
    elseif n >= 1e3 then return string.format("%.1fK", n / 1e3)
    else return tostring(math.floor(n))
    end
end

local function FormatTime(seconds)
    local hours = math.floor(seconds / 3600)
    local mins = math.floor((seconds % 3600) / 60)
    local secs = seconds % 60
    if hours > 0 then
        return string.format("%dh %dm %ds", hours, mins, secs)
    elseif mins > 0 then
        return string.format("%dm %ds", mins, secs)
    else
        return string.format("%ds", secs)
    end
end

---============================================
--- GUI REFERENCE (built by GuiBuilder)
---============================================
local ScreenGui = playerGui:WaitForChild("JoJoIncrementalGui", 30)

-- If GUI doesn't exist yet (before GuiBuilder runs), create a placeholder
if not ScreenGui then
    -- GuiBuilder will create the full GUI
    -- This script will connect to it once it exists
    repeat wait(0.5) until playerGui:FindFirstChild("JoJoIncrementalGui")
    ScreenGui = playerGui:FindFirstChild("JoJoIncrementalGui")
end

---============================================
--- GET GUI ELEMENTS SAFELY
---============================================
local function GetElement(path)
    local current = ScreenGui
    for part in string.gmatch(path, "[^%.]+") do
        if current then
            current = current:FindFirstChild(part)
        end
    end
    return current
end

---============================================
--- UPDATE FUNCTIONS
---============================================
local function UpdateMainDisplay()
    local powerLabel = GetElement("MainFrame.PowerDisplay")
    if powerLabel then
        powerLabel.Text = FormatNumber(LocalData.StandPower or 0) .. " Stand Power"
    end
    
    local levelLabel = GetElement("MainFrame.LevelDisplay")
    if levelLabel then
        levelLabel.Text = "Lv." .. (LocalData.Level or 1) .. " | " .. (LocalData.Title or "New Stand User")
    end
    
    local arrowLabel = GetElement("MainFrame.ArrowDisplay")
    if arrowLabel then
        arrowLabel.Text = "Arrows: " .. (LocalData.StandArrows or 0) .. " | Shards: " .. (LocalData.RequiemShards or 0)
    end
    
    local standLabel = GetElement("MainFrame.StandDisplay")
    if standLabel then
        standLabel.Text = "Stand: " .. (LocalData.EquippedStand or "None")
    end
    
    local rebirthLabel = GetElement("MainFrame.RebirthDisplay")
    if rebirthLabel then
        local rb = LocalData.Rebirths or 0
        local pr = LocalData.Prestiges or 0
        rebirthLabel.Text = "Rebirths: " .. rb .. " | Prestiges: " .. pr
    end
    
    local hpBar = GetElement("MainFrame.HPBar")
    local hpFill = GetElement("MainFrame.HPBar.Fill")
    local hpLabel = GetElement("MainFrame.HPBar.HPText")
    if hpFill and LocalData.MaxHP and LocalData.MaxHP > 0 then
        local ratio = math.clamp((LocalData.CurrentHP or 0) / LocalData.MaxHP, 0, 1)
        TweenService:Create(hpFill, TweenInfo.new(0.3), {Size = UDim2.new(ratio, 0, 1, 0)}):Play()
    end
    if hpLabel then
        hpLabel.Text = (LocalData.CurrentHP or 0) .. " / " .. (LocalData.MaxHP or 100) .. " HP"
    end
end

---============================================
--- DATA SYNC HANDLER
---============================================
RE_SyncData.OnClientEvent:Connect(function(data)
    if type(data) == "table" then
        for key, value in pairs(data) do
            if string.sub(key, 1, 1) ~= "_" then
                LocalData[key] = value
            end
        end
        
        -- Show click value popup
        if data._ClickValue then
            local clickButton = GetElement("MainFrame.ClickButton")
            if clickButton then
                -- Create floating number
                local floatLabel = Instance.new("TextLabel")
                floatLabel.Name = "ClickFloat"
                floatLabel.Size = UDim2.new(0, 100, 0, 30)
                floatLabel.Position = UDim2.new(0.5, math.random(-50, 50), 0.3, 0)
                floatLabel.AnchorPoint = Vector2.new(0.5, 0.5)
                floatLabel.BackgroundTransparency = 1
                floatLabel.Text = "+" .. FormatNumber(data._ClickValue)
                floatLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
                floatLabel.TextScaled = true
                floatLabel.Font = Enum.Font.GothamBold
                floatLabel.Parent = clickButton.Parent
                
                -- Animate up and fade
                local tween = TweenService:Create(floatLabel, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Position = UDim2.new(0.5, floatLabel.Position.X.Offset, 0, -30),
                    TextTransparency = 1,
                })
                tween:Play()
                tween.Completed:Connect(function()
                    floatLabel:Destroy()
                end)
            end
        end
        
        UpdateMainDisplay()
    end
end)

---============================================
--- NOTIFICATION HANDLER
---============================================
RE_Notification.OnClientEvent:Connect(function(notifData)
    if not notifData then return end
    
    local notifFrame = GetElement("NotificationFrame")
    if not notifFrame then return end
    
    -- Create notification
    local notif = Instance.new("Frame")
    notif.Name = "Notification"
    notif.Size = UDim2.new(1, 0, 0, 60)
    notif.BackgroundColor3 = notifData.Color or Color3.fromRGB(50, 50, 80)
    notif.BackgroundTransparency = 0.2
    notif.BorderSizePixel = 0
    notif.Parent = notifFrame
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = notif
    
    local title = Instance.new("TextLabel")
    title.Name = "Title"
    title.Size = UDim2.new(1, -10, 0, 25)
    title.Position = UDim2.new(0, 5, 0, 5)
    title.BackgroundTransparency = 1
    title.Text = notifData.Title or "Notification"
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 14
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = notif
    
    local message = Instance.new("TextLabel")
    message.Name = "Message"
    message.Size = UDim2.new(1, -10, 0, 25)
    message.Position = UDim2.new(0, 5, 0, 28)
    message.BackgroundTransparency = 1
    message.Text = notifData.Message or ""
    message.TextColor3 = Color3.fromRGB(220, 220, 220)
    message.Font = Enum.Font.Gotham
    message.TextSize = 12
    message.TextXAlignment = Enum.TextXAlignment.Left
    message.Parent = notif
    
    -- Auto-remove after 4 seconds
    spawn(function()
        wait(4)
        local fadeOut = TweenService:Create(notif, TweenInfo.new(0.5), {BackgroundTransparency = 1})
        fadeOut:Play()
        TweenService:Create(title, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
        TweenService:Create(message, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
        fadeOut.Completed:Connect(function()
            notif:Destroy()
        end)
    end)
end)

---============================================
--- COMBAT UPDATE HANDLER
---============================================
RE_CombatUpdate.OnClientEvent:Connect(function(data)
    if not data then return end
    
    local combatFrame = GetElement("CombatFrame")
    if not combatFrame then return end
    
    if data.Type == "start" then
        -- Show combat frame
        combatFrame.Visible = true
        local state = data.State
        
        local enemyName = GetElement("CombatFrame.EnemyName")
        if enemyName then enemyName.Text = state.Enemy.Name end
        
        local enemyDesc = GetElement("CombatFrame.EnemyDesc")
        if enemyDesc then enemyDesc.Text = state.Enemy.Description or "" end
        
        local enemyHP = GetElement("CombatFrame.EnemyHPBar.Fill")
        if enemyHP then enemyHP.Size = UDim2.new(1, 0, 1, 0) end
        
        local enemyHPText = GetElement("CombatFrame.EnemyHPBar.HPText")
        if enemyHPText then enemyHPText.Text = state.EnemyHP .. " / " .. state.EnemyMaxHP end
        
    elseif data.Type == "player_attack" then
        local enemyHP = GetElement("CombatFrame.EnemyHPBar.Fill")
        if enemyHP and data.EnemyMaxHP > 0 then
            local ratio = math.clamp(data.EnemyHP / data.EnemyMaxHP, 0, 1)
            TweenService:Create(enemyHP, TweenInfo.new(0.2), {Size = UDim2.new(ratio, 0, 1, 0)}):Play()
        end
        
        local combatLog = GetElement("CombatFrame.CombatLog")
        if combatLog then
            local critText = data.IsCrit and " CRITICAL!" or ""
            local logText = data.Ability .. ": " .. FormatNumber(data.Damage) .. " damage!" .. critText
            combatLog.Text = logText
        end
        
        local enemyHPText = GetElement("CombatFrame.EnemyHPBar.HPText")
        if enemyHPText then enemyHPText.Text = math.max(0, data.EnemyHP) .. " / " .. data.EnemyMaxHP end
        
    elseif data.Type == "enemy_attack" then
        local combatLog = GetElement("CombatFrame.CombatLog")
        if combatLog then
            combatLog.Text = data.EnemyName .. " attacks: " .. FormatNumber(data.Damage) .. " damage!"
        end
        
        -- Update player HP
        LocalData.CurrentHP = data.PlayerHP
        LocalData.MaxHP = data.PlayerMaxHP
        UpdateMainDisplay()
        
    elseif data.Type == "dodge" then
        local combatLog = GetElement("CombatFrame.CombatLog")
        if combatLog then
            combatLog.Text = data.Message
        end
        
    elseif data.Type == "victory" then
        local combatLog = GetElement("CombatFrame.CombatLog")
        if combatLog then
            local rewardText = "VICTORY! +" .. FormatNumber(data.ExpReward) .. " EXP, +" .. FormatNumber(data.PowerReward) .. " Power"
            if data.ArrowReward and data.ArrowReward > 0 then
                rewardText = rewardText .. ", +" .. data.ArrowReward .. " Arrows!"
            end
            combatLog.Text = rewardText
        end
        
        -- Auto start next combat after delay
        spawn(function()
            wait(1.5)
            if combatFrame.Visible and LocalData.AutoCombat then
                RE_StartCombat:FireServer()
            end
        end)
        
    elseif data.Type == "defeat" then
        local combatLog = GetElement("CombatFrame.CombatLog")
        if combatLog then
            combatLog.Text = data.Message
        end
        
    elseif data.Type == "cooldown" then
        local combatLog = GetElement("CombatFrame.CombatLog")
        if combatLog then
            combatLog.Text = data.Message
        end
    end
end)

---============================================
--- CLICK HANDLER
---============================================
local clickCooldown = false
local function OnClick()
    if clickCooldown then return end
    clickCooldown = true
    
    RE_Click:FireServer()
    
    -- Visual feedback on click button
    local clickButton = GetElement("MainFrame.ClickButton")
    if clickButton then
        local originalSize = clickButton.Size
        TweenService:Create(clickButton, TweenInfo.new(0.05), {
            Size = UDim2.new(
                originalSize.X.Scale * 0.95,
                originalSize.X.Offset,
                originalSize.Y.Scale * 0.95,
                originalSize.Y.Offset
            )
        }):Play()
        
        spawn(function()
            wait(0.05)
            TweenService:Create(clickButton, TweenInfo.new(0.1), {Size = originalSize}):Play()
        end)
    end
    
    spawn(function()
        wait(0.05) -- Small cooldown to prevent spam
        clickCooldown = false
    end)
end

---============================================
--- CONNECT GUI BUTTONS (called after GUI is built)
---============================================
local function ConnectButtons()
    -- Click button
    local clickButton = GetElement("MainFrame.ClickButton")
    if clickButton then
        clickButton.MouseButton1Click:Connect(OnClick)
    end
    
    -- Navigation buttons
    local navButtons = {
        {Name = "NavShop", Panel = "ShopFrame"},
        {Name = "NavStands", Panel = "StandFrame"},
        {Name = "NavCombat", Panel = "CombatFrame"},
        {Name = "NavQuests", Panel = "QuestFrame"},
        {Name = "NavStats", Panel = "StatFrame"},
        {Name = "NavArrow", Panel = "ArrowFrame"},
    }
    
    local navFrame = GetElement("MainFrame.NavBar")
    if navFrame then
        for _, nav in ipairs(navButtons) do
            local btn = navFrame:FindFirstChild(nav.Name)
            if btn then
                btn.MouseButton1Click:Connect(function()
                    -- Toggle panel
                    local panel = GetElement(nav.Panel)
                    if panel then
                        panel.Visible = not panel.Visible
                        CurrentPanel = panel.Visible and nav.Panel or "Main"
                    end
                end)
            end
        end
    end
    
    -- Combat buttons
    local attackBtn = GetElement("CombatFrame.AttackButton")
    if attackBtn then
        attackBtn.MouseButton1Click:Connect(function()
            RE_Attack:FireServer()
        end)
    end
    
    local fightBtn = GetElement("CombatFrame.FightButton")
    if fightBtn then
        fightBtn.MouseButton1Click:Connect(function()
            RE_StartCombat:FireServer()
        end)
    end
    
    -- Ability buttons (1-4)
    for i = 1, 4 do
        local abilityBtn = GetElement("CombatFrame.Ability" .. i)
        if abilityBtn then
            abilityBtn.MouseButton1Click:Connect(function()
                RE_UseAbility:FireServer(i)
            end)
        end
    end
    
    -- Arrow pull buttons
    local singlePull = GetElement("ArrowFrame.SinglePull")
    if singlePull then
        singlePull.MouseButton1Click:Connect(function()
            local result = RF_PullStandArrow:InvokeServer()
            if result and result.Success then
                -- Show pull result
                local resultLabel = GetElement("ArrowFrame.PullResult")
                if resultLabel then
                    local text = result.StandName .. " [" .. result.RarityName .. "]"
                    if result.IsDuplicate then text = text .. " (DUPLICATE)" end
                    resultLabel.Text = text
                    resultLabel.TextColor3 = result.RarityColor
                end
            else
                local resultLabel = GetElement("ArrowFrame.PullResult")
                if resultLabel then
                    resultLabel.Text = result and result.Message or "Pull failed!"
                    resultLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
                end
            end
        end)
    end
    
    local multiPull = GetElement("ArrowFrame.MultiPull")
    if multiPull then
        multiPull.MouseButton1Click:Connect(function()
            local result = RF_MultiPullStandArrow:InvokeServer()
            if result and result.Success then
                local resultLabel = GetElement("ArrowFrame.PullResult")
                if resultLabel then
                    local texts = {}
                    for _, pull in ipairs(result.Results) do
                        table.insert(texts, pull.StandName .. " [" .. pull.RarityName .. "]")
                    end
                    resultLabel.Text = table.concat(texts, "\n")
                end
            end
        end)
    end
    
    -- Rebirth button
    local rebirthBtn = GetElement("ShopFrame.RebirthButton")
    if rebirthBtn then
        rebirthBtn.MouseButton1Click:Connect(function()
            RE_Rebirth:FireServer()
        end)
    end
    
    -- Prestige button
    local prestigeBtn = GetElement("ShopFrame.PrestigeButton")
    if prestigeBtn then
        prestigeBtn.MouseButton1Click:Connect(function()
            RE_Prestige:FireServer()
        end)
    end
    
    -- Complete story quest button
    local storyBtn = GetElement("QuestFrame.CompleteStoryButton")
    if storyBtn then
        storyBtn.MouseButton1Click:Connect(function()
            RE_CompleteStoryQuest:FireServer()
        end)
    end
end

---============================================
--- KEYBOARD SHORTCUTS
---============================================
UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    
    -- Space = click
    if input.KeyCode == Enum.KeyCode.Space then
        OnClick()
    end
    
    -- 1-4 = abilities in combat
    local abilityKeys = {
        [Enum.KeyCode.One] = 1,
        [Enum.KeyCode.Two] = 2,
        [Enum.KeyCode.Three] = 3,
        [Enum.KeyCode.Four] = 4,
    }
    
    if abilityKeys[input.KeyCode] then
        RE_UseAbility:FireServer(abilityKeys[input.KeyCode])
    end
    
    -- F = start fight
    if input.KeyCode == Enum.KeyCode.F then
        RE_StartCombat:FireServer()
    end
end)

---============================================
--- INITIALIZATION
---============================================
spawn(function()
    -- Wait for GUI
    while not ScreenGui or not GetElement("MainFrame") do
        wait(0.5)
        ScreenGui = playerGui:FindFirstChild("JoJoIncrementalGui")
    end
    
    -- Get initial data
    LocalData = RF_GetPlayerData:InvokeServer() or {}
    
    -- Connect buttons
    ConnectButtons()
    
    -- Initial display update
    UpdateMainDisplay()
    
    print("[JoJo Incremental] Client loaded!")
end)

---============================================
--- PERIODIC UI UPDATE
---============================================
spawn(function()
    while true do
        wait(0.5)
        UpdateMainDisplay()
    end
end)
