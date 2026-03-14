--[[
    GuiBuilder.lua
    Creates the complete GUI for JoJo Incremental
    This is a LocalScript that builds the entire UI programmatically
    Place this in StarterGui
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

---============================================
--- THEME COLORS
---============================================
local Theme = {
    Primary = Color3.fromRGB(25, 25, 50),         -- Dark blue-purple
    Secondary = Color3.fromRGB(40, 40, 70),        -- Slightly lighter
    Accent = Color3.fromRGB(128, 0, 255),          -- JoJo purple
    Gold = Color3.fromRGB(255, 215, 0),            -- Gold for important stuff
    Red = Color3.fromRGB(220, 20, 60),             -- Crimson red
    Green = Color3.fromRGB(0, 200, 100),           -- Success green
    Blue = Color3.fromRGB(0, 120, 255),            -- Info blue
    White = Color3.fromRGB(255, 255, 255),
    LightGray = Color3.fromRGB(200, 200, 220),
    DarkGray = Color3.fromRGB(100, 100, 120),
    HPGreen = Color3.fromRGB(76, 175, 80),
    HPRed = Color3.fromRGB(244, 67, 54),
    ManaBlue = Color3.fromRGB(33, 150, 243),
    ExpPurple = Color3.fromRGB(156, 39, 176),
}

---============================================
--- HELPER: Create UI Element
---============================================
local function Create(className, properties, children)
    local instance = Instance.new(className)
    for key, value in pairs(properties or {}) do
        instance[key] = value
    end
    if children then
        for _, child in ipairs(children) do
            child.Parent = instance
        end
    end
    return instance
end

local function AddCorner(parent, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, radius or 8)
    corner.Parent = parent
    return corner
end

local function AddStroke(parent, color, thickness)
    local stroke = Instance.new("UIStroke")
    stroke.Color = color or Theme.Accent
    stroke.Thickness = thickness or 1
    stroke.Parent = parent
    return stroke
end

local function AddPadding(parent, padding)
    local p = Instance.new("UIPadding")
    p.PaddingTop = UDim.new(0, padding or 5)
    p.PaddingBottom = UDim.new(0, padding or 5)
    p.PaddingLeft = UDim.new(0, padding or 5)
    p.PaddingRight = UDim.new(0, padding or 5)
    p.Parent = parent
    return p
end

local function AddListLayout(parent, direction, padding, hAlign, vAlign)
    local layout = Instance.new("UIListLayout")
    layout.FillDirection = direction or Enum.FillDirection.Vertical
    layout.Padding = UDim.new(0, padding or 5)
    layout.HorizontalAlignment = hAlign or Enum.HorizontalAlignment.Center
    layout.VerticalAlignment = vAlign or Enum.VerticalAlignment.Top
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = parent
    return layout
end

local function CreateButton(text, size, position, color, textColor)
    local btn = Create("TextButton", {
        Text = text,
        Size = size,
        Position = position or UDim2.new(0, 0, 0, 0),
        BackgroundColor3 = color or Theme.Accent,
        TextColor3 = textColor or Theme.White,
        Font = Enum.Font.GothamBold,
        TextSize = 14,
        AutoButtonColor = true,
        BorderSizePixel = 0,
    })
    AddCorner(btn, 6)
    return btn
end

local function CreateLabel(text, size, position, textColor, fontSize, font)
    return Create("TextLabel", {
        Text = text,
        Size = size,
        Position = position or UDim2.new(0, 0, 0, 0),
        BackgroundTransparency = 1,
        TextColor3 = textColor or Theme.White,
        Font = font or Enum.Font.GothamBold,
        TextSize = fontSize or 16,
        TextXAlignment = Enum.TextXAlignment.Center,
    })
end

---============================================
--- MAIN SCREENGUI
---============================================
local ScreenGui = Create("ScreenGui", {
    Name = "JoJoIncrementalGui",
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    Parent = playerGui,
})

---============================================
--- MAIN FRAME (Always visible - top HUD)
---============================================
local MainFrame = Create("Frame", {
    Name = "MainFrame",
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    Parent = ScreenGui,
})

-- Title bar
local TitleBar = Create("Frame", {
    Name = "TitleBar",
    Size = UDim2.new(1, 0, 0, 40),
    Position = UDim2.new(0, 0, 0, 0),
    BackgroundColor3 = Theme.Primary,
    BackgroundTransparency = 0.1,
    BorderSizePixel = 0,
    Parent = MainFrame,
})

local TitleText = CreateLabel(
    "⭐ JoJo's Bizarre Incremental ⭐",
    UDim2.new(0.5, 0, 1, 0),
    UDim2.new(0.25, 0, 0, 0),
    Theme.Gold, 18, Enum.Font.GothamBold
)
TitleText.Parent = TitleBar

-- Info displays in title bar
local LevelDisplay = CreateLabel(
    "Lv.1 | New Stand User",
    UDim2.new(0.25, 0, 1, 0),
    UDim2.new(0, 10, 0, 0),
    Theme.LightGray, 13, Enum.Font.Gotham
)
LevelDisplay.Name = "LevelDisplay"
LevelDisplay.TextXAlignment = Enum.TextXAlignment.Left
LevelDisplay.Parent = MainFrame -- MainFrame for easy access

local RebirthDisplay = CreateLabel(
    "Rebirths: 0 | Prestiges: 0",
    UDim2.new(0.2, 0, 1, 0),
    UDim2.new(0.8, -10, 0, 0),
    Theme.LightGray, 12, Enum.Font.Gotham
)
RebirthDisplay.Name = "RebirthDisplay"
RebirthDisplay.TextXAlignment = Enum.TextXAlignment.Right
RebirthDisplay.Parent = MainFrame

---============================================
--- POWER DISPLAY (Center)
---============================================
local PowerDisplay = CreateLabel(
    "0 Stand Power",
    UDim2.new(0.5, 0, 0, 35),
    UDim2.new(0.25, 0, 0, 50),
    Theme.Gold, 28, Enum.Font.GothamBold
)
PowerDisplay.Name = "PowerDisplay"
PowerDisplay.Parent = MainFrame

local ArrowDisplay = CreateLabel(
    "Arrows: 3 | Shards: 0",
    UDim2.new(0.4, 0, 0, 20),
    UDim2.new(0.3, 0, 0, 88),
    Theme.LightGray, 14, Enum.Font.Gotham
)
ArrowDisplay.Name = "ArrowDisplay"
ArrowDisplay.Parent = MainFrame

local StandDisplay = CreateLabel(
    "Stand: None",
    UDim2.new(0.4, 0, 0, 20),
    UDim2.new(0.3, 0, 0, 108),
    Theme.Accent, 14, Enum.Font.GothamBold
)
StandDisplay.Name = "StandDisplay"
StandDisplay.Parent = MainFrame

---============================================
--- HP BAR
---============================================
local HPBar = Create("Frame", {
    Name = "HPBar",
    Size = UDim2.new(0.3, 0, 0, 20),
    Position = UDim2.new(0.35, 0, 0, 135),
    BackgroundColor3 = Color3.fromRGB(60, 0, 0),
    BorderSizePixel = 0,
    Parent = MainFrame,
})
AddCorner(HPBar, 4)

local HPFill = Create("Frame", {
    Name = "Fill",
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundColor3 = Theme.HPGreen,
    BorderSizePixel = 0,
    Parent = HPBar,
})
AddCorner(HPFill, 4)

local HPText = CreateLabel("100 / 100 HP", UDim2.new(1, 0, 1, 0), nil, Theme.White, 11, Enum.Font.GothamBold)
HPText.Name = "HPText"
HPText.ZIndex = 2
HPText.Parent = HPBar

---============================================
--- CLICK BUTTON (Big central button)
---============================================
local ClickButton = Create("TextButton", {
    Name = "ClickButton",
    Size = UDim2.new(0, 180, 0, 180),
    Position = UDim2.new(0.5, -90, 0.5, -60),
    BackgroundColor3 = Theme.Accent,
    Text = "",
    AutoButtonColor = true,
    BorderSizePixel = 0,
    Parent = MainFrame,
})
AddCorner(ClickButton, 90) -- Circle

local ClickButtonGlow = Create("Frame", {
    Name = "Glow",
    Size = UDim2.new(1, 10, 1, 10),
    Position = UDim2.new(0, -5, 0, -5),
    BackgroundTransparency = 0.5,
    BackgroundColor3 = Theme.Accent,
    BorderSizePixel = 0,
    ZIndex = 0,
    Parent = ClickButton,
})
AddCorner(ClickButtonGlow, 95)

local ClickButtonText = CreateLabel("CLICK!\n(SPACE)", UDim2.new(1, 0, 1, 0), nil, Theme.White, 22, Enum.Font.GothamBold)
ClickButtonText.Parent = ClickButton
ClickButtonText.ZIndex = 2

-- Pulsing animation for click button
spawn(function()
    while true do
        TweenService:Create(ClickButtonGlow, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            BackgroundTransparency = 0.8,
            Size = UDim2.new(1, 20, 1, 20),
            Position = UDim2.new(0, -10, 0, -10),
        }):Play()
        wait(1)
        TweenService:Create(ClickButtonGlow, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            BackgroundTransparency = 0.5,
            Size = UDim2.new(1, 10, 1, 10),
            Position = UDim2.new(0, -5, 0, -5),
        }):Play()
        wait(1)
    end
end)

