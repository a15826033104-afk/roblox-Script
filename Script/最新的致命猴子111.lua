local UI_URL = "https://raw.githubusercontent.com/a15826033104-afk/roblox-Script/main/UI.lua"

local OrionLib
do
	local _ok, _lib = pcall(function()
		local _fn = loadstring(game:HttpGet(UI_URL))
		if type(_fn) ~= "function" then error("loadstring 失败", 0) end
		return _fn()
	end)
	if _ok and type(_lib) == "table" then
		OrionLib = _lib
	end
end

if not OrionLib then
	error("[ER SCRIPT] UI 加载失败", 0)
end

local LPlr = game:GetService("Players").LocalPlayer

local function cleanupOldESP()
	for _, obj in pairs(workspace:GetDescendants()) do
		if obj:IsA("Model") then
			local toRemove = {}
			for _, child in pairs(obj:GetChildren()) do
				if
					child.Name == "BaloksxinESP"
					or child.Name == "Baloksxin_Text_ESP"
					or child.Name == "BKUCreator_Highlight_ESP"
					or child.Name == "BKUCreator_Text_ESP"
					or child.Name == "BKU_PlayerName_ESP"
					or child.Name == "Liquid_Highlight_ESP"
					or child.Name == "Liquid_Text_ESP"
				then
					table.insert(toRemove, child)
				end
			end
			for _, child in ipairs(toRemove) do
				child:Destroy()
			end
		end
	end
end

local Players = game:GetService("Players")
local RS, UIS, Light = game:GetService("RunService"), game:GetService("UserInputService"), game:GetService("Lighting")
local Cam = workspace.CurrentCamera
local initSpeed = 16
local bodyConnection = nil

if LPlr.Character and LPlr.Character:FindFirstChild("Humanoid") then
	initSpeed = LPlr.Character.Humanoid.WalkSpeed
end

local Config = {
	Speed = initSpeed,
	FOV = Cam.FieldOfView,
	SpeedEn = false,
	FOVEn = false,
	InfJump = false,
	Noclip = false,
	FreezeSelf = false,
	AnchorOnly = false,
	NightVis = false,
	InfStamina = false,
	ThirdPerson = false,
	AutoGold = false,
	ScrapESP = false,
	MonkeyESP = false,
	RecyclerESP = false,
	PlayerESP = false,
	ShowNames = false,
	ShowTracers = false,
	PlayerHighlight = false,
	RainbowESP = false,
	ShowDistance = false,
	TracerFromTop = false,
	CandyRainbow = false,
	CandyShowDistance = false,
	MonsterRainbow = false,
	MonsterShowDistance = false,
	ScrapRainbow = false,
	ScrapShowDistance = false,
	RecyclerRainbow = false,
	RecyclerShowDistance = false,
	LiquidRainbow = false,
	LiquidShowDistance = false,
	ExpandCollision = false,
	DisableGusBlind = false,
	DisableDusAura = false,
	DisableKusBlur = false,
	DisableJohnBlur = false,
	DisableBloodmanRed = false,
	ShowCollisionBox = false,
	CollisionSize = 8,
	AutoAimBloodMan = false,
	InstantInteract = false,
	HideBodies = false,
	DisableJumpscareAnim = false,
	DeathEffectEn = false,
	DisableWalkTo = false,
	LiquidESP = false,
	CandyESP = false,
}

local function updateDamageScriptState()
	local playerScripts = LPlr:FindFirstChild("PlayerScripts")
	if not playerScripts then
		return
	end
	for _, child in pairs(playerScripts:GetChildren()) do
		if child.Name == "Damage" and child:IsA("LocalScript") then
			child.Enabled = not Config.DisableWalkTo
		end
	end
end

local origNamecall
local inNamecall = false
local controlledHumanoids = {}

local function isPlayerCharacter(model)
	if not model then
		return false
	end
	for _, p in ipairs(Players:GetPlayers()) do
		if p.Character == model then
			return true
		end
	end
	return false
end

local function updateControlledHumanoids()
	table.clear(controlledHumanoids)
	local charHum = LPlr.Character and LPlr.Character:FindFirstChildOfClass("Humanoid")
	if charHum then
		controlledHumanoids[charHum] = true
	end
	local cam = workspace.CurrentCamera
	local subject = cam and cam.CameraSubject
	if subject then
		local hum
		if subject.ClassName == "Humanoid" then
			hum = subject
		else
			local model = subject:IsA("Model") and subject or subject:FindFirstAncestorWhichIsA("Model")
			hum = model and model:FindFirstChildOfClass("Humanoid")
		end
		if hum and not isPlayerCharacter(hum.Parent) then
			controlledHumanoids[hum] = true
		end
	end
end

local function isControlledHumanoid(h)
	return h and controlledHumanoids[h] == true
end

origNamecall = hookmetamethod(game, "__namecall", function(...)
	if not Config.DisableWalkTo or inNamecall then
		return origNamecall(...)
	end
	inNamecall = true
	local method = getnamecallmethod()
	local self = (...)
	inNamecall = false
	if method == "MoveTo" and isControlledHumanoid(self) then
		return
	end
	return origNamecall(...)
end)

local walkToHooked = {}
local walkToResetting = {}
local function hookWalkTo(humanoid)
	if walkToHooked[humanoid] then
		return
	end
	walkToHooked[humanoid] = true
	walkToResetting[humanoid] = false
	humanoid:GetPropertyChangedSignal("WalkToPoint"):Connect(function()
		if not Config.DisableWalkTo or walkToResetting[humanoid] then
			return
		end
		if not isControlledHumanoid(humanoid) then
			return
		end
		walkToResetting[humanoid] = true
		local root = humanoid.RootPart or (humanoid.Parent and humanoid.Parent:FindFirstChild("HumanoidRootPart"))
		humanoid.WalkToPoint = root and root.Position or Vector3.new()
		humanoid.WalkToPart = nil
		walkToResetting[humanoid] = false
	end)
	humanoid:GetPropertyChangedSignal("WalkToPart"):Connect(function()
		if not Config.DisableWalkTo or walkToResetting[humanoid] then
			return
		end
		if not isControlledHumanoid(humanoid) then
			return
		end
		walkToResetting[humanoid] = true
		humanoid.WalkToPart = nil
		walkToResetting[humanoid] = false
	end)
end

task.spawn(function()
	while true do
		updateControlledHumanoids()
		for hum in pairs(controlledHumanoids) do
			hookWalkTo(hum)
		end
		task.wait(1)
	end
end)

local Window = OrionLib:MakeWindow({
	Name = "ER SCRIPT",
	SubTitle = "By ER_47",
})
OrionLib:MakeNotification({ Name = "ER SCRIPT", Content = "辛巴爸爸卢比呀", Duration = 3 })

local disabledJumpscareScripts = {}

local function toggleJumpscareAnim(disable)
	local playerScripts = LPlr:FindFirstChild("PlayerScripts")
	if not playerScripts then
		return
	end
	for _, v in pairs(playerScripts:GetDescendants()) do
		if v:IsA("LocalScript") then
			local nameLower = string.lower(v.Name)
			if string.find(nameLower, "play") and string.find(nameLower, "jumpscareanim") then
				if disable then
					if v.Disabled == false then
						v.Disabled = true
						disabledJumpscareScripts[v] = true
					end
				else
					if disabledJumpscareScripts[v] then
						v.Disabled = false
						disabledJumpscareScripts[v] = nil
					end
				end
			end
		end
	end
end

local activeBoneBloods = {}
task.spawn(function()
	while true do
		task.wait(0.05)
		for i = #activeBoneBloods, 1, -1 do
			local item = activeBoneBloods[i]
			if item.Part and item.Part.Parent and item.Target and item.Target.Parent then
				if item.IsBone then
					item.Part.CFrame = item.Target.WorldCFrame * item.Offset
				end
			else
				table.remove(activeBoneBloods, i)
			end
		end
	end
end)

local function setupPlayerDeathEffect(player)
	local function onCharacterAdded(character)
		local humanoid = character:WaitForChild("Humanoid", 5)
		local rootPart = character:WaitForChild("HumanoidRootPart", 5)
		if not humanoid or not rootPart then
			return
		end

		humanoid.Died:Connect(function()
			if not Config.DeathEffectEn then
				return
			end
			local deathPosition = rootPart.Position

			local explosion = Instance.new("Explosion")
			explosion.Position = deathPosition
			explosion.BlastRadius = 15
			explosion.BlastPressure = 0
			explosion.DestroyJointRadiusPercent = 0
			explosion.Parent = workspace

			task.delay(0.15, function()
				local raycastParams = RaycastParams.new()
				raycastParams.FilterType = Enum.RaycastFilterType.Exclude
				local filterList = { character }
				for _, desc in ipairs(character:GetDescendants()) do
					table.insert(filterList, desc)
				end

				local overlapParams = OverlapParams.new()
				overlapParams.FilterType = Enum.RaycastFilterType.Exclude
				overlapParams.FilterDescendantsInstances = filterList

				local nearbyParts = workspace:GetPartBoundsInRadius(deathPosition, 12, overlapParams)
				for _, part in ipairs(nearbyParts) do
					if part.Name == "HumanoidRootPart" or part.Name:lower() == "camera" then
						table.insert(filterList, part)
					end
				end

				raycastParams.FilterDescendantsInstances = filterList
				raycastParams.IgnoreWater = true
				local centerPos = deathPosition + Vector3.new(0, 1, 0)

				for i = 1, 30 do
					local baseAngle = (i / 30) * math.pi * 2
					local angle = baseAngle + (math.random() - 0.5) * 0.3
					local radius = math.random(5, 16)
					local direction = Vector3.new(math.cos(angle), 0, math.sin(angle))

					local startPos = centerPos + direction * 1.0
					local targetPos = centerPos
						+ Vector3.new(direction.X * radius, math.random(-3, 4), direction.Z * radius)

					local rayResult = workspace:Raycast(startPos, targetPos - startPos, raycastParams)
					if rayResult and rayResult.Instance then
						local hitPart = rayResult.Instance
						if
							hitPart:IsA("BasePart")
							and not hitPart:IsDescendantOf(character)
							and hitPart.Name:lower() ~= "camera"
							and hitPart ~= workspace.Terrain
						then
							local hitPos = rayResult.Position
							local hitNormal = rayResult.Normal

							local bloodMark = Instance.new("Part")
							bloodMark.Size = Vector3.new(math.random(6, 18) / 10, 0.04, math.random(6, 18) / 10)
							bloodMark.Color = Color3.fromRGB(120 + math.random(-20, 20), 0, 0)
							bloodMark.Material = Enum.Material.SmoothPlastic
							bloodMark.Anchored = false
							bloodMark.Massless = true
							bloodMark.CanCollide = false
							bloodMark.CastShadow = false

							local mesh = Instance.new("SpecialMesh")
							mesh.MeshType = Enum.MeshType.Sphere
							mesh.Scale = Vector3.new(1 + math.random(-3, 3) / 10, 0.15, 1 + math.random(-3, 3) / 10)
							mesh.Parent = bloodMark

							bloodMark.CFrame = CFrame.new(
								hitPos + hitNormal * 0.02,
								hitPos + hitNormal * 0.02 + hitNormal
							) * CFrame.Angles(math.pi / 2, math.random() * math.pi * 2, math.random() * 0.3)
							bloodMark.Parent = workspace

							local weld = Instance.new("WeldConstraint")
							weld.Part0 = bloodMark
							weld.Part1 = hitPart
							weld.Parent = bloodMark

							task.delay(45, function()
								if bloodMark and bloodMark.Parent then
									bloodMark:Destroy()
								end
							end)
						end
					end
				end
			end)
		end)
	end

	if player.Character then
		onCharacterAdded(player.Character)
	end
	player.CharacterAdded:Connect(onCharacterAdded)
