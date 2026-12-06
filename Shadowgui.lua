local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local TPService = game:GetService("TeleportService")
local VirtualUser = game:GetService("VirtualUser")

local player = Players.LocalPlayer
local mouse = player:GetMouse()

local old = player:WaitForChild("PlayerGui"):FindFirstChild("ShadowGui")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "ShadowGui"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999
gui.Parent = player:WaitForChild("PlayerGui")

-- Floating Reopen Pill (Appears when minimized)
local openPill = Instance.new("TextButton")
openPill.Size = UDim2.new(0, 44, 0, 44)
openPill.Position = UDim2.new(0, 16, 0.5, -22)
openPill.BackgroundColor3 = Color3.fromRGB(12, 14, 20)
openPill.Text = "S"
openPill.TextColor3 = Color3.fromRGB(0, 225, 255)
openPill.Font = Enum.Font.GothamBlack
openPill.TextSize = 20
openPill.Visible = false
openPill.Active = true
openPill.Parent = gui
Instance.new("UICorner", openPill).CornerRadius = UDim.new(1, 0)
local pillStroke = Instance.new("UIStroke", openPill)
pillStroke.Color = Color3.fromRGB(0, 225, 255)
pillStroke.Thickness = 1.8

-- Main Window
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 420, 0, 255)
frame.Position = UDim2.new(0.5, -210, 0.5, -115)
frame.BackgroundColor3 = Color3.fromRGB(12, 14, 20)
frame.BorderSizePixel = 0
frame.ClipsDescendants = true
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)
local mainStroke = Instance.new("UIStroke", frame)
mainStroke.Color = Color3.fromRGB(0, 225, 255)
mainStroke.Thickness = 1.2

-- Touch & Mouse Dragging Helper
local function makeDraggable(handle, target)
	local drag, start, pos
	handle.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			drag, start, pos = true, i.Position, target.Position
		end
	end)
	UIS.InputChanged:Connect(function(i)
		if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = i.Position - start
			target.Position = UDim2.new(pos.X.Scale, pos.X.Offset + d.X, pos.Y.Scale, pos.Y.Offset + d.Y)
		end
	end)
	UIS.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag = false end
	end)
end

makeDraggable(openPill, openPill)

-- Top Header
local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, 38)
topBar.BackgroundColor3 = Color3.fromRGB(16, 19, 28)
topBar.BorderSizePixel = 0
topBar.Active = true
topBar.Parent = frame
makeDraggable(topBar, frame)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -110, 1, 0)
title.Position = UDim2.new(0, 14, 0, 0)
title.BackgroundTransparency = 1
title.Text = "SHADOWGUI  <font color='#00E1FF'>v4.0</font>"
title.RichText = true
title.TextColor3 = Color3.new(1, 1, 1)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.GothamBlack
title.TextSize = 13
title.Parent = topBar

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 26, 0, 24)
minBtn.Position = UDim2.new(1, -60, 0.5, -12)
minBtn.BackgroundColor3 = Color3.fromRGB(26, 32, 46)
minBtn.Text = "-"
minBtn.TextColor3 = Color3.fromRGB(0, 225, 255)
minBtn.Font = Enum.Font.GothamBlack
minBtn.TextSize = 16
minBtn.Parent = topBar
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 6)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 26, 0, 24)
closeBtn.Position = UDim2.new(1, -30, 0.5, -12)
closeBtn.BackgroundColor3 = Color3.fromRGB(200, 45, 65)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 12
closeBtn.Parent = topBar
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)

-- Horizontal Top Tab Strip
local tabStrip = Instance.new("Frame")
tabStrip.Size = UDim2.new(1, -16, 0, 28)
tabStrip.Position = UDim2.new(0, 8, 0, 44)
tabStrip.BackgroundColor3 = Color3.fromRGB(16, 19, 28)
tabStrip.Parent = frame
Instance.new("UICorner", tabStrip).CornerRadius = UDim.new(0, 6)

local tabLayout = Instance.new("UIListLayout", tabStrip)
tabLayout.FillDirection = Enum.FillDirection.Horizontal
tabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
tabLayout.VerticalAlignment = Enum.VerticalAlignment.Center
tabLayout.Padding = UDim.new(0, 4)

