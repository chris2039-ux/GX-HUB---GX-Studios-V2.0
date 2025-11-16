-- GX HUB - GX Studios V2.0
-- Self-contained LocalScript: creates GUI + all features requested
-- Place this file as a LocalScript in StarterPlayerScripts, or run its contents in a LocalScript context.

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- =============== Create ScreenGui and UI elements (keeps structure similar to your original) ===============
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GX_HUB_ScreenGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = playerGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- Loading frame (full-screen)
local LoadingFrame = Instance.new("Frame")
LoadingFrame.Name = "LoadingFrame"
LoadingFrame.Size = UDim2.new(1,0,1,0)
LoadingFrame.Position = UDim2.new(0,0,0,0)
LoadingFrame.BackgroundColor3 = Color3.fromRGB(0,0,0)
LoadingFrame.BorderSizePixel = 0
LoadingFrame.ZIndex = 100
LoadingFrame.Parent = ScreenGui

local LoadingText = Instance.new("TextLabel")
LoadingText.Name = "LoadingText"
LoadingText.Size = UDim2.new(1,0,0.15,0)
LoadingText.Position = UDim2.new(0,0,0.38,0)
LoadingText.BackgroundTransparency = 1
LoadingText.Font = Enum.Font.Arcade
LoadingText.Text = "Cargando GX HUB..."
LoadingText.TextScaled = true
LoadingText.TextColor3 = Color3.fromRGB(255,255,255)
LoadingText.Parent = LoadingFrame

local ProgressBG = Instance.new("Frame")
ProgressBG.Name = "ProgressBarBG"
ProgressBG.Size = UDim2.new(0.6,0,0.05,0)
ProgressBG.Position = UDim2.new(0.2,0,0.6,0)
ProgressBG.AnchorPoint = Vector2.new(0,0)
ProgressBG.BackgroundColor3 = Color3.fromRGB(50,50,50)
ProgressBG.BorderSizePixel = 0
ProgressBG.Parent = LoadingFrame

local ProgressBar = Instance.new("Frame")
ProgressBar.Name = "ProgressBar"
ProgressBar.Size = UDim2.new(0,0,1,0)
ProgressBar.Position = UDim2.new(0,0,0,0)
ProgressBar.BackgroundColor3 = Color3.fromRGB(0,170,255)
ProgressBar.BorderSizePixel = 0
ProgressBar.Parent = ProgressBG

local PercentLabel = Instance.new("TextLabel")
PercentLabel.Name = "PercentLabel"
PercentLabel.Size = UDim2.new(0.2,0,0.06,0)
PercentLabel.Position = UDim2.new(0.4,0,0.66,0)
PercentLabel.BackgroundTransparency = 1
PercentLabel.Font = Enum.Font.Arcade
PercentLabel.Text = "0%"
PercentLabel.TextScaled = true
PercentLabel.TextColor3 = Color3.new(1,1,1)
PercentLabel.Parent = LoadingFrame

-- Main Frame (your original Frame)
local Frame = Instance.new("Frame")
Frame.Name = "Frame"
Frame.Parent = ScreenGui
Frame.AnchorPoint = Vector2.new(0.5, 0.5)
Frame.BackgroundColor3 = Color3.fromRGB(0,0,0)
Frame.BackgroundTransparency = 0.2
Frame.BorderSizePixel = 0
Frame.Position = UDim2.new(0.4995,0,0.4536,0)
Frame.Size = UDim2.new(0.25466,0,0.61454,0)
Frame.ZIndex = 5

local UICorner = Instance.new("UICorner", Frame)
UICorner.CornerRadius = UDim.new(0.035,0)

local TextLabel = Instance.new("TextLabel")
TextLabel.Name = "TitleLabel"
TextLabel.Parent = Frame
TextLabel.AnchorPoint = Vector2.new(0.5,0.5)
TextLabel.BackgroundTransparency = 1
TextLabel.Position = UDim2.new(0.5,0,0.06,0)
TextLabel.Size = UDim2.new(0.5,0,0.12,0)
TextLabel.Font = Enum.Font.Arcade
TextLabel.Text = " GX HUB"
TextLabel.TextColor3 = Color3.fromRGB(255,255,255)
TextLabel.TextSize = 30
TextLabel.TextScaled = true

