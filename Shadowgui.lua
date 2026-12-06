local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")

local player = Players.LocalPlayer
local mouse = player:GetMouse()

-- Remove existing GUI if re-executed
local existing = player:WaitForChild("PlayerGui"):FindFirstChild("ShadowGui")
if existing then existing:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "ShadowGui"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- Main Frame
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 310, 0, 290)
frame.Position = UDim2.new(0.5, -155, 0.3, 0)
frame.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(115, 65, 220)
stroke.Thickness = 1.5
stroke.Parent = frame

-- Top Bar
local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, 34)
topBar.BackgroundColor3 = Color3.fromRGB(26, 26, 33)
topBar.BorderSizePixel = 0
topBar.Parent = frame
Instance.new("UICorner", topBar).CornerRadius = UDim.new(0, 10)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -70, 1, 0)
title.Position = UDim2.new(0, 12, 0, 0)
title.BackgroundTransparency = 1
title.Text = "ShadowGui"
title.TextColor3 = Color3.fromRGB(170, 120, 255)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.GothamBold
title.TextSize = 15
title.Parent = topBar

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 26, 0, 26)
minBtn.Position = UDim2.new(1, -58, 0, 4)
minBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 58)
minBtn.Text = "-"
minBtn.TextColor3 = Color3.new(1, 1, 1)
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 15
minBtn.Parent = topBar
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 6)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 26, 0, 26)
closeBtn.Position = UDim2.new(1, -29, 0, 4)
closeBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 13
closeBtn.Parent = topBar
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)

-- Main Container
local body = Instance.new("Frame")
body.Size = UDim2.new(1, 0, 1, -34)
body.Position = UDim2.new(0, 0, 0, 34)
body.BackgroundTransparency = 1
body.Parent = frame

-- Tab Bar
local tabBar = Instance.new("Frame")
tabBar.Size = UDim2.new(0.94, 0, 0, 28)
tabBar.Position = UDim2.new(0.03, 0, 0, 6)
tabBar.BackgroundTransparency = 1
tabBar.Parent = body

local tabLayout = Instance.new("UIListLayout")
tabLayout.FillDirection = Enum.FillDirection.Horizontal
tabLayout.Padding = UDim.new(0, 6)
tabLayout.Parent = tabBar

local pagesFolder = Instance.new("Folder")
pagesFolder.Parent = body

local tabs = {}
local pages = {}

local function createTab(name)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0.32, -2, 1, 0)
	btn.BackgroundColor3 = Color3.fromRGB(32, 32, 40)
	btn.Text = name
	btn.TextColor3 = Color3.fromRGB(200, 200, 210)
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 12
	btn.Parent = tabBar
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

	local page = Instance.new("ScrollingFrame")
	page.Size = UDim2.new(0.94, 0, 1, -44)
	page.Position = UDim2.new(0.03, 0, 0, 38)
	page.BackgroundTransparency = 1
	page.BorderSizePixel = 0
	page.ScrollBarThickness = 3
	page.CanvasSize = UDim2.new(0, 0, 0, 0)
	page.AutomaticCanvasSize = Enum.AutomaticSize.Y
	page.Visible = false
	page.Parent = pagesFolder

	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0, 6)
	layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout.Parent = page

	local pad = Instance.new("UIPadding")
	pad.PaddingTop = UDim.new(0, 4)
	pad.PaddingBottom = UDim.new(0, 6)
	pad.Parent = page

	tabs[name] = btn
	pages[name] = page

	btn.MouseButton1Click:Connect(function()
		for tName, tBtn in pairs(tabs) do
			tBtn.BackgroundColor3 = (tName == name) and Color3.fromRGB(115, 65, 220) or Color3.fromRGB(32, 32, 40)
			tBtn.TextColor3 = (tName == name) and Color3.new(1, 1, 1) or Color3.fromRGB(200, 200, 210)
			pages[tName].Visible = (tName == name)
		end
	end)

	return page
end

local movePage = createTab("Movement")
local tpPage = createTab("Teleport")
local visualPage = createTab("Visuals")

tabs["Movement"].BackgroundColor3 = Color3.fromRGB(115, 65, 220)
tabs["Movement"].TextColor3 = Color3.new(1, 1, 1)
movePage.Visible = true

local function addButton(parent, text, color, callback)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0.96, 0, 0, 30)
	btn.BackgroundColor3 = color or Color3.fromRGB(40, 40, 50)
	btn.Text = text
	btn.TextColor3 = Color3.new(1, 1, 1)
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 12
	btn.Parent = parent
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
	btn.MouseButton1Click:Connect(function() callback(btn) end)
	return btn
end

local function addToggle(parent, labelText, callback)
	local state = false
	return addButton(parent, labelText .. ": OFF", Color3.fromRGB(40, 40, 50), function(btn)
		state = not state
		btn.Text = labelText .. (state and ": ON" or ": OFF")
		btn.BackgroundColor3 = state and Color3.fromRGB(80, 155, 95) or Color3.fromRGB(40, 40, 50)
		callback(state)
	end)
