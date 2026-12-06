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

-- Main Window (Sleek Dark Charcoal Theme)
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 420, 0, 275)
frame.Position = UDim2.new(0.5, -210, 0.3, 0)
frame.BackgroundColor3 = Color3.fromRGB(22, 22, 24)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 8)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(50, 50, 55)
stroke.Thickness = 1
stroke.Parent = frame

-- Top Header Bar
local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, 34)
topBar.BackgroundColor3 = Color3.fromRGB(16, 16, 18)
topBar.BorderSizePixel = 0
topBar.Parent = frame
Instance.new("UICorner", topBar).CornerRadius = UDim.new(0, 8)

local headerFix = Instance.new("Frame")
headerFix.Size = UDim2.new(1, 0, 0, 8)
headerFix.Position = UDim2.new(0, 0, 1, -8)
headerFix.BackgroundColor3 = Color3.fromRGB(16, 16, 18)
headerFix.BorderSizePixel = 0
headerFix.Parent = topBar

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -80, 1, 0)
title.Position = UDim2.new(0, 12, 0, 0)
title.BackgroundTransparency = 1
title.Text = "ShadowGui  <font color='#888888'>|  v2.0</font>"
title.RichText = true
title.TextColor3 = Color3.fromRGB(240, 240, 240)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.GothamBold
title.TextSize = 13
title.Parent = topBar

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 24, 0, 24)
minBtn.Position = UDim2.new(1, -54, 0, 5)
minBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
minBtn.Text = "-"
minBtn.TextColor3 = Color3.new(1, 1, 1)
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 14
minBtn.Parent = topBar
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 5)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 24, 0, 24)
closeBtn.Position = UDim2.new(1, -27, 0, 5)
closeBtn.BackgroundColor3 = Color3.fromRGB(185, 45, 45)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 12
closeBtn.Parent = topBar
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 5)

-- Body Container
local body = Instance.new("Frame")
body.Size = UDim2.new(1, 0, 1, -34)
body.Position = UDim2.new(0, 0, 0, 34)
body.BackgroundTransparency = 1
body.Parent = frame

-- Left Sidebar
local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, 105, 1, 0)
sidebar.BackgroundColor3 = Color3.fromRGB(18, 18, 20)
sidebar.BorderSizePixel = 0
sidebar.Parent = body

local sideDivider = Instance.new("Frame")
sideDivider.Size = UDim2.new(0, 1, 1, 0)
sideDivider.Position = UDim2.new(1, 0, 0, 0)
sideDivider.BackgroundColor3 = Color3.fromRGB(42, 42, 46)
sideDivider.BorderSizePixel = 0
sideDivider.Parent = sidebar

local sideLayout = Instance.new("UIListLayout")
sideLayout.Padding = UDim.new(0, 4)
sideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
sideLayout.Parent = sidebar

local sidePad = Instance.new("UIPadding")
sidePad.PaddingTop = UDim.new(0, 8)
sidePad.Parent = sidebar

-- Right Content Area
local contentArea = Instance.new("Frame")
contentArea.Size = UDim2.new(1, -106, 1, 0)
contentArea.Position = UDim2.new(0, 106, 0, 0)
contentArea.BackgroundTransparency = 1
contentArea.Parent = body

local tabs = {}
local pages = {}

