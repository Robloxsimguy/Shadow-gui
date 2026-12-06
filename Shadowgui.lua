local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local TeleportService = game:GetService("TeleportService")
local VirtualUser = game:GetService("VirtualUser")

local player = Players.LocalPlayer
local mouse = player:GetMouse()

-- Remove old GUI if re-executed
local existing = player:WaitForChild("PlayerGui"):FindFirstChild("ShadowGui")
if existing then existing:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "ShadowGui"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = false
gui.DisplayOrder = 999
gui.Parent = player:WaitForChild("PlayerGui")

-- Main Window (Positioned safely below Roblox top bar + ClipsDescendants enabled)
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 410, 0, 250)
frame.Position = UDim2.new(0.5, -205, 0.5, -110)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 22)
frame.BorderSizePixel = 0
frame.ClipsDescendants = true
frame.Active = true
frame.Draggable = true
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(48, 48, 52)
stroke.Thickness = 1
stroke.Parent = frame

-- Top Header Bar
local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, 38)
topBar.BackgroundColor3 = Color3.fromRGB(15, 15, 17)
topBar.BorderSizePixel = 0
topBar.ZIndex = 5
topBar.Parent = frame

local iconBox = Instance.new("Frame")
iconBox.Size = UDim2.new(0, 26, 0, 26)
iconBox.Position = UDim2.new(0, 8, 0.5, -13)
iconBox.BackgroundColor3 = Color3.fromRGB(215, 195, 65)
iconBox.ZIndex = 6
iconBox.Parent = topBar
Instance.new("UICorner", iconBox).CornerRadius = UDim.new(0, 4)

local iconText = Instance.new("TextLabel")
iconText.Size = UDim2.new(1, 0, 1, 0)
iconText.BackgroundTransparency = 1
iconText.Text = "S"
iconText.TextColor3 = Color3.fromRGB(15, 15, 17)
iconText.Font = Enum.Font.GothamBlack
iconText.TextSize = 15
iconText.ZIndex = 7
iconText.Parent = iconBox

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -115, 0, 16)
title.Position = UDim2.new(0, 42, 0, 5)
title.BackgroundTransparency = 1
title.Text = "ShadowGui"
title.TextColor3 = Color3.fromRGB(240, 240, 240)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.GothamBold
title.TextSize = 12
title.ZIndex = 6
title.Parent = topBar

local subTitle = Instance.new("TextLabel")
subTitle.Size = UDim2.new(1, -115, 0, 13)
subTitle.Position = UDim2.new(0, 42, 0, 20)
subTitle.BackgroundTransparency = 1
subTitle.Text = "Universal Hub  |  v3.1"
subTitle.TextColor3 = Color3.fromRGB(130, 130, 135)
subTitle.TextXAlignment = Enum.TextXAlignment.Left
subTitle.Font = Enum.Font.Gotham
subTitle.TextSize = 10
subTitle.ZIndex = 6
subTitle.Parent = topBar

-- Minimize (-) Button
local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 26, 0, 24)
minBtn.Position = UDim2.new(1, -60, 0.5, -12)
minBtn.BackgroundColor3 = Color3.fromRGB(38, 38, 44)
minBtn.Text = "-"
minBtn.TextColor3 = Color3.new(1, 1, 1)
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 16
minBtn.ZIndex = 10
minBtn.Parent = topBar
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 4)

-- Close (X) Button
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 26, 0, 24)
closeBtn.Position = UDim2.new(1, -30, 0.5, -12)
closeBtn.BackgroundColor3 = Color3.fromRGB(190, 45, 45)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 12
closeBtn.ZIndex = 10
closeBtn.Parent = topBar
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 4)

local headerLine = Instance.new("Frame")
headerLine.Size = UDim2.new(1, 0, 0, 1)
headerLine.Position = UDim2.new(0, 0, 1, -1)
headerLine.BackgroundColor3 = Color3.fromRGB(42, 42, 46)
headerLine.BorderSizePixel = 0
headerLine.ZIndex = 6
headerLine.Parent = topBar

-- Body & Left Sidebar (Clipped inside window)
local body = Instance.new("Frame")
body.Size = UDim2.new(1, 0, 1, -38)
body.Position = UDim2.new(0, 0, 0, 38)
body.BackgroundTransparency = 1
body.ClipsDescendants = true
body.Parent = frame

