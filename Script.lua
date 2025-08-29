-- Enhanced Fullscreen Loading Screen with 20 timed subtext messages, animated dots, and auto-run script (ESC-safe)
local Players = game:GetService("Players")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local gui = Instance.new("ScreenGui")
gui.Name = "AutoAge50_Enhanced"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Global
gui.DisplayOrder = 1000
gui.Parent = playerGui

-- Fullscreen black cover
local cover = Instance.new("Frame")
cover.Size = UDim2.new(1,0,1,0)
cover.BackgroundColor3 = Color3.new(0,0,0)
cover.BorderSizePixel = 0
cover.ZIndex = 1000
cover.Parent = gui

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0.15,0)
title.Position = UDim2.new(0,0,0.16,0)
title.BackgroundTransparency = 1
title.Text = "Auto Age 50"
title.TextColor3 = Color3.fromRGB(0,200,255)
title.TextStrokeTransparency = 0.2
title.TextScaled = true
title.Font = Enum.Font.GothamBlack
title.ZIndex = 1001
title.Parent = cover

-- Progress bar background
local barBG = Instance.new("Frame")
barBG.Size = UDim2.new(0.6,0,0.05,0)
barBG.Position = UDim2.new(0.2,0,0.46,0)
barBG.BackgroundColor3 = Color3.fromRGB(50,50,50)
barBG.BorderSizePixel = 0
barBG.ZIndex = 1001
barBG.Parent = cover

-- Progress fill
local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(0,0,1,0)
barFill.BackgroundColor3 = Color3.fromRGB(0,170,255)
barFill.BorderSizePixel = 0
barFill.ZIndex = 1002
barFill.Parent = barBG

-- Gradient for bar
local barGradient = Instance.new("UIGradient")
barGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0,170,255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0,255,255))
}
barGradient.Rotation = 45
barGradient.Parent = barFill

-- Glow effect
local barGlow = Instance.new("UIStroke")
barGlow.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
barGlow.Color = Color3.fromRGB(0, 255, 255)
barGlow.Transparency = 0.5
barGlow.Thickness = 2
barGlow.Parent = barFill

-- Percentage label
local percent = Instance.new("TextLabel")
percent.Size = UDim2.new(1,0,1,0)
percent.BackgroundTransparency = 1
percent.Text = "0%"
percent.TextColor3 = Color3.new(1,1,1)
percent.TextScaled = true
percent.Font = Enum.Font.GothamBold
percent.ZIndex = 1003
percent.Parent = barBG

-- Subtext
local sub = Instance.new("TextLabel")
sub.Size = UDim2.new(1,0,0.08,0)
sub.Position = UDim2.new(0,0,0.56,0)
sub.BackgroundTransparency = 1
sub.TextColor3 = Color3.fromRGB(180,180,180)
sub.TextScaled = true
sub.Font = Enum.Font.Gotham
sub.ZIndex = 1001
sub.Parent = cover

-- Warning (with shield emoji 🛡️)
local warning = Instance.new("TextLabel")
warning.Size = UDim2.new(1,0,0.08,0)
warning.Position = UDim2.new(0,0,0.64,0)
warning.BackgroundTransparency = 1
warning.Text = "⚠️ IMPORTANT: DO NOT LEAVE UNTIL LOADING IS COMPLETE — YOU MAY BE BANNED ⚠️\nSafety check running. 🛡️"
warning.TextColor3 = Color3.fromRGB(255,200,0)
warning.TextStrokeTransparency = 0.2
warning.TextScaled = true
warning.Font = Enum.Font.GothamBold
warning.ZIndex = 1001
warning.Parent = cover

-- Credits
local credits = Instance.new("TextLabel")
credits.Size = UDim2.new(1,0,0.05,0)
credits.Position = UDim2.new(0,0,0.92,0)
credits.BackgroundTransparency = 1
credits.Text = "Created by OnTheSpot"
credits.TextColor3 = Color3.fromRGB(0,200,255)
credits.TextStrokeTransparency = 0.2
credits.TextScaled = true
credits.Font = Enum.Font.GothamBold
credits.ZIndex = 1001
credits.Parent = cover

-- ESC stability
GuiService.MenuOpened:Connect(function()
    if gui and gui.Parent then
        gui.DisplayOrder = math.max(gui.DisplayOrder, 1000)
    end
end)

-- Subtext messages (20 total)
local messages = {
    "Checking pets",
    "Loading assets",
    "Optimizing settings",
    "Applying tweaks",
    "Spawning environment",
    "Calculating stats",
    "Syncing server",
    "Loading textures",
    "Applying shaders",
    "Validating data",
    "Scanning inventory",
    "Generating world",
    "Adjusting lighting",
    "Checking network",
    "Preparing UI",
    "Finalizing scripts",
    "Verifying security",
    "Updating cache",
    "Cleaning temporary files",
    "Almost done"
}

-- Show each message in proportion to progress bar with animated dots
task.spawn(function()
    local totalTime = 90
    local interval = totalTime / #messages
    for i = 1, #messages do
        if not (gui and gui.Parent) then break end
        local baseText = messages[i]
        local dots = 0
        local t0 = tick()
        while tick() - t0 < interval do
            dots = (dots % 3) + 1
            sub.Text = baseText .. string.rep(".", dots)
            task.wait(0.25)
        end
    end
end)

-- Pulsing for credits/warning using sine wave
task.spawn(function()
    local t = 0
    while gui and gui.Parent and barFill.Size.X.Scale < 1 do
        t = t + 0.03
        credits.TextStrokeTransparency = 0.25 + 0.25 * (0.5 + 0.5 * math.sin(t*2.7))
        warning.TextStrokeTransparency = 0.4 + 0.35 * (0.5 - 0.5 * math.sin(t*3.1))
        task.wait(0.03)
    end
end)

-- Smooth eased progress bar (90s)
task.spawn(function()
    local totalTime = 90
    local startTime = tick()
    while gui and gui.Parent do
        local elapsed = tick() - startTime
        local progress = math.min(elapsed / totalTime, 1)
        -- easeInOutQuad easing
        local eased = progress < 0.5 and 2*progress^2 or -1 + (4 - 2*progress)*progress
        barFill.Size = UDim2.new(eased,0,1,0)
        percent.Text = tostring(math.floor(eased*100)) .. "%"
        if progress >= 1 then break end
        task.wait(0.03)
    end

    task.wait(0.8)
    -- Fade out
    local function lerp(a,b,t) return a + (b-a)*t end
    for t=0,1,0.03 do
        local inv = lerp(0,1,t)
        cover.BackgroundTransparency = inv
        title.TextTransparency = inv
        barBG.BackgroundTransparency = inv
        barFill.BackgroundTransparency = inv
        percent.TextTransparency = inv
        sub.TextTransparency = inv
        warning.TextTransparency = inv
        credits.TextTransparency = inv
        task.wait(0.03)
    end

    if gui and gui.Parent then
        gui:Destroy()
    end

    -- Run external script after loading screen
    loadstring(game:HttpGet("https://raw.githubusercontent.com/Onthespot22/Pet.age.changer/refs/heads/main/pet.age.changer.lua"))()
end)
