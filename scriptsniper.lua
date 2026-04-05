-- ⚠️ IMPORTANT: Put this code at the VERY TOP of your Main Script (before obfuscating) ⚠️

local ProtectionConfig = {
    -- 🔴 CRITICAL: This MUST exactly match the 'Secret' value in your Key System's Config!
    -- If your Key System has: Secret = "Test"
    -- Then this must also be: SecretKey = "Test"
    SecretKey = "2803",
    
    -- The name of your Hub (shown in the kick message if they try to bypass)
    HubName = ""
}

-- Anti-Bypass Logic: Checks if the Key System successfully set the global variable
if not _G[ProtectionConfig.SecretKey] then
    local player = game:GetService("Players").LocalPlayer
    if player then
        player:Kick("\n🛡️ Unauthorized Execution 🛡️\n\nPlease use the official Key System to run " .. ProtectionConfig.HubName)
    end
    return -- Stops the rest of the script from loading!
end

-------------------------------------------------------------------------------
-- 👇 YOUR MAIN SCRIPT CODE STARTS HERE 👇
-------------------------------------------------------------------------------
--// Phathub-Fps sniperscript - Ultimate Edition (NUKE UPDATE)
--// Start Minimized, Teammates (Yellow), 1v1 Mode, Head/Body Switch, NUKE, AUTOSHOOT

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService") -- Dùng cho hiệu ứng mượt mà

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- =========================================================
-- [ HỆ THỐNG STARTUP: LOADING & FETCHING + HELP HUD ]
-- =========================================================
local introGui = Instance.new("ScreenGui")
introGui.Name = "Phathub_IntroUI"
pcall(function() introGui.Parent = CoreGui end)
if not introGui.Parent then introGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

-- 1. TẠO BẢNG LOADING & FETCHING
local loadFrame = Instance.new("Frame", introGui)
loadFrame.Size = UDim2.new(0, 300, 0, 100)
loadFrame.Position = UDim2.new(0.5, -150, 0.5, -50)
loadFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
loadFrame.BorderSizePixel = 0
Instance.new("UICorner", loadFrame).CornerRadius = UDim.new(0, 8)
local strokeLoad = Instance.new("UIStroke", loadFrame)
strokeLoad.Color = Color3.fromRGB(70, 130, 255)
strokeLoad.Thickness = 2

local titleLoad = Instance.new("TextLabel", loadFrame)
titleLoad.Size = UDim2.new(1, 0, 0, 30)
titleLoad.Position = UDim2.new(0, 0, 0, 10)
titleLoad.BackgroundTransparency = 1
titleLoad.Text = "PHATHUB ULTIMATE"
titleLoad.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLoad.Font = Enum.Font.GothamBold
titleLoad.TextSize = 16

local statusText = Instance.new("TextLabel", loadFrame)
statusText.Size = UDim2.new(1, 0, 0, 20)
statusText.Position = UDim2.new(0, 0, 0, 40)
statusText.BackgroundTransparency = 1
statusText.Text = "Fetching data..."
statusText.TextColor3 = Color3.fromRGB(180, 180, 180)
statusText.Font = Enum.Font.Gotham
statusText.TextSize = 12

local barBg = Instance.new("Frame", loadFrame)
barBg.Size = UDim2.new(0, 260, 0, 8)
barBg.Position = UDim2.new(0, 20, 0, 70)
barBg.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
Instance.new("UICorner", barBg).CornerRadius = UDim.new(1, 0)

local barFill = Instance.new("Frame", barBg)
barFill.Size = UDim2.new(0, 0, 1, 0)
barFill.BackgroundColor3 = Color3.fromRGB(70, 130, 255)
Instance.new("UICorner", barFill).CornerRadius = UDim.new(1, 0)

-- 2. TẠO BẢNG HUD HƯỚNG DẪN (Tạm ẩn lúc Loading)
local helpFrame = Instance.new("Frame", introGui)
helpFrame.Size = UDim2.new(0, 500, 0, 260) -- Tăng size một chút để chữ tiếng Anh hiển thị đẹp hơn
helpFrame.Position = UDim2.new(0.5, -250, 0.5, -130)
helpFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
helpFrame.BorderSizePixel = 2
helpFrame.BorderColor3 = Color3.fromRGB(0, 255, 255)
helpFrame.Active = true
helpFrame.Draggable = true
helpFrame.Visible = false