-- Buttons creation helper
local function makeButton(name, parent, posY, text)
	local btn = Instance.new("TextButton")
	btn.Name = name
	btn.Parent = parent
	btn.AnchorPoint = Vector2.new(0.5,0.5)
	btn.BackgroundColor3 = Color3.fromRGB(255,0,0)
	btn.BorderSizePixel = 0
	btn.Position = UDim2.new(0.5,0,posY,0)
	btn.Size = UDim2.new(0.8,0,0.12,0)
	btn.Font = Enum.Font.Arcade
	btn.Text = text
	btn.TextColor3 = Color3.fromRGB(0,0,0)
	btn.TextScaled = false
	btn.TextSize = 42
	Instance.new("UICorner", btn)
	return btn
end

local FlyButton = makeButton("FlyButton", Frame, 0.22, "Fly")
local InvisButton = makeButton("InvisButton", Frame, 0.40, "Invisible")
local NoclipButton = makeButton("NoclipButton", Frame, 0.58, "Noclip")
local SpeedButton = makeButton("SpeedButton", Frame, 0.76, "Speed")

local BottomLabel = Instance.new("TextLabel", Frame)
BottomLabel.AnchorPoint = Vector2.new(0,0)
BottomLabel.Position = UDim2.new(0.02,0,0.92,0)
BottomLabel.BackgroundTransparency = 1
BottomLabel.Size = UDim2.new(0.5,0,0.08,0)
BottomLabel.Font = Enum.Font.Arcade
BottomLabel.Text = "GX STUDIOS"
BottomLabel.TextColor3 = Color3.fromRGB(255,255,255)
BottomLabel.TextSize = 18

local VersionLabel = Instance.new("TextLabel", Frame)
VersionLabel.AnchorPoint = Vector2.new(1,0)
VersionLabel.Position = UDim2.new(0.98,0,0.92,0)
VersionLabel.BackgroundTransparency = 1
VersionLabel.Size = UDim2.new(0.3,0,0.08,0)
VersionLabel.Font = Enum.Font.Arcade
VersionLabel.Text = "V2.0"
VersionLabel.TextColor3 = Color3.fromRGB(255,255,255)
VersionLabel.TextSize = 18

local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Parent = Frame
CloseButton.AnchorPoint = Vector2.new(1,0)
CloseButton.BackgroundTransparency = 1
CloseButton.Position = UDim2.new(0.98,0,0.02,0)
CloseButton.Size = UDim2.new(0.08,0,0.08,0)
CloseButton.Font = Enum.Font.Arcade
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255,0,0)
CloseButton.TextSize = 32
CloseButton.ZIndex = 6

-- Open button (mobile floating)
local OpenButton = Instance.new("TextButton")
OpenButton.Name = "OpenButton"
OpenButton.Parent = ScreenGui
OpenButton.AnchorPoint = Vector2.new(0.5,0.5)
OpenButton.BackgroundColor3 = Color3.fromRGB(0,0,0)
OpenButton.BorderSizePixel = 0
OpenButton.Position = UDim2.new(0.14,0,0.48,0)
OpenButton.Size = UDim2.new(0.082,0,0.278,0)
OpenButton.Font = Enum.Font.FredokaOne
OpenButton.Text = "GX"
OpenButton.TextColor3 = Color3.fromRGB(255,255,255)
OpenButton.TextSize = 24
local UICorner6 = Instance.new("UICorner", OpenButton)
UICorner6.CornerRadius = UDim.new(1,0)
local UIAspect = Instance.new("UIAspectRatioConstraint", OpenButton)

-- Ensure OpenButton UIStroke exists and will be animated
local openStroke = Instance.new("UIStroke")
openStroke.Thickness = 4
openStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
openStroke.Parent = OpenButton

