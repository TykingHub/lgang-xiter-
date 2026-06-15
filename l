local Rayfield = loadstring(game:HttpGet('https://sirius.menu'))()

local Window = Rayfield:CreateWindow({
    Name = "SPEED EVOLVE SCRIPT.",
    Icon = 0,
    LoadingTitle = "Rayfield Interface Suite",
    LoadingSubtitle = "By Tyking Hub",
    ShowText = "Rayfield",
    Theme = "Default",
    ToggleUIKeybind = "K",
    DisableRayfieldPrompts = false,
    DisableBuildWarnings = false,
    ConfigurationSaving = {
       Enabled = true,
       FolderName = nil,
       FileName = "Tyking Hub"
    },
    Discord = {
       Enabled = true,
       Invite = "reYxXBkuU",
       RememberJoins = true
    },
    KeySystem = true,
    KeySettings = {
       Title = "Speed Evolve",
       Subtitle = "Key System",
       Note = "Key en discord.gg/reYxXBkuU",
       FileName = "TykingKey",
       SaveKey = true,
       GrabKeyFromSite = false,
       Key = {"123"}
    }
})

local MainTab = Window:CreateTab("Basic", nil)
local MainSection = MainTab:CreateSection("Basic Scripts.")

local Button = MainTab:CreateButton({
   Name = "Auto Rebirth.",
   Callback = function()
        _G.AutoRebirth = true
task.spawn(function()
    local Player = game.Players.LocalPlayer
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    while true do
        if not _G.AutoRebirth then break end
        task.wait(0.1)
        local leaderstats = Player:FindFirstChild("leaderstats")
        local speed = leaderstats and (leaderstats:FindFirstChild("Speed") or leaderstats:FindFirstChild("Steps"))
        local rebirths = leaderstats and leaderstats:FindFirstChild("Rebirths")
        if speed and rebirths then
            local speedNeeded = 1000 + (rebirths.Value * 500)
            if speed.Value >= speedNeeded then
                local RebirthRemote = ReplicatedStorage:FindFirstChild("Rebirth") or ReplicatedStorage:FindFirstChild("RequestRebirth") or ReplicatedStorage:FindFirstChild("DoRebirth") or (ReplicatedStorage:FindFirstChild("Remotes") and ReplicatedStorage.Remotes:FindFirstChild("Rebirth")) or (ReplicatedStorage:FindFirstChild("Events") and ReplicatedStorage.Events:FindFirstChild("Rebirth"))
                if RebirthRemote and RebirthRemote:IsA("RemoteEvent") then RebirthRemote:FireServer() end
            end
        end
    end
end)
   end
})

local Button = MainTab:CreateButton({
   Name = "Disable auto rebirth",
   Callback = function() _G.AutoRebirth = false end
})

local Button = MainTab:CreateButton({
   Name = "Auto walk",
   Callback = function()
        _G.AutoWalk = true
task.spawn(function()
    local Player = game.Players.LocalPlayer
    while true do
        if not _G.AutoWalk then break end
        task.wait(0.01)
        local Character = Player.Character
        local HRP = Character and Character:FindFirstChild("HumanoidRootPart")
        if HRP then
            HRP.CFrame = HRP.CFrame * CFrame.new(0, 0, 0.05)
            task.wait(0.01)
            HRP.CFrame = HRP.CFrame * CFrame.new(0, 0, -0.05)
        end
    end
end)
   end
})

local Button = MainTab:CreateButton({
   Name = "Disable Anti Walk",
   Callback = function() _G.AutoWalk = false end
})

local Button = MainTab:CreateButton({
   Name = "Anti AFK",
   Callback = function()
        _G.AntiAFK = true
task.spawn(function()
    local Player = game.Players.LocalPlayer
    local VirtualUser = game:GetService("VirtualUser")
    while true do
        if not _G.AntiAFK then break end
        task.wait(15)
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new(0, 0))
    end
end)
   end
})

local Button = MainTab:CreateButton({
   Name = "Disable Anti AFK",
   Callback = function() _G.AntiAFK = false end
})

local Button = MainTab:CreateButton({
   Name = "Fps up",
   Callback = function()
        _G.FPSBoost = true
task.spawn(function()
    local lighting = game:GetService("Lighting")
    local terrain = workspace:FindFirstChildOfClass("Terrain")
    if terrain then
        terrain.WaterWaveSize = 0
        terrain.WaterWaveSpeed = 0
        terrain.WaterReflectance = 0
        terrain.WaterDetailSize = 0
    end
    lighting.GlobalShadows = false
    lighting.FogEnd = 9e9
    settings().Rendering.QualityLevel = 1
    while true do
        if not _G.FPSBoost then break end
        task.wait(2)
        for _, obj in pairs(workspace:GetDescendants()) do
            if obj:IsA("Part") or obj:IsA("MeshPart") or obj:IsA("UnionOperation") then
                obj.Material = Enum.Material.SmoothPlastic
                obj.Reflectance = 0
            elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Smoke") or obj:IsA("Sparkles") then
                obj.Enabled = false
            elseif obj:IsA("Decal") or obj:IsA("Texture") then
                obj:Destroy()
            end
        end
    end
end)
   end
})