local helpTitle = Instance.new("TextLabel", helpFrame)
helpTitle.Size = UDim2.new(1, -30, 0, 30)
helpTitle.Text = " PhatHub Instructions"
helpTitle.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
helpTitle.TextColor3 = Color3.new(1, 1, 1)
helpTitle.Font = Enum.Font.GothamBold
helpTitle.TextSize = 14
helpTitle.TextXAlignment = Enum.TextXAlignment.Left

local helpClose = Instance.new("TextButton", helpFrame)
helpClose.Size = UDim2.new(0, 30, 0, 30)
helpClose.Position = UDim2.new(1, -30, 0, 0)
helpClose.Text = "X"
helpClose.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
helpClose.TextColor3 = Color3.new(1, 1, 1)
helpClose.Font = Enum.Font.GothamBold
helpClose.TextSize = 14

local helpText = Instance.new("TextLabel", helpFrame)
helpText.Size = UDim2.new(1, -20, 1, -40)
helpText.Position = UDim2.new(0, 10, 0, 35)
helpText.BackgroundTransparency = 1
helpText.TextColor3 = Color3.new(1, 1, 1)
helpText.TextWrapped = true
helpText.Font = Enum.Font.Gotham
helpText.TextSize = 13
helpText.TextXAlignment = Enum.TextXAlignment.Left
helpText.TextYAlignment = Enum.TextYAlignment.Top

-- Dịch sang tiếng Anh
helpText.Text = "Welcome to Phathub script, here are some features:\n\n- AIMING: Note that you must HOLD RIGHT CLICK TO AIM for a perfect lock.\n- NUKE MODE: 360-degree mode, auto-detects and locks targets infinitely.\n- AUTO SHOOT: Automatically shoots (Auto Click) as soon as the crosshair locks.\n- 1V1 TARGET: Select exactly 1 target for a solo fight, ignoring all others.\n- TEAMMATES: Mark teammates (Yellow ESP) to ignore them from Aim/ESP.\n\n(This guide will auto-close in 60 seconds)"

-- Logic nút X đóng HUD sớm
helpClose.MouseButton1Click:Connect(function() helpFrame:Destroy() end)
-- Tự động đóng sau 60 giây
task.delay(60, function() if helpFrame then helpFrame:Destroy() end end)

-- 3. CHẠY ANIMATION LOADING & FETCHING
repeat task.wait() until game:IsLoaded()
task.wait(1) -- Chờ Roblox load xong