-- Rainbow stroke for Frame (main)
local RainbowStroke = Instance.new("UIStroke")
RainbowStroke.Name = "RainbowStroke"
RainbowStroke.Thickness = 3
RainbowStroke.Parent = Frame

-- =============== Logic: Loading progress (0->100 simulated + IsLoaded) ===============
task.spawn(function()
	-- Wait for game to be loaded (safeguard)
	repeat task.wait() until game:IsLoaded()
	-- Simulate progress from 0 to 100
	for i=0,100 do
		PercentLabel.Text = tostring(i).."%"
		ProgressBar.Size = UDim2.new(i/100,0,1,0)
		task.wait(0.02)
	end
	-- small pause then fade out
	task.wait(0.25)
	for t=0,1,0.05 do
		LoadingFrame.BackgroundTransparency = t
		LoadingText.TextTransparency = t
		PercentLabel.TextTransparency = t
		ProgressBG.BackgroundTransparency = t
		ProgressBar.BackgroundTransparency = t
		task.wait(0.02)
	end
	LoadingFrame:Destroy()
end)

-- =============== Rainbow animations (Frame + OpenButton) ===============
task.spawn(function()
	local h = 0
	while true do
		h = h + 0.002
		if h >= 1 then h = 0 end
		RainbowStroke.Color = Color3.fromHSV(h,1,1)
		openStroke.Color = Color3.fromHSV((h+0.5)%1,1,1) -- offset for contrast
		task.wait()
	end
end)

-- =============== Open/Close behavior (mobile + F4) ===============
Frame.Visible = false
OpenButton.Visible = true

local function openMenu()
	Frame.Visible = true
	OpenButton.Visible = false
end
local function closeMenu()
	Frame.Visible = false
	OpenButton.Visible = true
end

OpenButton.MouseButton1Click:Connect(openMenu)
CloseButton.MouseButton1Click:Connect(closeMenu)
CloseButton.MouseButton1Click:Connect(function() end) -- safe double binding removed

UIS.InputBegan:Connect(function(input, gpe)
	if gpe then return end
	if input.KeyCode == Enum.KeyCode.F4 then
		if Frame.Visible then closeMenu() else openMenu() end
	end
end)

-- =============== Draggable OpenButton (mouse & touch) ===============
do
	local dragging = false
	local dragStart, startPos

	OpenButton.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = OpenButton.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)

	OpenButton.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			if dragging and dragStart and startPos then
				local delta = input.Position - dragStart
				OpenButton.Position = UDim2.new(
					startPos.X.Scale,
					startPos.X.Offset + delta.X,
					startPos.Y.Scale,
					startPos.Y.Offset + delta.Y
				)
			end
		end
	end)

	UIS.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)
end

-- =============== Core feature logic: fly, invis, noclip, speed ===============
-- Keep references to current character (handle respawn)
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:FindFirstChildOfClass("Humanoid") or character:WaitForChild("Humanoid")

player.CharacterAdded:Connect(function(char)
	character = char
	humanoid = char:WaitForChild("Humanoid")
	-- If invis/noclip/speed/fly were on, they will not auto re-enable here;
	-- you can extend this to persist states across respawn if desired.
end)

-- Colors for buttons
local COLOR_ON = Color3.fromRGB(0,255,0)
local COLOR_OFF = Color3.fromRGB(255,0,0)

FlyButton.BackgroundColor3 = COLOR_OFF
InvisButton.BackgroundColor3 = COLOR_OFF
NoclipButton.BackgroundColor3 = COLOR_OFF
SpeedButton.BackgroundColor3 = COLOR_OFF

-- FLY implementation (BodyGyro + BodyVelocity)
local flying = false
local bodyGyro, bodyVel, flyLoop
local flySpeed = 50