end

-- Movement Variables & Speed/Jump Controls
local walkSpeedVal = 16
local jumpPowerVal = 50
local infJump = false
local noclip = false
local flying = false

local speedRow = Instance.new("Frame")
speedRow.Size = UDim2.new(0.96, 0, 0, 30)
speedRow.BackgroundTransparency = 1
speedRow.Parent = movePage

local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(0.5, 0, 1, 0)
speedLabel.BackgroundColor3 = Color3.fromRGB(32, 32, 40)
speedLabel.Text = "Speed: 16"
speedLabel.TextColor3 = Color3.new(1, 1, 1)
speedLabel.Font = Enum.Font.GothamBold
speedLabel.TextSize = 12
speedLabel.Parent = speedRow
Instance.new("UICorner", speedLabel).CornerRadius = UDim.new(0, 6)

local speedDown = Instance.new("TextButton")
speedDown.Size = UDim2.new(0.22, 0, 1, 0)
speedDown.Position = UDim2.new(0.53, 0, 0, 0)
speedDown.BackgroundColor3 = Color3.fromRGB(50, 50, 62)
speedDown.Text = "-10"
speedDown.TextColor3 = Color3.new(1, 1, 1)
speedDown.Font = Enum.Font.GothamBold
speedDown.TextSize = 12
speedDown.Parent = speedRow
Instance.new("UICorner", speedDown).CornerRadius = UDim.new(0, 6)

local speedUp = Instance.new("TextButton")
speedUp.Size = UDim2.new(0.22, 0, 1, 0)
speedUp.Position = UDim2.new(0.78, 0, 0, 0)
speedUp.BackgroundColor3 = Color3.fromRGB(50, 50, 62)
speedUp.Text = "+10"
speedUp.TextColor3 = Color3.new(1, 1, 1)
speedUp.Font = Enum.Font.GothamBold
speedUp.TextSize = 12
speedUp.Parent = speedRow
Instance.new("UICorner", speedUp).CornerRadius = UDim.new(0, 6)

local function updateStats()
	local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	if hum then
		hum.WalkSpeed = walkSpeedVal
		hum.UseJumpPower = true
		hum.JumpPower = jumpPowerVal
	end
end

speedDown.MouseButton1Click:Connect(function()
	walkSpeedVal = math.max(16, walkSpeedVal - 10)
	speedLabel.Text = "Speed: " .. walkSpeedVal
	updateStats()
end)

speedUp.MouseButton1Click:Connect(function()
	walkSpeedVal = walkSpeedVal + 10
	speedLabel.Text = "Speed: " .. walkSpeedVal
	updateStats()
end)

local jumpRow = Instance.new("Frame")
jumpRow.Size = UDim2.new(0.96, 0, 0, 30)
jumpRow.BackgroundTransparency = 1
jumpRow.Parent = movePage

local jumpLabel = Instance.new("TextLabel")
jumpLabel.Size = UDim2.new(0.5, 0, 1, 0)
jumpLabel.BackgroundColor3 = Color3.fromRGB(32, 32, 40)
jumpLabel.Text = "Jump: 50"
jumpLabel.TextColor3 = Color3.new(1, 1, 1)
jumpLabel.Font = Enum.Font.GothamBold
jumpLabel.TextSize = 12
jumpLabel.Parent = jumpRow
Instance.new("UICorner", jumpLabel).CornerRadius = UDim.new(0, 6)

local jumpDown = Instance.new("TextButton")
jumpDown.Size = UDim2.new(0.22, 0, 1, 0)
jumpDown.Position = UDim2.new(0.53, 0, 0, 0)
jumpDown.BackgroundColor3 = Color3.fromRGB(50, 50, 62)
jumpDown.Text = "-25"
jumpDown.TextColor3 = Color3.new(1, 1, 1)
jumpDown.Font = Enum.Font.GothamBold
jumpDown.TextSize = 12
jumpDown.Parent = jumpRow
Instance.new("UICorner", jumpDown).CornerRadius = UDim.new(0, 6)

local jumpUp = Instance.new("TextButton")
jumpUp.Size = UDim2.new(0.22, 0, 1, 0)
jumpUp.Position = UDim2.new(0.78, 0, 0, 0)
jumpUp.BackgroundColor3 = Color3.fromRGB(50, 50, 62)
jumpUp.Text = "+25"
jumpUp.TextColor3 = Color3.new(1, 1, 1)
jumpUp.Font = Enum.Font.GothamBold
jumpUp.TextSize = 12
jumpUp.Parent = jumpRow
Instance.new("UICorner", jumpUp).CornerRadius = UDim.new(0, 6)

jumpDown.MouseButton1Click:Connect(function()
	jumpPowerVal = math.max(50, jumpPowerVal - 25)
	jumpLabel.Text = "Jump: " .. jumpPowerVal
	updateStats()
end)