local content = Instance.new("Frame")
content.Size = UDim2.new(1, -16, 1, -80)
content.Position = UDim2.new(0, 8, 0, 76)
content.BackgroundTransparency = 1
content.Parent = frame

local tabs, pages = {}, {}
local function makeTab(name, order)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0.24, -2, 0, 22)
	btn.LayoutOrder = order
	btn.BackgroundColor3 = Color3.fromRGB(24, 28, 40)
	btn.Text = name
	btn.TextColor3 = Color3.fromRGB(160, 175, 195)
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 11
	btn.Parent = tabStrip
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)

	local page = Instance.new("ScrollingFrame")
	page.Size = UDim2.new(1, 0, 1, 0)
	page.BackgroundTransparency = 1
	page.BorderSizePixel = 0
	page.ScrollBarThickness = 3
	page.ScrollBarImageColor3 = Color3.fromRGB(0, 225, 255)
	page.AutomaticCanvasSize = Enum.AutomaticSize.Y
	page.CanvasSize = UDim2.new(0, 0, 0, 0)
	page.Visible = false
	page.Parent = content

	local list = Instance.new("UIListLayout", page)
	list.Padding = UDim.new(0, 6)
	list.HorizontalAlignment = Enum.HorizontalAlignment.Center
	Instance.new("UIPadding", page).PaddingBottom = UDim.new(0, 6)

	tabs[name], pages[name] = btn, page
	btn.MouseButton1Click:Connect(function()
		for k, b in pairs(tabs) do
			local on = (k == name)
			b.BackgroundColor3 = on and Color3.fromRGB(0, 225, 255) or Color3.fromRGB(24, 28, 40)
			b.TextColor3 = on and Color3.fromRGB(10, 12, 18) or Color3.fromRGB(160, 175, 195)
			pages[k].Visible = on
		end
	end)
	return page
end

local movePage = makeTab("Movement", 1)
local tpPage = makeTab("Teleport", 2)
local visPage = makeTab("Visuals", 3)
local funPage = makeTab("Extras", 4)

tabs["Movement"].BackgroundColor3 = Color3.fromRGB(0, 225, 255)
tabs["Movement"].TextColor3 = Color3.fromRGB(10, 12, 18)
movePage.Visible = true
local function addToggle(parent, titleTxt, subTxt, cb)
	local row = Instance.new("Frame", parent)
	row.Size = UDim2.new(0.98, 0, 0, 42)
	row.BackgroundColor3 = Color3.fromRGB(18, 22, 32)
	Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)

	local t = Instance.new("TextLabel", row)
	t.Size = UDim2.new(1, -66, 0, 16); t.Position = UDim2.new(0, 10, 0, 5)
	t.BackgroundTransparency = 1; t.Text = titleTxt; t.TextColor3 = Color3.new(1, 1, 1)
	t.TextXAlignment = Enum.TextXAlignment.Left; t.Font = Enum.Font.GothamBold; t.TextSize = 11

	local d = Instance.new("TextLabel", row)
	d.Size = UDim2.new(1, -66, 0, 14); d.Position = UDim2.new(0, 10, 0, 22)
	d.BackgroundTransparency = 1; d.Text = subTxt; d.TextColor3 = Color3.fromRGB(135, 150, 170)
	d.TextXAlignment = Enum.TextXAlignment.Left; d.Font = Enum.Font.Gotham; d.TextSize = 9

	local on = false
	local b = Instance.new("TextButton", row)
	b.Size = UDim2.new(0, 46, 0, 22); b.Position = UDim2.new(1, -54, 0.5, -11)
	b.BackgroundColor3 = Color3.fromRGB(28, 34, 48); b.Text = "OFF"
	b.TextColor3 = Color3.fromRGB(160, 175, 195); b.Font = Enum.Font.GothamBold; b.TextSize = 10
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)

	b.MouseButton1Click:Connect(function()
		on = not on
		b.BackgroundColor3 = on and Color3.fromRGB(0, 225, 255) or Color3.fromRGB(28, 34, 48)
		b.TextColor3 = on and Color3.fromRGB(10, 12, 18) or Color3.fromRGB(160, 175, 195)
		b.Text = on and "ON" or "OFF"
		cb(on)
	end)
