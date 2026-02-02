-- =================================
-- XYash GUI v2 - Modern Red Theme
-- File: script.lua
-- =================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer

-- Prevent duplicate GUI
if player:WaitForChild("PlayerGui"):FindFirstChild("XYashGui") then
	player.PlayerGui.XYashGui:Destroy()
end

-- ScreenGui
local gui = Instance.new("ScreenGui")
gui.Name = "XYashGui"
gui.ResetOnSpawn = false
gui.Parent = player.PlayerGui

-- Main Frame
local main = Instance.new("Frame")
main.Size = UDim2.new(0, 600, 0, 360)
main.Position = UDim2.new(0.5, -300, 0.5, -180)
main.BackgroundColor3 = Color3.fromRGB(14,14,14)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0,20)

-- Top Bar
local top = Instance.new("Frame")
top.Size = UDim2.new(1,0,0,55)
top.BackgroundColor3 = Color3.fromRGB(90,0,0)
top.BorderSizePixel = 0
top.Parent = main
Instance.new("UICorner", top).CornerRadius = UDim.new(0,20)

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,-20,1,0)
title.Position = UDim2.new(0,20,0,0)
title.BackgroundTransparency = 1
title.Text = "XYASH v2"
title.TextXAlignment = Enum.TextXAlignment.Left
title.TextColor3 = Color3.fromRGB(255,180,180)
title.Font = Enum.Font.GothamBlack
title.TextSize = 22
title.Parent = top

-- Close Button
local close = Instance.new("TextButton")
close.Size = UDim2.new(0,42,0,42)
close.Position = UDim2.new(1,-52,0.5,-21)
close.BackgroundColor3 = Color3.fromRGB(150,0,0)
close.Text = "X"
close.TextColor3 = Color3.fromRGB(255,255,255)
close.Font = Enum.Font.GothamBlack
close.TextSize = 18
close.BorderSizePixel = 0
close.Parent = top
Instance.new("UICorner", close).CornerRadius = UDim.new(1,0)

close.MouseButton1Click:Connect(function()
	gui.Enabled = false
end)

-- Sidebar
local side = Instance.new("Frame")
side.Size = UDim2.new(0,160,1,-55)
side.Position = UDim2.new(0,0,0,55)
side.BackgroundColor3 = Color3.fromRGB(20,0,0)
side.BorderSizePixel = 0
side.Parent = main

-- Content
local content = Instance.new("Frame")
content.Size = UDim2.new(1,-160,1,-55)
content.Position = UDim2.new(0,160,0,55)
content.BackgroundTransparency = 1
content.Parent = main

-- Tab Button
local tab = Instance.new("TextButton")
tab.Size = UDim2.new(1,-20,0,45)
tab.Position = UDim2.new(0,10,0,15)
tab.BackgroundColor3 = Color3.fromRGB(120,0,0)
tab.Text = "MAIN"
tab.TextColor3 = Color3.fromRGB(255,255,255)
tab.Font = Enum.Font.GothamBold
tab.TextSize = 15
tab.BorderSizePixel = 0
tab.Parent = side
Instance.new("UICorner", tab).CornerRadius = UDim.new(0,14)

-- Section
local section = Instance.new("TextLabel")
section.Size = UDim2.new(1,-30,0,30)
section.Position = UDim2.new(0,15,0,20)
section.BackgroundTransparency = 1
section.Text = "FEATURE"
section.TextXAlignment = Enum.TextXAlignment.Left
section.TextColor3 = Color3.fromRGB(255,140,140)
section.Font = Enum.Font.GothamBlack
section.TextSize = 16
section.Parent = content

-- Toggle Button
local toggle = Instance.new("TextButton")
toggle.Size = UDim2.new(0,240,0,48)
toggle.Position = UDim2.new(0,15,0,60)
toggle.BackgroundColor3 = Color3.fromRGB(40,40,40)
toggle.Text = "OFF"
toggle.TextColor3 = Color3.fromRGB(255,255,255)
toggle.Font = Enum.Font.GothamBold
toggle.TextSize = 14
toggle.BorderSizePixel = 0
toggle.Parent = content
Instance.new("UICorner", toggle).CornerRadius = UDim.new(0,16)

local enabled = false
toggle.MouseButton1Click:Connect(function()
	enabled = not enabled
	TweenService:Create(toggle, TweenInfo.new(0.25), {
		BackgroundColor3 = enabled and Color3.fromRGB(170,0,0) or Color3.fromRGB(40,40,40),
		Text = enabled and "ON" or "OFF"
	}):Play()
end)

-- Keybind RightCtrl
UIS.InputBegan:Connect(function(input, gp)
	if not gp and input.KeyCode == Enum.KeyCode.RightControl then
		gui.Enabled = not gui.Enabled
	end
end)