---============================================
--- NAVIGATION BAR (Bottom)
---============================================
local NavBar = Create("Frame", {
    Name = "NavBar",
    Size = UDim2.new(1, 0, 0, 50),
    Position = UDim2.new(0, 0, 1, -50),
    BackgroundColor3 = Theme.Primary,
    BackgroundTransparency = 0.05,
    BorderSizePixel = 0,
    Parent = MainFrame,
})

AddListLayout(NavBar, Enum.FillDirection.Horizontal, 5, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)
AddPadding(NavBar, 5)

local navItems = {
    {Name = "NavShop", Text = "Shop", Color = Theme.Green},
    {Name = "NavStands", Text = "Stands", Color = Theme.Accent},
    {Name = "NavCombat", Text = "Combat", Color = Theme.Red},
    {Name = "NavQuests", Text = "Quests", Color = Theme.Gold},
    {Name = "NavStats", Text = "Stats", Color = Theme.Blue},
    {Name = "NavArrow", Text = "Arrow", Color = Color3.fromRGB(255, 150, 0)},
}

for i, nav in ipairs(navItems) do
    local btn = CreateButton(nav.Text, UDim2.new(0, 90, 0, 36), nil, nav.Color)
    btn.Name = nav.Name
    btn.LayoutOrder = i
    btn.TextSize = 13
    btn.Parent = NavBar