TweenService:Create(barFill, TweenInfo.new(2.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {Size = UDim2.new(1, 0, 1, 0)}):Play()
task.wait(0.5)
statusText.Text = "Fetching API data..."
task.wait(0.6)
statusText.Text = "Loading Nuke Module..."
task.wait(0.7)
statusText.Text = "Bypassing Anticheat..."
task.wait(0.7)
statusText.Text = "Done!"
statusText.TextColor3 = Color3.fromRGB(0, 255, 120)
task.wait(0.5)
if loadFrame then loadFrame:Destroy() end
if helpFrame then helpFrame.Visible = true end
-- =========================================================

local CFG = {
	AimEnabled = true,
	ShowFOV = true,
	BoxEnabled = true,
	TracerEnabled = true,
	TeamCheck = false,
	WallCheck = false,
	AimPart = "Head", -- Mặc định là ngắm Đầu
	FOV = 100,
	Smooth = 1,
	
	-- TÍNH NĂNG MỚI THÊM: NUKE & AUTO SHOOT
	NukeMode = false,
	AutoShoot = false,
	
	Teammates = {},
	Target1v1 = nil 
}

local state = {
	Minimized = true, -- Bắt đầu ở chế độ thu gọn
	HoldingAim = false,
	LockedTarget = nil,
	Connections = {}
}

--// HỆ THỐNG DRAWING
local espPool = {}

local function getESP(player)
	if not espPool[player.Name] then
		local b = Drawing.new("Square")
		b.Visible = false; b.Filled = false;
		b.Thickness = 1.5
		
		local t = Drawing.new("Line")
		t.Visible = false; t.Thickness = 1.5
		
		espPool[player.Name] = {Box = b, Tracer = t}
	end
	return espPool[player.Name]
end

local fovCircle = Drawing.new("Circle")
fovCircle.Visible = true;
fovCircle.Filled = false; fovCircle.Thickness = 1.5; fovCircle.NumSides = 90; fovCircle.Color = Color3.fromRGB(255, 255, 255)

local function getCenter()
	return Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
end

--// XÁC ĐỊNH TRẠNG THÁI NGƯỜI CHƠI
local function getPlayerStatus(player)
	if player == LocalPlayer then return "None" end
	if CFG.Teammates[player.Name] then return "Excluded" end
	if CFG.TeamCheck and player.Team == LocalPlayer.Team then return "Excluded" end
	if CFG.Target1v1 ~= nil and CFG.Target1v1 ~= "" then
		if player.Name ~= CFG.Target1v1 then return "Excluded" end
	end
	return "Valid"
end

local function isValidTarget(char)
	if not char or char == LocalPlayer.Character then return false end
	local hum = char:FindFirstChildOfClass("Humanoid")
	local head = char:FindFirstChild("Head")
	if not hum or hum.Health <= 0 or hum:GetState() == Enum.HumanoidStateType.Dead then return false end
	if not head then return false end
	return true
end

local function hasLineOfSight(targetPart)
	if not CFG.WallCheck then return true end 
	local origin = Camera.CFrame.Position
	local direction = targetPart.Position - origin
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Blacklist
	local ignoreList = {targetPart.Parent}
	if LocalPlayer.Character then table.insert(ignoreList, LocalPlayer.Character) end
	params.FilterDescendantsInstances = ignoreList
	local result = workspace:Raycast(origin, direction, params)
	return result == nil
end

table.insert(state.Connections, Players.PlayerRemoving:Connect(function(player)
	if espPool[player.Name] then
		pcall(function() espPool[player.Name].Box:Remove() end)
		pcall(function() espPool[player.Name].Tracer:Remove() end)
		espPool[player.Name] = nil
	end
	if state.LockedTarget and state.LockedTarget.Parent == player.Character then
		state.LockedTarget = nil
	end
	CFG.Teammates[player.Name] = nil
	if CFG.Target1v1 == player.Name then CFG.Target1v1 = nil end
end))

--// UI SETUP
local gui = Instance.new("ScreenGui")
gui.Name = "PhathubFPS_Script";
gui.ResetOnSpawn = false
pcall(function() gui.Parent = CoreGui end)
if not gui.Parent then gui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0, 460, 0, 40);
main.Position = UDim2.new(0.5, -230, 0.5, -210)
main.BackgroundColor3 = Color3.fromRGB(20, 20, 25); main.Active = true; main.Draggable = true
main.ClipsDescendants = true;
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)
local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(70, 130, 255);
stroke.Thickness = 2

-- Title Bar
local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1, -80, 0, 40);
title.Position = UDim2.new(0, 15, 0, 0)
title.BackgroundTransparency = 1; title.Text = "Phathub-Fps sniperscript (RShift = Hide)"
title.TextColor3 = Color3.fromRGB(255, 255, 255);
title.Font = Enum.Font.GothamBold; title.TextSize = 14; title.TextXAlignment = Enum.TextXAlignment.Left

local closeBtn = Instance.new("TextButton", main)
closeBtn.Size = UDim2.new(0, 28, 0, 28);
closeBtn.Position = UDim2.new(1, -35, 0, 6)
closeBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50); closeBtn.Text = "X"; closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.GothamBold;
closeBtn.TextSize = 14; Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)

local miniBtn = Instance.new("TextButton", main)
miniBtn.Size = UDim2.new(0, 28, 0, 28);
miniBtn.Position = UDim2.new(1, -70, 0, 6)
miniBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 80)
miniBtn.Text = "+"; miniBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
miniBtn.Font = Enum.Font.GothamBold;
miniBtn.TextSize = 16; Instance.new("UICorner", miniBtn).CornerRadius = UDim.new(0, 6)

