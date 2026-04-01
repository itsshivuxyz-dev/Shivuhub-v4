--// SHIVU HUB V4
--// Intro + Draggable + Minimize + Autoblock + Distance Slider

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
local mouse = player:GetMouse()

----------------------------------------------------
-- INTRO SCREEN
----------------------------------------------------
local introGui = Instance.new("ScreenGui", player.PlayerGui)
introGui.Name = "ShivuIntro"
introGui.ResetOnSpawn = false

local bg = Instance.new("Frame", introGui)
bg.Size = UDim2.new(1,0,1,0)
bg.BackgroundColor3 = Color3.fromRGB(0,0,0)

local title = Instance.new("TextLabel", bg)
title.Text = "SHIVU HUB"
title.Font = Enum.Font.GothamBold
title.TextSize = 50
title.TextColor3 = Color3.fromRGB(255,255,255)
title.BackgroundTransparency = 1
title.Position = UDim2.new(0.5,-150,0.5,-50)
title.Size = UDim2.new(0,300,0,100)

local barBG = Instance.new("Frame", bg)
barBG.Size = UDim2.new(0,300,0,6)
barBG.Position = UDim2.new(0.5,-150,0.6,0)
barBG.BackgroundColor3 = Color3.fromRGB(40,40,40)
barBG.BorderSizePixel = 0

local bar = Instance.new("Frame", barBG)
bar.Size = UDim2.new(0,0,1,0)
bar.BackgroundColor3 = Color3.fromRGB(170,0,255)
bar.BorderSizePixel = 0

TweenService:Create(bar, TweenInfo.new(3), {Size = UDim2.new(1,0,1,0)}):Play()
wait(3)
introGui:Destroy()

----------------------------------------------------
-- MAIN GUI
----------------------------------------------------
local gui = Instance.new("ScreenGui", player.PlayerGui)
gui.Name = "ShivuHub"
gui.ResetOnSpawn = false

local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,300,0,200)
main.Position = UDim2.new(0.5,-150,0.5,-100)
main.BackgroundColor3 = Color3.fromRGB(20,20,20)
main.BorderSizePixel = 0

local title2 = Instance.new("TextLabel", main)
title2.Text = "Shivu Hub"
title2.Size = UDim2.new(1,0,0,30)
title2.BackgroundTransparency = 1
title2.TextColor3 = Color3.fromRGB(255,255,255)
title2.Font = Enum.Font.GothamBold
title2.TextSize = 20

----------------------------------------------------
-- DRAG SCRIPT
----------------------------------------------------
local dragging, dragInput, dragStart, startPos

main.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragStart = input.Position
		startPos = main.Position
		
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

main.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement then
		dragInput = input
	end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		local delta = input.Position - dragStart
		main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
	end
end)

----------------------------------------------------
-- AUTOBLOCK BUTTON
----------------------------------------------------
local autoblock = false
local distance = 10

local button = Instance.new("TextButton", main)
button.Size = UDim2.new(0,120,0,40)
button.Position = UDim2.new(0.5,-60,0.4,0)
button.Text = "Autoblock OFF"
button.BackgroundColor3 = Color3.fromRGB(60,60,60)
button.TextColor3 = Color3.fromRGB(255,255,255)

button.MouseButton1Click:Connect(function()
	autoblock = not autoblock
	button.Text = autoblock and "Autoblock ON" or "Autoblock OFF"
end)

----------------------------------------------------
-- DISTANCE SLIDER
----------------------------------------------------
local slider = Instance.new("TextButton", main)
slider.Size = UDim2.new(0,120,0,30)
slider.Position = UDim2.new(0.5,-60,0.7,0)
slider.Text = "Distance: 10"
slider.BackgroundColor3 = Color3.fromRGB(50,50,50)
slider.TextColor3 = Color3.fromRGB(255,255,255)

slider.MouseButton1Click:Connect(function()
	distance = distance + 2
	if distance > 30 then distance = 5 end
	slider.Text = "Distance: "..distance
end)

----------------------------------------------------
-- MINIMIZE ICON
----------------------------------------------------
local mini = Instance.new("TextButton", gui)
mini.Size = UDim2.new(0,50,0,50)
mini.Position = UDim2.new(0,20,0.5,0)
mini.Text = "S"
mini.BackgroundColor3 = Color3.fromRGB(30,30,30)
mini.TextColor3 = Color3.fromRGB(255,255,255)

mini.MouseButton1Click:Connect(function()
	main.Visible = not main.Visible
end)

----------------------------------------------------
-- AUTOBLOCK SYSTEM
----------------------------------------------------
RunService.RenderStepped:Connect(function()
	if autoblock then
		for _,v in pairs(Players:GetPlayers()) do
			if v ~= player and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
				local myChar = player.Character
				if myChar and myChar:FindFirstChild("HumanoidRootPart") then
					local dist = (v.Character.HumanoidRootPart.Position - myChar.HumanoidRootPart.Position).Magnitude
					if dist < distance then
						game:GetService("VirtualInputManager"):SendKeyEvent(true, "F", false, game)
						wait(0.1)
						game:GetService("VirtualInputManager"):SendKeyEvent(false, "F", false, game)
					end
				end
			end
		end
	end
end)