end

---============================================
--- NOTIFICATION FRAME (Top-right)
---============================================
local NotificationFrame = Create("Frame", {
    Name = "NotificationFrame",
    Size = UDim2.new(0, 300, 0, 400),
    Position = UDim2.new(1, -310, 0, 50),
    BackgroundTransparency = 1,
    Parent = ScreenGui,
})
AddListLayout(NotificationFrame, Enum.FillDirection.Vertical, 5)

---============================================
--- SHOP FRAME
---============================================
local ShopFrame = Create("Frame", {
    Name = "ShopFrame",
    Size = UDim2.new(0.5, 0, 0.65, 0),
    Position = UDim2.new(0.25, 0, 0.17, 0),
    BackgroundColor3 = Theme.Primary,
    BackgroundTransparency = 0.05,
    Visible = false,
    BorderSizePixel = 0,
    Parent = ScreenGui,
})
AddCorner(ShopFrame, 12)
AddStroke(ShopFrame, Theme.Green, 2)
AddPadding(ShopFrame, 10)

local ShopTitle = CreateLabel("UPGRADE SHOP", UDim2.new(1, 0, 0, 30), nil, Theme.Green, 20)
ShopTitle.Parent = ShopFrame

local ShopScroll = Create("ScrollingFrame", {
    Name = "ShopScroll",
    Size = UDim2.new(1, 0, 1, -100),
    Position = UDim2.new(0, 0, 0, 35),
    BackgroundTransparency = 1,
    ScrollBarThickness = 4,
    ScrollBarImageColor3 = Theme.Accent,
    CanvasSize = UDim2.new(0, 0, 0, 1200),
    Parent = ShopFrame,
})
AddListLayout(ShopScroll, Enum.FillDirection.Vertical, 5)

-- Create upgrade buttons (connected to server via MainClient)
local upgradeNames = {
    "Click Power +1", "Auto Click", "Click Multiplier x1.1",
    "Stand EXP Boost", "Luck Boost", "Critical Chance",
    "Critical Damage", "Auto Power Gen", "Stand Slot +1", "Arrow Finder"
}