-- Tabs System
local tabBar = Instance.new("Frame", main)
tabBar.Size = UDim2.new(1, -20, 0, 35);
tabBar.Position = UDim2.new(0, 10, 0, 45); tabBar.BackgroundTransparency = 1

local function createTabBtn(name, x)
	local b = Instance.new("TextButton", tabBar)
	b.Size = UDim2.new(0.25, -5, 1, 0);
	b.Position = UDim2.new(x, 0, 0, 0)
	b.BackgroundColor3 = Color3.fromRGB(35, 35, 45); b.Text = name; b.TextColor3 = Color3.fromRGB(255, 255, 255)
	b.Font = Enum.Font.GothamBold;
	b.TextSize = 11; Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
	return b
end

local btnMain = createTabBtn("MAIN", 0)
local btnTeam = createTabBtn("TEAM", 0.25)
local btn1v1 = createTabBtn("1V1", 0.5)
local btnGui = createTabBtn("GUI", 0.75)

-- Pages
local pageContainer = Instance.new("Frame", main)
pageContainer.Size = UDim2.new(1, -20, 1, -90);
pageContainer.Position = UDim2.new(0, 10, 0, 85); pageContainer.BackgroundTransparency = 1

local function createPage(name)
	local p = Instance.new("ScrollingFrame", pageContainer)
	p.Name = name
	p.Size = UDim2.new(1, 0, 1, 0);
	p.BackgroundTransparency = 1; p.Visible = false
	p.ScrollBarThickness = 4; p.AutomaticCanvasSize = Enum.AutomaticSize.Y
	local l = Instance.new("UIListLayout", p);
	l.Padding = UDim.new(0, 8)
	return p
end

local pMain = createPage("Main"); pMain.Visible = true
local pTeam = createPage("Team")
local p1v1 = createPage("1v1")
local pGui = createPage("Gui")

btnMain.MouseButton1Click:Connect(function() pMain.Visible = true; pTeam.Visible = false; p1v1.Visible = false; pGui.Visible = false end)
btnTeam.MouseButton1Click:Connect(function() pMain.Visible = false; pTeam.Visible = true; p1v1.Visible = false; pGui.Visible = false end)
btn1v1.MouseButton1Click:Connect(function() pMain.Visible = false; pTeam.Visible = false; p1v1.Visible = true; pGui.Visible = false end)
btnGui.MouseButton1Click:Connect(function() pMain.Visible = false; pTeam.Visible = false; p1v1.Visible = false; pGui.Visible = true end)

--// RENDER MAIN PAGE CONTROLS
local function createToggle(name, configKey)
	local btn = Instance.new("TextButton", pMain)
	btn.Size = UDim2.new(1, -10, 0, 35);
	btn.BackgroundColor3 = CFG[configKey] and Color3.fromRGB(50, 160, 50) or Color3.fromRGB(45, 45, 55)
	btn.Text = name .. ": " .. (CFG[configKey] and "ON" or "OFF");
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.Font = Enum.Font.GothamSemibold; btn.TextSize = 14;
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
	btn.MouseButton1Click:Connect(function()
		CFG[configKey] = not CFG[configKey]
		btn.BackgroundColor3 = CFG[configKey] and Color3.fromRGB(50, 160, 50) or Color3.fromRGB(45, 45, 55)
		btn.Text = name .. ": " .. (CFG[configKey] and "ON" or "OFF")
	end)
end

local function createInput(name, configKey)
	local frame = Instance.new("Frame", pMain)
	frame.Size = UDim2.new(1, -10, 0, 35);
	frame.BackgroundColor3 = Color3.fromRGB(35, 35, 45); Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)
	
	local lbl = Instance.new("TextLabel", frame)
	lbl.Size = UDim2.new(0.5, 0, 1, 0);
	lbl.Position = UDim2.new(0, 10, 0, 0); lbl.BackgroundTransparency = 1
	lbl.Text = name; lbl.TextColor3 = Color3.fromRGB(220, 220, 220); lbl.Font = Enum.Font.GothamSemibold;
	lbl.TextSize = 14; lbl.TextXAlignment = Enum.TextXAlignment.Left
	
	local box = Instance.new("TextBox", frame)
	box.Size = UDim2.new(0.4, 0, 0.8, 0);
	box.Position = UDim2.new(0.55, 0, 0.1, 0); box.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
	box.TextColor3 = Color3.fromRGB(255, 255, 255); box.Font = Enum.Font.GothamBold;
	box.TextSize = 14; box.Text = tostring(CFG[configKey])
	Instance.new("UICorner", box).CornerRadius = UDim.new(0, 4)
	box.FocusLost:Connect(function()
		local val = tonumber(box.Text)
		if val then CFG[configKey] = val else box.Text = tostring(CFG[configKey]) end
	end)