end

local function addBtn(parent, titleTxt, subTxt, label, cb)
	local row = Instance.new("Frame", parent)
	row.Size = UDim2.new(0.98, 0, 0, 42)
	row.BackgroundColor3 = Color3.fromRGB(18, 22, 32)
	Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)

	local t = Instance.new("TextLabel", row)
	t.Size = UDim2.new(1, -66, 0, 16); t.Position = UDim2.new(0, 10, 0, 5)
	t.BackgroundTransparency = 1; t.Text = titleTxt; t.TextColor3 = Color3.new(1, 1, 1)
	t.TextXAlignment = Enum.TextXAlignment.Left; t.Font = Enum.Font.GothamBold; t.TextSize = 11

	local d = Instance.new("TextLabel", row)
	d.Size = UDim2.new(1, -66, 0, 14); d.Position = UDim2.new(0, 10, 0, 22)
	d.BackgroundTransparency = 1; d.Text = subTxt; d.TextColor3 = Color3.fromRGB(135, 150, 170)
	d.TextXAlignment = Enum.TextXAlignment.Left; d.Font = Enum.Font.Gotham; d.TextSize = 9

	local b = Instance.new("TextButton", row)
	b.Size = UDim2.new(0, 46, 0, 22); b.Position = UDim2.new(1, -54, 0.5, -11)
	b.BackgroundColor3 = Color3.fromRGB(32, 40, 56); b.Text = label
	b.TextColor3 = Color3.fromRGB(0, 225, 255); b.Font = Enum.Font.GothamBold; b.TextSize = 10
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)

	b.MouseButton1Click:Connect(function() cb(b, d) end)
	return d, row
end

-- Movement Features
local spd, flying, noclip, infJump = 16, false, false, false
local flyBV, flyBG

local spdDesc = addBtn(movePage, "Speed Boost (+20)", "Current WalkSpeed: 16", "+20", function(_, desc)
	spd = spd + 20; desc.Text = "Current WalkSpeed: " .. spd
	local h = player.Character and player.Character:FindFirstChildOfClass("Humanoid"); if h then h.WalkSpeed = spd end
end)

addBtn(movePage, "Reset WalkSpeed", "Restore default walking speed (16)", "16", function()
	spd = 16; spdDesc.Text = "Current WalkSpeed: 16"
	local h = player.Character and player.Character:FindFirstChildOfClass("Humanoid"); if h then h.WalkSpeed = 16 end
end)

addToggle(movePage, "Camera Fly", "Steer smoothly in the direction you look", function(on)
	flying = on
	local r = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	local h = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	if on and r and h then
		h.PlatformStand = true
		flyBV = Instance.new("BodyVelocity", r); flyBV.MaxForce = Vector3.new(9e9, 9e9, 9e9)
		flyBG = Instance.new("BodyGyro", r); flyBG.MaxTorque = Vector3.new(9e9, 9e9, 9e9); flyBG.P = 9e4
	else
		if flyBV then flyBV:Destroy() end; if flyBG then flyBG:Destroy() end
		if h then h.PlatformStand = false end
	end
end)

addToggle(movePage, "Noclip", "Pass through walls, doors, and floors", function(on) noclip = on end)
addToggle(movePage, "Infinite Jump", "Jump endlessly while airborne", function(on) infJump = on end)
addToggle(movePage, "Low Gravity (Moon)", "Float high with reduced world gravity", function(on)
	workspace.Gravity = on and 45 or 196.2
end)

UIS.JumpRequest:Connect(function()
	if infJump then
		local h = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
		if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
	end
end)