local function createTab(name)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0.88, 0, 0, 28)
	btn.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
	btn.BackgroundTransparency = 1
	btn.Text = "  " .. name
	btn.TextColor3 = Color3.fromRGB(160, 160, 165)
	btn.TextXAlignment = Enum.TextXAlignment.Left
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 12
	btn.Parent = sidebar
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)

	local indicator = Instance.new("Frame")
	indicator.Size = UDim2.new(0, 3, 0.65, 0)
	indicator.Position = UDim2.new(0, 0, 0.175, 0)
	indicator.BackgroundColor3 = Color3.fromRGB(215, 195, 75)
	indicator.BorderSizePixel = 0
	indicator.Visible = false
	indicator.Parent = btn

	local page = Instance.new("ScrollingFrame")
	page.Size = UDim2.new(1, 0, 1, 0)
	page.BackgroundTransparency = 1
	page.BorderSizePixel = 0
	page.ScrollBarThickness = 3
	page.CanvasSize = UDim2.new(0, 0, 0, 0)
	page.AutomaticCanvasSize = Enum.AutomaticSize.Y
	page.Visible = false
	page.Parent = contentArea

	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0, 6)
	layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout.Parent = page

	local pad = Instance.new("UIPadding")
	pad.PaddingTop = UDim.new(0, 8)
	pad.PaddingBottom = UDim.new(0, 8)
	pad.Parent = page

	tabs[name] = {btn = btn, ind = indicator}
	pages[name] = page

	btn.MouseButton1Click:Connect(function()
		for tName, data in pairs(tabs) do
			local active = (tName == name)
			data.btn.BackgroundTransparency = active and 0 or 1
			data.btn.TextColor3 = active and Color3.new(1, 1, 1) or Color3.fromRGB(160, 160, 165)
			data.ind.Visible = active
			pages[tName].Visible = active
		end
	end)

	return page
end

local movePage = createTab("Movement")
local tpPage = createTab("Teleport")
local visualPage = createTab("Visuals")

tabs["Movement"].btn.BackgroundTransparency = 0
tabs["Movement"].btn.TextColor3 = Color3.new(1, 1, 1)
tabs["Movement"].ind.Visible = true
movePage.Visible = true
local function createCard(parent, titleText, descText, height)
	local card = Instance.new("Frame")
	card.Size = UDim2.new(0.94, 0, 0, height or 48)
	card.BackgroundColor3 = Color3.fromRGB(28, 28, 31)
	card.BorderSizePixel = 0
	card.Parent = parent
	Instance.new("UICorner", card).CornerRadius = UDim.new(0, 6)

	local cStroke = Instance.new("UIStroke")
	cStroke.Color = Color3.fromRGB(45, 45, 50)
	cStroke.Thickness = 1
	cStroke.Parent = card

	local tLabel = Instance.new("TextLabel")
	tLabel.Size = UDim2.new(1, -85, 0, 18)
	tLabel.Position = UDim2.new(0, 10, 0, 6)
	tLabel.BackgroundTransparency = 1
	tLabel.Text = titleText
	tLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
	tLabel.TextXAlignment = Enum.TextXAlignment.Left
	tLabel.Font = Enum.Font.GothamBold
	tLabel.TextSize = 12
	tLabel.Parent = card

	local dLabel = Instance.new("TextLabel")
	dLabel.Size = UDim2.new(1, -85, 0, 16)
	dLabel.Position = UDim2.new(0, 10, 0, 24)
	dLabel.BackgroundTransparency = 1
	dLabel.Text = descText
	dLabel.TextColor3 = Color3.fromRGB(145, 145, 150)
	dLabel.TextXAlignment = Enum.TextXAlignment.Left
	dLabel.Font = Enum.Font.Gotham
	dLabel.TextSize = 10
	dLabel.Parent = card

	return card, tLabel, dLabel
end

local function addToggleCard(parent, titleText, descText, callback)
	local card = createCard(parent, titleText, descText, 48)
	local state = false

	local switchBg = Instance.new("TextButton")
	switchBg.Size = UDim2.new(0, 44, 0, 22)
	switchBg.Position = UDim2.new(1, -54, 0.5, -11)
	switchBg.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
	switchBg.Text = ""
	switchBg.Parent = card
	Instance.new("UICorner", switchBg).CornerRadius = UDim.new(1, 0)

	local knob = Instance.new("Frame")
	knob.Size = UDim2.new(0, 16, 0, 16)
	knob.Position = UDim2.new(0, 3, 0.5, -8)
	knob.BackgroundColor3 = Color3.fromRGB(190, 190, 195)
	knob.BorderSizePixel = 0
	knob.Parent = switchBg
	Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

	switchBg.MouseButton1Click:Connect(function()
		state = not state
		switchBg.BackgroundColor3 = state and Color3.fromRGB(215, 195, 75) or Color3.fromRGB(45, 45, 50)
		knob.Position = state and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
		knob.BackgroundColor3 = state and Color3.fromRGB(20, 20, 22) or Color3.fromRGB(190, 190, 195)
		callback(state)
	end)