end

local RotationConfig = { Enabled = false, Speed = 1, Direction = 1 }
local Orig = {
	FOV = Cam.FieldOfView,
	Bright = Light.Brightness,
	FogEnd = Light.FogEnd,
	FogStart = Light.FogStart,
	Ambient = Light.Ambient,
	Clock = Light.ClockTime,
	Speed = initSpeed,
}

local rotationConnection = nil
local originalNoclipCollisions = {}
local cachedAnimationSpeeds = {}

local espGui = Instance.new("ScreenGui")
espGui.Name = "BKU_PlayerESP_Gui"
espGui.ResetOnSpawn = false
espGui.IgnoreGuiInset = true

pcall(function()
	espGui.Parent = game:GetService("CoreGui")
end)
if not espGui.Parent then
	espGui.Parent = LPlr:WaitForChild("PlayerGui")
end

local ESPCache = {}
local MonkeyESPCache = {}
local ScrapESPCache = {}
local RecyclerESPCache = {}
local LiquidESPCache = {}
local CandyESPCache = {}
local noclipPartsCache = {}
local lastNightVis = false
local lastSpeedApplied = nil
local lastFOVApplied = nil
local autoGoldTarget = nil
local autoGoldScanAcc = 0

local function removePlayerESP(player)
	if ESPCache[player] then
		if ESPCache[player].Line then
			ESPCache[player].Line:Destroy()
		end
		if ESPCache[player].Billboard then
			ESPCache[player].Billboard:Destroy()
		end
		ESPCache[player] = nil
	end
end

local function findTargetPart(char)
	return char:FindFirstChild("UpperTorso")
		or char:FindFirstChild("LowerTorso")
		or char:FindFirstChild("Torso")
		or char:FindFirstChild("HumanoidRootPart")
		or char:FindFirstChild("Head")
		or char:FindFirstChildOfClass("BasePart")
end

local function setupPlayerESP(player)
	removePlayerESP(player)
	if player == LPlr then
		return
	end
	local char = player.Character
	if not char then
		return
	end
	local targetTorso = findTargetPart(char)
	if not targetTorso then
		return
	end

	local billboard = Instance.new("BillboardGui")
	billboard.Name = "BKU_PlayerName_ESP"
	billboard.Size = UDim2.new(0, 180, 0, 40)
	billboard.AlwaysOnTop = true
	billboard.Adornee = targetTorso
	billboard.Enabled = false

	local label = Instance.new("TextLabel")
	label.Name = "NameLabel"
	label.Size = UDim2.new(1, 0, 1, 0)
	label.BackgroundTransparency = 1
	label.Text = player.DisplayName
	label.TextColor3 = (player.Team and player.TeamColor.Color) or Color3.fromRGB(0, 255, 0)
	label.TextSize = 14
	label.Font = Enum.Font.SourceSansBold
	label.TextStrokeTransparency = 0
	label.Parent = billboard
	billboard.Parent = char

	local line = Instance.new("Frame")
	line.Name = "Tracer_" .. player.Name
	line.AnchorPoint = Vector2.new(0.5, 0.5)
	line.BorderSizePixel = 0
	line.Visible = false
	line.Parent = espGui

	ESPCache[player] = { Billboard = billboard, Label = label, Line = line }
end

local function setupPlayerESPWithRetry(player, maxAttempts)
	maxAttempts = maxAttempts or 5
	task.spawn(function()
		for i = 1, maxAttempts do
			if not player or not player.Parent then
				return
			end
			setupPlayerESP(player)
			if ESPCache[player] then
				return
			end
			task.wait(0.5 + i * 0.2)
		end
	end)
end

local cachedHumanoidModels = {}
local function rebuildHumanoidCache()
	table.clear(cachedHumanoidModels)
	for _, desc in pairs(workspace:GetDescendants()) do
		if desc:IsA("Model") and desc:FindFirstChildOfClass("Humanoid") then
			table.insert(cachedHumanoidModels, desc)
		end
	end
end
rebuildHumanoidCache()
task.spawn(function()
	while true do
		rebuildHumanoidCache()
		task.wait(3)
	end
end)
workspace.DescendantAdded:Connect(function(desc)
	if desc:IsA("Model") and desc:FindFirstChildOfClass("Humanoid") then
		table.insert(cachedHumanoidModels, desc)
	elseif desc:IsA("Humanoid") and desc.Parent and desc.Parent:IsA("Model") then
		table.insert(cachedHumanoidModels, desc.Parent)
	end
end)

local cachedBloodMan = nil
task.spawn(function()
	while true do
		cachedBloodMan = nil
		for _, model in ipairs(cachedHumanoidModels) do
			if model.Name == "BloodMan" then
				cachedBloodMan = model
				break
			end
		end
		task.wait(1)
	end
end)

local function ApplyBKUCreatorESP(model)
	if model:IsA("Model") and model.Name == "baloksxin_real" then
		if not model:FindFirstChild("BKUCreator_Highlight_ESP") then
			local hl = Instance.new("Highlight")
			hl.Name = "BKUCreator_Highlight_ESP"
			hl.FillColor = Color3.fromRGB(0, 120, 255)
			hl.FillTransparency = 1
			hl.OutlineColor = Color3.fromRGB(0, 120, 255)
			hl.OutlineTransparency = 0
			hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			hl.Parent = model
		end
		if not model:FindFirstChild("BKUCreator_Text_ESP") then
			local targetPart = model.PrimaryPart
				or model:FindFirstChild("HumanoidRootPart")
				or model:FindFirstChild("Head")
				or model:FindFirstChildOfClass("BasePart")
			if targetPart then
				local billboard = Instance.new("BillboardGui")
				billboard.Name = "BKUCreator_Text_ESP"
				billboard.Size = UDim2.new(0, 180, 0, 50)
				billboard.AlwaysOnTop = true
				billboard.ExtentsOffset = Vector3.new(0, 3.5, 0)
				billboard.Adornee = targetPart
				billboard.Parent = model
				local label = Instance.new("TextLabel")
				label.Size = UDim2.new(1, 0, 1, 0)
				label.BackgroundTransparency = 1
				label.Text = "BKU创作者"
				label.TextColor3 = Color3.fromRGB(0, 120, 255)
				label.TextSize = 16
				label.Font = Enum.Font.SourceSansBold
				label.TextStrokeTransparency = 0
				label.Parent = billboard
			end
		end
	end
end

local function setCharacterAnimationFrozen(char, frozen)
	if not char then
		return
	end
	local humanoid = char:FindFirstChildOfClass("Humanoid")
	if humanoid then
		local animator = humanoid:FindFirstChildOfClass("Animator")
		if animator then
			if frozen then
				for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
					cachedAnimationSpeeds[track] = track.Speed
					track:AdjustSpeed(0)
				end
			else
				for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
					if cachedAnimationSpeeds[track] then
						track:AdjustSpeed(cachedAnimationSpeeds[track])
					else
						track:AdjustSpeed(1)
					end
				end
				table.clear(cachedAnimationSpeeds)
				humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
			end
		end
	end
end

local function startRotation()
	if rotationConnection then
		rotationConnection:Disconnect()
		rotationConnection = nil
	end
	if not RotationConfig.Enabled then
		if LPlr.Character then
			local humanoid = LPlr.Character:FindFirstChildOfClass("Humanoid")
			if humanoid then
				humanoid.AutoRotate = true
			end
		end
		return
	end
	if LPlr.Character then
		local humanoid = LPlr.Character:FindFirstChildOfClass("Humanoid")
		if humanoid then
			humanoid.AutoRotate = false
		end
	end
	rotationConnection = RS.RenderStepped:Connect(function()
		if not RotationConfig.Enabled then
			return
		end
		local char = LPlr.Character
		if not char then
			return
		end
		local hrp = char:FindFirstChild("HumanoidRootPart")
		if not hrp then
			return
		end
		local rotationAngle = math.rad(RotationConfig.Speed * RotationConfig.Direction)
		hrp.CFrame = hrp.CFrame * CFrame.Angles(0, rotationAngle, 0)
	end)
end

local antiSlipperyEnabled = false
local antiSlipperyConnection = nil

local function antiSlippery()
	local char = LPlr.Character
	if not char then
		return
	end
	local humanoid = char:FindFirstChildOfClass("Humanoid")
	local rootPart = char:FindFirstChild("HumanoidRootPart")
	if not humanoid or not rootPart or humanoid.Health <= 0 then
		return
	end
	local currentVel = rootPart.AssemblyLinearVelocity
	local moveDir = humanoid.MoveDirection
	local walkSpeed = humanoid.WalkSpeed
	if walkSpeed <= 0 or walkSpeed > 200 then
		return
	end
	if moveDir.Magnitude < 0.05 then
		if math.abs(currentVel.X) > 0.01 or math.abs(currentVel.Z) > 0.01 then
			rootPart.AssemblyLinearVelocity = Vector3.new(0, currentVel.Y, 0)
		end
	else
		local targetHorizontal = moveDir.Unit * walkSpeed
		rootPart.AssemblyLinearVelocity = Vector3.new(targetHorizontal.X, currentVel.Y, targetHorizontal.Z)
	end
end

local function enableAntiSlippery()
	if antiSlipperyEnabled then
		return
	end
	antiSlipperyConnection = RS.Heartbeat:Connect(antiSlippery)
	antiSlipperyEnabled = true
end