RunService.Stepped:Connect(function()
	if noclip and player.Character then
		for _, p in ipairs(player.Character:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = false end end
	end
	if flying and flyBV and flyBG then
		local cam, h = workspace.CurrentCamera, player.Character and player.Character:FindFirstChildOfClass("Humanoid")
		flyBG.CFrame = cam.CFrame
		flyBV.Velocity = (h and h.MoveDirection.Magnitude > 0) and (cam.CFrame.LookVector * (spd * 2.5)) or Vector3.zero
	end
end)
-- Teleport Tab
local spot, clickTP = nil, false
addBtn(tpPage, "Save Waypoint", "Bookmark your current coordinates", "Save", function(b)
	local r = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if r then spot = r.CFrame; b.Text = "Saved"; task.wait(1); b.Text = "Save" end
end)

addBtn(tpPage, "Warp to Waypoint", "Teleport back to your saved spot", "Warp", function()
	local r = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if r and spot then r.CFrame = spot end
end)

addToggle(tpPage, "Tap / Click Teleport", "Tap anywhere on the map to teleport", function(on) clickTP = on end)
mouse.Button1Down:Connect(function()
	if clickTP and mouse.Target then
		local r = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		if r then r.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0, 3, 0)) end
	end
end)

for _, plr in ipairs(Players:GetPlayers()) do
	if plr ~= player then
		addBtn(tpPage, plr.DisplayName, "@" .. plr.Name, "TP", function()
			local r1 = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
			local r2 = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
			if r1 and r2 then r1.CFrame = r2.CFrame + Vector3.new(0, 3, 0) end
		end)
	end
end

-- Visuals Tab
local hls = {}
addToggle(visPage, "Neon Player ESP", "Highlight every player through walls", function(on)
	for _, h in pairs(hls) do if h then h:Destroy() end end; table.clear(hls)
	if on then
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= player and plr.Character then
				local hl = Instance.new("Highlight", plr.Character)
				hl.FillColor = Color3.fromRGB(0, 225, 255); hl.FillTransparency = 0.45; hls[plr] = hl
			end
		end
	end
end)

addToggle(visPage, "X-Ray Map", "Make walls and map parts see-through", function(on)
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("BasePart") and not obj:IsDescendantOf(player.Character) then
			obj.LocalTransparencyModifier = on and 0.65 or 0
		end
	end
end)

addToggle(visPage, "Fullbright", "Remove darkness, shadows, and fog", function(on)
	Lighting.Brightness = on and 2 or 1; Lighting.FogEnd = on and 100000 or 10000; Lighting.GlobalShadows = not on
end)

addToggle(visPage, "Wide FOV (110)", "Expand camera field of view", function(on)
	workspace.CurrentCamera.FieldOfView = on and 110 or 70
end)

-- Extras Tab
local afk, spinBAV = false, nil
player.Idled:Connect(function() if afk then VirtualUser:CaptureController(); VirtualUser:ClickButton2(Vector2.new()) end end)
addToggle(funPage, "Anti-AFK", "Prevent 20-minute idle disconnect", function(on) afk = on end)

addToggle(funPage, "Fling Spin", "Spin rapidly to launch unanchored objects", function(on)
	local r = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if on and r then
		spinBAV = Instance.new("BodyAngularVelocity", r)
		spinBAV.MaxTorque = Vector3.new(0, math.huge, 0); spinBAV.AngularVelocity = Vector3.new(0, 90, 0)
	else
		if spinBAV then spinBAV:Destroy() end
	end
end)

addBtn(funPage, "Sit Character", "Force your character to sit anywhere", "Sit", function()
	local h = player.Character and player.Character:FindFirstChildOfClass("Humanoid"); if h then h.Sit = true end
end)

addBtn(funPage, "Rejoin Server", "Reconnect to this exact server", "Join", function()
	TPService:TeleportToPlaceInstance(game.PlaceId, game.JobId, player)
end)

addBtn(funPage, "Server Hop", "Switch to a different public server", "Hop", function()
	TPService:Teleport(game.PlaceId, player)
end)

-- Minimize to Floating Pill & Close
minBtn.MouseButton1Click:Connect(function()
	frame.Visible = false
	openPill.Visible = true
end)
openPill.MouseButton1Click:Connect(function()
	openPill.Visible = false
	frame.Visible = true
end)
closeBtn.MouseButton1Click:Connect(function()
	flying, noclip = false, false
	workspace.Gravity = 196.2
	for _, h in pairs(hls) do if h then h:Destroy() end end
	if flyBV then flyBV:Destroy() end; if flyBG then flyBG:Destroy() end; if spinBAV then spinBAV:Destroy() end
	gui:Destroy()
end)