end

-- NÚT CHUYỂN VỊ TRÍ NGẮM (HEAD / BODY)
local aimPartBtn = Instance.new("TextButton", pMain)
aimPartBtn.Size = UDim2.new(1, -10, 0, 35)
aimPartBtn.BackgroundColor3 = Color3.fromRGB(70, 100, 200)
aimPartBtn.Text = "Aim Part: " .. (CFG.AimPart == "Head" and "HEAD" or "BODY")
aimPartBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
aimPartBtn.Font = Enum.Font.GothamBold
aimPartBtn.TextSize = 14
Instance.new("UICorner", aimPartBtn).CornerRadius = UDim.new(0, 6)
aimPartBtn.MouseButton1Click:Connect(function()
	if CFG.AimPart == "Head" then
		CFG.AimPart = "HumanoidRootPart" -- Nhắm vào thân
		aimPartBtn.Text = "Aim Part: BODY"
	else
		CFG.AimPart = "Head" -- Nhắm vào đầu
		aimPartBtn.Text = "Aim Part: HEAD"
	end
end)

createToggle("Aimbot Master", "AimEnabled")
-- THÊM NÚT NUKE & AUTO SHOOT
createToggle("NUKE MODE (360 Lock)", "NukeMode")
createToggle("AUTO SHOOT (Auto Click)", "AutoShoot")
createToggle("Wallbang (No Raycast)", "WallCheck") 
createToggle("Show FOV Circle", "ShowFOV")
createToggle("ESP Boxes", "BoxEnabled")
createToggle("ESP Tracers", "TracerEnabled")
createInput("FOV Radius", "FOV")
createInput("Smooth (0 for Snap)", "Smooth")

--// TEAM & 1v1 PAGES SETUP
local function createInfoLabel(parent, text)
	local l = Instance.new("TextLabel", parent)
	l.Size = UDim2.new(1, -10, 0, 40);
	l.BackgroundTransparency = 1; l.TextWrapped = true
	l.Text = text; l.TextColor3 = Color3.fromRGB(200, 200, 200); l.Font = Enum.Font.Gotham
	l.TextSize = 12;
	l.TextYAlignment = Enum.TextYAlignment.Top
end

local function createReloadBtn(parent)
	local b = Instance.new("TextButton", parent)
	b.Size = UDim2.new(1, -10, 0, 30);
	b.BackgroundColor3 = Color3.fromRGB(220, 140, 30)
	b.Text = "RELOAD PLAYER LIST [Key O]"; b.TextColor3 = Color3.fromRGB(255,255,255)
	b.Font = Enum.Font.GothamBold; b.TextSize = 12;
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
	return b
end

createInfoLabel(pTeam, "Tick your team and remove here form aimbot and esp (Turned Yellow & Ignored)")
local reloadTeamBtn = createReloadBtn(pTeam)
local teamListFrame = Instance.new("Frame", pTeam);
teamListFrame.Size = UDim2.new(1, 0, 0, 0); teamListFrame.BackgroundTransparency = 1; teamListFrame.AutomaticSize = Enum.AutomaticSize.Y
local layout1 = Instance.new("UIListLayout", teamListFrame);
layout1.Padding = UDim.new(0, 5)

createInfoLabel(p1v1, "Select ONLY ONE target for 1v1. Unselected players will be Yellow & Ignored.")
local reload1v1Btn = createReloadBtn(p1v1)
local oneVOneListFrame = Instance.new("Frame", p1v1);
oneVOneListFrame.Size = UDim2.new(1, 0, 0, 0); oneVOneListFrame.BackgroundTransparency = 1; oneVOneListFrame.AutomaticSize = Enum.AutomaticSize.Y
local layout2 = Instance.new("UIListLayout", oneVOneListFrame);
layout2.Padding = UDim.new(0, 5)