local Dropdown = MainTab:CreateDropdown({
   Name = "World 1-3",
   Options = {"World 1", "World 2", "World 3"},
   CurrentOption = {"World 1"},
   MultipleOptions = false,
   Flag = "Select World",
   Callback = function(Options)
        local worldSelected = type(Options) == "table" and Options[1] or Options
        _G.CurrentWorldHatch = worldSelected
   end
})

local EggDropdown = MainTab:CreateDropdown({
   Name = "Seleccionar Huevo",
   Options = {"Egg 1", "Egg 2", "Egg 3", "Egg 4", "Egg 5"},
   CurrentOption = {"Egg 1"},
   MultipleOptions = false,
   Callback = function(Options)
        local egg = type(Options) == "table" and Options[1] or Options
        local num = tonumber(egg:match("%d+")) or 1
        _G.SelectedEgg = num
   end
})

local Button = MainTab:CreateButton({
   Name = "Auto Hatch ON",
   Callback = function()
        _G.AutoHatch = true
task.spawn(function()
    while _G.AutoHatch do
        task.wait(0.1)
        local currentWorld = _G.CurrentWorldHatch or "World 1"
        local eggNum = _G.SelectedEgg or 1
        local worldOffset = currentWorld == "World 2" and 5 or currentWorld == "World 3" and 10 or 0
        local targetEgg = worldOffset + eggNum
        local rs = game:GetService("ReplicatedStorage")
        local hatchRemote = rs:FindFirstChild("HatchEgg") or rs:FindFirstChild("OpenEgg") or rs:FindFirstChild("BuyEgg")
        if hatchRemote then
            hatchRemote:FireServer(targetEgg)
        end
    end
end)
   end
})

local Button = MainTab:CreateButton({
   Name = "Auto Hatch OFF",
   Callback = function() _G.AutoHatch = false end
})

local Slider = MainTab:CreateSlider({
   Name = "Velocidad (WalkSpeed)",
   Range = {16, 2000},
   Increment = 1,
   CurrentValue = 16,
   Flag = "SpeedSlider",
   Callback = function(Value)
        local char = game.Players.LocalPlayer.Character
        if char and char:FindFirstChild("Humanoid") then
            char.Humanoid.WalkSpeed = Value
        end
   end
})

local Button = MainTab:CreateButton({
   Name = "Super Speed x1000",
   Callback = function() 
        local char = game.Players.LocalPlayer.Character
        if char and char:FindFirstChild("Humanoid") then char.Humanoid.WalkSpeed = 1000 end
   end
})

local Button = MainTab:CreateButton({
   Name = "God Mode Speed + Jump",
   Callback = function() 
        local char = game.Players.LocalPlayer.Character
        if char and char:FindFirstChild("Humanoid") then 
            char.Humanoid.WalkSpeed = 500
            char.Humanoid.JumpPower = 300 
        end
   end
})

local Button = MainTab:CreateButton({
   Name = "Auto Win Loop",
   Callback = function() _G.AutoWinLoop = true end
})

local Button = MainTab:CreateButton({
   Name = "Auto Collect Orbs / Velocity",
   Callback = function() _G.AutoCollect = true end
})

local Button = MainTab:CreateButton({
   Name = "Auto Upgrade All",
   Callback = function() _G.AutoUpgrade = true end
})

local Button = MainTab:CreateButton({
   Name = "TP al Bloque de Win",
   Callback = function()
        for _, v in pairs(workspace:GetDescendants()) do
            if v.Name:lower():find("win") or v.Name:lower():find("victory") or v.Name:lower():find("finish") or v.Name:lower():find("goal") then
                local hrp = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if hrp then 
                    hrp.CFrame = v.CFrame + Vector3.new(0, 8, 0) 
                    break 
                end
            end
        end
   end
})

local Button = MainTab:CreateButton({
   Name = "Velocidad Maxima (2000)",
   Callback = function() 
        local char = game.Players.LocalPlayer.Character
        if char and char:FindFirstChild("Humanoid") then char.Humanoid.WalkSpeed = 2000 end
   end
})

print("Tyking Hub Loaded!")