local function startFly()
	if not character or not character:FindFirstChild("HumanoidRootPart") then return end
	flying = true
	local hrp = character:WaitForChild("HumanoidRootPart")

	bodyGyro = Instance.new("BodyGyro")
	bodyGyro.P = 9e4
	bodyGyro.MaxTorque = Vector3.new(9e9,9e9,9e9)
	bodyGyro.Parent = hrp

	bodyVel = Instance.new("BodyVelocity")
	bodyVel.MaxForce = Vector3.new(9e9,9e9,9e9)
	bodyVel.Parent = hrp

	flyLoop = RunService.Heartbeat:Connect(function()
		if not flying or not hrp.Parent then return end
		bodyGyro.CFrame = workspace.CurrentCamera.CFrame

		local dir = Vector3.new(0,0,0)
		if UIS:IsKeyDown(Enum.KeyCode.W) then dir = dir + workspace.CurrentCamera.CFrame.LookVector end
		if UIS:IsKeyDown(Enum.KeyCode.S) then dir = dir - workspace.CurrentCamera.CFrame.LookVector end
		if UIS:IsKeyDown(Enum.KeyCode.A) then dir = dir - workspace.CurrentCamera.CFrame.RightVector end
		if UIS:IsKeyDown(Enum.KeyCode.D) then dir = dir + workspace.CurrentCamera.CFrame.RightVector end

		bodyVel.Velocity = dir * flySpeed
	end)
end

local function stopFly()
	flying = false
	if flyLoop then flyLoop:Disconnect() flyLoop = nil end
	if bodyGyro then bodyGyro:Destroy() bodyGyro = nil end
	if bodyVel then bodyVel:Destroy() bodyVel = nil end
end

FlyButton.MouseButton1Click:Connect(function()
	if flying then
		stopFly()
		FlyButton.Text = "Fly"
		FlyButton.BackgroundColor3 = COLOR_OFF
	else
		startFly()
		FlyButton.Text = "Fly (ON)"
		FlyButton.BackgroundColor3 = COLOR_ON
	end
end)

-- INVISIBILITY
local invisible = false
local function setVisibility(state)
	if not character then return end
	for _,part in ipairs(character:GetDescendants()) do
		if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
			part.Transparency = state and 1 or 0
		end
		if part:IsA("Decal") or part:IsA("Texture") then
			part.Transparency = state and 1 or 0
		end
	end
end

InvisButton.MouseButton1Click:Connect(function()
	invisible = not invisible
	setVisibility(invisible)
	if invisible then
		InvisButton.Text = "Invisible (ON)"
		InvisButton.BackgroundColor3 = COLOR_ON
	else
		InvisButton.Text = "Invisible"
		InvisButton.BackgroundColor3 = COLOR_OFF
	end
end)

-- NOCLIP
local noclip = false
RunService.Stepped:Connect(function()
	if noclip and character then
		for _,part in ipairs(character:GetDescendants()) do
			if part:IsA("BasePart") then
				part.CanCollide = false
			end
		end
	end
end)

NoclipButton.MouseButton1Click:Connect(function()
	noclip = not noclip
	if noclip then
		NoclipButton.Text = "Noclip (ON)"
		NoclipButton.BackgroundColor3 = COLOR_ON
	else
		NoclipButton.Text = "Noclip"
		NoclipButton.BackgroundColor3 = COLOR_OFF
		-- restore collisions for player's character parts only
		if character then
			for _,part in ipairs(character:GetDescendants()) do
				if part:IsA("BasePart") then
					part.CanCollide = true
				end
			end
		end
	end
end)

-- SPEED
local speedOn = false
local speedValue = 40

SpeedButton.MouseButton1Click:Connect(function()
	speedOn = not speedOn
	if speedOn then
		if humanoid then humanoid.WalkSpeed = speedValue end
		SpeedButton.Text = "Speed (ON)"
		SpeedButton.BackgroundColor3 = COLOR_ON
	else
		if humanoid then humanoid.WalkSpeed = 16 end
		SpeedButton.Text = "Speed"
		SpeedButton.BackgroundColor3 = COLOR_OFF
	end
end)

-- Clean up when GUI removed (safety)
ScreenGui.AncestryChanged:Connect(function()
	if not ScreenGui:IsDescendantOf(game) then
		stopFly()
	end
end)

-- End of script
