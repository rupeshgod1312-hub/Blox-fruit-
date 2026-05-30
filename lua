-- Destroy existing UI if running again to prevent duplicates
if game:GetService("CoreGui"):FindFirstChild("GodScriptUI") then
    game:GetService("CoreGui").GodScriptUI:Destroy()
end

-- Create Main ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GodScriptUI"
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ResetOnSpawn = false

-- Main Window Frame
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 240, 0, 110) -- Slightly widened for better spacing
MainFrame.Position = UDim2.new(0.5, -120, 0.5, -55)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local FrameCorner = Instance.new("UICorner")
FrameCorner.CornerRadius = UDim.new(0, 10)
FrameCorner.Parent = MainFrame

-- Premium Glow Stroke Border
local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Color3.fromRGB(0, 200, 255)
UIStroke.Thickness = 1.5
UIStroke.Transparency = 0.3
UIStroke.Parent = MainFrame

-- Top Title Bar Background Frame
local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Size = UDim2.new(1, 0, 0, 32)
TitleBar.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local TitleBarCorner = Instance.new("UICorner")
TitleBarCorner.CornerRadius = UDim.new(0, 10)
TitleBarCorner.Parent = TitleBar

local TitleGradient = Instance.new("UIGradient")
TitleGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(25, 25, 35)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 80, 120))
})
TitleGradient.Parent = TitleBar

-- 1. "GOD SCRIPT" Text (Aligned Left)
local LeftTitle = Instance.new("TextLabel")
LeftTitle.Size = UDim2.new(0.3, 0, 1, 0)
LeftTitle.Position = UDim2.new(0, 10, 0, 0)
LeftTitle.BackgroundTransparency = 1
LeftTitle.Text = "GOD SCRIPT"
LeftTitle.TextColor3 = Color3.fromRGB(180, 180, 180) -- Subtle gray tone
LeftTitle.TextSize = 11
LeftTitle.TextXAlignment = Enum.TextXAlignment.Left
LeftTitle.Font = Enum.Font.GothamBold
LeftTitle.Parent = TitleBar

-- 2. "🐉 DRAGON SPAWNER" Text (Aligned Top Center)
local CenterTitle = Instance.new("TextLabel")
CenterTitle.Size = UDim2.new(0.6, 0, 1, 0)
CenterTitle.Position = UDim2.new(0.5, -100, 0, 0)
CenterTitle.BackgroundTransparency = 1
CenterTitle.Text = "🐉 DRAGON SPAWNER"
CenterTitle.TextColor3 = Color3.fromRGB(255, 255, 255) -- Vibrant white
CenterTitle.TextSize = 13
CenterTitle.TextXAlignment = Enum.TextXAlignment.Center
CenterTitle.Font = Enum.Font.GothamBold
CenterTitle.Parent = TitleBar

-- The Spawn Button
local SpawnButton = Instance.new("TextButton")
SpawnButton.Name = "SpawnButton"
SpawnButton.Size = UDim2.new(1, -24, 0, 48)
SpawnButton.Position = UDim2.new(0, 12, 0, 48)
SpawnButton.BackgroundColor3 = Color3.fromRGB(30, 200, 150)
SpawnButton.TextColor3 = Color3.fromRGB(255, 255, 255)
SpawnButton.TextSize = 16
SpawnButton.Font = Enum.Font.GothamBold
SpawnButton.Text = "SPAWN"
SpawnButton.BorderSizePixel = 0
SpawnButton.AutoButtonColor = true
SpawnButton.ZIndex = 5
SpawnButton.Parent = MainFrame

local BtnCorner = Instance.new("UICorner")
BtnCorner.CornerRadius = UDim.new(0, 6)
BtnCorner.Parent = SpawnButton

local BtnGradient = Instance.new("UIGradient")
BtnGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 230, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(150, 0, 255))
})
BtnGradient.Parent = SpawnButton

local TextStroke = Instance.new("UIStroke")
TextStroke.Color = Color3.fromRGB(0, 0, 0)
TextStroke.Thickness = 1.5
TextStroke.Parent = SpawnButton

-- Execution trigger
local function runScript()
    pcall(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/MoziIOnTop/pro/refs/heads/main/DragonEastSpawner.lua"))()
    end)
end

SpawnButton.MouseButton1Click:Connect(runScript)
SpawnButton.TouchTap:Connect(runScript)