for i, name in ipairs(upgradeNames) do
    local upgradeRow = Create("Frame", {
        Name = "Upgrade_" .. i,
        Size = UDim2.new(1, -10, 0, 40),
        BackgroundColor3 = Theme.Secondary,
        BorderSizePixel = 0,
        LayoutOrder = i,
        Parent = ShopScroll,
    })
    AddCorner(upgradeRow, 6)
    
    local nameLabel = CreateLabel(name, UDim2.new(0.5, 0, 1, 0), UDim2.new(0, 5, 0, 0), Theme.White, 12, Enum.Font.Gotham)
    nameLabel.TextXAlignment = Enum.TextXAlignment.Left
    nameLabel.Parent = upgradeRow
    
    local buyBtn = CreateButton("BUY", UDim2.new(0, 70, 0, 30), UDim2.new(1, -155, 0.5, -15), Theme.Green)
    buyBtn.Name = "BuyBtn"
    buyBtn.TextSize = 12
    buyBtn.Parent = upgradeRow
    buyBtn.MouseButton1Click:Connect(function()
        ReplicatedStorage:WaitForChild("RE_BuyUpgrade"):FireServer(i)
    end)
    
    local maxBtn = CreateButton("MAX", UDim2.new(0, 55, 0, 30), UDim2.new(1, -80, 0.5, -15), Theme.Gold)
    maxBtn.Name = "MaxBtn"
    maxBtn.TextSize = 12
    maxBtn.Parent = upgradeRow
    maxBtn.MouseButton1Click:Connect(function()
        ReplicatedStorage:WaitForChild("RE_BuyMaxUpgrade"):FireServer(i)
    end)
end

-- Rebirth Button
local RebirthButton = CreateButton("REBIRTH", UDim2.new(0.45, 0, 0, 35), UDim2.new(0, 5, 1, -55), Color3.fromRGB(255, 100, 255))
RebirthButton.Name = "RebirthButton"
RebirthButton.TextSize = 15
RebirthButton.Parent = ShopFrame

-- Prestige Button
local PrestigeButton = CreateButton("REQUIEM PRESTIGE", UDim2.new(0.45, 0, 0, 35), UDim2.new(0.5, 5, 1, -55), Theme.Gold)
PrestigeButton.Name = "PrestigeButton"
PrestigeButton.TextSize = 14
PrestigeButton.Parent = ShopFrame

-- Close button
local ShopClose = CreateButton("X", UDim2.new(0, 30, 0, 30), UDim2.new(1, -35, 0, 5), Theme.Red)
ShopClose.Parent = ShopFrame
ShopClose.MouseButton1Click:Connect(function()
    ShopFrame.Visible = false
end)

---============================================
--- STAND FRAME (Inventory & Collection)
---============================================
local StandFrame = Create("Frame", {
    Name = "StandFrame",
    Size = UDim2.new(0.55, 0, 0.65, 0),
    Position = UDim2.new(0.225, 0, 0.17, 0),
    BackgroundColor3 = Theme.Primary,
    BackgroundTransparency = 0.05,
    Visible = false,
    BorderSizePixel = 0,
    Parent = ScreenGui,
})
AddCorner(StandFrame, 12)
AddStroke(StandFrame, Theme.Accent, 2)
AddPadding(StandFrame, 10)

local StandTitle = CreateLabel("STAND COLLECTION", UDim2.new(1, 0, 0, 30), nil, Theme.Accent, 20)
StandTitle.Parent = StandFrame

local StandScroll = Create("ScrollingFrame", {
    Name = "StandScroll",
    Size = UDim2.new(1, 0, 1, -45),
    Position = UDim2.new(0, 0, 0, 40),
    BackgroundTransparency = 1,
    ScrollBarThickness = 4,
    ScrollBarImageColor3 = Theme.Accent,
    CanvasSize = UDim2.new(0, 0, 0, 2000),
    Parent = StandFrame,
})
AddListLayout(StandScroll, Enum.FillDirection.Vertical, 5)

-- Stand entries will be populated dynamically by MainClient
-- Placeholder for stand list
local StandPlaceholder = CreateLabel(
    "Use Stand Arrows to discover Stands!\nPress the Arrow tab to use your arrows.",
    UDim2.new(1, 0, 0, 60), nil, Theme.DarkGray, 13, Enum.Font.Gotham
)
StandPlaceholder.Name = "Placeholder"
StandPlaceholder.TextWrapped = true
StandPlaceholder.Parent = StandScroll