local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, 92, 1, 0)
sidebar.BackgroundColor3 = Color3.fromRGB(17, 17, 19)
sidebar.BorderSizePixel = 0
sidebar.ClipsDescendants = true
sidebar.Parent = body

local sideLine = Instance.new("Frame")
sideLine.Size = UDim2.new(0, 1, 1, 0)
sideLine.Position = UDim2.new(1, -1, 0, 0)
sideLine.BackgroundColor3 = Color3.fromRGB(42, 42, 46)
sideLine.BorderSizePixel = 0
sideLine.Parent = sidebar

local sideLayout = Instance.new("UIListLayout")
sideLayout.Padding = UDim.new(0, 4)
sideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
sideLayout.Parent = sidebar

Instance.new("UIPadding", sidebar).PaddingTop = UDim.new(0, 6)

local contentArea = Instance.new("Frame")
contentArea.Size = UDim2.new(1, -92, 1, 0)
contentArea.Position = UDim2.new(0, 92, 0, 0)
contentArea.BackgroundTransparency = 1
contentArea.ClipsDescendants = true
contentArea.Parent = body

local tabs, pages = {}, {}

local function createTab(name)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0.88, 0, 0, 26)
	btn.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
	btn.BackgroundTransparency = 1
	btn.Text = "  " .. name
	btn.TextColor3 = Color3.fromRGB(150, 150, 155)
	btn.TextXAlignment = Enum.TextXAlignment.Left
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 11
	btn.Parent = sidebar
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

	local bar = Instance.new("Frame")
	bar.Size = UDim2.new(0, 2, 0.6, 0)
	bar.Position = UDim2.new(0, 0, 0.2, 0)
	bar.BackgroundColor3 = Color3.fromRGB(215, 195, 65)
	bar.BorderSizePixel = 0
	bar.Visible = false
	bar.Parent = btn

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
	pad.PaddingTop = UDim.new(0, 7)
	pad.PaddingBottom = UDim.new(0, 7)
	pad.Parent = page

	tabs[name] = {btn = btn, bar = bar}
	pages[name] = page

	btn.MouseButton1Click:Connect(function()
		for tName, d in pairs(tabs) do
			local on = (tName == name)
			d.btn.BackgroundTransparency = on and 0 or 1
			d.btn.TextColor3 = on and Color3.new(1, 1, 1) or Color3.fromRGB(150, 150, 155)
			d.bar.Visible = on
			pages[tName].Visible = on
		end
	end)
	return page
end

local mainPage = createTab("Main")
local playerPage = createTab("Player")
local visualPage = createTab("Visuals")
local miscPage = createTab("Misc")

tabs["Main"].btn.BackgroundTransparency = 0
tabs["Main"].btn.TextColor3 = Color3.new(1, 1, 1)
tabs["Main"].bar.Visible = true
mainPage.Visible = true
-- Yellow-Accented Info Banner
local banner = Instance.new("Frame")
banner.Size = UDim2.new(0.94, 0, 0, 44)
banner.BackgroundColor3 = Color3.fromRGB(26, 25, 22)
banner.BorderSizePixel = 0
banner.Parent = mainPage
Instance.new("UICorner", banner).CornerRadius = UDim.new(0, 5)

local bStroke = Instance.new("UIStroke")
bStroke.Color = Color3.fromRGB(185, 165, 50)
bStroke.Thickness = 1
bStroke.Parent = banner

local bTitle = Instance.new("TextLabel")
bTitle.Size = UDim2.new(1, -16, 0, 16)
bTitle.Position = UDim2.new(0, 8, 0, 5)
bTitle.BackgroundTransparency = 1
bTitle.Text = "SHADOWGUI v3.1 ACTIVE"
bTitle.TextColor3 = Color3.fromRGB(230, 210, 75)
bTitle.TextXAlignment = Enum.TextXAlignment.Left
bTitle.Font = Enum.Font.GothamBold
bTitle.TextSize = 11
bTitle.Parent = banner

local bDesc = Instance.new("TextLabel")
bDesc.Size = UDim2.new(1, -16, 0, 18)
bDesc.Position = UDim2.new(0, 8, 0, 21)
bDesc.BackgroundTransparency = 1
bDesc.Text = "Drag top bar to move. Tap - to minimize or X to close."
bDesc.TextColor3 = Color3.fromRGB(170, 170, 175)
bDesc.TextXAlignment = Enum.TextXAlignment.Left
bDesc.Font = Enum.Font.Gotham
bDesc.TextSize = 9
bDesc.Parent = banner