local function reloadLists()
	for _, child in ipairs(teamListFrame:GetChildren()) do if child:IsA("TextButton") then child:Destroy() end end
	for _, child in ipairs(oneVOneListFrame:GetChildren()) do if child:IsA("TextButton") then child:Destroy() end end
	
	for _, p in ipairs(Players:GetPlayers()) do
		if p == LocalPlayer then continue end
		
		-- Tab Teammate
		local tBtn = Instance.new("TextButton", teamListFrame)
		tBtn.Size = UDim2.new(1, -10, 0, 30);
		tBtn.Text = p.DisplayName .. " (@" .. p.Name .. ")"
		tBtn.BackgroundColor3 = CFG.Teammates[p.Name] and Color3.fromRGB(220, 200, 50) or Color3.fromRGB(35, 35, 45)
		tBtn.TextColor3 = CFG.Teammates[p.Name] and Color3.fromRGB(20, 20, 20) or Color3.fromRGB(255, 255, 255)
		tBtn.Font = Enum.Font.GothamSemibold;
		tBtn.TextSize = 12; Instance.new("UICorner", tBtn).CornerRadius = UDim.new(0, 4)
		
		tBtn.MouseButton1Click:Connect(function()
			CFG.Teammates[p.Name] = not CFG.Teammates[p.Name]
			reloadLists()
		end)
		
		-- Tab 1v1
		local oBtn = Instance.new("TextButton", oneVOneListFrame)
		oBtn.Size = UDim2.new(1, -10, 0, 30);
		oBtn.Text = p.DisplayName .. " (@" .. p.Name .. ")"
		local isTarget = (CFG.Target1v1 == p.Name)
		oBtn.BackgroundColor3 = isTarget and Color3.fromRGB(255, 60, 60) or Color3.fromRGB(35, 35, 45)
		oBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
		oBtn.Font = Enum.Font.GothamSemibold;
		oBtn.TextSize = 12; Instance.new("UICorner", oBtn).CornerRadius = UDim.new(0, 4)
		
		oBtn.MouseButton1Click:Connect(function()
			if CFG.Target1v1 == p.Name then
				CFG.Target1v1 = nil
			else
				CFG.Target1v1 = p.Name
			end
			reloadLists()
		end)
	end
end

reloadTeamBtn.MouseButton1Click:Connect(reloadLists)
reload1v1Btn.MouseButton1Click:Connect(reloadLists)

--// GUI PAGE SETUP
createInfoLabel(pGui, "Customize your GUI aesthetics to make it look nicer!")

local themes = {
	{Name = "Blue (Default)", Color = Color3.fromRGB(70, 130, 255)},
	{Name = "Ruby Red", Color = Color3.fromRGB(240, 50, 70)},
	{Name = "Emerald Green", Color = Color3.fromRGB(20, 220, 120)},
	{Name = "Amethyst Purple", Color = Color3.fromRGB(160, 50, 240)},
	{Name = "Golden Yellow", Color = Color3.fromRGB(240, 180, 40)},
	{Name = "Cyberpunk Pink", Color = Color3.fromRGB(255, 20, 147)}
}
local curThemeIdx = 1

local themeBtn = Instance.new("TextButton", pGui)
themeBtn.Size = UDim2.new(1, -10, 0, 35)
themeBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
themeBtn.Text = "THEME: BLUE (DEFAULT)"
themeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
themeBtn.Font = Enum.Font.GothamBold
themeBtn.TextSize = 14
Instance.new("UICorner", themeBtn).CornerRadius = UDim.new(0, 6)

themeBtn.MouseButton1Click:Connect(function()
	curThemeIdx = curThemeIdx + 1
	if curThemeIdx > #themes then curThemeIdx = 1 end
	
	local newTheme = themes[curThemeIdx]
	themeBtn.Text = "THEME: " .. string.upper(newTheme.Name)
	
	stroke.Color = newTheme.Color
	if strokeLoad then strokeLoad.Color = newTheme.Color end
	if barFill then barFill.BackgroundColor3 = newTheme.Color end
end)