end

local function addActionCard(parent, titleText, descText, btnText, callback)
	local card = createCard(parent, titleText, descText, 48)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0, 62, 0, 24)
	btn.Position = UDim2.new(1, -72, 0.5, -12)
	btn.BackgroundColor3 = Color3.fromRGB(45, 45, 52)
	btn.Text = btnText
	btn.TextColor3 = Color3.new(1, 1, 1)
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 11
	btn.Parent = card
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
	btn.MouseButton1Click:Connect(function() callback(btn) end)
	return btn
end

-- Movement Logic & Cards
local walkSpeedVal, jumpPowerVal = 16, 50
local infJump, noclip, flying = false, false, false

local function updateStats()
	local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	if hum then
		hum.WalkSpeed = walkSpeedVal
		hum.UseJumpPower = true
		hum.JumpPower = jumpPowerVal
	end
end

local speedCard, _, speedDesc = createCard(movePage, "WalkSpeed", "Current speed: 16", 48)
local sDown = Instance.new("TextButton")
sDown.Size = UDim2.new(0, 28, 0, 24)
sDown.Position = UDim2.new(1, -68, 0.5, -12)
sDown.BackgroundColor3 = Color3.fromRGB(45, 45, 52)
sDown.Text = "-10"
sDown.TextColor3 = Color3.new(1, 1, 1)
sDown.Font = Enum.Font.GothamBold
sDown.TextSize = 11
sDown.Parent = speedCard
Instance.new("UICorner", sDown).CornerRadius = UDim.new(0, 5)

local sUp = Instance.new("TextButton")
sUp.Size = UDim2.new(0, 28, 0, 24)
sUp.Position = UDim2.new(1, -36, 0.5, -12)
sUp.BackgroundColor3 = Color3.fromRGB(45, 45, 52)
sUp.Text = "+10"
sUp.TextColor3 = Color3.new(1, 1, 1)
sUp.Font = Enum.Font.GothamBold
sUp.TextSize = 11
sUp.Parent = speedCard
Instance.new("UICorner", sUp).CornerRadius = UDim.new(0, 5)

sDown.MouseButton1Click:Connect(function()
	walkSpeedVal = math.max(16, walkSpeedVal - 10)
	speedDesc.Text = "Current speed: " .. walkSpeedVal
	updateStats()
end)
sUp.MouseButton1Click:Connect(function()
	walkSpeedVal = walkSpeedVal + 10
	speedDesc.Text = "Current speed: " .. walkSpeedVal
	updateStats()
end)

local jumpCard, _, jumpDesc = createCard(movePage, "JumpPower", "Current jump: 50", 48)
local jDown = Instance.new("TextButton")
jDown.Size = UDim2.new(0, 28, 0, 24)
jDown.Position = UDim2.new(1, -68, 0.5, -12)
jDown.BackgroundColor3 = Color3.fromRGB(45, 45, 52)
jDown.Text = "-25"
jDown.TextColor3 = Color3.new(1, 1, 1)
jDown.Font = Enum.Font.GothamBold
jDown.TextSize = 11
jDown.Parent = jumpCard
Instance.new("UICorner", jDown).CornerRadius = UDim.new(0, 5)

local jUp = Instance.new("TextButton")
jUp.Size = UDim2.new(0, 28, 0, 24)
jUp.Position = UDim2.new(1, -36, 0.5, -12)
jUp.BackgroundColor3 = Color3.fromRGB(45, 45, 52)
jUp.Text = "+25"
jUp.TextColor3 = Color3.new(1, 1, 1)
jUp.Font = Enum.Font.GothamBold
jUp.TextSize = 11
jUp.Parent = jumpCard
Instance.new("UICorner", jUp).CornerRadius = UDim.new(0, 5)