-- Card Builders
local function createCard(parent, titleText, descText)
	local card = Instance.new("Frame")
	card.Size = UDim2.new(0.94, 0, 0, 48)
	card.BackgroundColor3 = Color3.fromRGB(26, 26, 29)
	card.BorderSizePixel = 0
	card.Parent = parent
	Instance.new("UICorner", card).CornerRadius = UDim.new(0, 5)

	local cStroke = Instance.new("UIStroke")
	cStroke.Color = Color3.fromRGB(44, 44, 48)
	cStroke.Thickness = 1
	cStroke.Parent = card

	local tLbl = Instance.new("TextLabel")
	tLbl.Size = UDim2.new(1, -75, 0, 16)
	tLbl.Position = UDim2.new(0, 9, 0, 6)
	tLbl.BackgroundTransparency = 1
	tLbl.Text = titleText
	tLbl.TextColor3 = Color3.fromRGB(235, 235, 235)
	tLbl.TextXAlignment = Enum.TextXAlignment.Left
	tLbl.Font = Enum.Font.GothamBold
	tLbl.TextSize = 11
	tLbl.Parent = card

	local dLbl = Instance.new("TextLabel")
	dLbl.Size = UDim2.new(1, -75, 0, 18)
	dLbl.Position = UDim2.new(0, 9, 0, 23)
	dLbl.BackgroundTransparency = 1
	dLbl.Text = descText
	dLbl.TextColor3 = Color3.fromRGB(140, 140, 145)
	dLbl.TextXAlignment = Enum.TextXAlignment.Left
	dLbl.Font = Enum.Font.Gotham
	dLbl.TextSize = 9
	dLbl.Parent = card

	return card, dLbl
end

local function addCheckboxCard(parent, titleText, descText, callback)
	local card = createCard(parent, titleText, descText)
	local state = false

	local holder = Instance.new("TextButton")
	holder.Size = UDim2.new(0, 54, 0, 22)
	holder.Position = UDim2.new(1, -62, 0.5, -11)
	holder.BackgroundTransparency = 1
	holder.Text = ""
	holder.Parent = card

	local box = Instance.new("Frame")
	box.Size = UDim2.new(0, 18, 0, 18)
	box.Position = UDim2.new(0, 0, 0.5, -9)
	box.BackgroundColor3 = Color3.fromRGB(38, 38, 42)
	box.Parent = holder
	Instance.new("UICorner", box).CornerRadius = UDim.new(0, 4)

	local boxStroke = Instance.new("UIStroke")
	boxStroke.Color = Color3.fromRGB(70, 70, 75)
	boxStroke.Thickness = 1
	boxStroke.Parent = box

	local statusTxt = Instance.new("TextLabel")
	statusTxt.Size = UDim2.new(0, 30, 1, 0)
	statusTxt.Position = UDim2.new(0, 23, 0, 0)
	statusTxt.BackgroundTransparency = 1
	statusTxt.Text = "Off"
	statusTxt.TextColor3 = Color3.fromRGB(150, 150, 155)
	statusTxt.TextXAlignment = Enum.TextXAlignment.Left
	statusTxt.Font = Enum.Font.GothamBold
	statusTxt.TextSize = 10
	statusTxt.Parent = holder

	holder.MouseButton1Click:Connect(function()
		state = not state
		box.BackgroundColor3 = state and Color3.fromRGB(215, 195, 65) or Color3.fromRGB(38, 38, 42)
		statusTxt.Text = state and "On" or "Off"
		statusTxt.TextColor3 = state and Color3.fromRGB(230, 210, 75) or Color3.fromRGB(150, 150, 155)
		callback(state)
	end)
end

local function addButtonCard(parent, titleText, descText, btnLabel, callback)
	local card = createCard(parent, titleText, descText)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0, 56, 0, 22)
	btn.Position = UDim2.new(1, -64, 0.5, -11)
	btn.BackgroundColor3 = Color3.fromRGB(40, 40, 46)
	btn.Text = btnLabel
	btn.TextColor3 = Color3.new(1, 1, 1)
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 10
	btn.Parent = card
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
	btn.MouseButton1Click:Connect(function() callback(btn) end)
	return btn
end

-- MAIN TAB FEATURES
local flying, noclip, infJump, clickTP = false, false, false, false
local flyBV, flyBG