local blurEffect = Instance.new("BlurEffect")
blurEffect.Name = "PhathubBlur"
blurEffect.Size = 0
pcall(function() blurEffect.Parent = game:GetService("Lighting") end)

local bgBtn = Instance.new("TextButton", pGui)
bgBtn.Size = UDim2.new(1, -10, 0, 35)
bgBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
bgBtn.Text = "BACKGROUND BLUR: OFF"
bgBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
bgBtn.Font = Enum.Font.GothamBold
bgBtn.TextSize = 14
Instance.new("UICorner", bgBtn).CornerRadius = UDim.new(0, 6)

local hasBlur = false
bgBtn.MouseButton1Click:Connect(function()
	hasBlur = not hasBlur
	blurEffect.Size = hasBlur and 15 or 0
	bgBtn.Text = hasBlur and "BACKGROUND BLUR: ON" or "BACKGROUND BLUR: OFF"
end)


--// MINIMIZE VÀ CLEANUP
miniBtn.MouseButton1Click:Connect(function()
	state.Minimized = not state.Minimized
	if state.Minimized then
		miniBtn.Text = "+"
		main.Size = UDim2.new(0, 460, 0, 40) 
	else
		miniBtn.Text = "-"
		main.Size = UDim2.new(0, 460, 0, 450) -- Tăng một chút size để hiện đủ Nút
	end
end)

local function killScript()
	RunService:UnbindFromRenderStep("Phathub_AimAssist")
	for _, conn in ipairs(state.Connections) do if conn.Connected then conn:Disconnect() end end
	table.clear(state.Connections)
	pcall(function() fovCircle:Remove() end)
	for _, esp in pairs(espPool) do pcall(function() esp.Box:Remove();
	esp.Tracer:Remove() end) end
	table.clear(espPool)
	pcall(function() game:GetService("Lighting"):FindFirstChild("PhathubBlur"):Destroy() end)
	if gui then gui:Destroy() end
end
closeBtn.MouseButton1Click:Connect(killScript)

--// LOGIC CHUỘT VÀ BÀN PHÍM
table.insert(state.Connections, UserInputService.InputBegan:Connect(function(input, gpe)
	if input.UserInputType == Enum.UserInputType.MouseButton2 then state.HoldingAim = true end
	if input.KeyCode == Enum.KeyCode.RightShift then main.Visible = not main.Visible end
	if not gpe and input.KeyCode == Enum.KeyCode.O then reloadLists() end
end))

table.insert(state.Connections, UserInputService.InputEnded:Connect(function(input, gpe)
	if input.UserInputType == Enum.UserInputType.MouseButton2 then
		state.HoldingAim = false
		state.LockedTarget = nil
		fovCircle.Color = Color3.fromRGB(255, 255, 255)
	end
end))

--// NÂNG CẤP LOGIC TÌM MỤC TIÊU CÓ KÈM NUKE (360 ĐỘ)
local function getClosestTarget()
	local bestPart = nil
	local bestDist = CFG.NukeMode and math.huge or CFG.FOV -- Nếu là NukeMode thì khoảng cách là vô tận
	local center = getCenter()
	local camPos = Camera.CFrame.Position

	for _, player in ipairs(Players:GetPlayers()) do
		if getPlayerStatus(player) == "Valid" and player.Character and isValidTarget(player.Character) then
			local targetPart = player.Character:FindFirstChild(CFG.AimPart) or player.Character:FindFirstChild("LowerTorso") or player.Character:FindFirstChild("Head")
			
			if targetPart and hasLineOfSight(targetPart) then
				if CFG.NukeMode then
					-- BẮT 360 ĐỘ DỰA VÀO KHOẢNG CÁCH TRONG GAME (3D)
					local dist3D = (targetPart.Position - camPos).Magnitude
					if dist3D < bestDist then
						bestDist = dist3D
						bestPart = targetPart
					end
				else
					-- BẮT THEO BÁN KÍNH MÀN HÌNH (2D) NHƯ BÌNH THƯỜNG
					local screenPos, visible = Camera:WorldToViewportPoint(targetPart.Position)
					if visible then
						local dist2D = (Vector2.new(screenPos.X, screenPos.Y) - center).Magnitude
						if dist2D < bestDist then
							bestDist = dist2D
							bestPart = targetPart
						end
					end
				end
			end
		end
	end
	return bestPart