jDown.MouseButton1Click:Connect(function()
	jumpPowerVal = math.max(50, jumpPowerVal - 25)
	jumpDesc.Text = "Current jump: " .. jumpPowerVal
	updateStats()
end)
jUp.MouseButton1Click:Connect(function()
	jumpPowerVal = jumpPowerVal + 25
	jumpDesc.Text = "Current jump: " .. jumpPowerVal
	updateStats()
end)

local flyBV, flyBG
addToggleCard(movePage, "Camera Fly", "Fly toward where your camera aims", function(on)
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

addToggleCard(movePage, "Noclip", "Walk straight through walls & objects", function(on)
	noclip = on
end)

addToggleCard(movePage, "Infinite Jump", "Jump infinitely while mid-air", function(on)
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
			if part:IsA("BasePart") then part.CanCollide = false end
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
-- Teleport Tab Cards
local savedCFrame = nil
local clickTP = false

addActionCard(tpPage, "Save Waypoint", "Bookmark your current coordinates", "Save", function(btn)
	local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if root then
		savedCFrame = root.CFrame
		btn.Text = "Saved!"
		task.wait(1)
		btn.Text = "Save"
	end
end)

addActionCard(tpPage, "Teleport to Waypoint", "Warp back to your saved spot", "Warp", function()
	local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if root and savedCFrame then root.CFrame = savedCFrame end
end)

addToggleCard(tpPage, "Tap / Click to TP", "Tap anywhere on the map to teleport", function(on)
	clickTP = on
end)

mouse.Button1Down:Connect(function()
	if clickTP and mouse.Target then
		local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		if root then root.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0, 3, 0)) end
	end
end)

local playerCards = {}
local function rebuildTPList()
	for _, c in ipairs(playerCards) do c:Destroy() end
	table.clear(playerCards)

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player then
			local card = createCard(tpPage, plr.DisplayName, "@" .. plr.Name, 44)
			local btn = Instance.new("TextButton")
			btn.Size = UDim2.new(0, 56, 0, 24)
			btn.Position = UDim2.new(1, -66, 0.5, -12)
			btn.BackgroundColor3 = Color3.fromRGB(215, 195, 75)
			btn.Text = "TP"
			btn.TextColor3 = Color3.fromRGB(20, 20, 22)
			btn.Font = Enum.Font.GothamBold
			btn.TextSize = 11
			btn.Parent = card
			Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
			btn.MouseButton1Click:Connect(function()
				local myRoot = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
				local tRoot = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
				if myRoot and tRoot then myRoot.CFrame = tRoot.CFrame + Vector3.new(0, 3, 0) end
			end)
			table.insert(playerCards, card)
		end
	end
end

rebuildTPList()
Players.PlayerAdded:Connect(rebuildTPList)
Players.PlayerRemoving:Connect(function() task.wait(0.1) rebuildTPList() end)

-- Visuals Tab Cards
local espEnabled = false
local espHighlights = {}

local function clearESP()
	for _, h in pairs(espHighlights) do if h then h:Destroy() end end
	table.clear(espHighlights)
end

local function applyESP()
	clearESP()
	if not espEnabled then return end
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player and plr.Character then
			local hl = Instance.new("Highlight")
			hl.FillColor = Color3.fromRGB(215, 195, 75)
			hl.OutlineColor = Color3.new(1, 1, 1)
			hl.FillTransparency = 0.5
			hl.Parent = plr.Character
			espHighlights[plr] = hl
		end
	end
end

addToggleCard(visualPage, "Player ESP", "Highlight all players through walls", function(on)
	espEnabled = on
	applyESP()
end)

Players.PlayerAdded:Connect(function(plr)
	plr.CharacterAdded:Connect(function()
		task.wait(0.5)
		if espEnabled then applyESP() end
	end)
end)

addToggleCard(visualPage, "Fullbright", "Remove map darkness and fog", function(on)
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
	frame.Size = minimized and UDim2.new(0, 420, 0, 34) or UDim2.new(0, 420, 0, 275)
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