local StandClose = CreateButton("X", UDim2.new(0, 30, 0, 30), UDim2.new(1, -35, 0, 5), Theme.Red)
StandClose.Parent = StandFrame
StandClose.MouseButton1Click:Connect(function()
    StandFrame.Visible = false
end)

---============================================
--- COMBAT FRAME
---============================================
local CombatFrame = Create("Frame", {
    Name = "CombatFrame",
    Size = UDim2.new(0.5, 0, 0.6, 0),
    Position = UDim2.new(0.25, 0, 0.2, 0),
    BackgroundColor3 = Theme.Primary,
    BackgroundTransparency = 0.05,
    Visible = false,
    BorderSizePixel = 0,
    Parent = ScreenGui,
})
AddCorner(CombatFrame, 12)
AddStroke(CombatFrame, Theme.Red, 2)
AddPadding(CombatFrame, 10)

local CombatTitle = CreateLabel("COMBAT", UDim2.new(1, 0, 0, 30), nil, Theme.Red, 20)
CombatTitle.Parent = CombatFrame

-- Enemy info
local EnemyName = CreateLabel("No Enemy", UDim2.new(1, 0, 0, 25), UDim2.new(0, 0, 0, 35), Theme.White, 16)
EnemyName.Name = "EnemyName"
EnemyName.Parent = CombatFrame

local EnemyDesc = CreateLabel("", UDim2.new(1, 0, 0, 20), UDim2.new(0, 0, 0, 58), Theme.DarkGray, 11, Enum.Font.Gotham)
EnemyDesc.Name = "EnemyDesc"
EnemyDesc.TextWrapped = true
EnemyDesc.Parent = CombatFrame

-- Enemy HP Bar
local EnemyHPBar = Create("Frame", {
    Name = "EnemyHPBar",
    Size = UDim2.new(0.8, 0, 0, 22),
    Position = UDim2.new(0.1, 0, 0, 82),
    BackgroundColor3 = Color3.fromRGB(60, 0, 0),
    BorderSizePixel = 0,
    Parent = CombatFrame,
})
AddCorner(EnemyHPBar, 4)

local EnemyHPFill = Create("Frame", {
    Name = "Fill",
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundColor3 = Theme.HPRed,
    BorderSizePixel = 0,
    Parent = EnemyHPBar,
})
AddCorner(EnemyHPFill, 4)

local EnemyHPText = CreateLabel("0 / 0", UDim2.new(1, 0, 1, 0), nil, Theme.White, 11, Enum.Font.GothamBold)
EnemyHPText.Name = "HPText"
EnemyHPText.ZIndex = 2
EnemyHPText.Parent = EnemyHPBar

-- Combat log
local CombatLog = CreateLabel("Press FIGHT to start combat!", UDim2.new(1, 0, 0, 50), UDim2.new(0, 0, 0, 115), Theme.LightGray, 13, Enum.Font.Gotham)
CombatLog.Name = "CombatLog"
CombatLog.TextWrapped = true
CombatLog.Parent = CombatFrame

-- Combat buttons
local FightButton = CreateButton("FIGHT! (F)", UDim2.new(0.4, 0, 0, 40), UDim2.new(0.05, 0, 0, 175), Theme.Green)
FightButton.Name = "FightButton"
FightButton.TextSize = 16
FightButton.Parent = CombatFrame

local AttackButton = CreateButton("ATTACK", UDim2.new(0.4, 0, 0, 40), UDim2.new(0.55, 0, 0, 175), Theme.Red)
AttackButton.Name = "AttackButton"
AttackButton.TextSize = 16
AttackButton.Parent = CombatFrame

-- Ability buttons
for i = 1, 4 do
    local abilBtn = CreateButton("Ability " .. i .. " (" .. i .. ")", UDim2.new(0.22, 0, 0, 35), UDim2.new((i-1) * 0.24 + 0.02, 0, 0, 225), Theme.Accent)
    abilBtn.Name = "Ability" .. i
    abilBtn.TextSize = 11
    abilBtn.Parent = CombatFrame
end

local CombatClose = CreateButton("X", UDim2.new(0, 30, 0, 30), UDim2.new(1, -35, 0, 5), Theme.Red)
CombatClose.Parent = CombatFrame
CombatClose.MouseButton1Click:Connect(function()
    CombatFrame.Visible = false
end)