end

--// VÒNG LẶP RENDER CHÍNH THÊM TỰ ĐỘNG BẮN
RunService:BindToRenderStep("Phathub_AimAssist", 201, function(dt)
	local center = getCenter()
	
	fovCircle.Position = center
	fovCircle.Radius = CFG.FOV
	fovCircle.Visible = CFG.ShowFOV
	
	-- Đổi màu FOV nếu đang bật NukeMode để dễ nhận biết
	if CFG.NukeMode then
		fovCircle.Color = Color3.fromRGB(200, 0, 200) -- Màu Tím
	else
		fovCircle.Color = Color3.fromRGB(255, 255, 255)
	end
	
	-- XỬ LÝ AIMBOT & AUTOSHOOT
	if state.HoldingAim and CFG.AimEnabled then
		if not state.LockedTarget or not state.LockedTarget.Parent or not isValidTarget(state.LockedTarget.Parent) then
			state.LockedTarget = getClosestTarget()
		end

		if state.LockedTarget then
			fovCircle.Color = Color3.fromRGB(0, 255, 120) 
			local aimPos = state.LockedTarget.Position
			local camPos = Camera.CFrame.Position
			local targetCFrame = CFrame.lookAt(camPos, aimPos)
			
			if CFG.Smooth == 0 then
				Camera.CFrame = targetCFrame 
			else
				local alpha = math.clamp(dt * (20 - CFG.Smooth), 0, 1)
				Camera.CFrame = Camera.CFrame:Lerp(targetCFrame, alpha)
			end

			-- AUTOSHOOT: NẾU BẬT THÌ TỰ ĐỘNG CLICK CHUỘT TRÁI
			if CFG.AutoShoot then
				pcall(function() mouse1click() end)
			end
		end
	end

	-- XỬ LÝ ESP ĐỎ/XANH/VÀNG (Không thay đổi)
	local bottomCenter = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y)
	
	for _, player in ipairs(Players:GetPlayers()) do
		if player == LocalPlayer then continue end
		
		local esp = getESP(player)
		local char = player.Character
		local status = getPlayerStatus(player)

		if char and isValidTarget(char) then
			local root = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("LowerTorso")
			local head = char:FindFirstChild("Head")

			if root and head then
				local rootPos, rootVisible = Camera:WorldToViewportPoint(root.Position)
				local headPos, headVisible = Camera:WorldToViewportPoint(head.Position + Vector3.new(0, 0.5, 0))
				local legPos, legVisible = Camera:WorldToViewportPoint(root.Position - Vector3.new(0, 3, 0))

				if rootVisible or headVisible then
					local height = math.abs(headPos.Y - legPos.Y)
					local width = height * 0.5
					
					local espColor
					if status == "Excluded" then
						espColor = Color3.fromRGB(255, 200, 0) -- VÀNG
					elseif state.LockedTarget and state.LockedTarget.Parent == char then
						espColor = Color3.fromRGB(0, 255, 120) -- XANH
					else
						espColor = Color3.fromRGB(255, 60, 60) -- ĐỎ
					end

					if CFG.BoxEnabled then
						esp.Box.Size = Vector2.new(width, height)
						esp.Box.Position = Vector2.new(rootPos.X - width/2, headPos.Y)
						esp.Box.Color = espColor
						esp.Box.Visible = true
					else
						esp.Box.Visible = false
					end

					if CFG.TracerEnabled then
						esp.Tracer.From = bottomCenter
						esp.Tracer.To = Vector2.new(rootPos.X, legPos.Y)
						esp.Tracer.Color = espColor
						esp.Tracer.Visible = true
					else
						esp.Tracer.Visible = false
					end
				else
					esp.Box.Visible = false;
					esp.Tracer.Visible = false
				end
			end
		else
			esp.Box.Visible = false; esp.Tracer.Visible = false
		end
	end
end)

reloadLists()
print(ProtectionConfig.HubName .. " Loaded Successfully!")