local function disableAntiSlippery()
	if not antiSlipperyEnabled then
		return
	end
	if antiSlipperyConnection then
		antiSlipperyConnection:Disconnect()
		antiSlipperyConnection = nil
	end
	antiSlipperyEnabled = false
end

local _promptListener = nil
local _promptFixConnections = {}
local _promptOriginalDurations = {}

local function applyInstantInteract(state)
	Config.InstantInteract = state

	if _promptListener then
		_promptListener:Disconnect()
		_promptListener = nil
	end
	for _, conn in ipairs(_promptFixConnections) do
		conn:Disconnect()
	end
	table.clear(_promptFixConnections)

	local function fixPrompt(prompt)
		if not prompt:IsA("ProximityPrompt") then
			return
		end

		if state then
			if not _promptOriginalDurations[prompt] then
				_promptOriginalDurations[prompt] = prompt.HoldDuration
			end
			prompt.HoldDuration = 0

			local conn = prompt:GetPropertyChangedSignal("HoldDuration"):Connect(function()
				if prompt.HoldDuration ~= 0 then
					prompt.HoldDuration = 0
				end
			end)
			table.insert(_promptFixConnections, conn)
		else
			local original = _promptOriginalDurations[prompt]
			if original ~= nil then
				prompt.HoldDuration = original
				_promptOriginalDurations[prompt] = nil
			end
		end
	end

	for _, obj in ipairs(game:GetDescendants()) do
		if obj:IsA("ProximityPrompt") then
			fixPrompt(obj)
		end
	end

	if state then
		_promptListener = game.DescendantAdded:Connect(function(child)
			if child:IsA("ProximityPrompt") then
				fixPrompt(child)
			end
		end)
	end
end

local fovConnection = nil
local function LockFOV()
	if fovConnection then
		fovConnection:Disconnect()
	end
	if Cam then
		fovConnection = Cam:GetPropertyChangedSignal("FieldOfView"):Connect(function()
			if Config.FOVEn and Cam.FieldOfView ~= Config.FOV then
				Cam.FieldOfView = Config.FOV
			end
		end)
	end
end

local ItemPriority = {
	["Screw"] = 1,
	["Pipe"] = 1,
	["Bucket"] = 1,
	["Baterry"] = 1,
	["Battery"] = 1,
	["Gear"] = 1,
	["Cleaner"] = 1,
	["Emerald"] = 14,
	["Amethyst"] = 10,
	["AmethystCrystal"] = 10,
	["Diamond"] = 7,
	["Gold"] = 2,
	["Copper"] = 1,
	["Meat"] = 3,
}

local function IsValidGroundItem(obj)
	local allPlayers = Players:GetPlayers()
	for i = 1, #allPlayers do
		local p = allPlayers[i]
		if p.Character and obj:IsDescendantOf(p.Character) then
			return false
		end
		local bp = p:FindFirstChild("Backpack")
		if bp and obj:IsDescendantOf(bp) then
			return false
		end
	end

	if obj:IsA("BasePart") then
		if obj.Transparency >= 0.99 or obj.Position.Y < -500 then
			return false
		end
	else
		local targetPart = obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")
		if targetPart then
			if targetPart.Transparency >= 0.99 or targetPart.Position.Y < -500 then
				return false
			end
		else
			if obj:GetPivot().Position.Y < -500 then
				return false
			end
		end
	end
	return true
end

local scrapsFolder = workspace:FindFirstChild("Scraps")

local function IsScrapItem(v)
	if not (v:IsA("BasePart") or v:IsA("Model")) then
		return false
	end
	if ItemPriority[v.Name] then
		return true
	end
	if scrapsFolder and v:IsDescendantOf(scrapsFolder) then
		return true
	end
	return false
end