addCheckboxCard(mainPage, "Camera Fly", "Fly smoothly in the direction you look", function(on)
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

addCheckboxCard(mainPage, "Noclip", "Phase through walls, doors, and barriers", function(on)
	noclip = on
end)

addCheckboxCard(mainPage, "Infinite Jump", "Jump repeatedly while airborne", function(on)
	infJump = on
end)

addCheckboxCard(mainPage, "Tap / Click Teleport", "Tap anywhere on the map to warp there", function(on)
	clickTP = on
end)

mouse.Button1Down:Connect(function()
	if clickTP and mouse.Target then
		local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		if root then root.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0, 3, 0)) end
	end
end)

UserInputService.JumpRequest:Connect(function()
	if infJump then
		local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
		if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
	end
end)

RunService.Stepped:Connect(function()
	if noclip and player.Character then
		for _, p in ipairs(player.Character:GetDescendants()) do
			if p:IsA("BasePart") then p.CanCollide = false end
		end
	end
	if flying and flyBV and flyBG then
		local cam = workspace.CurrentCamera
		local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
		flyBG.CFrame = cam.CFrame
		if hum and hum.MoveDirection.Magnitude > 0 then
			flyBV.Velocity = cam.CFrame.LookVector * (hum.WalkSpeed * 2.5)
		else
			flyBV.Velocity = Vector3.new(0, 0, 0)
		end
	end
end)
-- PLAYER TAB
local walkSpeed = 16
local speedCard, speedDesc = createCard(playerPage, "WalkSpeed", "Current WalkSpeed: 16")
local sMinus = Instance.new("TextButton")
sMinus.Size = UDim2.new(0, 26, 0, 22)
sMinus.Position = UDim2.new(1, -64, 0.5, -11)
sMinus.BackgroundColor3 = Color3.fromRGB(40, 40, 46)
sMinus.Text = "-15"
sMinus.TextColor3 = Color3.new(1, 1, 1)
sMinus.Font = Enum.Font.GothamBold
sMinus.TextSize = 10
sMinus.Parent = speedCard
Instance.new("UICorner", sMinus).CornerRadius = UDim.new(0, 4)

local sPlus = Instance.new("TextButton")
sPlus.Size = UDim2.new(0, 26, 0, 22)
sPlus.Position = UDim2.new(1, -34, 0.5, -11)
sPlus.BackgroundColor3 = Color3.fromRGB(40, 40, 46)
sPlus.Text = "+15"
sPlus.TextColor3 = Color3.new(1, 1, 1)
sPlus.Font = Enum.Font.GothamBold
sPlus.TextSize = 10
sPlus.Parent = speedCard
Instance.new("UICorner", sPlus).CornerRadius = UDim.new(0, 4)

sMinus.MouseButton1Click:Connect(function()
	walkSpeed = math.max(16, walkSpeed - 15)
	speedDesc.Text = "Current WalkSpeed: " .. walkSpeed
	local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	if hum then hum.WalkSpeed = walkSpeed end
end)

sPlus.MouseButton1Click:Connect(function()
	walkSpeed = walkSpeed + 15
	speedDesc.Text = "Current WalkSpeed: " .. walkSpeed
	local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	if hum then hum.WalkSpeed = walkSpeed end
end)

local savedSpot = nil
addButtonCard(playerPage, "Save Waypoint", "Bookmark your current coordinates", "Save", function(btn)
	local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if root then
		savedSpot = root.CFrame
		btn.Text = "Saved"
		task.wait(1)
		btn.Text = "Save"
	end
end)

addButtonCard(playerPage, "Load Waypoint", "Teleport back to your saved spot", "Warp", function()
	local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if root and savedSpot then root.CFrame = savedSpot end
end)

addButtonCard(playerPage, "Reset Camera", "Stop spectating and return view to yourself", "Reset", function()
	local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	if hum then workspace.CurrentCamera.CameraSubject = hum end
end)