---============================================
--- QUEST FRAME
---============================================
local QuestFrame = Create("Frame", {
    Name = "QuestFrame",
    Size = UDim2.new(0.45, 0, 0.55, 0),
    Position = UDim2.new(0.275, 0, 0.22, 0),
    BackgroundColor3 = Theme.Primary,
    BackgroundTransparency = 0.05,
    Visible = false,
    BorderSizePixel = 0,
    Parent = ScreenGui,
})
AddCorner(QuestFrame, 12)
AddStroke(QuestFrame, Theme.Gold, 2)
AddPadding(QuestFrame, 10)

local QuestTitle = CreateLabel("QUESTS", UDim2.new(1, 0, 0, 30), nil, Theme.Gold, 20)
QuestTitle.Parent = QuestFrame

local StoryQuestLabel = CreateLabel("Story Quest: Loading...", UDim2.new(1, 0, 0, 60), UDim2.new(0, 0, 0, 40), Theme.White, 13, Enum.Font.Gotham)
StoryQuestLabel.Name = "StoryQuestLabel"
StoryQuestLabel.TextWrapped = true
StoryQuestLabel.TextYAlignment = Enum.TextYAlignment.Top
StoryQuestLabel.Parent = QuestFrame

local CompleteStoryButton = CreateButton("Complete Story Quest", UDim2.new(0.5, 0, 0, 30), UDim2.new(0.25, 0, 0, 105), Theme.Gold)
CompleteStoryButton.Name = "CompleteStoryButton"
CompleteStoryButton.TextSize = 12
CompleteStoryButton.Parent = QuestFrame

local DailyQuestTitle = CreateLabel("Daily Quests", UDim2.new(1, 0, 0, 25), UDim2.new(0, 0, 0, 145), Theme.Gold, 16)
DailyQuestTitle.Parent = QuestFrame

local DailyQuestScroll = Create("ScrollingFrame", {
    Name = "DailyScroll",
    Size = UDim2.new(1, 0, 1, -185),
    Position = UDim2.new(0, 0, 0, 175),
    BackgroundTransparency = 1,
    ScrollBarThickness = 4,
    CanvasSize = UDim2.new(0, 0, 0, 300),
    Parent = QuestFrame,
})
AddListLayout(DailyQuestScroll, Enum.FillDirection.Vertical, 5)

local QuestClose = CreateButton("X", UDim2.new(0, 30, 0, 30), UDim2.new(1, -35, 0, 5), Theme.Red)
QuestClose.Parent = QuestFrame
QuestClose.MouseButton1Click:Connect(function()
    QuestFrame.Visible = false
end)

---============================================
--- STAT FRAME
---============================================
local StatFrame = Create("Frame", {
    Name = "StatFrame",
    Size = UDim2.new(0.4, 0, 0.55, 0),
    Position = UDim2.new(0.3, 0, 0.22, 0),
    BackgroundColor3 = Theme.Primary,
    BackgroundTransparency = 0.05,
    Visible = false,
    BorderSizePixel = 0,
    Parent = ScreenGui,
})
AddCorner(StatFrame, 12)
AddStroke(StatFrame, Theme.Blue, 2)
AddPadding(StatFrame, 10)

local StatTitle = CreateLabel("STATS", UDim2.new(1, 0, 0, 30), nil, Theme.Blue, 20)
StatTitle.Parent = StatFrame

local StatScroll = Create("ScrollingFrame", {
    Name = "StatScroll",
    Size = UDim2.new(1, 0, 1, -45),
    Position = UDim2.new(0, 0, 0, 40),
    BackgroundTransparency = 1,
    ScrollBarThickness = 4,
    CanvasSize = UDim2.new(0, 0, 0, 500),
    Parent = StatFrame,
})
AddListLayout(StatScroll, Enum.FillDirection.Vertical, 5)