local function CreateScrapESP(obj)
	local targetPart = obj:IsA("Model") and (obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")) or obj
	if not targetPart or not targetPart:IsA("BasePart") then
		return
	end

	if not obj:FindFirstChild("Scrap_Box_ESP") then
		local box = Instance.new("BoxHandleAdornment")
		box.Name = "Scrap_Box_ESP"
		box.Color3 = Color3.fromRGB(0, 255, 100)
		box.Transparency = 0.5
		box.Size = targetPart.Size
		box.Adornee = targetPart
		box.AlwaysOnTop = true
		box.ZIndex = 0
		box.Parent = obj
	end
	if not obj:FindFirstChild("Scrap_Text_ESP") then
		local billboard = Instance.new("BillboardGui")
		billboard.Name = "Scrap_Text_ESP"
		billboard.Size = UDim2.new(0, 150, 0, 40)
		billboard.AlwaysOnTop = true
		billboard.ExtentsOffset = Vector3.new(0, 2, 0)
		billboard.Adornee = targetPart
		billboard.Parent = obj
		local label = Instance.new("TextLabel")
		label.Size = UDim2.new(1, 0, 1, 0)
		label.BackgroundTransparency = 1
		label.Text = obj.Name
		label.TextColor3 = Color3.fromRGB(0, 255, 100)
		label.TextSize = 14
		label.Font = Enum.Font.SourceSansBold
		label.TextStrokeTransparency = 0
		label.Parent = billboard
	end
	local box = obj:FindFirstChild("Scrap_Box_ESP")
	if box then
		ScrapESPCache[box] = obj
	end
end

local function RemoveScrapESP(obj)
	local box = obj:FindFirstChild("Scrap_Box_ESP")
	local txt = obj:FindFirstChild("Scrap_Text_ESP")
	if box then
		ScrapESPCache[box] = nil
		box:Destroy()
	end
	if txt then
		txt:Destroy()
	end
end

local function OneTimeScrapRefresh()
	for _, v in pairs(workspace:GetDescendants()) do
		if IsScrapItem(v) and IsValidGroundItem(v) then
			CreateScrapESP(v)
		end
	end
end

local function CreateRecyclerESP(obj)
	local targetPart = obj:IsA("Model") and (obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")) or obj
	if not targetPart then
		return
	end
	if not obj:FindFirstChild("Recycler_Box_ESP") then
		local box = Instance.new("BoxHandleAdornment")
		box.Name = "Recycler_Box_ESP"
		box.Color3 = Color3.fromRGB(170, 85, 255)
		box.Transparency = 0.4
		box.Size = targetPart.Size
		box.Adornee = targetPart
		box.AlwaysOnTop = true
		box.ZIndex = 0
		box.Parent = obj
	end
	if not obj:FindFirstChild("Recycler_Text_ESP") then
		local billboard = Instance.new("BillboardGui")
		billboard.Name = "Recycler_Text_ESP"
		billboard.Size = UDim2.new(0, 160, 0, 40)
		billboard.AlwaysOnTop = true
		billboard.ExtentsOffset = Vector3.new(0, 4, 0)
		billboard.Adornee = targetPart
		billboard.Parent = obj
		local label = Instance.new("TextLabel")
		label.Size = UDim2.new(1, 0, 1, 0)
		label.BackgroundTransparency = 1
		label.Text = "废品回收机"
		label.TextColor3 = Color3.fromRGB(170, 85, 255)
		label.TextSize = 15
		label.Font = Enum.Font.SourceSansBold
		label.TextStrokeTransparency = 0
		label.Parent = billboard
	end
	local box = obj:FindFirstChild("Recycler_Box_ESP")
	if box then
		RecyclerESPCache[box] = obj
	end
end

local LiquidTargets = {
	["Lava"] = true,
	["CrystalizedGoo"] = true,
	["InfectionPart"] = true,
	["Ground"] = true,
}

local function IsLiquid(v)
	if not (v:IsA("BasePart") or v:IsA("Model")) then
		return false
	end
	if LiquidTargets[v.Name] then
		return true
	end
	local lower = string.lower(v.Name)
	return string.find(lower, "infectionpart") ~= nil
		or string.find(lower, "ground") ~= nil
end

local function CreateLiquidESP(obj)
	local targetPart = obj:IsA("Model") and (obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")) or obj
	if not targetPart or not targetPart:IsA("BasePart") then
		return
	end

	local color
	if obj.Name == "Lava" then
		color = Color3.fromRGB(255, 80, 0)
	elseif string.find(string.lower(obj.Name), "infectionpart") then
		color = Color3.fromRGB(120, 255, 120)
	elseif string.find(string.lower(obj.Name), "ground") then
		color = Color3.fromRGB(139, 69, 19)
	else
		color = Color3.fromRGB(0, 200, 255)
	end

	if not obj:FindFirstChild("Liquid_Highlight_ESP") then
		local hl = Instance.new("Highlight")
		hl.Name = "Liquid_Highlight_ESP"
		hl.FillColor = color
		hl.FillTransparency = 0.55
		hl.OutlineColor = Color3.fromRGB(255, 255, 255)
		hl.OutlineTransparency = 0
		hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		hl.Parent = obj
	end

	if not obj:FindFirstChild("Liquid_Text_ESP") then
		local billboard = Instance.new("BillboardGui")
		billboard.Name = "Liquid_Text_ESP"
		billboard.Size = UDim2.new(0, 180, 0, 40)
		billboard.AlwaysOnTop = true
		billboard.ExtentsOffset = Vector3.new(0, 3, 0)
		billboard.Adornee = targetPart
		billboard.Parent = obj

		local label = Instance.new("TextLabel")
		label.Size = UDim2.new(1, 0, 1, 0)
		label.BackgroundTransparency = 1
		label.Text = obj.Name
		label.TextColor3 = color
		label.TextSize = 15
		label.Font = Enum.Font.SourceSansBold
		label.TextStrokeTransparency = 0
		label.Parent = billboard
	end
	local hl = obj:FindFirstChild("Liquid_Highlight_ESP")
	if hl then
		LiquidESPCache[hl] = obj
	end
end

local TargetMonkeys = {
	["Lurker"] = true,
	["Stalker"] = true,
	["Kus"] = true,
	["Dus"] = true,
	["Gus"] = true,
	["SandMan"] = true,
	["Ashy"] = true,
	["Lost"] = true,
	["Scar"] = true,
	["Billy"] = true,
	["SandGuy"] = true,
	["Meat"] = true,
	["???"] = true,
	["Taller"] = true,
	["Slender"] = true,
	["BloodMan"] = true,
	["Lengthy"] = true,
	["Gooba"] = true,
	["john"] = true,
	["Saw"] = true,
	["Ghost"] = true,
	["BigGuy"] = true,
	["workshop"] = true,
	["Workshop"] = true,
	["Noxar"] = true,
	["Fearful"] = true,
}

local function CreateCandyESP(obj)
	if not obj or not obj.Parent then return end
	if obj:FindFirstChild("Candy_Highlight_ESP") then return end

	local hl = Instance.new("Highlight")
	hl.Name = "Candy_Highlight_ESP"
	hl.FillColor = Color3.fromRGB(255, 100, 200)
	hl.OutlineColor = Color3.fromRGB(255, 255, 255)
	hl.Parent = obj

	local billboard = Instance.new("BillboardGui")
	billboard.Name = "Candy_Text_ESP"
	billboard.Size = UDim2.new(0, 100, 0, 30)
	billboard.AlwaysOnTop = true
	billboard.Adornee = obj:IsA("BasePart") and obj or obj:FindFirstChildOfClass("BasePart")
	billboard.Parent = obj

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, 0, 1, 0)
	label.BackgroundTransparency = 1
	label.Text = "Candy"
	label.TextColor3 = Color3.fromRGB(255, 100, 200)
	label.TextSize = 12
	label.Font = Enum.Font.SourceSansBold
	label.TextStrokeTransparency = 0
	label.Parent = billboard
	CandyESPCache[obj] = label
end

local function CreateMonsterESP(model)
	if not model:FindFirstChild("Monkey_Highlight_ESP") then
		local hl = Instance.new("Highlight")
		hl.Name = "Monkey_Highlight_ESP"
		hl.FillColor = Color3.fromRGB(255, 60, 0)
		hl.FillTransparency = 0.5
		hl.OutlineColor = Color3.fromRGB(255, 255, 255)
		hl.OutlineTransparency = 0
		hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		hl.Parent = model
	end
	if not model:FindFirstChild("Monkey_Text_ESP") then
		local targetPart = model:FindFirstChild("HumanoidRootPart")
			or model:FindFirstChild("Head")
			or model:FindFirstChildOfClass("BasePart")
		if targetPart then
			local billboard = Instance.new("BillboardGui")
			billboard.Name = "Monkey_Text_ESP"
			billboard.Size = UDim2.new(0, 180, 0, 50)
			billboard.AlwaysOnTop = true
			billboard.ExtentsOffset = Vector3.new(0, 3.5, 0)
			billboard.Adornee = targetPart
			billboard.Parent = model
			local label = Instance.new("TextLabel")
			label.Size = UDim2.new(1, 0, 1, 0)
			label.BackgroundTransparency = 1
			label.Text = model.Name
			label.TextColor3 = Color3.fromRGB(255, 60, 0)
			label.TextSize = 16
			label.Font = Enum.Font.SourceSansBold
			label.TextStrokeTransparency = 0
			label.Parent = billboard
		end
	end
	local hl = model:FindFirstChild("Monkey_Highlight_ESP")
	if hl then
		MonkeyESPCache[hl] = model
	end
end

local function IsMonster(v)
	if v:IsA("Model") and v:FindFirstChildOfClass("Humanoid") then
		if Players:GetPlayerFromCharacter(v) then
			return false
		end
		return TargetMonkeys[v.Name] == true
	end
	return false
end

local function hideBody(model)
	if model:IsA("Model") or model:IsA("BasePart") then
		local nameLower = model.Name:lower()
		local humanoid = model:IsA("Model") and model:FindFirstChildOfClass("Humanoid") or nil
		local isDeadBody = nameLower == "dead"
			or nameLower:find("dead")
			or nameLower:find("corpse")
			or nameLower:find("ragdoll")
			or nameLower:find("chimpragdoll")
			or (humanoid and humanoid.Health <= 0)
		if isDeadBody then
			task.defer(function()
				if model and model.Parent then
					model.Archivable = true
					model.Parent = nil
				end
			end)
		end
	end
end

local function InteractWithObject(obj)
	local prompt = obj:FindFirstChildOfClass("ProximityPrompt") or obj:FindFirstChildWhichIsA("ProximityPrompt", true)
	if prompt then
		fireproximityprompt(prompt)
	else
		game:GetService("VirtualInputManager"):SendKeyEvent(true, Enum.KeyCode.E, false, game)
		game:GetService("VirtualInputManager"):SendKeyEvent(false, Enum.KeyCode.E, false, game)
	end
end

local function PlayerHasLootToSell()
	local bp = LPlr:FindFirstChild("Backpack")
	if bp then
		for _, tool in pairs(bp:GetChildren()) do
			if tool:IsA("Tool") and ItemPriority[tool.Name] then
				return true
			end
		end
	end
	local char = LPlr.Character
	if char then
		for _, tool in pairs(char:GetChildren()) do
			if tool:IsA("Tool") and ItemPriority[tool.Name] then
				return true
			end
		end
	end
	return false
end

local function FindBestItem()
	local bestItem = nil
	local bestPriority = 0
	local function consider(v)
		if not v then
			return
		end
		if not (v:IsA("BasePart") or v:IsA("Model") or v:IsA("Tool")) then
			return
		end
		local priority = ItemPriority[v.Name]
		if not priority then
			return
		end
		if not IsValidGroundItem(v) then
			return
		end
		if priority > bestPriority then
			bestPriority = priority
			bestItem = v
		end
	end
	local scraps = workspace:FindFirstChild("Scraps")
	if scraps then
		for _, v in ipairs(scraps:GetChildren()) do
			consider(v)
		end
	end
	for _, v in ipairs(workspace:GetChildren()) do
		if v.Name ~= "Scraps" then
			consider(v)
		end
	end
	return bestItem
end

local _cachedRecycler = nil
local function GetRecycler()
	if _cachedRecycler and _cachedRecycler.Parent then
		return _cachedRecycler
	end
	_cachedRecycler = workspace:FindFirstChild("ScrapRecycler", true)
	return _cachedRecycler
end

local function ApplyObjectESP(v)
	if not v or not v.Parent then
		return
	end
	if v.Name == "ScrapRecycler" and (v:IsA("BasePart") or v:IsA("Model")) then
		if Config.RecyclerESP then
			CreateRecyclerESP(v)
		end
	elseif Config.MonkeyESP and IsMonster(v) then
		CreateMonsterESP(v)
	elseif Config.LiquidESP and IsLiquid(v) then
		CreateLiquidESP(v)
	end
end

local function OneTimeFullRefresh()
	for _, v in pairs(workspace:GetDescendants()) do
		ApplyObjectESP(v)
	end
end

local t1 = Window:MakeTab({ Name = "信息", Icon = "lucide/info" })
t1:AddSection({ Name = "信息" })
t1:AddLabel("使用者: " .. LPlr.DisplayName)
t1:AddLabel("执行器: " .. ((identifyexecutor and identifyexecutor()) or "未知"))
t1:AddLabel("游戏 ID (PlaceId): " .. tostring(game.PlaceId))
t1:AddLabel("服务器 ID (JobId): " .. (game.JobId ~= "" and game.JobId or "单人/私服"))
t1:AddButton({
	Name = "点击复制服务器 ID",
	Callback = function()
		setclipboard(game.JobId)
	end,
})
t1:AddButton({
	Name = "复制作者B站UID",
	Callback = function()
		setclipboard("UID:3493115679738813")
	end,
})

local tVisual = Window:MakeTab({ Name = "视觉", Icon = "lucide/eye" })
tVisual:AddSection({ Name = "玩家Esp" })
tVisual:AddToggle({
	Name = "开启 ESP",
	Callback = function(v)
		Config.PlayerESP = v
		if not v then
			for _, data in pairs(ESPCache) do
				if data.Line then
					data.Line.Visible = false
				end
				if data.Billboard then
					data.Billboard.Enabled = false
				end
			end
			for _, p in pairs(Players:GetPlayers()) do
				if p.Character and p.Character:FindFirstChild("PlayerHighlight") then
					p.Character.PlayerHighlight:Destroy()
				end
			end
		end
	end,
})
tVisual:AddToggle({
	Name = "显示名字",
	Callback = function(v)
		Config.ShowNames = v
	end,
})
tVisual:AddToggle({
	Name = "显示射线",
	Callback = function(v)
		Config.ShowTracers = v
	end,
})
tVisual:AddToggle({
	Name = "显示高亮",
	Callback = function(v)
		Config.PlayerHighlight = v
	end,
})

tVisual:AddSection({ Name = "游戏类Esp" })
tVisual:AddToggle({
	Name = "糖果Esp",
	Callback = function(v)
		Config.CandyESP = v
		if v then
			local candiesFolder = workspace:FindFirstChild("Candies")
			if candiesFolder then
				for _, obj in ipairs(candiesFolder:GetChildren()) do
					if obj.Name == "Candy" then
						CreateCandyESP(obj)
					end
				end
			end
		else
			for obj, _ in pairs(CandyESPCache) do
				local hl = obj:FindFirstChild("Candy_Highlight_ESP")
				local tx = obj:FindFirstChild("Candy_Text_ESP")
				if hl then hl:Destroy() end
				if tx then tx:Destroy() end
			end
			table.clear(CandyESPCache)
			local candiesFolder = workspace:FindFirstChild("Candies")
			if candiesFolder then
				for _, o in ipairs(candiesFolder:GetChildren()) do
					local hl = o:FindFirstChild("Candy_Highlight_ESP")
					local tx = o:FindFirstChild("Candy_Text_ESP")
					if hl then hl:Destroy() end
					if tx then tx:Destroy() end
				end
			end
		end
	end,
})

tVisual:AddToggle({
	Name = "开关怪物Esp",
	Callback = function(v)
		Config.MonkeyESP = v
		if v then
			OneTimeFullRefresh()
		else
			for hl, parent in pairs(MonkeyESPCache) do
				if hl and hl.Parent then hl:Destroy() end
				if parent then
					local t = parent:FindFirstChild("Monkey_Text_ESP")
					if t then t:Destroy() end
				end
			end
			table.clear(MonkeyESPCache)
		end
	end,
})

tVisual:AddToggle({
	Name = "开关废品Esp",
	Callback = function(v)
		Config.ScrapESP = v
		if v then
			OneTimeScrapRefresh()
		else
			for box, parent in pairs(ScrapESPCache) do
				if box and box.Parent then box:Destroy() end
				if parent then
					local t = parent:FindFirstChild("Scrap_Text_ESP")
					if t then t:Destroy() end
				end
			end
			table.clear(ScrapESPCache)
		end
	end,
})

tVisual:AddToggle({
	Name = "开关回收机Esp",
	Callback = function(v)
		Config.RecyclerESP = v
		if v then
			OneTimeFullRefresh()
		else
			for box, parent in pairs(RecyclerESPCache) do
				if box and box.Parent then box:Destroy() end
				if parent then
					local t = parent:FindFirstChild("Recycler_Text_ESP")
					if t then t:Destroy() end
				end
			end
			table.clear(RecyclerESPCache)
		end
	end,
})

tVisual:AddToggle({
	Name = "液体Esp",
	Default = false,
	Callback = function(v)
		Config.LiquidESP = v
		if v then
			OneTimeFullRefresh()
		else
			for hl, parent in pairs(LiquidESPCache) do
				if hl and hl.Parent then hl:Destroy() end
				if parent then
					local t = parent:FindFirstChild("Liquid_Text_ESP")
					if t then t:Destroy() end
				end
			end
			table.clear(LiquidESPCache)
		end
	end,
})

tVisual:AddToggle({
	Name = "夜视模式",
	Callback = function(v)
		Config.NightVis = v
		lastNightVis = false
		if not v then
			Light.Brightness, Light.Ambient, Light.ClockTime = Orig.Bright, Orig.Ambient, Orig.Clock
			Light.FogEnd = Orig.FogEnd or 100000
			Light.FogStart = Orig.FogStart or 0
		end
	end,
})
tVisual:AddToggle({
	Name = "隐藏尸体",
	Default = false,
	Callback = function(v)
		Config.HideBodies = v
		if v then
			for _, model in ipairs(workspace:GetDescendants()) do
				hideBody(model)
			end
			if not bodyConnection then
				bodyConnection = workspace.DescendantAdded:Connect(function(model)
					if Config.HideBodies then
						hideBody(model)
					end
				end)
			end
		else
			if bodyConnection then
				bodyConnection:Disconnect()
				bodyConnection = nil
			end
		end
	end,
})

local tESPSet = Window:MakeTab({ Name = "ESP设置", Icon = "lucide/settings-2" })
tESPSet:AddSection({ Name = "玩家" })
tESPSet:AddToggle({
	Name = "玩家彩虹色",
	Callback = function(v) Config.RainbowESP = v end,
})
tESPSet:AddToggle({
	Name = "玩家显示距离",
	Callback = function(v) Config.ShowDistance = v end,
})
tESPSet:AddDropdown({
	Name = "玩家射线位置",
	Options = {"从下方", "从上方"},
	Default = "从下方",
	Callback = function(v) Config.TracerFromTop = (v == "从上方") end,
})

tESPSet:AddSection({ Name = "糖果" })
tESPSet:AddToggle({
	Name = "糖果彩虹色",
	Callback = function(v) Config.CandyRainbow = v end,
})
tESPSet:AddToggle({
	Name = "糖果显示距离",
	Callback = function(v) Config.CandyShowDistance = v end,
})

tESPSet:AddSection({ Name = "怪物" })
tESPSet:AddToggle({
	Name = "怪物彩虹色",
	Callback = function(v) Config.MonsterRainbow = v end,
})
tESPSet:AddToggle({
	Name = "怪物显示距离",
	Callback = function(v) Config.MonsterShowDistance = v end,
})

tESPSet:AddSection({ Name = "废品" })
tESPSet:AddToggle({
	Name = "废品彩虹色",
	Callback = function(v) Config.ScrapRainbow = v end,
})
tESPSet:AddToggle({
	Name = "废品显示距离",
	Callback = function(v) Config.ScrapShowDistance = v end,
})

tESPSet:AddSection({ Name = "回收机" })
tESPSet:AddToggle({
	Name = "回收机彩虹色",
	Callback = function(v) Config.RecyclerRainbow = v end,
})
tESPSet:AddToggle({
	Name = "回收机显示距离",
	Callback = function(v) Config.RecyclerShowDistance = v end,
})

tESPSet:AddSection({ Name = "液体" })
tESPSet:AddToggle({
	Name = "液体彩虹色",
	Callback = function(v) Config.LiquidRainbow = v end,
})
tESPSet:AddToggle({
	Name = "液体显示距离",
	Callback = function(v) Config.LiquidShowDistance = v end,
})

local tPlayer = Window:MakeTab({ Name = "玩家", Icon = "lucide/user" })
tPlayer:AddSection({ Name = "属性修改" })
tPlayer:AddSlider({
	Increment = 1,
	Name = "修改速度值",
	Min = 0,
	Max = 500,
	Default = Orig.Speed,
	Callback = function(v)
		Config.Speed = v
		if Config.SpeedEn and LPlr.Character and LPlr.Character:FindFirstChild("Humanoid") then
			LPlr.Character.Humanoid.WalkSpeed = v
		end
	end,
})
tPlayer:AddToggle({
	Name = "开启速度修改",
	Callback = function(v)
		Config.SpeedEn = v
		if LPlr.Character and LPlr.Character:FindFirstChild("Humanoid") then
			LPlr.Character.Humanoid.WalkSpeed = v and Config.Speed or Orig.Speed
		end
	end,
})
tPlayer:AddSlider({
	Increment = 1,
	Name = "修改FOV值",
	Min = 1,
	Max = 120,
	Default = Orig.FOV,
	Callback = function(v)
		Config.FOV = v
		if Config.FOVEn and Cam then
			Cam.FieldOfView = v
		end
	end,
})
tPlayer:AddToggle({
	Name = "开启 FOV 修改",
	Callback = function(v)
		Config.FOVEn = v
		Cam.FieldOfView = v and Config.FOV or Orig.FOV
	end,
})
tPlayer:AddSection({ Name = "其它类" })
tPlayer:AddToggle({
	Name = "防脚滑",
	Default = false,
	Callback = function(v)
		if v then
			enableAntiSlippery()
		else
			disableAntiSlippery()
		end
	end,
})
tPlayer:AddToggle({
	Name = "第三人称",
	Callback = function(v)
		Config.ThirdPerson = v
	end,
})
tPlayer:AddToggle({
	Name = "无限跳跃",
	Callback = function(v)
		Config.InfJump = v
	end,
})
tPlayer:AddToggle({
	Name = "穿墙模式",
	Callback = function(v)
		Config.Noclip = v
		if not v then
			for part, originalState in pairs(originalNoclipCollisions) do
				if part and part.Parent then
					part.CanCollide = originalState
				end
			end
			table.clear(originalNoclipCollisions)
		end
	end,
})
tPlayer:AddSection({ Name = "固定" })
tPlayer:AddToggle({
	Name = "固定自己",
	Callback = function(v)
		Config.FreezeSelf = v
		if LPlr.Character then
			local hrp = LPlr.Character:FindFirstChild("HumanoidRootPart")
			if hrp then
				hrp.Anchored = v
			end
			setCharacterAnimationFrozen(LPlr.Character, v)
		end
	end,
})
tPlayer:AddToggle({
	Name = "固定自己(不固定动画)",
	Callback = function(v)
		Config.AnchorOnly = v
		if LPlr.Character then
			local hrp = LPlr.Character:FindFirstChild("HumanoidRootPart")
			if hrp then
				hrp.Anchored = v
			end
		end
	end,
})
tPlayer:AddSection({ Name = "跳跃" })
local defaultJumpPower = 15
local jumpHeightValue = defaultJumpPower
tPlayer:AddTextbox({
	Name = "跳跃高度",
	Default = "15",
	Callback = function(v)
		jumpHeightValue = tonumber(v) or defaultJumpPower
	end,
})
tPlayer:AddButton({
	Name = "开启跳跃",
	Callback = function()
		loadstring(
			[[local jumph = ]]
				.. tostring(jumpHeightValue)
				.. [[ ]]
				.. game:HttpGet(
					"https://raw.githubusercontent.com/Baloksxin/ROBLOX-BKU-SCRIPT/refs/heads/main/Scripts/JB.LUA"
				)
		)()
	end,
})
tPlayer:AddSection({ Name = "游戏的一些功能" })
tPlayer:AddToggle({
	Name = "自动朝向BloodMan",
	Default = false,
	Callback = function(v)
		Config.AutoAimBloodMan = v
		if not v and LPlr.Character then
			local humanoid = LPlr.Character:FindFirstChildOfClass("Humanoid")
			if humanoid then
				humanoid.AutoRotate = true
			end
		end
	end,
})
tPlayer:AddToggle({
	Name = "立即互动",
	Callback = function(v)
		applyInstantInteract(v)
	end,
})

local tMisc = Window:MakeTab({ Name = "杂项", Icon = "lucide/wrench" })
tMisc:AddSection({ Name = "旋转" })
tMisc:AddToggle({
	Name = "开启旋转",
	Default = false,
	Callback = function(v)
		RotationConfig.Enabled = v
		if v then
			startRotation()
		else
			if rotationConnection then
				rotationConnection:Disconnect()
				rotationConnection = nil
			end
			if LPlr.Character then
				local humanoid = LPlr.Character:FindFirstChildOfClass("Humanoid")
				if humanoid then
					humanoid.AutoRotate = true
				end
			end
		end
	end,
})
tMisc:AddSlider({
	Increment = 1,
	Name = "旋转速度",
	Min = 1,
	Max = 500,
	Default = 1,
	Callback = function(v)
		RotationConfig.Speed = v
	end,
})
tMisc:AddDropdown({
	Name = "旋转方向",
	Default = "顺时针",
	Options = { "顺时针", "逆时针" },
	Callback = function(v)
		RotationConfig.Direction = (v == "顺时针") and 1 or -1
	end,
})

tMisc:AddSection({ Name = "致命猴子功能" })
tMisc:AddToggle({
	Name = "114514",
	Default = false,
	Callback = function(v)
		Config.DeathEffectEn = v
	end,
})
tMisc:AddButton({
	Name = "监控视角 (要坐到椅子上)",
	Callback = function()
		loadstring(
			game:HttpGet(
				"https://raw.githubusercontent.com/a15826033104-afk/roblox-Script/main/%E7%9B%91%E6%8E%A7.lua"
			)
		)()
	end,
})
tMisc:AddButton({
	Name = "Bone骨架修改工具",
	Callback = function()
		loadstring(
			game:HttpGet(
				"https://raw.githubusercontent.com/Baloksxin/ROBLOX-BKU-SCRIPT/4b4716b39362f4fe7c83f30f8cc2c5ae81d2cdb2/Scripts/6D%E9%AA%A8%E6%9E%B6%E5%8A%A8%E7%94%BB%E8%A6%86%E7%9B%96%E5%B7%A5%E5%85%B7.LUA"
			)
		)()
	end,
})
tMisc:AddButton({
	Name = "刷钱 (money.lua)",
	Callback = function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/a15826033104-afk/roblox-Script/main/money.lua"))()
	end,
})
tMisc:AddButton({
	Name = "无敌 (godmode.lua)",
	Callback = function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/a15826033104-afk/roblox-Script/main/godmode.lua"))()
	end,
})
tMisc:AddButton({
	Name = "跳杀镜头修改工具",
	Callback = function()
		loadstring(
			game:HttpGet(
				"https://raw.githubusercontent.com/Baloksxin/ROBLOX-BKU-SCRIPT/4b4716b39362f4fe7c83f30f8cc2c5ae81d2cdb2/Scripts/CAMERA.LUA"
			)
		)()
	end,
})
tMisc:AddButton({
	Name = "复活",
	Callback = function()
		game:GetService("ReplicatedStorage").RequestRespawn:FireServer()
	end,
})
tMisc:AddButton({
	Name = "删除安全阻挡(适合控制怪物时使用)",
	Callback = function()
		for _, obj in ipairs(workspace:GetDescendants()) do
			if (obj:IsA("BasePart") or obj:IsA("MeshPart")) then
				if obj.Name == "safe" or obj.Name == "SafeZone" then
					obj:Destroy()
				end
			elseif obj:IsA("Folder") and (obj.Name == "SafeZone" or obj.Name == "AntiVoid") then
				obj:Destroy()
			end
		end
	end,
})
tMisc:AddToggle({
	Name = "禁用跳杀动画",
	Default = false,
	Callback = function(v)
		Config.DisableJumpscareAnim = v
		toggleJumpscareAnim(v)
	end,
})
tMisc:AddToggle({
	Name = "控制怪物操控修复",
	Default = false,
	Callback = function(v)
		Config.DisableWalkTo = v
		updateDamageScriptState()
	end,
})
tMisc:AddButton({
	Name = "成为怪物脚本",
	Callback = function()
		loadstring(
			game:HttpGet(
				"https://raw.githubusercontent.com/Baloksxin/ROBLOX-BKU-SCRIPT/4b4716b39362f4fe7c83f30f8cc2c5ae81d2cdb2/Scripts/BTM.LUA"
			)
		)()
	end,
})

tMisc:AddSection({ Name = "通用工具" })
tMisc:AddButton({
	Name = "固定在NPC脚下",
	Callback = function()
		loadstring(
			game:HttpGet(
				"https://raw.githubusercontent.com/a15826033104-afk/roblox-Script/main/Below.lua"
			)
		)()
	end,
})
tMisc:AddButton({
	Name = "NPC控制",
	Callback = function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/randomstring0/Qwerty/refs/heads/main/qwerty38.lua"))()
	end,
})
tMisc:AddButton({
	Name = "汉化游戏",
	Callback = function()
		loadstring(
			game:HttpGet(
				"https://raw.githubusercontent.com/Baloksxin/ROBLOX-BKU-SCRIPT/refs/heads/main/Scripts/AUTOTL.LUA"
			)
		)()
	end,
})
tMisc:AddButton({
	Name = "AnimHubV2",
	Callback = function()
		loadstring(
			game:HttpGet(
				"https://raw.githubusercontent.com/Emerson2-creator/Scripts-Roblox/refs/heads/main/ScriptR6/AnimGuiV2.lua"
			)
		)()
	end,
})
tMisc:AddButton({
	Name = "声音修改工具",
	Callback = function()
		loadstring(
			game:HttpGet(
				"https://raw.githubusercontent.com/Baloksxin/ROBLOX-BKU-SCRIPT/4b4716b39362f4fe7c83f30f8cc2c5ae81d2cdb2/Scripts/%E5%A3%B0%E9%9F%B3%E4%BF%AE%E6%94%B9.LUA"
			)
		)()
	end,
})
tMisc:AddButton({
	Name = "手机版Shiftlock",
	Callback = function()
		loadstring(
			game:HttpGet(
				"https://raw.githubusercontent.com/Baloksxin/ROBLOX-BKU-SCRIPT/refs/heads/main/Scripts/MobileShiftlock.LUA"
			)
		)()
	end,
})
tMisc:AddButton({
	Name = "Infinite Yield",
	Callback = function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()
	end,
})
tMisc:AddButton({
	Name = "TP Tool",
	Callback = function()
		loadstring(
			game:HttpGet(
				"https://raw.githubusercontent.com/Baloksxin/ROBLOX-BKU-SCRIPT/refs/heads/main/Scripts/TP%20TOOL.LUA"
			)
		)()
	end,
})
tMisc:AddButton({
	Name = "飞行 GUI",
	Callback = function()
		loadstring(
			game:HttpGet(
				"https://raw.githubusercontent.com/Baloksxin/ROBLOX-BKU-SCRIPT/refs/heads/main/Scripts/Fly%20Gui.LUA"
			)
		)()
	end,
})
tMisc:AddButton({
	Name = "R15动作脚本",
	Callback = function()
		loadstring(
			game:HttpGet("https://raw.githubusercontent.com/Gazer-Ha/Free-emote/refs/heads/main/Delta%20mad%20stuffs")
		)()
	end,
})

local tFace = Window:MakeTab({ Name = "面部替换", Icon = "lucide/info" })

local isBTM = false
local function checkBTM()
	if game.PlaceId == 121604956428343 then
		return true
	end
	if game.Name and (game.Name == "BTM" or string.find(string.lower(game.Name), "be the monster")) then
		return true
	end
	return false
end

pcall(function()
	isBTM = checkBTM()
end)

if not isBTM then
	task.delay(3, function()
		if checkBTM() and not isBTM then
			isBTM = true
		end
	end)
end

local function setPlayerLocalScriptEnabled(scriptName, enabled)
	local playerScripts = LPlr:FindFirstChild("PlayerScripts")
	if not playerScripts then
		return
	end
	local sc = playerScripts:FindFirstChild(scriptName)
	if sc and sc:IsA("LocalScript") then
		sc.Enabled = enabled
	end
end

if isBTM then
	local tBTM = Window:MakeTab({ Name = "BTM", Icon = "lucide/paw-print" })
	tBTM:AddSection({ Name = "功能有点少:{" })

	local clearingSurvivors = false

	tBTM:AddToggle({
		Name = "扩大玩家碰撞箱",
		Callback = function(v)
			Config.ExpandCollision = v
		end,
	})

	tBTM:AddToggle({
		Name = "显示碰撞箱",
		Callback = function(v)
			Config.ShowCollisionBox = v
		end,
	})

	tBTM:AddToggle({
		Name = "关闭Gus眼瞎",
		Callback = function(v)
			Config.DisableGusBlind = v
			setPlayerLocalScriptEnabled("GusBlind", not v)
		end,
	})

	tBTM:AddToggle({
		Name = "Dus不模糊",
		Callback = function(v)
			Config.DisableDusAura = v
			setPlayerLocalScriptEnabled("DusAura", not v)
		end,
	})

	tBTM:AddToggle({
		Name = "Kus正常视野",
		Callback = function(v)
			Config.DisableKusBlur = v
			setPlayerLocalScriptEnabled("NãoChoraxkus", not v)
		end,
	})

	tBTM:AddToggle({
		Name = "约翰正常视野",
		Callback = function(v)
			Config.DisableJohnBlur = v
			setPlayerLocalScriptEnabled("NãoChorax", not v)
		end,
	})

	tBTM:AddToggle({
		Name = "Bloodman不眼红",
		Callback = function(v)
			Config.DisableBloodmanRed = v
			setPlayerLocalScriptEnabled("NãoChorax2", not v)
		end,
	})

	tBTM:AddTextbox({
		Name = "碰撞箱大小",
		Default = tostring(Config.CollisionSize or 8),
		Callback = function(text)
			local n = tonumber(text)
			if n and n > 0 then
				Config.CollisionSize = n
			else
				OrionLib:MakeNotification({
					Name = "BTM",
					Content = "请输入大于0的数字",
					Time = 2,
				})
			end
		end,
	})

	tBTM:AddButton({
		Name = "一键清图",
		Callback = function()
			if not LPlr.Team or LPlr.Team.Name ~= "Monsters" then
				OrionLib:MakeNotification({
					Name = "BTM",
					Content = "你当前不在 Monsters 队伍",
					Time = 3,
				})
				return
			end

			if clearingSurvivors then
				return
			end
			clearingSurvivors = true

			OrionLib:MakeNotification({
				Name = "BTM",
				Content = "开始清理...",
				Time = 2,
			})

			task.spawn(function()
				while clearingSurvivors do
					local survivors = {}
					for _, p in ipairs(Players:GetPlayers()) do
						if p ~= LPlr and p.Team and p.Team.Name == "Apes" and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
							table.insert(survivors, p)
						end
					end

					if #survivors == 0 then
						OrionLib:MakeNotification({
							Name = "BTM",
							Content = "已清除",
							Time = 3,
						})
						clearingSurvivors = false
						break
					end

					local target = survivors[1]
					local hrp = LPlr.Character and LPlr.Character:FindFirstChild("HumanoidRootPart")
					local targetHRP = target.Character and target.Character:FindFirstChild("HumanoidRootPart")
					if hrp and targetHRP then
						hrp.CFrame = targetHRP.CFrame * CFrame.new(0, 0, 2)
					end

					task.wait(0.3)
				end
			end)
		end,
	})

end

local selectedSource = "玩家"
tFace:AddDropdown({
	Name = "被替换的怪物:",
	Default = "玩家",
	Options = { "玩家", "Dus", "Gus", "Kus", "Lurker", "Lost", "Billy", "SandGuy", "Fearful", "Noxar", "Scar" },
	Callback = function(v)
		selectedSource = v
	end,
})

local partMapping = {
	["玩家"] = "Face",
	["Dus"] = "RootPart",
	["Gus"] = "RootPart",
	["Kus"] = "body.003",
	["Lurker"] = "body.001",
	["Lost"] = "Body",
	["Billy"] = "Face",
	["SandGuy"] = "Face",
	["Fearful"] = "body.005",
	["Noxar"] = "body.002",
	["Scar"] = "hands.002",
}

local assetMapping = {
	["玩家"] = "rbxassetid://71643158500420",
	["Dus"] = "rbxassetid://88852856555845",
	["Gus"] = nil,
	["Kus"] = "rbxassetid://74281186300854",
	["Lurker"] = "rbxassetid://76034961660325",
	["Lost"] = "rbxassetid://106250773698639",
	["Billy"] = "rbxassetid://98931014974628",
	["SandGuy"] = "rbxassetid://116901141358719",
	["Fearful"] = "rbxassetid://138410978543813",
	["Noxar"] = "rbxassetid://76034961660325",
	["Scar"] = "rbxassetid://109974013717205",
}

local function setSurfaceAppearance(part, assetId)
	if not part then
		return false
	end
	local sa = part:FindFirstChildOfClass("SurfaceAppearance")
	if not sa then
		sa = Instance.new("SurfaceAppearance")
		sa.Parent = part
	end
	pcall(function()
		sa.ColorMap = assetId
		sa.TexturePack = assetId
	end)
	return true
end

local function getTargetPart(model, partName)
	if not model or not model.Parent then
		return nil
	end
	return model:FindFirstChild(partName)
end

local function getSourceModels()
	local models = {}
	if selectedSource == "玩家" then
		local char = LPlr.Character
		if char then
			models = { char }
		end
	else
		for _, v in pairs(workspace:GetDescendants()) do
			if v:IsA("Model") and v.Name == selectedSource then
				table.insert(models, v)
			end
		end
	end
	return models
end

local function applyToSource(assetId)
	local models = getSourceModels()
	if #models == 0 then
		return
	end
	local partName = partMapping[selectedSource]
	if not partName then
		return
	end
	for _, model in ipairs(models) do
		local part = getTargetPart(model, partName)
		if part then
			setSurfaceAppearance(part, assetId)
		end
	end
end

local targetTypes = { "玩家", "Dus", "Kus", "Lurker", "Lost", "Billy", "SandGuy", "Fearful", "Noxar", "Scar" }
for _, targetType in ipairs(targetTypes) do
	tFace:AddButton({
		Name = "替换为" .. targetType,
		Callback = function()
			local assetId = assetMapping[targetType]
			if assetId then
				applyToSource(assetId)
			end
		end,
	})
end
tFace:AddButton({
	Name = "替换为Blud/Dlud",
	Callback = function()
		applyToSource("rbxassetid://104550436314649")
	end,
})
tFace:AddButton({
	Name = "替换为Gooba",
	Callback = function()
		applyToSource("rbxassetid://119860546697100")
	end,
})
tFace:AddButton({
	Name = "替换为John",
	Callback = function()
		applyToSource("rbxassetid://112946382920572")
	end,
})
tFace:AddButton({
	Name = "替换为旧Dus",
	Callback = function()
		applyToSource("rbxassetid://140264211931340")
	end,
})
tFace:AddButton({
	Name = "替换为Lengthy",
	Callback = function()
		applyToSource("rbxassetid://123532679732291")
	end,
})

local function InitializeScript()
	cleanupOldESP()

	for _, player in ipairs(Players:GetPlayers()) do
		setupPlayerDeathEffect(player)
	end
	Players.PlayerAdded:Connect(setupPlayerDeathEffect)

	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= LPlr then
			if p.Character then
				setupPlayerESPWithRetry(p)
			end
			p.CharacterAdded:Connect(function()
				setupPlayerESPWithRetry(p)
			end)
			p.CharacterRemoving:Connect(function()
				removePlayerESP(p)
			end)
		end
	end

	Players.PlayerAdded:Connect(function(p)
		if p.Character then
			setupPlayerESPWithRetry(p)
		end
		p.CharacterAdded:Connect(function()
			setupPlayerESPWithRetry(p)
		end)
		p.CharacterRemoving:Connect(function()
			removePlayerESP(p)
		end)
	end)
	Players.PlayerRemoving:Connect(function(p)
		removePlayerESP(p)
	end)

	task.spawn(function()
		while true do
			task.wait(3)
			for _, p in ipairs(Players:GetPlayers()) do
				if p ~= LPlr and p.Character and not ESPCache[p] then
					setupPlayerESP(p)
				end
			end
		end
	end)

	for _, v in ipairs(workspace:GetDescendants()) do
		ApplyBKUCreatorESP(v)
	end

	LPlr.CharacterAdded:Connect(function(char)
		table.clear(originalNoclipCollisions)
		table.clear(cachedAnimationSpeeds)
		task.wait(0.5)
		if Config.DisableWalkTo then
			updateDamageScriptState()
		end
		if RotationConfig.Enabled then
			local humanoid = char:FindFirstChildOfClass("Humanoid")
			if humanoid then
				humanoid.AutoRotate = false
			end
			if rotationConnection then
				rotationConnection:Disconnect()
				rotationConnection = nil
			end
			startRotation()
		end
		if antiSlipperyEnabled then
			if antiSlipperyConnection then
				antiSlipperyConnection:Disconnect()
				antiSlipperyConnection = nil
			end
			local humanoid = char:FindFirstChildOfClass("Humanoid")
			local rootPart = char:FindFirstChild("HumanoidRootPart")
			if humanoid and rootPart then
				antiSlipperyConnection = RS.Heartbeat:Connect(antiSlippery)
			end
		end
	end)

	workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
		Cam = workspace.CurrentCamera
		LockFOV()
		if Config.FOVEn and Cam then
			Cam.FieldOfView = Config.FOV
		end
	end)
	LockFOV()

	workspace.DescendantAdded:Connect(function(v)
		ApplyBKUCreatorESP(v)
		ApplyObjectESP(v)
		if Config.ScrapESP and IsScrapItem(v) and IsValidGroundItem(v) then
			CreateScrapESP(v)
		end
		if Config.HideBodies then
			hideBody(v)
		end
	end)

	task.spawn(function()
		while true do
			if Config.DisableWalkTo then
				updateDamageScriptState()
			end
			task.wait(1)
		end
	end)

	task.spawn(function()
		while true do
			if Config.ScrapESP then
				for _, v in pairs(workspace:GetDescendants()) do
					if IsScrapItem(v) then
						if IsValidGroundItem(v) then
							CreateScrapESP(v)
						else
							RemoveScrapESP(v)
						end
					end
				end
			end
			task.wait(4)
		end
	end)

	

	local aimRaycastParams = RaycastParams.new()
	aimRaycastParams.FilterType = Enum.RaycastFilterType.Blacklist

	RS.RenderStepped:Connect(function()
		if Config.SpeedEn then
			local hum = LPlr.Character and LPlr.Character:FindFirstChildOfClass("Humanoid")
			if hum then
				hum.WalkSpeed = Config.Speed
			end
		end
		if Config.NightVis then
			Light.Brightness, Light.Ambient, Light.ClockTime = 2, Color3.new(1, 1, 1), 12
			Light.FogEnd = 100000
			Light.FogStart = 0
		end
		if Config.FOVEn and Cam then
			Cam.FieldOfView = Config.FOV
		end
		if Config.ThirdPerson then
			LPlr.CameraMode = Enum.CameraMode.Classic
		end
		if Config.InfStamina then
			pcall(function()
				local s = LPlr.PlayerGui.Stamina.Handler.Stamina
				if s.Value < 100 then
					s.Value = 100
				end
			end)
		end

		if Config.AutoAimBloodMan then
			local char = LPlr.Character
			if char then
				local hrp = char:FindFirstChild("HumanoidRootPart")
				local humanoid = char:FindFirstChildOfClass("Humanoid")
				if hrp and humanoid then
					local bloodMan = cachedBloodMan
					if bloodMan and bloodMan.Parent then
						local targetPart = bloodMan:FindFirstChild("HumanoidRootPart")
							or bloodMan:FindFirstChild("Head")
							or bloodMan:FindFirstChildWhichIsA("BasePart")
						if targetPart then
							local origin = hrp.Position + Vector3.new(0, 1, 0)
							local destination = targetPart.Position + Vector3.new(0, 1, 0)
							local direction = (destination - origin).Unit
							local distance = (destination - origin).Magnitude

							aimRaycastParams.FilterDescendantsInstances = { char, bloodMan }
							local rawRaycastResult = workspace:Raycast(origin, direction * distance, aimRaycastParams)

							if rawRaycastResult then
								humanoid.AutoRotate = not RotationConfig.Enabled
							else
								humanoid.AutoRotate = false
								hrp.CFrame =
									CFrame.new(hrp.Position, Vector3.new(destination.X, hrp.Position.Y, destination.Z))
							end
						else
							humanoid.AutoRotate = true
						end
					else
						humanoid.AutoRotate = true
					end
				end
			end
		end

		if not Config.PlayerESP then
			for _, data in pairs(ESPCache) do
				if data.Line then
					data.Line.Visible = false
				end
				if data.Billboard then
					data.Billboard.Enabled = false
				end
			end
			return
		end

		local vpSize = Cam.ViewportSize
		local screenMidX = vpSize.X / 2
		local screenMaxY = vpSize.Y

		for player, data in pairs(ESPCache) do
			local char = player.Character
			if not char or not char.Parent then
				if data.Line then
					data.Line.Visible = false
				end
				if data.Billboard then
					data.Billboard.Enabled = false
				end
			else
				local targetPart = char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
				if not targetPart then
					if data.Line then
						data.Line.Visible = false
					end
					if data.Billboard then
						data.Billboard.Enabled = false
					end
				else
					local baseColor = (player.Team and player.TeamColor.Color) or Color3.fromRGB(0, 255, 0)
					local displayColor = baseColor
					if Config.RainbowESP then
						local hue = (tick() % 5) / 5
						displayColor = Color3.fromHSV(hue, 1, 1)
					end

					if Config.PlayerHighlight then
						local hl = char:FindFirstChild("PlayerHighlight")
						if not hl then
							hl = Instance.new("Highlight")
							hl.Name = "PlayerHighlight"
							hl.OutlineColor = Color3.fromRGB(255, 255, 255)
							hl.Parent = char
						end
						hl.FillColor = displayColor
					else
						if char:FindFirstChild("PlayerHighlight") then
							char.PlayerHighlight:Destroy()
						end
					end

					if Config.ShowNames or Config.ShowDistance then
						data.Billboard.Enabled = true
						local text = player.DisplayName
						if Config.ShowDistance then
							local dist = (targetPart.Position - Cam.CFrame.Position).Magnitude
							text = text .. string.format(" [%.0fm]", dist)
						end
						data.Label.Text = text
						data.Label.TextColor3 = displayColor
					else
						data.Billboard.Enabled = false
					end

					if Config.ShowTracers then
						local screenPos, onScreen = Cam:WorldToViewportPoint(targetPart.Position)
						if onScreen then
							local originY = Config.TracerFromTop and 0 or screenMaxY
							local p1 = Vector2.new(screenMidX, originY)
							local p2 = Vector2.new(screenPos.X, screenPos.Y)
							local dist = (p2 - p1).Magnitude
							local center = (p1 + p2) / 2
							local angle = math.deg(math.atan2(p2.Y - p1.Y, p2.X - p1.X))

							data.Line.Size = UDim2.new(0, dist, 0, 1)
							data.Line.Position = UDim2.new(0, center.X, 0, center.Y)
							data.Line.Rotation = angle
							data.Line.BackgroundColor3 = displayColor
							data.Line.Visible = true
						else
							data.Line.Visible = false
						end
					else
						data.Line.Visible = false
					end
				end
			end
		end
	end)

	local function rebuildNoclipParts(char)
		table.clear(noclipPartsCache)
		if not char then
			return
		end
		for _, v in ipairs(char:GetDescendants()) do
			if v:IsA("BasePart") then
				table.insert(noclipPartsCache, v)
			end
		end
	end
	if LPlr.Character then
		rebuildNoclipParts(LPlr.Character)
	end
	LPlr.CharacterAdded:Connect(function(char)
		task.defer(function()
			rebuildNoclipParts(char)
		end)
	end)
	if LPlr.Character then
		LPlr.Character.DescendantAdded:Connect(function(v)
			if v:IsA("BasePart") then
				table.insert(noclipPartsCache, v)
			end
		end)
	end
	LPlr.CharacterAdded:Connect(function(char)
		char.DescendantAdded:Connect(function(v)
			if v:IsA("BasePart") then
				table.insert(noclipPartsCache, v)
			end
		end)
	end)

	RS.Stepped:Connect(function()
		if Config.Noclip then
			for i = #noclipPartsCache, 1, -1 do
				local v = noclipPartsCache[i]
				if not v or not v.Parent then
					table.remove(noclipPartsCache, i)
				else
					if originalNoclipCollisions[v] == nil then
						originalNoclipCollisions[v] = v.CanCollide
					end
					v.CanCollide = false
				end
			end
		end
		if Config.AnchorOnly and LPlr.Character then
			local hrp = LPlr.Character:FindFirstChild("HumanoidRootPart")
			if hrp then
				hrp.Anchored = true
			end
		end
		if Config.FreezeSelf and LPlr.Character then
			local hrp = LPlr.Character:FindFirstChild("HumanoidRootPart")
			if hrp then
				hrp.Anchored = true
			end
			local humanoid = LPlr.Character:FindFirstChildOfClass("Humanoid")
			if humanoid then
				local animator = humanoid:FindFirstChildOfClass("Animator")
				if animator then
					for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
						if track.Speed ~= 0 then
							cachedAnimationSpeeds[track] = track.Speed
							track:AdjustSpeed(0)
						end
					end
				end
			end
		end
	end)

	UIS.JumpRequest:Connect(function()
		if Config.InfJump and LPlr.Character then
			local h = LPlr.Character:FindFirstChildOfClass("Humanoid")
			if h then
				h:ChangeState("Jumping")
			end
		end
	end)

	local creatorChecked = {}
	task.spawn(function()
		while true do
			for _, obj in pairs(workspace:GetDescendants()) do
				if obj:IsA("Model") and obj.Name == "baloksxin_real" and not creatorChecked[obj] then
					ApplyBKUCreatorESP(obj)
					creatorChecked[obj] = true
				end
			end
			task.wait(15)
		end
	end)
end

task.spawn(function()
	local originalSizes = {}
	while true do
		if Config.ExpandCollision then
			for _, p in ipairs(Players:GetPlayers()) do
				if p ~= LPlr and p.Character then
					local hrp = p.Character:FindFirstChild("HumanoidRootPart")
					if hrp and hrp:IsA("BasePart") then
						if not originalSizes[hrp] then
							originalSizes[hrp] = hrp.Size
						end
						hrp.Size = Vector3.new(Config.CollisionSize, Config.CollisionSize, Config.CollisionSize)
						hrp.CanCollide = true
						local visualBox = hrp:FindFirstChild("CollisionVisual")
						if Config.ShowCollisionBox then
							if not visualBox then
								visualBox = Instance.new("Part")
								visualBox.Name = "CollisionVisual"
								visualBox.Size = Vector3.new(Config.CollisionSize, Config.CollisionSize, Config.CollisionSize)
								visualBox.Anchored = false
								visualBox.CanCollide = false
								visualBox.Transparency = 0.6
								visualBox.Material = Enum.Material.ForceField
								visualBox.Color = Color3.fromRGB(100, 180, 230)
								visualBox.CFrame = hrp.CFrame
								local weld = Instance.new("WeldConstraint")
								weld.Part0 = hrp
								weld.Part1 = visualBox
								weld.Parent = visualBox
								visualBox.Parent = hrp
							end
							visualBox.Size = Vector3.new(Config.CollisionSize, Config.CollisionSize, Config.CollisionSize)
						else
							if visualBox then
								visualBox:Destroy()
							end
						end
					end
				end
			end
		else
			for hrp, size in pairs(originalSizes) do
				if hrp and hrp.Parent then
					hrp.Size = size
					local visualBox = hrp:FindFirstChild("CollisionVisual")
					if visualBox then
						visualBox:Destroy()
					end
				end
			end
			table.clear(originalSizes)
		end
		task.wait(0.5)
	end
end)

task.spawn(function()
	while true do
		local hue = (tick() % 5) / 5
		local rainbowCol = Color3.fromHSV(hue, 1, 1)
		local camPos = Cam and Cam.CFrame.Position or Vector3.new()

		if Config.MonkeyESP then
			for hl, parent in pairs(MonkeyESPCache) do
				if not hl.Parent or not parent or not parent.Parent then
					MonkeyESPCache[hl] = nil
				else
					local col = Config.MonsterRainbow and rainbowCol or Color3.fromRGB(255, 60, 0)
					hl.FillColor = col
					local textEsp = parent:FindFirstChild("Monkey_Text_ESP")
					if textEsp then
						local label = textEsp:FindFirstChildOfClass("TextLabel")
						if label then
							label.TextColor3 = col
							if Config.MonsterShowDistance and parent:IsA("Model") then
								local part = parent:FindFirstChild("HumanoidRootPart") or parent:FindFirstChildOfClass("BasePart")
								if part then
									label.Text = parent.Name .. string.format(" [%.0fm]", (part.Position - camPos).Magnitude)
								end
							end
						end
					end
				end
			end
		end

		if Config.ScrapESP then
			for box, parent in pairs(ScrapESPCache) do
				if not box.Parent or not parent or not parent.Parent then
					ScrapESPCache[box] = nil
				else
					local col = Config.ScrapRainbow and rainbowCol or Color3.fromRGB(255, 215, 0)
					box.Color3 = col
					local textEsp = parent:FindFirstChild("Scrap_Text_ESP")
					if textEsp then
						local label = textEsp:FindFirstChildOfClass("TextLabel")
						if label then
							label.TextColor3 = col
							if Config.ScrapShowDistance and parent:IsA("BasePart") then
								label.Text = parent.Name .. string.format(" [%.0fm]", (parent.Position - camPos).Magnitude)
							end
						end
					end
				end
			end
		end

		if Config.RecyclerESP then
			for box, parent in pairs(RecyclerESPCache) do
				if not box.Parent or not parent or not parent.Parent then
					RecyclerESPCache[box] = nil
				else
					local col = Config.RecyclerRainbow and rainbowCol or Color3.fromRGB(0, 255, 100)
					box.Color3 = col
					local textEsp = parent:FindFirstChild("Recycler_Text_ESP")
					if textEsp then
						local label = textEsp:FindFirstChildOfClass("TextLabel")
						if label then
							label.TextColor3 = col
							if Config.RecyclerShowDistance then
								local part = parent:IsA("BasePart") and parent or parent:FindFirstChildOfClass("BasePart")
								if part then
									label.Text = "Recycler" .. string.format(" [%.0fm]", (part.Position - camPos).Magnitude)
								end
							end
						end
					end
				end
			end
		end

		if Config.LiquidESP then
			for hl, parent in pairs(LiquidESPCache) do
				if not hl.Parent or not parent or not parent.Parent then
					LiquidESPCache[hl] = nil
				else
					local col = Config.LiquidRainbow and rainbowCol or Color3.fromRGB(0, 150, 255)
					hl.FillColor = col
					local textEsp = parent:FindFirstChild("Liquid_Text_ESP")
					if textEsp then
						local label = textEsp:FindFirstChildOfClass("TextLabel")
						if label then
							label.TextColor3 = col
							if Config.LiquidShowDistance then
								local part = parent:IsA("BasePart") and parent or parent:FindFirstChildOfClass("BasePart")
								if part then
									label.Text = "Liquid" .. string.format(" [%.0fm]", (part.Position - camPos).Magnitude)
								end
							end
						end
					end
				end
			end
		end

		task.wait(0.3)
	end
end)

task.spawn(function()
	while true do
		if Config.CandyESP then
			local hrp = LPlr.Character and LPlr.Character:FindFirstChild("HumanoidRootPart")
			local candiesFolder = workspace:FindFirstChild("Candies")
			if candiesFolder then
				for _, obj in ipairs(candiesFolder:GetChildren()) do
					if obj.Name == "Candy" and not CandyESPCache[obj] then
						CreateCandyESP(obj)
					end
				end
			end
			if Config.CandyShowDistance and hrp then
				for obj, label in pairs(CandyESPCache) do
					if not obj.Parent then
						CandyESPCache[obj] = nil
					elseif label and label.Parent then
						local pos = obj:IsA("BasePart") and obj.Position or (obj:IsA("Model") and obj:GetPivot().Position)
						if pos then
							local col = Config.CandyRainbow and Color3.fromHSV((tick() % 5) / 5, 1, 1) or Color3.fromRGB(255, 100, 200)
							label.TextColor3 = col
							label.Text = string.format("Candy [%.0fm]", (pos - hrp.Position).Magnitude)
							local hl = obj:FindFirstChild("Candy_Highlight_ESP")
							if hl then hl.FillColor = col end
						end
					end
				end
			elseif Config.CandyRainbow then
				local col = Color3.fromHSV((tick() % 5) / 5, 1, 1)
				for obj, label in pairs(CandyESPCache) do
					if not obj.Parent then
						CandyESPCache[obj] = nil
					else
						if label then label.TextColor3 = col end
						local hl = obj:FindFirstChild("Candy_Highlight_ESP")
						if hl then hl.FillColor = col end
					end
				end
			end
		end
		task.wait(0.5)
	end
end)

task.spawn(function()
	while true do
		if Config.DisableGusBlind then
			setPlayerLocalScriptEnabled("GusBlind", false)
		end
		if Config.DisableDusAura then
			setPlayerLocalScriptEnabled("DusAura", false)
		end
		if Config.DisableKusBlur then
			setPlayerLocalScriptEnabled("NãoChoraxkus", false)
		end
		if Config.DisableJohnBlur then
			setPlayerLocalScriptEnabled("NãoChorax", false)
		end
		if Config.DisableBloodmanRed then
			setPlayerLocalScriptEnabled("NãoChorax2", false)
		end
		task.wait(1)
	end
end)

task.spawn(InitializeScript)

OrionLib:Init()