local plrCards = {}
local function refreshPlayers()
	for _, c in ipairs(plrCards) do c:Destroy() end
	table.clear(plrCards)

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player then
			local card = createCard(playerPage, plr.DisplayName, "@" .. plr.Name)
			local specBtn = Instance.new("TextButton")
			specBtn.Size = UDim2.new(0, 34, 0, 22)
			specBtn.Position = UDim2.new(1, -72, 0.5, -11)
			specBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 52)
			specBtn.Text = "View"
			specBtn.TextColor3 = Color3.new(1, 1, 1)
			specBtn.Font = Enum.Font.GothamBold
			specBtn.TextSize = 9
			specBtn.Parent = card
			Instance.new("UICorner", specBtn).CornerRadius = UDim.new(0, 4)

			specBtn.MouseButton1Click:Connect(function()
				local tHum = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
				if tHum then workspace.CurrentCamera.CameraSubject = tHum end
			end)

			local tpBtn = Instance.new("TextButton")
			tpBtn.Size = UDim2.new(0, 28, 0, 22)
			tpBtn.Position = UDim2.new(1, -34, 0.5, -11)
			tpBtn.BackgroundColor3 = Color3.fromRGB(215, 195, 65)
			tpBtn.Text = "TP"
			tpBtn.TextColor3 = Color3.fromRGB(15, 15, 17)
			tpBtn.Font = Enum.Font.GothamBold
			tpBtn.TextSize = 10
			tpBtn.Parent = card
			Instance.new("UICorner", tpBtn).CornerRadius = UDim.new(0, 4)

			tpBtn.MouseButton1Click:Connect(function()
				local myRoot = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
				local tRoot = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
				if myRoot and tRoot then myRoot.CFrame = tRoot.CFrame + Vector3.new(0, 3, 0) end
			end)

			table.insert(plrCards, card)
		end
	end
end

refreshPlayers()
Players.PlayerAdded:Connect(refreshPlayers)
Players.PlayerRemoving:Connect(function() task.wait(0.1) refreshPlayers() end)

-- VISUALS TAB
local espOn = false
local highlights = {}

local function clearESP()
	for _, h in pairs(highlights) do if h then h:Destroy() end end
	table.clear(highlights)
end

local function updateESP()
	clearESP()
	if not espOn then return end
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player and plr.Character then
			local hl = Instance.new("Highlight")
			hl.FillColor = Color3.fromRGB(215, 195, 65)
			hl.OutlineColor = Color3.new(1, 1, 1)
			hl.FillTransparency = 0.5
			hl.Parent = plr.Character
			highlights[plr] = hl
		end
	end
end

addCheckboxCard(visualPage, "Player ESP", "Highlight all players through walls", function(on)
	espOn = on
	updateESP()
end)

addCheckboxCard(visualPage, "Fullbright", "Remove shadows, darkness, and fog", function(on)
	Lighting.Brightness = on and 2 or 1
	Lighting.ClockTime = on and 14 or Lighting.ClockTime
	Lighting.FogEnd = on and 100000 or 10000
	Lighting.GlobalShadows = not on
end)

addCheckboxCard(visualPage, "Wide FOV (105)", "Expand camera field of view", function(on)
	workspace.CurrentCamera.FieldOfView = on and 105 or 70
end)

-- MISC TAB
local antiAfk = false
player.Idled:Connect(function()
	if antiAfk then
		VirtualUser:CaptureController()
		VirtualUser:ClickButton2(Vector2.new())
	end
end)

addCheckboxCard(miscPage, "Anti-AFK", "Prevent automatic 20-minute idle kick", function(on)
	antiAfk = on
end)

local spinBAV = nil
addCheckboxCard(miscPage, "Fast Spin / Fling", "Spin rapidly to launch unanchored players", function(on)
	local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if on and root then
		spinBAV = Instance.new("BodyAngularVelocity", root)
		spinBAV.MaxTorque = Vector3.new(0, math.huge, 0)
		spinBAV.AngularVelocity = Vector3.new(0, 80, 0)
	else
		if spinBAV then spinBAV:Destroy() end
	end
end)

addButtonCard(miscPage, "Rejoin Server", "Reconnect to your current game session", "Rejoin", function()
	TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, player)
end)

addButtonCard(miscPage, "Server Hop", "Join a different public server", "Hop", function()
	TeleportService:Teleport(game.PlaceId, player)
end)

-- Working Minimize (-) and Close (X) Buttons
local minimized = false
minBtn.MouseButton1Click:Connect(function()
	minimized = not minimized
	body.Visible = not minimized
	frame.Size = minimized and UDim2.new(0, 410, 0, 38) or UDim2.new(0, 410, 0, 250)
	minBtn.Text = minimized and "+" or "-"
end)

closeBtn.MouseButton1Click:Connect(function()
	flying, noclip = false, false
	clearESP()
	if flyBV then flyBV:Destroy() end
	if flyBG then flyBG:Destroy() end
	if spinBAV then spinBAV:Destroy() end
	gui:Destroy()
end)