local statNames = {"Power", "Speed", "Durability", "Range", "Precision", "Potential"}
for i, statName in ipairs(statNames) do
    local statRow = Create("Frame", {
        Name = "Stat_" .. statName,
        Size = UDim2.new(1, -10, 0, 40),
        BackgroundColor3 = Theme.Secondary,
        BorderSizePixel = 0,
        LayoutOrder = i,
        Parent = StatScroll,
    })
    AddCorner(statRow, 6)
    
    local label = CreateLabel(statName .. ": 1", UDim2.new(0.6, 0, 1, 0), UDim2.new(0, 10, 0, 0), Theme.White, 13, Enum.Font.Gotham)
    label.Name = "Label"
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = statRow
    
    local upgradeBtn = CreateButton("UPGRADE", UDim2.new(0, 85, 0, 30), UDim2.new(1, -95, 0.5, -15), Theme.Blue)
    upgradeBtn.Name = "UpgradeBtn"
    upgradeBtn.TextSize = 12
    upgradeBtn.Parent = statRow
    upgradeBtn.MouseButton1Click:Connect(function()
        ReplicatedStorage:WaitForChild("RE_UpgradeStat"):FireServer(statName)
    end)
end

local StatClose = CreateButton("X", UDim2.new(0, 30, 0, 30), UDim2.new(1, -35, 0, 5), Theme.Red)
StatClose.Parent = StatFrame
StatClose.MouseButton1Click:Connect(function()
    StatFrame.Visible = false
end)

---============================================
--- ARROW FRAME (Stand Gacha)
---============================================
local ArrowFrame = Create("Frame", {
    Name = "ArrowFrame",
    Size = UDim2.new(0.45, 0, 0.5, 0),
    Position = UDim2.new(0.275, 0, 0.25, 0),
    BackgroundColor3 = Theme.Primary,
    BackgroundTransparency = 0.05,
    Visible = false,
    BorderSizePixel = 0,
    Parent = ScreenGui,
})
AddCorner(ArrowFrame, 12)
AddStroke(ArrowFrame, Color3.fromRGB(255, 150, 0), 2)
AddPadding(ArrowFrame, 10)

local ArrowTitle = CreateLabel("STAND ARROW", UDim2.new(1, 0, 0, 30), nil, Color3.fromRGB(255, 150, 0), 20)
ArrowTitle.Parent = ArrowFrame

local ArrowDesc = CreateLabel(
    "Use Stand Arrows to discover new Stands!\nHigher Luck = Better chances!",
    UDim2.new(1, 0, 0, 40), UDim2.new(0, 0, 0, 35),
    Theme.LightGray, 12, Enum.Font.Gotham
)
ArrowDesc.TextWrapped = true
ArrowDesc.Parent = ArrowFrame

-- Rarity info
local RarityInfo = CreateLabel(
    "Common(50%) | Uncommon(25%) | Rare(13%) | Epic(7%) | Legendary(3.5%) | Mythical(1.2%) | Heaven(0.3%)",
    UDim2.new(1, 0, 0, 30), UDim2.new(0, 0, 0, 78),
    Theme.DarkGray, 9, Enum.Font.Gotham
)
RarityInfo.TextWrapped = true
RarityInfo.Parent = ArrowFrame

-- Pull buttons
local SinglePull = CreateButton("1x Pull (1 Arrow)", UDim2.new(0.4, 0, 0, 45), UDim2.new(0.05, 0, 0, 120), Color3.fromRGB(255, 150, 0))
SinglePull.Name = "SinglePull"
SinglePull.TextSize = 14
SinglePull.Parent = ArrowFrame

local MultiPull = CreateButton("10x Pull (10 Arrows)\nGuaranteed Rare+!", UDim2.new(0.4, 0, 0, 45), UDim2.new(0.55, 0, 0, 120), Theme.Gold)
MultiPull.Name = "MultiPull"
MultiPull.TextSize = 12
MultiPull.Parent = ArrowFrame

-- Pull result display
local PullResult = CreateLabel("", UDim2.new(1, 0, 0, 80), UDim2.new(0, 0, 0, 180), Theme.White, 14, Enum.Font.GothamBold)
PullResult.Name = "PullResult"
PullResult.TextWrapped = true
PullResult.TextYAlignment = Enum.TextYAlignment.Top
PullResult.Parent = ArrowFrame

local ArrowClose = CreateButton("X", UDim2.new(0, 30, 0, 30), UDim2.new(1, -35, 0, 5), Theme.Red)
ArrowClose.Parent = ArrowFrame
ArrowClose.MouseButton1Click:Connect(function()
    ArrowFrame.Visible = false
end)

---============================================
--- DONE
---============================================
print("[JoJo Incremental] GUI Built Successfully!")
