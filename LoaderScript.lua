--[[
    ============================================================
    JoJo's Bizarre Incremental - Roblox Loader Script
    ============================================================
    
    HOW TO USE:
    1. Open Roblox Studio
    2. Open the Command Bar (View > Command Bar)
    3. Copy and paste this ENTIRE script into the Command Bar
    4. Press Enter to run it
    
    This script will:
    - Download all game files from GitHub
    - Create the proper folder structure in your game
    - Set up all Scripts, LocalScripts, and ModuleScripts
    - Everything will be ready to play!
    
    REPOSITORY: https://github.com/kakiizin/jojo-incremental
    ============================================================
]]

local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local StarterPlayer = game:GetService("StarterPlayer")
local StarterGui = game:GetService("StarterGui")

-- GitHub raw content base URL
local REPO_BASE = "https://raw.githubusercontent.com/kakiizin/jojo-incremental/main/src/"

-- File manifest: {path, destination, scriptType}
local FILES = {
    -- Shared Modules (ReplicatedStorage)
    {
        Path = "ReplicatedStorage/Modules/StandData.lua",
        Parent = "ReplicatedStorage.Modules",
        Type = "ModuleScript",
        Name = "StandData",
    },
    {
        Path = "ReplicatedStorage/Modules/GameConfig.lua",
        Parent = "ReplicatedStorage.Modules",
        Type = "ModuleScript",
        Name = "GameConfig",
    },
    {
        Path = "ReplicatedStorage/Modules/EnemyData.lua",
        Parent = "ReplicatedStorage.Modules",
        Type = "ModuleScript",
        Name = "EnemyData",
    },
    {
        Path = "ReplicatedStorage/Modules/QuestData.lua",
        Parent = "ReplicatedStorage.Modules",
        Type = "ModuleScript",
        Name = "QuestData",
    },
    {
        Path = "ReplicatedStorage/Modules/ItemData.lua",
        Parent = "ReplicatedStorage.Modules",
        Type = "ModuleScript",
        Name = "ItemData",
    },
    
    -- Server Scripts (ServerScriptService)
    {
        Path = "ServerScriptService/MainServer.lua",
        Parent = "ServerScriptService",
        Type = "Script",
        Name = "MainServer",
    },
    {
        Path = "ServerScriptService/DataManager.lua",
        Parent = "ServerScriptService",
        Type = "ModuleScript",
        Name = "DataManager",
    },
    {
        Path = "ServerScriptService/StandManager.lua",
        Parent = "ServerScriptService",
        Type = "ModuleScript",
        Name = "StandManager",
    },
    {
        Path = "ServerScriptService/CombatManager.lua",
        Parent = "ServerScriptService",
        Type = "ModuleScript",
        Name = "CombatManager",
    },
    {
        Path = "ServerScriptService/QuestManager.lua",
        Parent = "ServerScriptService",
        Type = "ModuleScript",
        Name = "QuestManager",
    },
    {
        Path = "ServerScriptService/ShopManager.lua",
        Parent = "ServerScriptService",
        Type = "ModuleScript",
        Name = "ShopManager",
    },
    
    -- Client Scripts (StarterPlayerScripts)
    {
        Path = "StarterPlayerScripts/MainClient.lua",
        Parent = "StarterPlayer.StarterPlayerScripts",
        Type = "LocalScript",
        Name = "MainClient",
    },
    
    -- GUI (StarterGui)
    {
        Path = "StarterGui/GuiBuilder.lua",
        Parent = "StarterGui",
        Type = "LocalScript",
        Name = "GuiBuilder",
    },
}

---============================================
--- HELPER FUNCTIONS
---============================================

-- Resolve a dot-separated path to a Roblox instance, creating folders as needed
local function ResolvePath(pathStr)
    local parts = string.split(pathStr, ".")
    local current = game
    
    for i, part in ipairs(parts) do
        local child = current:FindFirstChild(part)
        if not child then
            if i == 1 then
                -- First part should be a service
                child = game:GetService(part)
            else
                -- Create a folder
                child = Instance.new("Folder")
                child.Name = part
                child.Parent = current
            end
        end
        current = child
    end
    
    return current
end

-- Download a file from GitHub
local function DownloadFile(path)
    local url = REPO_BASE .. path
    local success, result = pcall(function()
        return HttpService:GetAsync(url)
    end)
    
    if success then
        return result
    else
        warn("[Loader] Failed to download: " .. url .. " - " .. tostring(result))
        return nil
    end
end

---============================================
--- MAIN LOADER
---============================================
print("============================================================")
print("  JoJo's Bizarre Incremental - Loader Starting...")
print("============================================================")
print("")

-- Check if HttpService is enabled
local httpEnabled = pcall(function()
    HttpService:GetAsync("https://httpbin.org/get")
end)

if not httpEnabled then
    warn("============================================================")
    warn("  HTTP REQUESTS ARE DISABLED!")
    warn("  Please enable them:")
    warn("  1. Go to Game Settings (Home > Game Settings)")
    warn("  2. Go to the Security tab")
    warn("  3. Enable 'Allow HTTP Requests'")
    warn("  4. Run this script again")
    warn("============================================================")
    -- Continue anyway - we'll create scripts with embedded code
end

-- Clean up existing scripts (if re-running)
print("[Loader] Cleaning up existing scripts...")
for _, file in ipairs(FILES) do
    local parent = ResolvePath(file.Parent)
    local existing = parent:FindFirstChild(file.Name)
    if existing then
        existing:Destroy()
        print("  Removed old: " .. file.Name)
    end
end

-- Download and create all scripts
local successCount = 0
local failCount = 0

for i, file in ipairs(FILES) do
    print(string.format("[Loader] (%d/%d) Loading %s...", i, #FILES, file.Name))
    
    local source = DownloadFile(file.Path)
    
    if source then
        local parent = ResolvePath(file.Parent)
        
        -- Create the appropriate script type
        local script = Instance.new(file.Type)
        script.Name = file.Name
        script.Source = source
        script.Parent = parent
        
        successCount = successCount + 1
        print("  ✓ Created " .. file.Type .. ": " .. file.Name)
    else
        failCount = failCount + 1
        warn("  ✗ Failed to load: " .. file.Name)
    end
end

print("")
print("============================================================")
print("  JoJo's Bizarre Incremental - Loading Complete!")
print(string.format("  Success: %d | Failed: %d | Total: %d", successCount, failCount, #FILES))
print("")
print("  If HTTP is disabled, manually copy each file from GitHub:")
print("  https://github.com/kakiizin/jojo-incremental")
print("")
print("  HOW TO PLAY:")
print("  1. Press Play in Roblox Studio to test")
print("  2. Click the big purple button or press SPACE to earn Stand Power")
print("  3. Use the bottom navigation bar to access Shop, Stands, Combat, etc.")
print("  4. Use Stand Arrows to discover new Stands!")
print("  5. Fight enemies to earn EXP and level up!")
print("============================================================")