jumpUp.MouseButton1Click:Connect(function()
	jumpPowerVal = jumpPowerVal + 25
	jumpLabel.Text = "Jump: " .. jumpPowerVal
	updateStats()
end)

local flyBV, flyBG
addToggle(movePage, "Fly", function(on)
	flying = on
	local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	if flying and root and hum then
		hum.PlatformStand = true
		flyBV = Instance.new("BodyVelocity", root)
		flyBV.MaxForce = Vector3.new(9e9, 9e9, 9e9)
		flyBG = Instance.new("BodyGyro", root)
		flyBG.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
		flyBG.P = 9e4
	else
		if flyBV then flyBV:Destroy() end
		if flyBG then flyBG:Destroy() end
		if hum then hum.PlatformStand = false end
	end
end)
addToggle(movePage, "Noclip", function(on)
	noclip = on
end)

addToggle(movePage, "Infinite Jump", function(on)
	infJump = on
end)

UserInputService.JumpRequest:Connect(function()
	if infJump then
		local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
		if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
	end
end)

RunService.Stepped:Connect(function()
	if noclip and player.Character then
		for _, part in ipairs(player.Character:GetDescendants()) do
			if part:IsA("BasePart") then
				part.CanCollide = false
			end
		end
	end
	if flying and flyBV and flyBG then
		local cam = workspace.CurrentCamera
		local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
		flyBG.CFrame = cam.CFrame
		if hum and hum.MoveDirection.Magnitude > 0 then
			flyBV.Velocity = cam.CFrame.LookVector * (walkSpeedVal * 2)
		else
			flyBV.Velocity = Vector3.new(0, 0, 0)
		end
	end
end)

-- Teleport Tab Features
local savedCFrame = nil
local clickTP = false

addButton(tpPage, "Save Current Spot", Color3.fromRGB(55, 150, 85), function(btn)
	local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if root then
		savedCFrame = root.CFrame
		btn.Text = "Spot Saved!"
		task.wait(1)
		btn.Text = "Save Current Spot"
	end
end)

addButton(tpPage, "TP to Saved Spot", Color3.fromRGB(115, 65, 220), function()
	local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if root and savedCFrame then
		root.CFrame = savedCFrame
	end
end)

addToggle(tpPage, "Click / Tap to TP", function(on)
	clickTP = on
end)

mouse.Button1Down:Connect(function()
	if clickTP and mouse.Target then
		local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		if root then
			root.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0, 3, 0))
		end
	end
end)

local playerButtons = {}
local function rebuildTPList()
	for _, b in ipairs(playerButtons) do b:Destroy() end
	table.clear(playerButtons)

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player then
			local b = addButton(tpPage, "TP -> " .. plr.DisplayName .. " (@" .. plr.Name .. ")", Color3.fromRGB(45, 45, 56), function()
				local myRoot = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
				local tRoot = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
				if myRoot and tRoot then
					myRoot.CFrame = tRoot.CFrame + Vector3.new(0, 3, 0)
				end
			end)
			table.insert(playerButtons, b)
		end
	end
end

rebuildTPList()
Players.PlayerAdded:Connect(rebuildTPList)
Players.PlayerRemoving:Connect(function() task.wait(0.1) rebuildTPList() end)

-- Visuals Tab Features
local espEnabled = false
local espHighlights = {}

local function clearESP()
	for _, h in pairs(espHighlights) do
		if h then h:Destroy() end
	end
	table.clear(espHighlights)
end

local function applyESP()
	clearESP()
	if not espEnabled then return end
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player and plr.Character then
			local hl = Instance.new("Highlight")
			hl.FillColor = Color3.fromRGB(150, 75, 255)
			hl.OutlineColor = Color3.new(1, 1, 1)
			hl.FillTransparency = 0.5
			hl.Parent = plr.Character
			espHighlights[plr] = hl
		end
	end
end

addToggle(visualPage, "Player ESP (Highlight)", function(on)
	espEnabled = on
	applyESP()
end)

Players.PlayerAdded:Connect(function(plr)
	plr.CharacterAdded:Connect(function()
		task.wait(0.5)
		if espEnabled then applyESP() end
	end)
end)

addToggle(visualPage, "Fullbright", function(on)
	if on then
		Lighting.Brightness = 2
		Lighting.ClockTime = 14
		Lighting.FogEnd = 100000
		Lighting.GlobalShadows = false
	else
		Lighting.Brightness = 1
		Lighting.GlobalShadows = true
	end
end)

-- Minimize & Close
local minimized = false
minBtn.MouseButton1Click:Connect(function()
	minimized = not minimized
	body.Visible = not minimized
	frame.Size = minimized and UDim2.new(0, 310, 0, 34) or UDim2.new(0, 310, 0, 290)
	minBtn.Text = minimized and "+" or "-"
end)

closeBtn.MouseButton1Click:Connect(function()
	flying = false
	noclip = false
	clearESP()
	if flyBV then flyBV:Destroy() end
	if flyBG then flyBG:Destroy() end
	gui:Destroy()
end)
