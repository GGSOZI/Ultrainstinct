-- Ultra Instinct (executor version)
-- Converted from the Studio LocalScript: run it with your executor, then equip
-- "Ultra Instinct" or "Super Saiyan Blue" from the toolbar at the bottom of the screen.
-- Running it again cleanly replaces the old copy.

local _genv = (getgenv and getgenv()) or _G
if _genv.UltraInstinctCleanup then pcall(_genv.UltraInstinctCleanup) end
local _conns = {}
local function tc(c) table.insert(_conns, c) return c end
do
	local lp = game:GetService("Players").LocalPlayer
	local pg = lp:FindFirstChild("PlayerGui")
	-- remove copies left over from a Studio/older run
	for _, name in ipairs({ "AbilityGui", "CutsceneGui", "ToolbarGui" }) do
		local g = pg and pg:FindFirstChild(name)
		if g then g:Destroy() end
	end
	for _, container in ipairs({ lp:FindFirstChildOfClass("Backpack"), lp.Character }) do
		if container then
			for _, name in ipairs({ "Ultra Instinct", "Super Saiyan Blue" }) do
				local t = container:FindFirstChild(name)
				if t and t:IsA("Tool") then t:Destroy() end
			end
		end
	end
end
_genv.UltraInstinctCleanup = function()
	for _, c in ipairs(_conns) do pcall(function() c:Disconnect() end) end
	table.clear(_conns)
	local lp = game:GetService("Players").LocalPlayer
	local pg = lp:FindFirstChild("PlayerGui")
	for _, name in ipairs({ "AbilityGui", "CutsceneGui", "ToolbarGui" }) do
		local g = pg and pg:FindFirstChild(name)
		if g then g:Destroy() end
	end
	for _, container in ipairs({ lp:FindFirstChildOfClass("Backpack"), lp.Character }) do
		if container then
			for _, name in ipairs({ "Ultra Instinct", "Super Saiyan Blue" }) do
				local t = container:FindFirstChild(name)
				if t and t:IsA("Tool") then t:Destroy() end
			end
		end
	end
	pcall(function() game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.All, true) end)
	_genv.UltraInstinctCleanup = nil
end
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Debris = game:GetService("Debris")
local SoundService = game:GetService("SoundService")
local StarterGui = game:GetService("StarterGui")
local ContentProvider = game:GetService("ContentProvider")
local Lighting = game:GetService("Lighting")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera
local playerGui = player:WaitForChild("PlayerGui")

local TOOL_NAME = "Ultra Instinct"

local SOUND_BANK = {
	click = { { id = "rbxasset://sounds/electronicpingshort.wav", speed = 1.3, vol = 0.8 } },
	borders = { { id = "rbxasset://sounds/Rocket whoosh 01.wav", speed = 0.7, vol = 0.5 } },

	quake = {
		{ id = "rbxasset://sounds/bass.wav", speed = 0.35, vol = 1.3 },
	},
	rockLift = {
		{ id = "rbxasset://sounds/collide.wav", speed = 0.9, vol = 0.5 },
		{ id = "rbxasset://sounds/snap.mp3", speed = 0.7, vol = 0.5 },
	},
	rockBlast = {
		{ id = "rbxasset://sounds/impact_explosion_03.mp3", speed = 1.3, vol = 0.8 },
	},

	orbAppear = {
		{ id = "rbxassetid://6140509653", speed = 1.3, vol = 0.9 },
		{ id = "rbxasset://sounds/electronicpingshort.wav", speed = 0.6, vol = 1 },
	},
	orbSwell = {
		{ id = "rbxassetid://6140509653", speed = 0.6, vol = 1 },
		{ id = "rbxasset://sounds/bass.wav", speed = 0.5, vol = 0.9 },
	},
	orbShimmer = {
		{ id = "rbxasset://sounds/electronicpingshort.wav", speed = 2.2, vol = 0.7 },
		{ id = "rbxasset://sounds/snap.mp3", speed = 2, vol = 0.6 },
	},
	orbPop = {
		{ id = "rbxasset://sounds/electronicpingshort.wav", speed = 1.1, vol = 0.9 },
		{ id = "rbxasset://sounds/snap.mp3", speed = 1.2, vol = 0.8 },
	},
	orbHum = {
		{ id = "rbxassetid://6140509653", speed = 0.9, vol = 0.6 },
		{ id = "rbxasset://sounds/electronicpingshort.wav", speed = 0.4, vol = 0.7 },
	},
	orbFade = {
		{ id = "rbxasset://sounds/electronicpingshort.wav", speed = 1.8, vol = 0.6 },
		{ id = "rbxasset://sounds/snap.mp3", speed = 1.6, vol = 0.5 },
	},
	orbVanish = {
		{ id = "rbxassetid://6140509653", speed = 1.8, vol = 0.8 },
		{ id = "rbxasset://sounds/snap.mp3", speed = 0.8, vol = 1 },
	},
	charge = {
		{ id = "rbxassetid://6140509653", speed = 0.7, vol = 0.9 },
		{ id = "rbxasset://sounds/Rocket whoosh 01.wav", speed = 0.5, vol = 0.7 },
	},

	flash = {
		{ id = "rbxassetid://4418405082", speed = 1, vol = 1.2 },
		{ id = "rbxasset://sounds/impact_explosion_03.mp3", speed = 0.9, vol = 1.2 },
	},
	shockwave = {
		{ id = "rbxassetid://165970126", speed = 0.9, vol = 1.2 },
		{ id = "rbxasset://sounds/impact_explosion_03.mp3", speed = 0.6, vol = 1.2 },
	},
	launch = {
		{ id = "rbxasset://sounds/Rocket whoosh 01.wav", speed = 0.75, vol = 1.1 },
	},
	beam = { { id = "rbxasset://sounds/bass.wav", speed = 0.6, vol = 1 } },
	beamHum = {
		{ id = "rbxassetid://6140509653", speed = 0.6, vol = 0.5 },
		{ id = "rbxasset://sounds/electronicpingshort.wav", speed = 0.25, vol = 0.6 },
	},
	crackle = {
		{ id = "rbxassetid://6140509653", speed = 2.2, vol = 0.35 },
		{ id = "rbxasset://sounds/electronicpingshort.wav", speed = 2.2, vol = 0.4 },
		{ id = "rbxasset://sounds/snap.mp3", speed = 1.8, vol = 0.4 },
	},
	gust = { { id = "rbxasset://sounds/Rocket whoosh 01.wav", speed = 0.4, vol = 0.35 } },
	surge = {
		{ id = "rbxassetid://6140509653", speed = 0.9, vol = 0.9 },
		{ id = "rbxasset://sounds/Rocket whoosh 01.wav", speed = 0.5, vol = 0.8 },
	},
	thin = {
		{ id = "rbxassetid://6140509653", speed = 0.4, vol = 0.7 },
		{ id = "rbxasset://sounds/bass.wav", speed = 0.4, vol = 0.7 },
	},
	fade = { { id = "rbxasset://sounds/Rocket whoosh 01.wav", speed = 0.5, vol = 0.8 } },

	auraBurst = {
		{ id = "rbxassetid://6140509653", speed = 1.2, vol = 1.1 },
		{ id = "rbxasset://sounds/impact_explosion_03.mp3", speed = 1.6, vol = 0.9 },
	},
	camMove = { { id = "rbxasset://sounds/Rocket whoosh 01.wav", speed = 0.6, vol = 0.6 } },
	burst = {
		{ id = "rbxassetid://165970126", speed = 1.4, vol = 0.7 },
		{ id = "rbxasset://sounds/impact_explosion_03.mp3", speed = 1.5, vol = 0.7 },
	},
	transform = {
		{ id = "rbxassetid://6140509653", speed = 1, vol = 1.1 },
		{ id = "rbxasset://sounds/impact_explosion_03.mp3", speed = 1.4, vol = 0.8 },
	},
	powerDown = {
		{ id = "rbxassetid://6140509653", speed = 1.3, vol = 0.9 },
		{ id = "rbxasset://sounds/electronicpingshort.wav", speed = 1.4, vol = 0.9 },
	},
	powerDownLow = {
		{ id = "rbxasset://sounds/bass.wav", speed = 0.6, vol = 1 },
	},
	powerDownWhoosh = {
		{ id = "rbxasset://sounds/Rocket whoosh 01.wav", speed = 0.9, vol = 0.6 },
	},
	powerDownEnd = {
		{ id = "rbxasset://sounds/snap.mp3", speed = 0.6, vol = 0.7 },
		{ id = "rbxasset://sounds/electronicpingshort.wav", speed = 0.5, vol = 0.7 },
	},

	chargeStart = {
		{ id = "rbxassetid://4418405082", speed = 1.7, vol = 0.6 },
		{ id = "rbxasset://sounds/impact_explosion_03.mp3", speed = 1.7, vol = 0.6 },
	},
	chargeLoop = {
		{ id = "rbxassetid://6140509653", speed = 0.9, vol = 0.8 },
		{ id = "rbxasset://sounds/bass.wav", speed = 0.7, vol = 0.9 },
	},
	chargeRing = {
		{ id = "rbxassetid://165970126", speed = 1.9, vol = 0.5 },
		{ id = "rbxasset://sounds/Rocket whoosh 01.wav", speed = 0.6, vol = 0.7 },
	},
	chargeStop = {
		{ id = "rbxassetid://6140509653", speed = 0.5, vol = 0.8 },
		{ id = "rbxasset://sounds/snap.mp3", speed = 0.5, vol = 0.7 },
	},

	crackGrow = {
		{ id = "rbxassetid://165970126", speed = 0.5, vol = 0.8 },
		{ id = "rbxasset://sounds/collide.wav", speed = 0.45, vol = 0.9 },
	},
	uiClick = {
		{ id = "rbxasset://sounds/electronicpingshort.wav", speed = 1.5, vol = 0.6 },
	},
	craterBurst = {
		{ id = "rbxassetid://165970126", speed = 1.1, vol = 0.9 },
		{ id = "rbxasset://sounds/impact_explosion_03.mp3", speed = 1.2, vol = 0.9 },
	},
	forceUp = {
		{ id = "rbxassetid://6140509653", speed = 1.2, vol = 0.9 },
		{ id = "rbxasset://sounds/electronicpingshort.wav", speed = 1.2, vol = 0.9 },
	},
	rockFall = {
		{ id = "rbxasset://sounds/collide.wav", speed = 0.7, vol = 0.8 },
		{ id = "rbxasset://sounds/snap.mp3", speed = 0.6, vol = 0.7 },
	},

	kaiOn = {
		{ id = "rbxassetid://6140509653", speed = 0.9, vol = 1 },
		{ id = "rbxasset://sounds/impact_explosion_03.mp3", speed = 1.3, vol = 0.8 },
	},
	kaiOff = {
		{ id = "rbxassetid://6140509653", speed = 0.6, vol = 0.8 },
		{ id = "rbxasset://sounds/Rocket whoosh 01.wav", speed = 0.6, vol = 0.8 },
	},
	kaiClick = {
		{ id = "rbxasset://sounds/electronicpingshort.wav", speed = 1.6, vol = 0.7 },
	},
	kaiBurst = {
		{ id = "rbxassetid://4418405082", speed = 1.3, vol = 0.9 },
		{ id = "rbxasset://sounds/impact_explosion_03.mp3", speed = 1.1, vol = 0.9 },
	},
	kaiLoop = {
		{ id = "rbxassetid://6140509653", speed = 0.6, vol = 0.6 },
		{ id = "rbxasset://sounds/bass.wav", speed = 0.6, vol = 0.8 },
	},
	kaiPulse = {
		{ id = "rbxasset://sounds/bass.wav", speed = 1.2, vol = 0.8 },
		{ id = "rbxasset://sounds/collide.wav", speed = 0.6, vol = 0.8 },
	},
	kaiDown = {
		{ id = "rbxasset://sounds/Rocket whoosh 01.wav", speed = 0.5, vol = 0.9 },
	},

	dodge = {
		{ id = "rbxasset://sounds/swordslash.wav", speed = 1.3, vol = 0.9 },
		{ id = "rbxasset://sounds/Rocket whoosh 01.wav", speed = 1.5, vol = 0.7 },
	},
	dodgeRing = {
		{ id = "rbxasset://sounds/snap.mp3", speed = 1.4, vol = 0.6 },
		{ id = "rbxasset://sounds/electronicpingshort.wav", speed = 1.6, vol = 0.6 },
	},
	dodgeFlash = {
		{ id = "rbxassetid://6140509653", speed = 1.7, vol = 0.8 },
		{ id = "rbxasset://sounds/electronicpingshort.wav", speed = 1.4, vol = 0.8 },
	},
	dodgeFade = {
		{ id = "rbxassetid://6140509653", speed = 0.8, vol = 0.5 },
		{ id = "rbxasset://sounds/Rocket whoosh 01.wav", speed = 0.9, vol = 0.4 },
	},
}

local resolved = {}
local pendingSounds = 0

for key, list in pairs(SOUND_BANK) do
	pendingSounds += 1
	task.spawn(function()
		for _, option in ipairs(list) do
			local test = Instance.new("Sound")
			test.SoundId = option.id
			local ok = false
			pcall(function()
				ContentProvider:PreloadAsync({ test }, function(_, status)
					if status == Enum.AssetFetchStatus.Success then ok = true end
				end)
			end)
			test:Destroy()
			if ok then
				resolved[key] = option
				break
			end
		end
		pendingSounds -= 1
	end)
end

local trackSounds = false
local trackedSounds = {}

local function playSound(key, volumeMul, looped, speedMul)
	local option = resolved[key]
	if not option then return nil end
	local s = Instance.new("Sound")
	s.SoundId = option.id
	s.Volume = (option.vol or 1) * (volumeMul or 1)
	s.PlaybackSpeed = (option.speed or 1) * (speedMul or 1)
	s.Looped = looped or false
	s.Parent = SoundService
	s:Play()
	if not looped then Debris:AddItem(s, 15) end
	s:SetAttribute("UIFx", true)
	if trackSounds and not looped then table.insert(trackedSounds, s) end
	return s
end

local function prepSound(key, volumeMul, speedMul)
	local option = resolved[key]
	if not option then return nil end
	local s = Instance.new("Sound")
	s.SoundId = option.id
	s.Volume = (option.vol or 1) * (volumeMul or 1)
	s.PlaybackSpeed = (option.speed or 1) * (speedMul or 1)
	s.Parent = SoundService
	s:SetAttribute("UIFx", true)
	if trackSounds then table.insert(trackedSounds, s) end
	Debris:AddItem(s, 30)
	return s
end

local function tw(obj, t, props, style, dir)
	local tween = TweenService:Create(obj, TweenInfo.new(t, style or Enum.EasingStyle.Sine, dir or Enum.EasingDirection.InOut), props)
	tween:Play()
	return tween
end

local function fadeOutSound(s, t)
	if not s then return end
	tw(s, t, { Volume = 0 })
	Debris:AddItem(s, t + 0.1)
end

local function endCutsceneSounds()
	trackSounds = false
	local function cut(snd)
		if snd and snd.Parent then
			TweenService:Create(snd, TweenInfo.new(0.2), { Volume = 0 }):Play()
			Debris:AddItem(snd, 0.25)
		end
	end
	for _, snd in ipairs(trackedSounds) do cut(snd) end
	table.clear(trackedSounds)
	for _, snd in ipairs(SoundService:GetChildren()) do
		if snd:IsA("Sound") and snd:GetAttribute("UIFx") then cut(snd) end
	end
end

local function fadeInSound(s, key, t)
	if not s or not resolved[key] then return end
	tw(s, t, { Volume = resolved[key].vol or 1 })
end

local gui = Instance.new("ScreenGui")
gui.Name = "AbilityGui"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 5
gui.Parent = playerGui

local function makeButton(text, anchor, pos)
	local b = Instance.new("TextButton")
	b.Text = text
	b.AnchorPoint = anchor
	b.Position = pos
	b.Size = UDim2.new(0, 130, 0, 48)
	b.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
	b.BackgroundTransparency = 0.15
	b.TextColor3 = Color3.fromRGB(235, 240, 255)
	b.Font = Enum.Font.GothamBold
	b.TextSize = 18
	b.Visible = false
	b.Parent = gui
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 10)
	local st = Instance.new("UIStroke", b)
	st.Color = Color3.fromRGB(200, 215, 255)
	st.Thickness = 2
	return b
end

local activateBtn = makeButton("ACTIVATE", Vector2.new(1, 0), UDim2.new(1, -20, 0, 64))
local ssbBtn = makeButton("ACTIVATE", Vector2.new(1, 0), UDim2.new(1, -20, 0, 64))
local dodgeBtn = makeButton("DODGE", Vector2.new(0, 0), UDim2.new(0, 20, 0, 64))
local powerBtn = makeButton("POWER DOWN", Vector2.new(1, 0), UDim2.new(1, -20, 0, 64))
powerBtn.Size = UDim2.new(0, 160, 0, 48)

local chargeBtn = makeButton("CHARGE", Vector2.new(0.5, 0), UDim2.new(1, -100, 0, 166))
chargeBtn.Size = UDim2.new(0, 64, 0, 64)
chargeBtn.TextSize = 13
chargeBtn:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(0, 4)

local forceBtn = makeButton("FORCE\n0", Vector2.new(0.5, 0), UDim2.new(1, -100, 0, 238))
forceBtn.Size = UDim2.new(0, 64, 0, 64)
forceBtn.TextSize = 13
forceBtn:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(0, 4)

local kaiButtons = {}
for _, info in ipairs({ { 5, -130 }, { 10, -75 }, { 20, -20 } }) do
	local b = makeButton("x" .. info[1], Vector2.new(1, 0), UDim2.new(1, info[2], 0, 118))
	b.Size = UDim2.new(0, 50, 0, 40)
	b.TextSize = 16
	kaiButtons[info[1]] = b
end

local cutGui = Instance.new("ScreenGui")
cutGui.Name = "CutsceneGui"
cutGui.ResetOnSpawn = false
cutGui.IgnoreGuiInset = true
cutGui.DisplayOrder = 100
cutGui.Parent = playerGui

local blackFrame = Instance.new("Frame")
blackFrame.Size = UDim2.fromScale(1, 1)
blackFrame.BackgroundColor3 = Color3.new(0, 0, 0)
blackFrame.BackgroundTransparency = 1
blackFrame.BorderSizePixel = 0
blackFrame.ZIndex = 1
blackFrame.Parent = cutGui

local function makeBar(anchorY)
	local f = Instance.new("Frame")
	f.AnchorPoint = Vector2.new(0, anchorY)
	f.Position = UDim2.fromScale(0, anchorY)
	f.Size = UDim2.new(1, 0, 0, 0)
	f.BackgroundColor3 = Color3.new(0, 0, 0)
	f.BorderSizePixel = 0
	f.ZIndex = 5
	f.Parent = cutGui
	return f
end
local topBar, bottomBar = makeBar(0), makeBar(1)

local flashFrame = Instance.new("Frame")
flashFrame.Size = UDim2.fromScale(1, 1)
flashFrame.BackgroundColor3 = Color3.new(1, 1, 1)
flashFrame.BackgroundTransparency = 1
flashFrame.BorderSizePixel = 0
flashFrame.ZIndex = 10
flashFrame.Parent = cutGui

local camVal = Instance.new("CFrameValue")
local shakeVal = Instance.new("NumberValue")

local function startCamera()
	camera.CameraType = Enum.CameraType.Scriptable
	RunService:BindToRenderStep("CutsceneCam", Enum.RenderPriority.Camera.Value + 1, function()
		local s = shakeVal.Value
		camera.CFrame = camVal.Value * CFrame.new((math.random() - 0.5) * s, (math.random() - 0.5) * s, 0)
	end)
end

local function stopCamera(hum)
	pcall(function() RunService:UnbindFromRenderStep("CutsceneCam") end)
	camera.CameraType = Enum.CameraType.Custom
	if hum then camera.CameraSubject = hum end
	camera.FieldOfView = 70
	shakeVal.Value = 0
end

local function setLocalHidden(char, amount)
	for _, d in ipairs(char:GetDescendants()) do
		if d:IsA("BasePart") then d.LocalTransparencyModifier = amount end
	end
end

local lightFx = nil
local function createLightingFx()
	local cc = Instance.new("ColorCorrectionEffect")
	cc.Name = "CutsceneCC"
	cc.Parent = Lighting

	local blur = Instance.new("BlurEffect")
	blur.Name = "CutsceneBlur"
	blur.Size = 0
	blur.Parent = Lighting

	local rays = Instance.new("SunRaysEffect")
	rays.Name = "CutsceneRays"
	rays.Intensity = 0
	rays.Spread = 1
	rays.Parent = Lighting

	lightFx = { cc = cc, blur = blur, rays = rays }
end

local function destroyLightingFx()
	if lightFx then
		for _, e in pairs(lightFx) do e:Destroy() end
		lightFx = nil
	end
end

local savedHair = {}
local powerHairSaved = {}

local function applyHair(char)
	table.clear(savedHair)
	for _, acc in ipairs(char:GetChildren()) do
		if acc:IsA("Accessory") and acc.AccessoryType == Enum.AccessoryType.Hair then
			local handle = acc:FindFirstChild("Handle")
			if handle then
				local saved = { handle = handle, color = handle.Color, meshes = {} }
				if handle:IsA("MeshPart") then
					saved.texture = handle.TextureID
					handle.TextureID = ""
				end
				for _, d in ipairs(handle:GetChildren()) do
					if d:IsA("SpecialMesh") then
						table.insert(saved.meshes, { mesh = d, tex = d.TextureId, vc = d.VertexColor })
						d.TextureId = ""
						d.VertexColor = Vector3.new(0.05, 0.05, 0.05)
					end
				end
				table.insert(savedHair, saved)
				handle.Color = Color3.fromRGB(10, 10, 10)
			end
		end
	end
end

local auraPulse = nil

local function applyAura(char, whiteAura)
	local DEEP = Color3.fromRGB(10, 25, 110)
	local MID = Color3.fromRGB(25, 55, 190)
	local EDGE = Color3.fromRGB(70, 120, 255)
	if whiteAura == "cyan" then
		DEEP = Color3.fromRGB(0, 120, 200)
		MID = Color3.fromRGB(0, 205, 255)
		EDGE = Color3.fromRGB(160, 245, 255)
	elseif whiteAura then
		DEEP = Color3.fromRGB(225, 232, 255)
		MID = Color3.new(1, 1, 1)
		EDGE = Color3.new(1, 1, 1)
	end

	for _, part in ipairs(char:GetChildren()) do
		if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
			local haze = Instance.new("ParticleEmitter")
			haze.Name = "Aura"
			haze.Texture = "rbxasset://textures/particles/smoke_main.dds"
			haze.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, MID),
				ColorSequenceKeypoint.new(1, DEEP),
			})
			haze.LightEmission = 0.7
			haze.LightInfluence = 0
			haze.Size = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1.6),
				NumberSequenceKeypoint.new(1, 3.2),
			})
			haze.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.55),
				NumberSequenceKeypoint.new(1, 1),
			})
			haze.Rotation = NumberRange.new(0, 360)
			haze.RotSpeed = NumberRange.new(-25, 25)
			haze.Lifetime = NumberRange.new(0.9, 1.4)
			haze.Rate = 12
			haze.Speed = NumberRange.new(0.5, 1.5)
			haze.Acceleration = Vector3.new(0, 3, 0)
			haze.SpreadAngle = Vector2.new(180, 180)
			haze.EmissionDirection = Enum.NormalId.Top
			haze.Parent = part
		end
	end

	local torso = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
	if torso then
		local sparks = Instance.new("ParticleEmitter")
		sparks.Name = "Aura"
		sparks.Texture = "rbxasset://textures/particles/sparkles_main.dds"
		sparks.Color = ColorSequence.new(EDGE, MID)
		sparks.LightEmission = 1
		sparks.LightInfluence = 0
		sparks.Size = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.5),
			NumberSequenceKeypoint.new(1, 0),
		})
		sparks.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(1, 1),
		})
		sparks.Lifetime = NumberRange.new(1, 1.8)
		sparks.Rate = 22
		sparks.Speed = NumberRange.new(3, 7)
		sparks.Acceleration = Vector3.new(0, 4, 0)
		sparks.SpreadAngle = Vector2.new(60, 60)
		sparks.EmissionDirection = Enum.NormalId.Top
		sparks.Parent = torso
	end

	local glow = Instance.new("Highlight")
	glow.Name = "AuraGlow"
	glow.FillColor = DEEP
	glow.OutlineColor = EDGE
	glow.FillTransparency = 0.8
	glow.OutlineTransparency = 0.25
	glow.DepthMode = Enum.HighlightDepthMode.Occluded
	glow.Adornee = char
	glow.Parent = char
	auraPulse = TweenService:Create(glow, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
		FillTransparency = 0.9,
		OutlineTransparency = 0.5,
	})
	auraPulse:Play()

	local root = char:FindFirstChild("HumanoidRootPart")
	if root then
		local light = Instance.new("PointLight")
		light.Name = "AuraLight"
		light.Color = (whiteAura == "cyan" and Color3.fromRGB(0, 200, 255)) or (whiteAura and Color3.new(1, 1, 1)) or Color3.fromRGB(50, 90, 255)
		light.Brightness = 2
		light.Range = 15
		light.Parent = root
	end
end

local function applyGlowEyes(char)
	local head = char:FindFirstChild("Head")
	if not head then return end
	for _, side in ipairs({ -1, 1 }) do
		local eye = Instance.new("Part")
		eye.Name = "PowerEye"
		eye.Material = Enum.Material.Neon
		eye.Color = Color3.new(1, 1, 1)
		eye.Size = Vector3.new(0.22, 0.12, 0.05)
		eye.CanCollide = false
		eye.CanTouch = false
		eye.CanQuery = false
		eye.Massless = true
		eye.CastShadow = false
		eye.CFrame = head.CFrame * CFrame.new(side * 0.22, 0.1, -head.Size.Z / 2 - 0.02)
		eye.Parent = head
		local weld = Instance.new("WeldConstraint")
		weld.Part0 = head
		weld.Part1 = eye
		weld.Parent = eye
	end
	local eyeLight = Instance.new("PointLight")
	eyeLight.Name = "EyeLight"
	eyeLight.Color = Color3.new(1, 1, 1)
	eyeLight.Brightness = 2
	eyeLight.Range = 7
	eyeLight.Parent = head
end

local function hairBegin(char)
	local saved = {}
	for _, acc in ipairs(char:GetChildren()) do
		if acc:IsA("Accessory") and acc.AccessoryType == Enum.AccessoryType.Hair then
			local handle = acc:FindFirstChild("Handle")
			if handle then
				local rec = { handle = handle, color = handle.Color, meshes = {} }
				if handle:IsA("MeshPart") then
					rec.texture = handle.TextureID
					handle.TextureID = ""
				end
				for _, d in ipairs(handle:GetChildren()) do
					if d:IsA("SpecialMesh") then
						table.insert(rec.meshes, { mesh = d, tex = d.TextureId, vc = d.VertexColor })
						d.TextureId = ""
					end
				end
				table.insert(saved, rec)
			end
		end
	end
	return saved
end

local function hairColorTo(saved, color, t, vertexColor)
	for _, rec in ipairs(saved) do
		if rec.handle.Parent then
			tw(rec.handle, t, { Color = color })
			for _, m in ipairs(rec.meshes) do
				if m.mesh.Parent then m.mesh.VertexColor = vertexColor end
			end
		end
	end
end

local function hairEnd(saved)
	for _, rec in ipairs(saved) do
		if rec.handle.Parent then
			rec.handle.Color = rec.color
			if rec.texture ~= nil and rec.handle:IsA("MeshPart") then rec.handle.TextureID = rec.texture end
			for _, m in ipairs(rec.meshes) do
				if m.mesh.Parent then
					m.mesh.TextureId = m.tex
					m.mesh.VertexColor = m.vc
				end
			end
		end
	end
end

local function clearFormInstant(char)
	if auraPulse then auraPulse:Cancel() auraPulse = nil end
	for _, h in ipairs(savedHair) do
		if h.handle and h.handle.Parent then
			h.handle.Color = h.color
			if h.texture ~= nil and h.handle:IsA("MeshPart") then h.handle.TextureID = h.texture end
			for _, m in ipairs(h.meshes) do
				if m.mesh and m.mesh.Parent then
					m.mesh.TextureId = m.tex
					m.mesh.VertexColor = m.vc
				end
			end
		end
	end
	table.clear(savedHair)
	for _, d in ipairs(char:GetDescendants()) do
		if (d:IsA("ParticleEmitter") and d.Name == "Aura") or (d:IsA("PointLight") and (d.Name == "AuraLight" or d.Name == "EyeLight"))
			or (d:IsA("Highlight") and d.Name == "AuraGlow") or (d:IsA("BasePart") and d.Name == "PowerEye") then
			d:Destroy()
		end
	end
end

local running = false
local transformed = false
local formState = "none"
local toolEquipped = false
local ssbEquipped = false
local kaiMode = 0
local resetKaioken
local poweringDown = false
local fx
local chargeFx = Instance.new("Folder")
chargeFx.Name = "ChargeFx"
chargeFx.Parent = workspace
local pulseConn
local rockConn
local activeSounds = {}
local addCracks, fadeCracks

local toolbarGui = Instance.new("ScreenGui")
toolbarGui.Name = "ToolbarGui"
toolbarGui.ResetOnSpawn = false
toolbarGui.IgnoreGuiInset = true
toolbarGui.DisplayOrder = 4
toolbarGui.Parent = playerGui

local toolbarFrame = Instance.new("Frame")
toolbarFrame.AnchorPoint = Vector2.new(0.5, 1)
toolbarFrame.Position = UDim2.new(0.5, 0, 1, -16)
toolbarFrame.Size = UDim2.new(0, 0, 0, 74)
toolbarFrame.AutomaticSize = Enum.AutomaticSize.X
toolbarFrame.BackgroundColor3 = Color3.new(0, 0, 0)
toolbarFrame.BackgroundTransparency = 0.2
toolbarFrame.Visible = false
toolbarFrame.Parent = toolbarGui
Instance.new("UICorner", toolbarFrame).CornerRadius = UDim.new(0, 16)
do
	local st = Instance.new("UIStroke", toolbarFrame)
	st.Color = Color3.new(1, 1, 1)
	st.Thickness = 1.5
	st.Transparency = 0.35
	local pad = Instance.new("UIPadding", toolbarFrame)
	pad.PaddingLeft = UDim.new(0, 8)
	pad.PaddingRight = UDim.new(0, 8)
	pad.PaddingTop = UDim.new(0, 8)
	pad.PaddingBottom = UDim.new(0, 8)
	local list = Instance.new("UIListLayout", toolbarFrame)
	list.FillDirection = Enum.FillDirection.Horizontal
	list.Padding = UDim.new(0, 8)
	list.SortOrder = Enum.SortOrder.LayoutOrder
	list.VerticalAlignment = Enum.VerticalAlignment.Center
end

local toolbarSlots = {}

local function toggleTool(tool)
	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not hum or hum.Health <= 0 or running then return end
	playSound("uiClick", 1)
	if tool.Parent == char then
		hum:UnequipTools()
	else
		hum:EquipTool(tool)
	end
end

local function refreshToolbar()
	for _, slot in ipairs(toolbarSlots) do
		if slot.button then slot.button:Destroy() end
	end
	table.clear(toolbarSlots)

	local char = player.Character
	local backpack = player:FindFirstChildOfClass("Backpack")
	local tools = {}
	for _, container in ipairs({ backpack, char }) do
		if container then
			for _, c in ipairs(container:GetChildren()) do
				if c:IsA("Tool") then table.insert(tools, c) end
			end
		end
	end
	table.sort(tools, function(a, b) return a.Name < b.Name end)

	for i, tool in ipairs(tools) do
		local equipped = char ~= nil and tool.Parent == char
		local b = Instance.new("TextButton")
		b.LayoutOrder = i
		b.Size = UDim2.new(0, 70, 0, 56)
		b.AutoButtonColor = false
		b.BackgroundColor3 = equipped and Color3.new(1, 1, 1) or Color3.fromRGB(14, 14, 14)
		b.Text = tool.Name
		b.Font = Enum.Font.GothamBold
		b.TextSize = 11
		b.TextWrapped = true
		b.TextColor3 = equipped and Color3.new(0, 0, 0) or Color3.new(1, 1, 1)
		b.Parent = toolbarFrame
		Instance.new("UICorner", b).CornerRadius = UDim.new(0, 10)
		local st = Instance.new("UIStroke", b)
		st.Color = Color3.new(1, 1, 1)
		st.Thickness = 1.5
		st.Transparency = equipped and 0 or 0.55

		local num = Instance.new("TextLabel")
		num.BackgroundTransparency = 1
		num.Position = UDim2.new(0, 6, 0, 2)
		num.Size = UDim2.new(0, 14, 0, 12)
		num.Text = tostring(i)
		num.Font = Enum.Font.GothamBold
		num.TextSize = 10
		num.TextXAlignment = Enum.TextXAlignment.Left
		num.TextColor3 = equipped and Color3.new(0, 0, 0) or Color3.fromRGB(170, 170, 170)
		num.Parent = b

		b.Activated:Connect(function() toggleTool(tool) end)
		table.insert(toolbarSlots, { tool = tool, button = b })
	end
	toolbarFrame.Visible = #tools > 0
end

local toolbarQueued = false
local function queueToolbarRefresh()
	if toolbarQueued then return end
	toolbarQueued = true
	task.defer(function()
		toolbarQueued = false
		refreshToolbar()
	end)
end

local watchedContainers = {}
local function watchContainer(container)
	if not container or watchedContainers[container] then return end
	watchedContainers[container] = true
	container.ChildAdded:Connect(queueToolbarRefresh)
	container.ChildRemoved:Connect(queueToolbarRefresh)
end

local function watchToolContainers()
	watchContainer(player:FindFirstChildOfClass("Backpack"))
	watchContainer(player.Character)
	queueToolbarRefresh()
end

tc(player.ChildAdded:Connect(function(c)
	if c:IsA("Backpack") then
		watchContainer(c)
		queueToolbarRefresh()
	end
end))
tc(player.CharacterAdded:Connect(function()
	task.wait(0.2)
	watchToolContainers()
end))
task.spawn(function()
	task.wait(0.5)
	watchToolContainers()
end)

tc(UserInputService.InputBegan:Connect(function(input, processed)
	if processed then return end
	local keys = {
		[Enum.KeyCode.One] = 1, [Enum.KeyCode.Two] = 2, [Enum.KeyCode.Three] = 3, [Enum.KeyCode.Four] = 4,
		[Enum.KeyCode.Five] = 5, [Enum.KeyCode.Six] = 6, [Enum.KeyCode.Seven] = 7, [Enum.KeyCode.Eight] = 8, [Enum.KeyCode.Nine] = 9,
	}
	local idx = keys[input.KeyCode]
	if idx and toolbarSlots[idx] then toggleTool(toolbarSlots[idx].tool) end
end))

local function disableDefaultBackpack()
	pcall(function() StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false) end)
end
task.spawn(function()
	for _ = 1, 8 do
		disableDefaultBackpack()
		task.wait(0.5)
	end
end)

local function hideCoreGui()
	StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, false)
	toolbarGui.Enabled = false
end
local function restoreCoreGui()
	StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, true)
	disableDefaultBackpack()
	toolbarGui.Enabled = true
end

local function track(s)
	if s then table.insert(activeSounds, s) end
	return s
end

local function makePart(shape, color, size, parent)
	local p = Instance.new("Part")
	p.Shape = shape
	p.Material = Enum.Material.Neon
	p.Color = color
	p.Size = size
	p.Anchored = true
	p.CanCollide = false
	p.CanTouch = false
	p.CanQuery = false
	p.CastShadow = false
	p.Parent = parent or fx
	return p
end

local UPRIGHT = CFrame.Angles(0, 0, math.rad(90))

local function ringWave(pos, maxR, dur, height, delay)
	task.delay(delay or 0, function()
		local host = fx or chargeFx
		if not host or not host.Parent then return end
		local folder = Instance.new("Folder")
		folder.Parent = host
		local N = 72
		local segs = {}
		for i = 1, N do
			segs[i] = makePart(Enum.PartType.Block, Color3.new(1, 1, 1), Vector3.new(1, height, 1), folder)
		end
		local t0 = os.clock()
		while host.Parent do
			local a = (os.clock() - t0) / dur
			if a >= 1 then break end
			local e = 1 - (1 - a) ^ 3
			local r = 3 + (maxR - 3) * e
			local tangent = (2 * math.pi * r / N) * 1.2
			local radial = 1.5 + 4 * (1 - a)
			local h = height * (1 - a * 0.6)
			for i, p in ipairs(segs) do
				local ang = (i / N) * math.pi * 2
				local dir = Vector3.new(math.cos(ang), 0, math.sin(ang))
				local at = pos + dir * r + Vector3.new(0, h / 2, 0)
				p.Size = Vector3.new(tangent, h, radial)
				p.CFrame = CFrame.lookAt(at, at + dir)
				p.Transparency = 0.05 + 0.95 * a ^ 1.5
			end
			RunService.Heartbeat:Wait()
		end
		folder:Destroy()
	end)
end

local function runCutscene(char, hum, root)
	hideCoreGui()
	trackSounds = true
	root.Anchored = true
	fx = Instance.new("Folder")
	fx.Name = "CutsceneFx"
	fx.Parent = workspace
	createLightingFx()

	local center = root.Position
	local look = root.CFrame.LookVector
	local rp = RaycastParams.new()
	rp.FilterType = Enum.RaycastFilterType.Exclude
	rp.FilterDescendantsInstances = { char, fx }
	local hit = workspace:Raycast(center, Vector3.new(0, -30, 0), rp)
	local ground = hit and hit.Position or (center - Vector3.new(0, 3, 0))

	blackFrame.BackgroundTransparency = 0
	playSound("borders", 1)
	tw(topBar, 0.6, { Size = UDim2.new(1, 0, 0.12, 0) })
	tw(bottomBar, 0.6, { Size = UDim2.new(1, 0, 0.12, 0) })
	setLocalHidden(char, 1)
	camVal.Value = CFrame.lookAt(center + look * 54 + Vector3.new(0, 26, 0), center + Vector3.new(0, 7, 0))
	camera.FieldOfView = 65
	startCamera()
	task.wait(2)
	blackFrame.BackgroundTransparency = 1

	local QUAKE = 5
	local groundColor = Color3.fromRGB(115, 105, 95)
	if hit and hit.Instance and hit.Instance:IsA("BasePart") then
		groundColor = hit.Instance.Color
	end

	local rocks = {}
	local function spawnRock(small)
		local ang = math.random() * math.pi * 2
		local dist = small and math.random(3, 50) or math.random(6, 45)
		local pos = center + Vector3.new(math.cos(ang) * dist, 0, math.sin(ang) * dist)
		local rr = workspace:Raycast(pos + Vector3.new(0, 25, 0), Vector3.new(0, -60, 0), rp)
		local y = rr and rr.Position.Y or ground.Y
		local base = small and math.random(15, 45) / 100 or math.random(50, 140) / 100
		local p = Instance.new("Part")
		p.Anchored = true
		p.CanCollide = false
		p.CanTouch = false
		p.CanQuery = false
		p.CastShadow = true
		p.Material = Enum.Material.Slate
		p.Color = groundColor:Lerp(Color3.fromRGB(70, 65, 60), 0.25 + math.random() * 0.4)
		p.Size = Vector3.new(base * (0.8 + math.random() * 0.5), base * (0.7 + math.random() * 0.4), base * (0.8 + math.random() * 0.5))
		local rot = CFrame.Angles(math.random() * 6, math.random() * 6, math.random() * 6)
		p.CFrame = CFrame.new(pos.X, y + base * 0.25, pos.Z) * rot
		p.Parent = fx
		table.insert(rocks, {
			part = p,
			base = p.Position,
			rot = rot,
			height = small and (4 + math.random() * 14) or (3 + math.random() * 9),
			delay = math.random() * 1.2,
			spin = Vector3.new(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5) * 3,
			phase = math.random() * 6,
		})
	end
	for _ = 1, 26 do spawnRock(false) end
	for _ = 1, 36 do spawnRock(true) end

	local dustPart = Instance.new("Part")
	dustPart.Anchored = true
	dustPart.CanCollide = false
	dustPart.CanTouch = false
	dustPart.CanQuery = false
	dustPart.Transparency = 1
	dustPart.Size = Vector3.new(70, 1, 70)
	dustPart.Position = ground + Vector3.new(0, 1, 0)
	dustPart.Parent = fx
	local dust = Instance.new("ParticleEmitter")
	dust.Texture = "rbxasset://textures/particles/smoke_main.dds"
	dust.Color = ColorSequence.new(groundColor:Lerp(Color3.new(1, 1, 1), 0.3))
	dust.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 5), NumberSequenceKeypoint.new(1, 14) })
	dust.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.7), NumberSequenceKeypoint.new(1, 1) })
	dust.Lifetime = NumberRange.new(2, 3)
	dust.Speed = NumberRange.new(3, 9)
	dust.SpreadAngle = Vector2.new(30, 30)
	dust.EmissionDirection = Enum.NormalId.Top
	dust.Rate = 0
	dust.Parent = dustPart
	tw(dust, 1.5, { Rate = 22 })

	local quaking = true
	local tq0 = os.clock()
	rockConn = RunService.Heartbeat:Connect(function()
		local t = os.clock() - tq0
		local rattle = shakeVal.Value
		for _, r in ipairs(rocks) do
			local lift = math.clamp((t - r.delay) / 1.8, 0, 1)
			lift = lift * lift * (3 - 2 * lift)
			local y = r.height * lift + math.sin(t * 3 + r.phase) * 0.25 * lift
			local jx = (math.random() - 0.5) * 0.12 * rattle
			local jz = (math.random() - 0.5) * 0.12 * rattle
			local spin = CFrame.Angles(r.spin.X * t * lift, r.spin.Y * t * lift, r.spin.Z * t * lift)
			r.part.CFrame = CFrame.new(r.base + Vector3.new(jx, y, jz)) * spin * r.rot
		end
	end)

	local quakeSound = track(playSound("quake", 0, true))
	fadeInSound(quakeSound, "quake", 1)
	tw(shakeVal, 1.2, { Value = 2 })
	task.spawn(function()
		while quaking and fx and fx.Parent do
			playSound("rockLift", 1, false, 0.7 + math.random() * 0.8)
			task.wait(0.12 + math.random() * 0.18)
		end
	end)
	tw(camVal, QUAKE + 3, { Value = CFrame.lookAt(center + look * 46 + Vector3.new(0, 22, 0), center + Vector3.new(0, 7, 0)) }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

	task.wait(QUAKE)

	quaking = false
	tw(shakeVal, 0.35, { Value = 0 })
	fadeOutSound(quakeSound, 0.4)
	tw(dust, 0.5, { Rate = 0 })
	task.wait(1.3)

	playSound("orbAppear", 1)
	playSound("orbSwell", 1)
	local orbHum = track(playSound("orbHum", 0, true))
	fadeInSound(orbHum, "orbHum", 0.3)
	local chargeSnd = playSound("charge", 1)
	if chargeSnd then
		tw(chargeSnd, 1.5, { PlaybackSpeed = (chargeSnd.PlaybackSpeed or 1) * 2.2 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
	end

	local orbOffsets = { Vector3.new(-7, 4.5, -4), Vector3.new(7, 4.5, -4), Vector3.new(0, 11, -4) }
	local orbs = {}
	for i, off in ipairs(orbOffsets) do
		local pos = root.CFrame:PointToWorldSpace(off)
		local core = makePart(Enum.PartType.Ball, Color3.fromRGB(240, 245, 255), Vector3.new(0.1, 0.1, 0.1))
		core.Position = pos
		local glow = makePart(Enum.PartType.Ball, Color3.fromRGB(190, 210, 255), Vector3.new(0.1, 0.1, 0.1))
		glow.Position = pos
		glow.Transparency = 0.65
		local l = Instance.new("PointLight")
		l.Range = 16
		l.Brightness = 4
		l.Color = Color3.fromRGB(220, 230, 255)
		l.Parent = core
		orbs[i] = { core = core, glow = glow, light = l }

		task.delay((i - 1) * 0.08, function()
			playSound("orbPop", 1, false, 0.9 + i * 0.15)
			playSound("orbShimmer", 1, false, 0.9 + i * 0.12)
			tw(core, 0.25, { Size = Vector3.new(2.6, 2.6, 2.6) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
			tw(glow, 0.3, { Size = Vector3.new(5, 5, 5) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
		end)
	end

	task.wait(0.7)

	playSound("orbVanish", 1)
	fadeOutSound(orbHum, 0.6)
	for i, o in ipairs(orbs) do
		task.delay((i - 1) * 0.08, function()
			playSound("orbFade", 1, false, 1 + (i - 1) * 0.12)
		end)
		tw(o.core, 0.6, { Size = Vector3.new(0.05, 0.05, 0.05), Transparency = 1 }, Enum.EasingStyle.Sine, Enum.EasingDirection.In)
		tw(o.glow, 0.6, { Size = Vector3.new(0.1, 0.1, 0.1), Transparency = 1 }, Enum.EasingStyle.Sine, Enum.EasingDirection.In)
		tw(o.light, 0.6, { Brightness = 0 })
	end
	task.wait(0.6)
	for _, o in ipairs(orbs) do
		o.core:Destroy()
		o.glow:Destroy()
	end
	task.wait(0.1)

	local H = 420
	local beamCF = CFrame.new(ground + Vector3.new(0, H / 2, 0)) * UPRIGHT

	local layerDefs = {
		{ d = 8,  t = 0,    color = Color3.new(1, 1, 1) },
		{ d = 13, t = 0.35, color = Color3.fromRGB(240, 246, 255) },
		{ d = 21, t = 0.7,  color = Color3.fromRGB(205, 222, 255) },
		{ d = 34, t = 0.88, color = Color3.fromRGB(180, 205, 255) },
		{ d = 27, t = 0.45, color = Color3.fromRGB(235, 242, 255), mat = Enum.Material.ForceField },
	}
	local layers = {}
	for i, def in ipairs(layerDefs) do
		local p = makePart(Enum.PartType.Cylinder, def.color, Vector3.new(H, 0.2, 0.2))
		if def.mat then p.Material = def.mat end
		p.CFrame = beamCF
		p.Transparency = 1
		layers[i] = { part = p, d = def.d, t = def.t }
	end

	local beamLight = Instance.new("PointLight")
	beamLight.Range = 70
	beamLight.Brightness = 6
	beamLight.Color = Color3.fromRGB(225, 235, 255)
	beamLight.Parent = layers[1].part

	local emitterPart = Instance.new("Part")
	emitterPart.Anchored = true
	emitterPart.CanCollide = false
	emitterPart.CanTouch = false
	emitterPart.CanQuery = false
	emitterPart.Transparency = 1
	emitterPart.Size = Vector3.new(40, 1, 40)
	emitterPart.Position = ground + Vector3.new(0, 1, 0)
	emitterPart.Parent = fx

	local sparks = Instance.new("ParticleEmitter")
	sparks.Texture = "rbxasset://textures/particles/sparkles_main.dds"
	sparks.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(190, 210, 255))
	sparks.LightEmission = 1
	sparks.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1.4), NumberSequenceKeypoint.new(1, 0) })
	sparks.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) })
	sparks.Lifetime = NumberRange.new(1.2, 2.2)
	sparks.Speed = NumberRange.new(40, 90)
	sparks.SpreadAngle = Vector2.new(6, 6)
	sparks.EmissionDirection = Enum.NormalId.Top
	sparks.Rate = 0
	sparks.Parent = emitterPart

	local motes = Instance.new("ParticleEmitter")
	motes.Texture = "rbxasset://textures/particles/sparkles_main.dds"
	motes.Color = ColorSequence.new(Color3.new(1, 1, 1))
	motes.LightEmission = 1
	motes.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.7), NumberSequenceKeypoint.new(1, 0) })
	motes.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
	motes.Lifetime = NumberRange.new(2, 3.5)
	motes.Speed = NumberRange.new(8, 22)
	motes.SpreadAngle = Vector2.new(35, 35)
	motes.EmissionDirection = Enum.NormalId.Top
	motes.Rate = 0
	motes.Parent = emitterPart

	local embers = Instance.new("ParticleEmitter")
	embers.Texture = "rbxasset://textures/particles/sparkles_main.dds"
	embers.Color = ColorSequence.new(Color3.fromRGB(235, 242, 255), Color3.fromRGB(160, 190, 255))
	embers.LightEmission = 1
	embers.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 2.6), NumberSequenceKeypoint.new(1, 0) })
	embers.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.3), NumberSequenceKeypoint.new(1, 1) })
	embers.Lifetime = NumberRange.new(2.5, 4)
	embers.Speed = NumberRange.new(14, 30)
	embers.SpreadAngle = Vector2.new(70, 70)
	embers.Acceleration = Vector3.new(0, 10, 0)
	embers.EmissionDirection = Enum.NormalId.Top
	embers.Rate = 0
	embers.Parent = emitterPart

	local scaleVal = Instance.new("NumberValue")
	scaleVal.Value = 0.02
	local alphaVal = Instance.new("NumberValue")
	alphaVal.Value = 1
	local heightVal = Instance.new("NumberValue")
	heightVal.Value = 0.02
	local tStart = os.clock()

	pulseConn = RunService.Heartbeat:Connect(function()
		local t = os.clock() - tStart
		local pulse = 1 + 0.05 * math.sin(t * 9) + 0.03 * math.sin(t * 23)
		local s = math.max(scaleVal.Value, 0.02)
		local a = alphaVal.Value
		local len = H * math.max(heightVal.Value, 0.02)
		local beamPos = CFrame.new(ground + Vector3.new(0, len / 2, 0)) * UPRIGHT
		for _, L in ipairs(layers) do
			local d = L.d * s * pulse
			L.part.Size = Vector3.new(len, d, d)
			L.part.CFrame = beamPos
			L.part.Transparency = L.t + (1 - L.t) * (1 - a)
		end
		beamLight.Brightness = 6 * a * math.sqrt(s) * (0.88 + 0.12 * math.sin(t * 31))
	end)

	local function spawnBolt(s)
		local ang = math.random() * math.pi * 2
		local out = Vector3.new(math.cos(ang), 0, math.sin(ang))
		local side = Vector3.new(-out.Z, 0, out.X)
		local pos = ground + Vector3.new(0, math.random(5, 130), 0) + out * (9 * s)
		local pts = { pos }
		for _ = 1, 6 do
			local prev = pts[#pts]
			pts[#pts + 1] = prev + out * math.random(3, 6) + side * (math.random() - 0.5) * 6 + Vector3.new(0, (math.random() - 0.5) * 10, 0)
		end
		for i = 1, #pts - 1 do
			local a, b = pts[i], pts[i + 1]
			local len = (b - a).Magnitude
			local seg = makePart(Enum.PartType.Block, Color3.fromRGB(225, 238, 255), Vector3.new(0.35, 0.35, len))
			seg.CFrame = CFrame.lookAt(a, b) * CFrame.new(0, 0, -len / 2)
			tw(seg, 0.2, { Transparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
			Debris:AddItem(seg, 0.25)
		end
	end

	local beamAlive = true
	task.spawn(function()
		while beamAlive and fx and fx.Parent do
			local s = scaleVal.Value
			if s > 0.3 then
				for _ = 1, math.random(1, 2) do spawnBolt(s) end
				playSound("crackle", 1)
			end
			task.wait(0.12 + math.random() * 0.35)
		end
	end)
	task.spawn(function()
		while beamAlive and fx and fx.Parent do
			task.wait(1.6 + math.random() * 1.2)
			if beamAlive then playSound("gust", 1) end
		end
	end)

	flashFrame.BackgroundTransparency = 1
	tw(flashFrame, 0.12, { BackgroundTransparency = 0 }, Enum.EasingStyle.Linear)
	tw(lightFx.blur, 0.1, { Size = 38 })
	tw(lightFx.cc, 0.1, { Brightness = 0.45, Contrast = 0.2 })
	playSound("flash", 1)
	playSound("shockwave", 1)
	playSound("launch", 1)

	local rumble = track(playSound("beam", 0, true))
	local hum2 = track(playSound("beamHum", 0, true))
	fadeInSound(rumble, "beam", 1)
	fadeInSound(hum2, "beamHum", 1.5)
	task.spawn(function()
		while beamAlive and fx and fx.Parent do
			for _, snd in ipairs({ rumble, hum2 }) do
				if snd and snd.Parent and not snd.IsPlaying then snd:Play() end
			end
			task.wait(0.25)
		end
	end)

	if rockConn then rockConn:Disconnect() rockConn = nil end
	playSound("rockBlast", 1)
	for _, r in ipairs(rocks) do
		local flat = r.base - ground
		local dir = Vector3.new(flat.X, 0, flat.Z)
		dir = dir.Magnitude > 0.1 and dir.Unit or Vector3.new(1, 0, 0)
		local target = r.part.Position + dir * (25 + math.random() * 45) + Vector3.new(0, 6 + math.random() * 22, 0)
		tw(r.part, 2.2, {
			CFrame = CFrame.new(target) * CFrame.Angles(math.random() * 6, math.random() * 6, math.random() * 6),
			Transparency = 1,
		}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		Debris:AddItem(r.part, 2.4)
	end
	dust:Emit(70)

	task.wait(0.15)
	tw(scaleVal, 0.55, { Value = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	tw(heightVal, 0.7, { Value = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	sparks.Rate = 90
	motes.Rate = 45
	embers.Rate = 25

	tw(lightFx.rays, 0.5, { Intensity = 0.35 })
	task.delay(0.5, function() playSound("surge", 1) end)
	task.delay(0.8, function()
		if lightFx then
			tw(lightFx.blur, 1.8, { Size = 0 })
			tw(lightFx.cc, 2.2, { Brightness = 0.06, Contrast = 0.12 })
		end
	end)

	task.delay(0.75, function()
		if not fx or not fx.Parent then return end
		playSound("shockwave", 1, false, 1.1)
		playSound("surge", 0.8)
		ringWave(ground + Vector3.new(0, 50, 0), 75, 1.5, 6, 0)
	end)

	camera.FieldOfView = 60
	tw(camera, 0.5, { FieldOfView = 78 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
	camVal.Value = CFrame.lookAt(ground + look * 62 + Vector3.new(0, 40, 0), ground + Vector3.new(0, 24, 0))
	tw(camVal, 5, { Value = CFrame.lookAt(ground + look * 54 + Vector3.new(0, 32, 0), ground + Vector3.new(0, 20, 0)) }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	shakeVal.Value = 3
	tw(shakeVal, 5, { Value = 0.4 })

	task.wait(0.6)
	tw(flashFrame, 1.8, { BackgroundTransparency = 1 })
	task.wait(4.4)

	playSound("camMove", 0.6)
	local a0 = math.atan2(look.X, look.Z)
	tw(camera, 13, { FieldOfView = 70 })
	shakeVal.Value = 0.3
	local tb = os.clock()
	while os.clock() - tb < 13 do
		local t = os.clock() - tb
		local a = a0 + (t / 13) * 0.9
		local r = 50 - (t / 13) * 6
		local h = 32 - (t / 13) * 6
		local pos = ground + Vector3.new(math.sin(a) * r, h, math.cos(a) * r)
		camVal.Value = CFrame.lookAt(pos, ground + Vector3.new(0, 20, 0))
		RunService.Heartbeat:Wait()
	end

	local FADE = 3
	beamAlive = false

	do
		local smokeBase = ground + Vector3.new(0, 1.4, 0)
		local smokeHost = Instance.new("Part")
		smokeHost.Anchored = true
		smokeHost.CanCollide = false
		smokeHost.CanTouch = false
		smokeHost.CanQuery = false
		smokeHost.Transparency = 1
		smokeHost.Size = Vector3.new(1, 1, 1)
		smokeHost.Position = smokeBase
		smokeHost.Parent = fx

		local smokeColor = groundColor:Lerp(Color3.fromRGB(235, 235, 235), 0.55)
		local N = 14
		local smokeEmitters = {}
		for i = 1, N do
			local ang = (i / N) * math.pi * 2
			local out = Vector3.new(math.cos(ang), 0, math.sin(ang))
			local att = Instance.new("Attachment")
			att.Parent = smokeHost
			att.WorldCFrame = CFrame.lookAt(smokeBase + out * 9, smokeBase + out * 10) * CFrame.Angles(-math.pi / 2, 0, 0)

			local e = Instance.new("ParticleEmitter")
			e.Texture = "rbxasset://textures/particles/smoke_main.dds"
			e.Color = ColorSequence.new(smokeColor)
			e.LightEmission = 0.1
			e.LightInfluence = 1
			e.Size = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 6.4),
				NumberSequenceKeypoint.new(1, 17),
			})
			e.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.55),
				NumberSequenceKeypoint.new(0.6, 0.75),
				NumberSequenceKeypoint.new(1, 1),
			})
			e.Lifetime = NumberRange.new(2.2, 2.9)
			e.Speed = NumberRange.new(42, 62)
			e.Drag = 1.2
			e.Acceleration = Vector3.new(0, 0, 0)
			e.SpreadAngle = Vector2.new(6, 14)
			e.Rotation = NumberRange.new(0, 360)
			e.RotSpeed = NumberRange.new(-20, 20)
			e.EmissionDirection = Enum.NormalId.Top
			e.Rate = 9
			e.Parent = att
			smokeEmitters[i] = e
		end

		task.delay(FADE, function()
			for _, e in ipairs(smokeEmitters) do
				e.Rate = 0
			end
		end)
	end
	local thinSound = playSound("fade", 1)
	if thinSound then
		tw(thinSound, FADE, { PlaybackSpeed = (thinSound.PlaybackSpeed or 1) * 0.5 }, Enum.EasingStyle.Sine, Enum.EasingDirection.In)
	end
	playSound("thin", 1)

	tw(scaleVal, FADE, { Value = 0.02 }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
	task.delay(FADE, function()
		tw(alphaVal, 0.3, { Value = 0 }, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
	end)
	tw(sparks, FADE, { Rate = 0 })
	tw(motes, FADE, { Rate = 0 })
	tw(embers, FADE, { Rate = 0 })
	fadeOutSound(rumble, FADE)
	fadeOutSound(hum2, FADE)
	if lightFx then
		tw(lightFx.rays, FADE, { Intensity = 0 })
		tw(lightFx.cc, FADE, { Brightness = 0, Contrast = 0 })
	end
	tw(shakeVal, FADE, { Value = 0 })

	local aEnd = a0 + 0.9
	local tf = os.clock()
	while os.clock() - tf < FADE + 0.4 do
		local t = os.clock() - tf
		local a = aEnd + (t / FADE) * 0.12
		local pos = ground + Vector3.new(math.sin(a) * 44, 26, math.cos(a) * 44)
		camVal.Value = CFrame.lookAt(pos, ground + Vector3.new(0, 20, 0))
		RunService.Heartbeat:Wait()
	end
	shakeVal.Value = 0

	setLocalHidden(char, 0)
	applyAura(char)
	applyHair(char)

	local head = char:FindFirstChild("Head")
	local headPos = head and head.Position or (center + Vector3.new(0, 1.5, 0))
	local legPos = center - Vector3.new(0, 2, 0)
	camera.FieldOfView = 60
	camVal.Value = CFrame.lookAt(legPos - look * 5 + Vector3.new(0, -0.5, 0), legPos)
	playSound("camMove", 1)
	tw(camVal, 5, { Value = CFrame.lookAt(headPos - look * 5 + Vector3.new(0, 0.5, 0), headPos) }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
	task.wait(5)

	camera.FieldOfView = 70
	tw(camVal, 1.2, { Value = CFrame.lookAt(center - look * 12 + Vector3.new(0, 3, 0), center + Vector3.new(0, 1.5, 0)) })
	playSound("borders", 0.8)
	tw(topBar, 0.8, { Size = UDim2.new(1, 0, 0, 0) })
	tw(bottomBar, 0.8, { Size = UDim2.new(1, 0, 0, 0) })
	task.wait(1.2)
end

local function startCutscene()
	if running or transformed or kaiMode ~= 0 then return end
	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if not (hum and root) or hum.Health <= 0 then return end

	running = true
	activateBtn.Visible = false
	ssbBtn.Visible = false

	local waited = 0
	while pendingSounds > 0 and waited < 4 do
		waited += task.wait(0.1)
	end
	playSound("click", 1)

	local ok, err = pcall(runCutscene, char, hum, root)

	if pulseConn then pulseConn:Disconnect() pulseConn = nil end
	if rockConn then rockConn:Disconnect() rockConn = nil end
	stopCamera(hum)
	destroyLightingFx()
	restoreCoreGui()
	endCutsceneSounds()
	if char then setLocalHidden(char, 0) end
	if root and root.Parent then root.Anchored = false end
	if fx then fx:Destroy() fx = nil end
	for _, s in ipairs(activeSounds) do
		if s and s.Parent then s:Destroy() end
	end
	table.clear(activeSounds)
	blackFrame.BackgroundTransparency = 1
	flashFrame.BackgroundTransparency = 1
	topBar.Size = UDim2.new(1, 0, 0, 0)
	bottomBar.Size = UDim2.new(1, 0, 0, 0)

	running = false
	if ok and hum.Health > 0 then
		transformed = true
		formState = "ui"
		dodgeBtn.Visible = true
		chargeBtn.Visible = true
		powerBtn.Visible = true
	else
		activateBtn.Visible = true
	end
end

activateBtn.Activated:Connect(startCutscene)

local dodgeCooldown = false
local lastSide = 1

local function makeGhost(char)
	char.Archivable = true
	local c = char:Clone()
	for _, d in ipairs(c:GetDescendants()) do
		if d:IsA("Script") or d:IsA("LocalScript") or d:IsA("Tool") or d:IsA("Shirt") or d:IsA("Pants")
			or d:IsA("ShirtGraphic") or d:IsA("Decal") or d:IsA("Sound") or d:IsA("BodyColors")
			or d:IsA("ParticleEmitter") or d:IsA("Light") or d:IsA("Humanoid") or d:IsA("Highlight") then
			d:Destroy()
		end
	end
	for _, p in ipairs(c:GetDescendants()) do
		if p:IsA("BasePart") then
			p.Anchored = true
			p.CanCollide = false
			p.CanTouch = false
			p.CanQuery = false
			p.CastShadow = false
			p.Material = Enum.Material.Neon
			p.Color = Color3.fromRGB(235, 242, 255)
			if p:IsA("MeshPart") then p.TextureID = "" end
			if p.Name == "HumanoidRootPart" then
				p.Transparency = 1
			else
				p.Transparency = 0.45
				tw(p, 0.45, { Transparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
			end
		elseif p:IsA("SpecialMesh") then
			p.TextureId = ""
		end
	end
	c.Parent = workspace
	Debris:AddItem(c, 0.6)
end

local function sideDash(char, hum, root)
	local right = root.CFrame.RightVector
	local lateral = hum.MoveDirection:Dot(right)
	local side
	if math.abs(lateral) > 0.3 then
		side = lateral > 0 and 1 or -1
	else
		lastSide = -lastSide
		side = lastSide
	end
	local dir = right * side

	playSound("dodge", 1)
	playSound("dodgeRing", 1)
	playSound("dodgeFlash", 1)

	local glow = Instance.new("Highlight")
	glow.Name = "DodgeGlow"
	glow.FillColor = Color3.new(1, 1, 1)
	glow.OutlineColor = Color3.new(1, 1, 1)
	glow.FillTransparency = 0.45
	glow.OutlineTransparency = 0
	glow.DepthMode = Enum.HighlightDepthMode.Occluded
	glow.Adornee = char
	glow.Parent = char
	task.delay(1, function()
		playSound("dodgeFade", 1)
		if glow and glow.Parent then
			tw(glow, 0.8, { FillTransparency = 1, OutlineTransparency = 1 }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
		end
		Debris:AddItem(glow, 1)
	end)

	local ring = Instance.new("Part")
	ring.Shape = Enum.PartType.Cylinder
	ring.Material = Enum.Material.Neon
	ring.Color = Color3.fromRGB(225, 235, 255)
	ring.Anchored = true
	ring.CanCollide = false
	ring.CanTouch = false
	ring.CanQuery = false
	ring.CastShadow = false
	ring.Size = Vector3.new(0.4, 3, 3)
	ring.Transparency = 0.2
	ring.CFrame = CFrame.new(root.Position - Vector3.new(0, 2.5, 0)) * UPRIGHT
	ring.Parent = workspace
	tw(ring, 0.4, { Size = Vector3.new(0.4, 16, 16), Transparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	Debris:AddItem(ring, 0.5)

	for i = 0, 3 do
		task.delay(i * 0.05, function()
			if char and char.Parent then makeGhost(char) end
		end)
	end

	local t0 = os.clock()
	while os.clock() - t0 < 0.25 and root.Parent do
		local v = root.AssemblyLinearVelocity
		root.AssemblyLinearVelocity = Vector3.new(dir.X * 90, v.Y, dir.Z * 90)
		RunService.Heartbeat:Wait()
	end
end

local function canUseMove()
	if running then return nil end
	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if not (hum and root) or hum.Health <= 0 then return nil end
	return char, hum, root
end

dodgeBtn.Activated:Connect(function()
	if dodgeCooldown then return end
	local char, hum, root = canUseMove()
	if not char then return end
	dodgeCooldown = true
	sideDash(char, hum, root)
	task.wait(1.25)
	dodgeCooldown = false
end)

local charging = false
local chargeInput = nil
local chargeSession = 0
local chargeLevel = 0
local MAX_FORCE = 10
local forceEnabled = false
local chargeLoopSound = nil
local chargeSparkPart = nil
local chargeSparks = nil
local chargeBodyEmitters = {}
local chargeCracks = {}
local chargeRocks = {}
local chargeRockConn = nil
local chargeOrigin = nil
local chargeGlow = nil
local CHUNK_GRAVITY = 140
local startPowerUp = nil

local function chargeStreak(center)
	local ang = math.random() * math.pi * 2
	local dist = 14 + math.random() * 12
	local startPos = center + Vector3.new(math.cos(ang) * dist, math.random() * 8 - 1, math.sin(ang) * dist)
	local endPos = center + Vector3.new(0, 1 + math.random() * 2, 0)
	local dir = endPos - startPos
	local p = makePart(Enum.PartType.Block, Color3.new(1, 1, 1), Vector3.new(0.25, 0.25, 3), chargeFx)
	p.CFrame = CFrame.lookAt(startPos, endPos)
	p.Transparency = 0.05
	tw(p, 0.45, { CFrame = CFrame.lookAt(endPos, endPos + dir), Transparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
	Debris:AddItem(p, 0.55)
end

local function absorbStreak(parent, center, radius, big, allSides)
	local dir
	if allSides then
		dir = Vector3.new(math.random() - 0.5, math.random() * 0.8 - 0.1, math.random() - 0.5)
	else
		local a = math.random() * math.pi * 2
		dir = Vector3.new(math.cos(a), 0.2 + math.random() * 0.4, math.sin(a))
	end
	if dir.Magnitude < 0.05 then dir = Vector3.new(1, 0.2, 0) end
	dir = dir.Unit
	local startPos = center + dir * radius
	local endPos = center + Vector3.new(0, 1.5, 0)
	local w = big and 1.4 or 0.3
	local len = big and 18 or 4
	local p = makePart(Enum.PartType.Block, Color3.new(1, 1, 1), Vector3.new(w, w, len), parent)
	p.CFrame = CFrame.lookAt(startPos, endPos)
	p.Transparency = 0.05
	local dur = big and (0.3 + radius / 650) or 0.45
	tw(p, dur, { CFrame = CFrame.lookAt(endPos, endPos + (endPos - startPos)), Transparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
	Debris:AddItem(p, dur + 0.2)
end

local function getGround(char, root)
	local rp = RaycastParams.new()
	rp.FilterType = Enum.RaycastFilterType.Exclude
	rp.FilterDescendantsInstances = { char, chargeFx }
	local hit = workspace:Raycast(root.Position, Vector3.new(0, -30, 0), rp)
	local pos = hit and hit.Position or (root.Position - Vector3.new(0, 3, 0))
	local color = Color3.fromRGB(115, 105, 95)
	if hit and hit.Instance and hit.Instance:IsA("BasePart") then color = hit.Instance.Color end
	return pos, color, rp
end

local function makeChunk(pos, size, color)
	local p = Instance.new("Part")
	p.Anchored = true
	p.CanCollide = false
	p.CanTouch = false
	p.CanQuery = false
	p.CastShadow = true
	p.Material = Enum.Material.Slate
	p.Color = color:Lerp(Color3.fromRGB(70, 65, 60), 0.2 + math.random() * 0.4)
	p.Size = Vector3.new(size * (0.8 + math.random() * 0.6), size * (0.6 + math.random() * 0.5), size * (0.8 + math.random() * 0.6))
	p.CFrame = CFrame.new(pos) * CFrame.Angles(math.random() * 6, math.random() * 6, math.random() * 6)
	p.Parent = chargeFx
	return p
end

local function craterBurst(origin, color, count, opts)
	opts = opts or {}
	local sizeMin = opts.sizeMin or 0.5
	local sizeMax = opts.sizeMax or 1.9
	local rangeMin = opts.rangeMin or 8
	local rangeMax = opts.rangeMax or 50
	playSound("craterBurst", 1, false, 0.9 + math.random() * 0.2)

	local dustPart = Instance.new("Part")
	dustPart.Anchored = true
	dustPart.CanCollide = false
	dustPart.CanTouch = false
	dustPart.CanQuery = false
	dustPart.Transparency = 1
	dustPart.Size = Vector3.new(6, 1, 6)
	dustPart.Position = origin + Vector3.new(0, 1, 0)
	dustPart.Parent = chargeFx
	local dust = Instance.new("ParticleEmitter")
	dust.Texture = "rbxasset://textures/particles/smoke_main.dds"
	dust.Color = ColorSequence.new(color:Lerp(Color3.new(1, 1, 1), 0.3))
	dust.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 3), NumberSequenceKeypoint.new(1, 9) })
	dust.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.5), NumberSequenceKeypoint.new(1, 1) })
	dust.Lifetime = NumberRange.new(0.8, 1.3)
	dust.Speed = NumberRange.new(10, 25)
	dust.SpreadAngle = Vector2.new(70, 70)
	dust.EmissionDirection = Enum.NormalId.Top
	dust.Rate = 0
	dust.Parent = dustPart
	dust:Emit(math.floor(count * 1.2))
	Debris:AddItem(dustPart, 2)

	local chunks = {}
	for i = 1, count do
		local ang = math.random() * math.pi * 2
		local dist = rangeMin + math.random() * (rangeMax - rangeMin)
		local T = 0.7 + math.random() * 0.5 + (dist / 100) * 0.3
		local startPos = origin + Vector3.new(math.cos(ang) * (1 + math.random() * 3), 0.3, math.sin(ang) * (1 + math.random() * 3))
		local part = makeChunk(startPos, sizeMin + math.random() * (sizeMax - sizeMin), color)
		chunks[i] = {
			part = part,
			pos = startPos,
			vel = Vector3.new(math.cos(ang) * dist / T, CHUNK_GRAVITY * T / 2, math.sin(ang) * dist / T),
			spin = Vector3.new(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5) * 8,
			rot = part.CFrame - part.CFrame.Position,
			groundY = origin.Y + 0.3,
			t = 0,
			done = false,
		}
	end

	task.spawn(function()
		local alive = #chunks
		while alive > 0 do
			local dt = RunService.Heartbeat:Wait()
			for _, c in ipairs(chunks) do
				if not c.done then
					if not c.part.Parent then
						c.done = true
						alive -= 1
					else
						c.t += dt
						c.vel = c.vel - Vector3.new(0, CHUNK_GRAVITY * dt, 0)
						c.pos = c.pos + c.vel * dt
						if c.t > 0.15 and c.pos.Y <= c.groundY then
							c.pos = Vector3.new(c.pos.X, c.groundY, c.pos.Z)
							c.part.CFrame = CFrame.new(c.pos) * c.rot
							c.done = true
							alive -= 1
							Debris:AddItem(c.part, 0.8 + math.random() * 0.8)
						else
							c.part.CFrame = CFrame.new(c.pos) * CFrame.Angles(c.spin.X * c.t, c.spin.Y * c.t, c.spin.Z * c.t) * c.rot
						end
					end
				end
			end
		end
	end)
end

function addCracks(origin, count, lenMin, lenMax, opts)
	opts = opts or {}
	local wScale = opts.width or 1
	local segLen = opts.segLen or 3.5
	local list = opts.list or chargeCracks
	local y = origin.Y + 0.08
	for _ = 1, count do
		local ang = math.random() * math.pi * 2
		local len = lenMin + math.random() * (lenMax - lenMin)
		local pos = Vector3.new(origin.X, y, origin.Z) + Vector3.new(math.cos(ang), 0, math.sin(ang)) * 1.5
		local travelled, k = 0, 0
		while travelled < len do
			ang += (math.random() - 0.5) * 0.9
			local nextPos = pos + Vector3.new(math.cos(ang), 0, math.sin(ang)) * segLen
			local mid = (pos + nextPos) / 2

			local dark = Instance.new("Part")
			dark.Anchored = true
			dark.CanCollide = false
			dark.CanTouch = false
			dark.CanQuery = false
			dark.CastShadow = false
			dark.Material = Enum.Material.SmoothPlastic
			dark.Color = Color3.fromRGB(12, 12, 14)
			dark.Size = Vector3.new(0.45 * wScale, 0.06, segLen + 0.3)
			dark.CFrame = CFrame.lookAt(mid, nextPos)
			dark.Transparency = 1
			dark.Parent = chargeFx

			local glow = makePart(Enum.PartType.Block, Color3.new(1, 1, 1), Vector3.new(0.14 * wScale, 0.07, segLen + 0.2), chargeFx)
			glow.CFrame = CFrame.lookAt(mid + Vector3.new(0, 0.02, 0), nextPos + Vector3.new(0, 0.02, 0))
			glow.Transparency = 1

			table.insert(list, { dark = dark, glow = glow, a = pos, b = nextPos, wScale = wScale })
			task.delay(k * 0.03, function()
				if dark.Parent then tw(dark, 0.15, { Transparency = 0.05 }) end
				if glow.Parent then tw(glow, 0.15, { Transparency = 0.35 }) end
			end)

			pos = nextPos
			travelled += segLen
			k += 1
		end
	end
end

function fadeCracks(list, t)
	for _, c in ipairs(list) do
		for _, part in ipairs({ c.dark, c.glow }) do
			if part.Parent then
				tw(part, t, { Transparency = 1 }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
				Debris:AddItem(part, t + 0.2)
			end
		end
	end
	table.clear(list)
end

local function destroyCracks(list)
	for _, c in ipairs(list) do
		if c.dark and c.dark.Parent then c.dark:Destroy() end
		if c.glow and c.glow.Parent then c.glow:Destroy() end
	end
	table.clear(list)
end

local function liftRocks(origin, color, rp)
	table.clear(chargeRocks)
	local function one(small)
		local ang = math.random() * math.pi * 2
		local dist = small and (3 + math.random() * 22) or (5 + math.random() * 20)
		local pos = origin + Vector3.new(math.cos(ang) * dist, 0, math.sin(ang) * dist)
		local rr = workspace:Raycast(pos + Vector3.new(0, 20, 0), Vector3.new(0, -40, 0), rp)
		local y = rr and rr.Position.Y or origin.Y
		local base = small and (0.15 + math.random() * 0.35) or (0.5 + math.random() * 1.1)
		local part = makeChunk(Vector3.new(pos.X, y + base * 0.3, pos.Z), base, color)
		table.insert(chargeRocks, {
			part = part,
			base = part.Position,
			groundY = y + base * 0.3,
			rot = part.CFrame - part.CFrame.Position,
			height = small and (3 + math.random() * 8) or (2 + math.random() * 6),
			delay = math.random() * 0.8,
			spin = Vector3.new(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5) * 2.5,
			phase = math.random() * 6,
		})
	end
	for _ = 1, 22 do one(false) end
	for _ = 1, 30 do one(true) end

	local t0 = os.clock()
	chargeRockConn = RunService.Heartbeat:Connect(function()
		local t = os.clock() - t0
		local boost = 1 + chargeLevel * 0.18
		for _, r in ipairs(chargeRocks) do
			if r.part.Parent then
				local lift = math.clamp((t - r.delay) / 1.2, 0, 1)
				lift = lift * lift * (3 - 2 * lift)
				local y = r.height * boost * lift + math.sin(t * 3 + r.phase) * 0.25 * lift
				local jitter = (math.random() - 0.5) * 0.05 * (1 + chargeLevel)
				local spin = CFrame.Angles(r.spin.X * t * lift, r.spin.Y * t * lift, r.spin.Z * t * lift)
				r.part.CFrame = CFrame.new(r.base + Vector3.new(jitter, y, jitter)) * spin * r.rot
			end
		end
	end)
end

local function camShake(hum, strength, dur)
	task.spawn(function()
		local t0 = os.clock()
		while os.clock() - t0 < dur and hum.Parent do
			local a = 1 - (os.clock() - t0) / dur
			hum.CameraOffset = Vector3.new((math.random() - 0.5) * strength * a, (math.random() - 0.5) * strength * a, 0)
			RunService.Heartbeat:Wait()
		end
		if hum.Parent then hum.CameraOffset = Vector3.new(0, 0, 0) end
	end)
end

local function updateChargeGlow(level)
	if not chargeGlow or not chargeGlow.Parent then return end
	local f = level / MAX_FORCE
	tw(chargeGlow, 0.35, {
		FillTransparency = 1 - f,
		OutlineTransparency = 0.7 - 0.7 * f,
		OutlineColor = Color3.new(1, 1, 1):Lerp(Color3.fromRGB(120, 120, 120), f * f),
	})
end

local function maxBurst(char, hum, root)
	local origin, color = getGround(char, root)
	flashFrame.BackgroundTransparency = 0
	task.delay(0.25, function()
		tw(flashFrame, 1.6, { BackgroundTransparency = 1 }, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
	end)
	playSound("flash", 1.1)
	playSound("shockwave", 1.1)
	task.delay(0.3, function() playSound("surge", 1) end)
	camShake(hum, 1.0, 0.7)

	ringWave(origin + Vector3.new(0, 0.5, 0), 250, 2.2, 8, 0)
	local sphere = makePart(Enum.PartType.Ball, Color3.new(1, 1, 1), Vector3.new(6, 6, 6), chargeFx)
	sphere.Position = origin + Vector3.new(0, 2, 0)
	sphere.Transparency = 0.35
	tw(sphere, 1.6, { Size = Vector3.new(500, 500, 500), Transparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	Debris:AddItem(sphere, 1.8)

	craterBurst(origin, color, 44, { sizeMin = 1.4, sizeMax = 3, rangeMin = 20, rangeMax = 120 })
end

local function stopCharge()
	if not charging then return end
	charging = false
	chargeSession += 1
	chargeInput = nil
	chargeLevel = 0
	forceBtn.Visible = false
	if chargeLoopSound then
		fadeOutSound(chargeLoopSound, 0.25)
		chargeLoopSound = nil
	end
	playSound("chargeStop", 1)
	if chargeSparks then chargeSparks.Rate = 0 end
	for _, e in ipairs(chargeBodyEmitters) do
		if e and e.Parent then
			e.Rate = 0
			Debris:AddItem(e, 1)
		end
	end
	chargeBodyEmitters = {}
	if chargeSparkPart then
		Debris:AddItem(chargeSparkPart, 1.5)
		chargeSparkPart = nil
		chargeSparks = nil
	end

	if chargeGlow then
		local g = chargeGlow
		chargeGlow = nil
		if g.Parent then g:Destroy() end
	end

	destroyCracks(chargeCracks)

	if chargeRockConn then
		chargeRockConn:Disconnect()
		chargeRockConn = nil
	end
	if #chargeRocks > 0 then
		playSound("rockFall", 1)
		for _, r in ipairs(chargeRocks) do
			if r.part.Parent then
				local fallTime = 0.4 + math.random() * 0.35
				tw(r.part, fallTime, { CFrame = CFrame.new(r.base.X, r.groundY, r.base.Z) * r.rot }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
				Debris:AddItem(r.part, fallTime + 1 + math.random() * 0.8)
			end
		end
	end
	table.clear(chargeRocks)
end

local function forcePress()
	if not charging or not forceEnabled then return end
	local char, hum, root = canUseMove()
	if not char then return end

	if chargeLevel >= MAX_FORCE then
		if formState == "ui" and startPowerUp then startPowerUp() end
		return
	end

	chargeLevel += 1
	local atMax = chargeLevel >= MAX_FORCE
	forceBtn.Text = atMax and (formState == "ui" and "POWER\nUP" or "MAX") or ("FORCE\n" .. chargeLevel)
	playSound("forceUp", 1, false, 1 + chargeLevel * 0.07)
	playSound("crackGrow", 0.7, false, 1 + chargeLevel * 0.05)

	local origin, color = getGround(char, root)
	craterBurst(origin, color, 12 + chargeLevel * 3)
	destroyCracks(chargeCracks)
	addCracks(chargeOrigin or origin, 6 + chargeLevel, 14 + chargeLevel * 5, 26 + chargeLevel * 8, { width = 1 + chargeLevel * 0.35 })
	camShake(hum, 0.25 + chargeLevel * 0.06, 0.25)
	updateChargeGlow(chargeLevel)

	local mult = 1.3 ^ chargeLevel
	for _, e in ipairs(chargeBodyEmitters) do
		if e and e.Parent then e.Rate = math.min(16 * mult, 160) end
	end
	if chargeSparks then chargeSparks.Rate = math.min(45 * mult, 300) end
	if chargeLoopSound and resolved.chargeLoop then
		tw(chargeLoopSound, 0.3, { PlaybackSpeed = (resolved.chargeLoop.speed or 1) * (1 + chargeLevel * 0.08) })
	end

	if atMax then
		maxBurst(char, hum, root)
	else
		flashFrame.BackgroundTransparency = 0.86
		tw(flashFrame, 0.2, { BackgroundTransparency = 1 })
	end
end

local function startCharge(input)
	if charging or not transformed or running or poweringDown then return end
	local char, hum, root = canUseMove()
	if not char then return end

	charging = true
	chargeInput = input
	chargeSession += 1
	chargeLevel = 0
	forceEnabled = true
	local session = chargeSession

	forceBtn.Text = "FORCE\n0"
	forceBtn.Visible = forceEnabled

	playSound("chargeStart", 1)
	flashFrame.BackgroundTransparency = 0.8
	tw(flashFrame, 0.25, { BackgroundTransparency = 1 })

	local origin, color, rp = getGround(char, root)
	chargeOrigin = origin
	craterBurst(origin, color, 34)
	addCracks(origin, 8, 14, 28)
	liftRocks(origin, color, rp)
	camShake(hum, 0.4, 0.3)

	if forceEnabled then
		local glow = Instance.new("Highlight")
		glow.Name = "ChargeGlow"
		glow.FillColor = Color3.new(1, 1, 1)
		glow.OutlineColor = Color3.new(1, 1, 1)
		glow.FillTransparency = 1
		glow.OutlineTransparency = 1
		glow.DepthMode = Enum.HighlightDepthMode.Occluded
		glow.Adornee = char
		glow.Parent = char
		chargeGlow = glow
	end

	local loop = playSound("chargeLoop", 0, true)
	chargeLoopSound = loop
	if loop and resolved.chargeLoop then
		tw(loop, 0.3, { Volume = resolved.chargeLoop.vol or 1 })
		tw(loop, 4, { PlaybackSpeed = (loop.PlaybackSpeed or 1) * 1.4 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
	end

	local sparkPart = Instance.new("Part")
	sparkPart.Anchored = true
	sparkPart.CanCollide = false
	sparkPart.CanTouch = false
	sparkPart.CanQuery = false
	sparkPart.Transparency = 1
	sparkPart.Size = Vector3.new(16, 0.5, 16)
	sparkPart.Parent = chargeFx
	local sparks = Instance.new("ParticleEmitter")
	sparks.Texture = "rbxasset://textures/particles/sparkles_main.dds"
	sparks.Color = ColorSequence.new(Color3.new(1, 1, 1))
	sparks.LightEmission = 1
	sparks.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1.1), NumberSequenceKeypoint.new(1, 0) })
	sparks.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) })
	sparks.Lifetime = NumberRange.new(0.8, 1.4)
	sparks.Speed = NumberRange.new(8, 18)
	sparks.SpreadAngle = Vector2.new(10, 10)
	sparks.EmissionDirection = Enum.NormalId.Top
	sparks.Rate = 45
	sparks.Parent = sparkPart
	chargeSparkPart = sparkPart
	chargeSparks = sparks

	chargeBodyEmitters = {}
	for _, part in ipairs(char:GetChildren()) do
		if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
			local body = Instance.new("ParticleEmitter")
			body.Name = "ChargeBody"
			body.Texture = "rbxasset://textures/particles/smoke_main.dds"
			body.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(225, 235, 255))
			body.LightEmission = 1
			body.LightInfluence = 0
			body.Size = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 2.4),
				NumberSequenceKeypoint.new(1, 0),
			})
			body.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.35),
				NumberSequenceKeypoint.new(1, 1),
			})
			body.Rotation = NumberRange.new(0, 360)
			body.RotSpeed = NumberRange.new(-60, 60)
			body.Lifetime = NumberRange.new(0.5, 0.8)
			body.Rate = 16
			body.Speed = NumberRange.new(0.5, 2)
			body.Acceleration = Vector3.new(0, 4, 0)
			body.SpreadAngle = Vector2.new(180, 180)
			body.EmissionDirection = Enum.NormalId.Top
			body.Parent = part
			table.insert(chargeBodyEmitters, body)
		end
	end

	task.spawn(function()
		while charging and session == chargeSession and hum.Parent do
			local amt = chargeLevel * 0.045
			if amt > 0 then
				hum.CameraOffset = Vector3.new((math.random() - 0.5) * amt, (math.random() - 0.5) * amt, 0)
			end
			RunService.Heartbeat:Wait()
		end
		if hum.Parent then hum.CameraOffset = Vector3.new(0, 0, 0) end
	end)

	task.spawn(function()
		while charging and session == chargeSession and root.Parent and sparkPart.Parent do
			sparkPart.Position = root.Position - Vector3.new(0, 2.7, 0)
			RunService.Heartbeat:Wait()
		end
	end)

	task.spawn(function()
		while charging and session == chargeSession and root.Parent do
			local n = math.min(math.floor(2 * 1.22 ^ chargeLevel), 10)
			for _ = 1, n do chargeStreak(root.Position) end
			task.wait(0.06)
		end
	end)
end

chargeBtn.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		startCharge(input)
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End and chargeInput == input then
				stopCharge()
			end
		end)
	end
end)

tc(UserInputService.InputEnded:Connect(function(input)
	if charging and chargeInput and (input == chargeInput or (input.UserInputType == Enum.UserInputType.MouseButton1 and chargeInput.UserInputType == Enum.UserInputType.MouseButton1)) then
		stopCharge()
	end
end))

forceBtn.Activated:Connect(forcePress)

tc(UserInputService.InputBegan:Connect(function(input, processed)
	if processed then return end
	if input.KeyCode == Enum.KeyCode.F then forcePress() end
end))

local KAI = {
	[5] = { f = 0.30, rate = 9, size = 2.4, glow = 0.88 },
	[10] = { f = 0.62, rate = 15, size = 3.0, glow = 0.8 },
	[20] = { f = 0.95, rate = 24, size = 3.8, glow = 0.68 },
}

local kaiSession = 0
local kaiLoopSound = nil
local KAI_PULSE = { [5] = 1.2, [10] = 0.8, [20] = 0.5 }

local function stopKaiSounds()
	kaiSession += 1
	if kaiLoopSound then
		fadeOutSound(kaiLoopSound, 0.25)
		kaiLoopSound = nil
	end
end

local function startKaiSounds(mode)
	stopKaiSounds()
	local session = kaiSession
	local loop = playSound("kaiLoop", 0, true, 0.85 + (mode / 20) * 0.5)
	kaiLoopSound = loop
	if loop and resolved.kaiLoop then
		tw(loop, 0.4, { Volume = (resolved.kaiLoop.vol or 1) * (0.5 + mode / 40) })
	end
	task.spawn(function()
		while kaiMode == mode and kaiSession == session do
			playSound("kaiPulse", 0.7 + mode / 40, false, 0.9 + mode / 40)
			task.wait(KAI_PULSE[mode])
		end
	end)
end

local function kaiRefreshButtons()
	for mode, b in pairs(kaiButtons) do
		local on = (kaiMode == mode)
		b.BackgroundColor3 = on and Color3.fromRGB(110, 18, 18) or Color3.fromRGB(20, 20, 25)
		local st = b:FindFirstChildOfClass("UIStroke")
		if st then st.Color = on and Color3.fromRGB(255, 90, 90) or Color3.fromRGB(200, 215, 255) end
	end
end

local function removeKaiLayer(char)
	if not char then return end
	for _, d in ipairs(char:GetDescendants()) do
		if (d:IsA("ParticleEmitter") and d.Name == "KaiAura") or (d:IsA("Highlight") and d.Name == "KaiGlow")
			or (d:IsA("PointLight") and d.Name == "KaiLight") then
			d:Destroy()
		end
	end
end

function resetKaioken()
	stopKaiSounds()
	removeKaiLayer(player.Character)
	kaiMode = 0
	for _, b in pairs(kaiButtons) do b.Visible = false end
	kaiRefreshButtons()
end

local function setKaioken(mode)
	if not transformed or running or poweringDown or (formState ~= "ssb" and formState ~= "power") then return end
	local char, hum, root = canUseMove()
	if not char then return end

	playSound("kaiClick", 1)
	if kaiMode == mode then
		stopKaiSounds()
		removeKaiLayer(char)
		kaiMode = 0
		kaiRefreshButtons()
		playSound("kaiOff", 1)
		playSound("kaiDown", 1)
		return
	end

	removeKaiLayer(char)
	kaiMode = mode
	local cfg = KAI[mode]
	local BLUE = Color3.fromRGB(40, 80, 240)
	local RED = Color3.fromRGB(235, 35, 35)
	local c0 = BLUE:Lerp(RED, cfg.f)
	local c1 = BLUE:Lerp(RED, math.min(cfg.f * 1.25, 1))

	for _, part in ipairs(char:GetChildren()) do
		if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
			local e = Instance.new("ParticleEmitter")
			e.Name = "KaiAura"
			e.Texture = "rbxasset://textures/particles/smoke_main.dds"
			e.Color = ColorSequence.new(c0, c1)
			e.LightEmission = 0.8
			e.LightInfluence = 0
			e.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, cfg.size), NumberSequenceKeypoint.new(1, cfg.size * 1.6) })
			e.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.5), NumberSequenceKeypoint.new(1, 1) })
			e.Rotation = NumberRange.new(0, 360)
			e.RotSpeed = NumberRange.new(-30, 30)
			e.Lifetime = NumberRange.new(0.8, 1.3)
			e.Rate = cfg.rate
			e.Speed = NumberRange.new(0.5, 2)
			e.Acceleration = Vector3.new(0, 3.5, 0)
			e.SpreadAngle = Vector2.new(180, 180)
			e.EmissionDirection = Enum.NormalId.Top
			e.Parent = part
			e:Emit(8 + mode)
		end
	end

	local glow = Instance.new("Highlight")
	glow.Name = "KaiGlow"
	glow.FillColor = c0
	glow.OutlineColor = c1
	glow.FillTransparency = cfg.glow
	glow.OutlineTransparency = 0.2
	glow.DepthMode = Enum.HighlightDepthMode.Occluded
	glow.Adornee = char
	glow.Parent = char

	local light = Instance.new("PointLight")
	light.Name = "KaiLight"
	light.Color = c0
	light.Brightness = 1.5 + mode * 0.12
	light.Range = 12 + mode * 0.6
	light.Parent = root

	playSound("kaiOn", 1, false, 0.85 + (mode / 20) * 0.3)
	playSound("kaiBurst", 0.8 + mode / 50, false, 0.9 + (mode / 20) * 0.3)
	startKaiSounds(mode)
	local ringPos = root.Position - Vector3.new(0, 2.6, 0)
	ringWave(ringPos, 14 + mode, 0.6, 2, 0)
	kaiRefreshButtons()
end

for mode, b in pairs(kaiButtons) do
	b.Activated:Connect(function() setKaioken(mode) end)
end

local function liftBigRocks(origin, color, rp)
	local rocks = {}
	local function one(large)
		local ang = math.random() * math.pi * 2
		local dist = 6 + math.random() * 40
		local pos = origin + Vector3.new(math.cos(ang) * dist, 0, math.sin(ang) * dist)
		local rr = workspace:Raycast(pos + Vector3.new(0, 25, 0), Vector3.new(0, -50, 0), rp)
		local y = rr and rr.Position.Y or origin.Y
		local base = large and (2.5 + math.random() * 2.5) or (1.2 + math.random() * 1.3)
		local part = makeChunk(Vector3.new(pos.X, y + base * 0.3, pos.Z), base, color)
		table.insert(rocks, {
			part = part,
			base = part.Position,
			rot = part.CFrame - part.CFrame.Position,
			height = large and (5 + math.random() * 8) or (7 + math.random() * 10),
			delay = math.random() * 1.5,
			spin = Vector3.new(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5) * 2,
			phase = math.random() * 6,
		})
	end
	for _ = 1, 14 do one(true) end
	for _ = 1, 22 do one(false) end

	local t0 = os.clock()
	local conn = RunService.Heartbeat:Connect(function()
		local t = os.clock() - t0
		for _, r in ipairs(rocks) do
			if r.part.Parent then
				local lift = math.clamp((t - r.delay) / 1.6, 0, 1)
				lift = lift * lift * (3 - 2 * lift)
				local y = r.height * lift + math.sin(t * 3 + r.phase) * 0.3 * lift
				local jx = (math.random() - 0.5) * 0.3 * lift
				local jz = (math.random() - 0.5) * 0.3 * lift
				local spin = CFrame.Angles(r.spin.X * t * lift, r.spin.Y * t * lift, r.spin.Z * t * lift)
				r.part.CFrame = CFrame.new(r.base + Vector3.new(jx, y, jz)) * spin * r.rot
			end
		end
	end)
	return rocks, conn
end

local function runPowerUpCutscene(char, hum, root, cfg)
	cfg = cfg or {}
	hideCoreGui()
	trackSounds = true
	root.Anchored = true
	fx = Instance.new("Folder")
	fx.Name = "CutsceneFx"
	fx.Parent = workspace
	createLightingFx()

	local center = root.Position
	local look = root.CFrame.LookVector
	local origin, color, rp = getGround(char, root)

	blackFrame.BackgroundTransparency = 0
	playSound("borders", 1)
	tw(topBar, 0.6, { Size = UDim2.new(1, 0, 0.12, 0) })
	tw(bottomBar, 0.6, { Size = UDim2.new(1, 0, 0.12, 0) })
	camVal.Value = CFrame.lookAt(center + look * 54 + Vector3.new(0, 26, 0), center + Vector3.new(0, 7, 0))
	camera.FieldOfView = 65
	startCamera()
	task.wait(2)
	blackFrame.BackgroundTransparency = 1

	local QUAKE = 5
	local rocks, rockConn2 = liftBigRocks(origin, color, rp)

	local dustPart = Instance.new("Part")
	dustPart.Anchored = true
	dustPart.CanCollide = false
	dustPart.CanTouch = false
	dustPart.CanQuery = false
	dustPart.Transparency = 1
	dustPart.Size = Vector3.new(80, 1, 80)
	dustPart.Position = origin + Vector3.new(0, 1, 0)
	dustPart.Parent = fx
	local dust = Instance.new("ParticleEmitter")
	dust.Texture = "rbxasset://textures/particles/smoke_main.dds"
	dust.Color = ColorSequence.new(color:Lerp(Color3.new(1, 1, 1), 0.3))
	dust.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 5), NumberSequenceKeypoint.new(1, 16) })
	dust.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.65), NumberSequenceKeypoint.new(1, 1) })
	dust.Lifetime = NumberRange.new(2, 3)
	dust.Speed = NumberRange.new(3, 10)
	dust.SpreadAngle = Vector2.new(30, 30)
	dust.EmissionDirection = Enum.NormalId.Top
	dust.Rate = 0
	dust.Parent = dustPart
	tw(dust, 1.2, { Rate = 40 })

	local quakeSound = track(playSound("quake", 0, true))
	fadeInSound(quakeSound, "quake", 0.8)
	tw(shakeVal, 1.0, { Value = 3.5 })
	local quaking = true
	task.spawn(function()
		while quaking and fx and fx.Parent do
			playSound("rockLift", 1, false, 0.6 + math.random() * 0.8)
			task.wait(0.1 + math.random() * 0.15)
		end
	end)

	local neonGlow = nil
	if cfg.neon then
		neonGlow = Instance.new("Highlight")
		neonGlow.Name = "SSBGlow"
		neonGlow.FillColor = Color3.new(1, 1, 1)
		neonGlow.OutlineColor = Color3.new(1, 1, 1)
		neonGlow.FillTransparency = 1
		neonGlow.OutlineTransparency = 1
		neonGlow.DepthMode = Enum.HighlightDepthMode.Occluded
		neonGlow.Adornee = char
		neonGlow.Parent = char
		tw(neonGlow, 6.3, { FillTransparency = 0, OutlineTransparency = 0 }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
	end

	local absorbing = true
	local absorbHum = track(playSound("chargeLoop", 0, true))
	fadeInSound(absorbHum, "chargeLoop", 0.8)
	if absorbHum then tw(absorbHum, QUAKE, { PlaybackSpeed = (absorbHum.PlaybackSpeed or 1) * 1.5 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In) end
	task.spawn(function()
		while absorbing and fx and fx.Parent do
			for _ = 1, 10 do absorbStreak(fx, center, 18 + math.random() * 60, false, false) end
			task.wait(0.07)
		end
	end)
	tw(camVal, QUAKE + 1.3, { Value = CFrame.lookAt(center + look * 46 + Vector3.new(0, 22, 0), center + Vector3.new(0, 7, 0)) }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
	task.wait(QUAKE)

	quaking = false
	absorbing = false
	tw(shakeVal, 0.3, { Value = 0 })
	fadeOutSound(quakeSound, 0.4)
	fadeOutSound(absorbHum, 0.3)
	tw(dust, 0.4, { Rate = 0 })
	task.wait(0.1)

	local hugeCracks = {}
	playSound("crackGrow", 1.3, false, 0.6)
	addCracks(origin, 12, 70, 140, { width = 3.2, segLen = 7, list = hugeCracks })
	tw(shakeVal, 0.3, { Value = 0.7 })
	tw(shakeVal, 0.8, { Value = 0 })
	task.wait(1.2)

	local EXPLOSIONS = 10
	local interval = cfg.interval or 1
	local maxR = cfg.maxR or 300
	local distFar = maxR + 130
	local hFar = 46 + maxR * 0.14
	local ABSORB_PER_TICK = 40

	local shockSnd, flashSnd = {}, {}
	for i = 1, EXPLOSIONS do
		shockSnd[i] = prepSound("shockwave", 1.1, 0.8 + i * 0.03)
		flashSnd[i] = prepSound("flash", i == 1 and 1.2 or 0.5, i == 1 and 1 or (0.9 + i * 0.03))
	end
	local burstSnd = prepSound("craterBurst", 1, 0.7)

	local function explode(i)
		if i == 1 then destroyCracks(hugeCracks) end

		if shockSnd[i] then shockSnd[i]:Play() end
		if flashSnd[i] then flashSnd[i]:Play() end
		if i == 1 and burstSnd then burstSnd:Play() end
		flashFrame.BackgroundTransparency = 0.6
		tw(flashFrame, 0.45, { BackgroundTransparency = 1 })
		local sphere = makePart(Enum.PartType.Ball, cfg.sphereColor or Color3.new(1, 1, 1), Vector3.new(2, 2, 2), fx)
		sphere.Position = center
		sphere.Transparency = 0.8
		tw(sphere, 2.6, { Size = Vector3.new(maxR * 2, maxR * 2, maxR * 2) }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		task.delay(1.6, function()
			if sphere.Parent then tw(sphere, 1.2, { Transparency = 1 }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut) end
		end)
		Debris:AddItem(sphere, 3.0)
		ringWave(origin + Vector3.new(0, 0.5, 0), maxR, 2.6, 12, 0)
	end

	if rockConn2 then rockConn2:Disconnect() end
	playSound("rockBlast", 1.2)
	for _, r in ipairs(rocks) do
		if r.part.Parent then
			local flat = Vector3.new(r.base.X - origin.X, 0, r.base.Z - origin.Z)
			local dir = flat.Magnitude > 0.1 and flat.Unit or Vector3.new(1, 0, 0)
			local target = r.part.Position + dir * (60 + math.random() * 110) + Vector3.new(0, 15 + math.random() * 45, 0)
			tw(r.part, 2.6, {
				CFrame = CFrame.new(target) * CFrame.Angles(math.random() * 6, math.random() * 6, math.random() * 6),
				Transparency = 1,
			}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
			Debris:AddItem(r.part, 2.8)
		end
	end
	dust:Emit(120)

	tw(shakeVal, 0.4, { Value = 2.8 })
	local quake2 = track(playSound("quake", 0, true))
	fadeInSound(quake2, "quake", 0.6)
	local absorbHum2 = track(playSound("chargeLoop", 0, true))
	fadeInSound(absorbHum2, "chargeLoop", 0.6)
	if absorbHum2 then tw(absorbHum2, EXPLOSIONS * interval, { PlaybackSpeed = (absorbHum2.PlaybackSpeed or 1) * 1.8 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In) end
	local absorbing2 = true
	task.spawn(function()
		while absorbing2 and fx and fx.Parent do
			for _ = 1, ABSORB_PER_TICK do
				absorbStreak(fx, center, 30 + math.random() * 270, true, true)
			end
			task.wait(0.05)
		end
	end)

	local ang = math.atan2(look.X, look.Z)
	local TOTAL = (EXPLOSIONS - 1) * interval + 3
	local t0 = os.clock()
	local nextExplosion = 1
	local absorbDone = false
	local neonFading = false
	while os.clock() - t0 < TOTAL do
		local dt = RunService.Heartbeat:Wait()
		local t = os.clock() - t0
		while nextExplosion <= EXPLOSIONS and t >= (nextExplosion - 1) * interval do
			explode(nextExplosion)
			nextExplosion += 1
		end
		ang += 0.55 * dt
		local e = math.min(t / 1.2, 1)
		local pull = e * e * (3 - 2 * e)
		local dist = 46 + (distFar - 46) * pull
		local h = 22 + (hFar - 22) * pull
		camVal.Value = CFrame.lookAt(center + Vector3.new(math.sin(ang) * dist, h, math.cos(ang) * dist), center + Vector3.new(0, 8, 0))

		if neonGlow and t >= 5 and not neonFading then
			neonFading = true
			tw(neonGlow, 3.5, { FillTransparency = 1, OutlineTransparency = 1 }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
		end

		if t >= EXPLOSIONS * interval and not absorbDone then
			absorbDone = true
			absorbing2 = false
			fadeOutSound(absorbHum2, 1)
			tw(shakeVal, 2, { Value = 0 })
			fadeOutSound(quake2, 2)
			playSound("fade", 1)
		end
	end
	shakeVal.Value = 0

	local tw1 = os.clock()
	while os.clock() - tw1 < 0.5 do
		local dt = RunService.Heartbeat:Wait()
		ang += 0.55 * dt
		camVal.Value = CFrame.lookAt(center + Vector3.new(math.sin(ang) * distFar, hFar, math.cos(ang) * distFar), center + Vector3.new(0, 8, 0))
	end

	if neonGlow then
		neonGlow:Destroy()
		neonGlow = nil
	end

	clearFormInstant(char)
	applyAura(char, cfg.aura or true)
	powerHairSaved = hairBegin(char)
	hairColorTo(powerHairSaved, cfg.hairColor or Color3.new(1, 1, 1), 0.6, cfg.hairVC or Vector3.new(1, 1, 1))
	if cfg.copyHair then
		table.clear(savedHair)
		for _, rec in ipairs(powerHairSaved) do table.insert(savedHair, rec) end
		powerHairSaved = {}
	end

	local head = char:FindFirstChild("Head")
	local headPos = head and head.Position or (center + Vector3.new(0, 1.5, 0))
	local legPos = center - Vector3.new(0, 2, 0)
	camera.FieldOfView = 60
	camVal.Value = CFrame.lookAt(legPos - look * 5 + Vector3.new(0, -0.5, 0), legPos)
	playSound("camMove", 1)
	tw(camVal, 5, { Value = CFrame.lookAt(headPos - look * 5 + Vector3.new(0, 0.5, 0), headPos) }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
	task.wait(5)

	camera.FieldOfView = 70
	tw(camVal, 1.2, { Value = CFrame.lookAt(center - look * 12 + Vector3.new(0, 3, 0), center + Vector3.new(0, 1.5, 0)) })
	playSound("borders", 0.8)
	tw(topBar, 0.8, { Size = UDim2.new(1, 0, 0, 0) })
	tw(bottomBar, 0.8, { Size = UDim2.new(1, 0, 0, 0) })
	task.wait(1.2)

end

function startPowerUp()
	if running or not transformed then return end
	local char, hum, root = canUseMove()
	if not char then return end

	stopCharge()
	running = true
	chargeBtn.Visible = false
	dodgeBtn.Visible = false
	powerBtn.Visible = false
	if resetKaioken then resetKaioken() end
	playSound("click", 1)

	local ok, err = pcall(runPowerUpCutscene, char, hum, root, { neon = true })
	if char then
		for _, d in ipairs(char:GetDescendants()) do
			if d:IsA("Highlight") and d.Name == "SSBGlow" then d:Destroy() end
		end
	end

	stopCamera(hum)
	destroyLightingFx()
	restoreCoreGui()
	endCutsceneSounds()
	if char then setLocalHidden(char, 0) end
	if root and root.Parent then root.Anchored = false end
	if fx then fx:Destroy() fx = nil end
	for _, snd in ipairs(activeSounds) do
		if snd and snd.Parent then snd:Destroy() end
	end
	table.clear(activeSounds)
	blackFrame.BackgroundTransparency = 1
	flashFrame.BackgroundTransparency = 1
	topBar.Size = UDim2.new(1, 0, 0, 0)
	bottomBar.Size = UDim2.new(1, 0, 0, 0)
	if hum and hum.Parent then hum.CameraOffset = Vector3.new(0, 0, 0) end

	running = false
	if hum and hum.Health > 0 then
		transformed = true
		if ok then formState = "power" end
		dodgeBtn.Visible = true
		powerBtn.Visible = true
		for _, b in pairs(kaiButtons) do b.Visible = true end
		chargeBtn.Visible = true
	end
end

local function startSSB()
	if running or transformed then return end
	local char, hum, root = canUseMove()
	if not char then return end

	running = true
	activateBtn.Visible = false
	ssbBtn.Visible = false
	chargeBtn.Visible = false
	dodgeBtn.Visible = false
	powerBtn.Visible = false
	if resetKaioken then resetKaioken() end

	local waited = 0
	while pendingSounds > 0 and waited < 4 do
		waited += task.wait(0.1)
	end
	playSound("click", 1)

	local cfg = {
		neon = true,
		sphereColor = Color3.fromRGB(0, 210, 255),
		hairColor = Color3.fromRGB(0, 220, 255),
		hairVC = Vector3.new(0, 0.86, 1),
		aura = "cyan",
		copyHair = true,
		interval = 0.75,
		maxR = 235,
	}
	local ok, err = pcall(runPowerUpCutscene, char, hum, root, cfg)

	stopCamera(hum)
	destroyLightingFx()
	restoreCoreGui()
	endCutsceneSounds()
	if char then
		setLocalHidden(char, 0)
		for _, d in ipairs(char:GetDescendants()) do
			if d:IsA("Highlight") and d.Name == "SSBGlow" then d:Destroy() end
		end
	end
	if root and root.Parent then root.Anchored = false end
	if fx then fx:Destroy() fx = nil end
	for _, snd in ipairs(activeSounds) do
		if snd and snd.Parent then snd:Destroy() end
	end
	table.clear(activeSounds)
	blackFrame.BackgroundTransparency = 1
	flashFrame.BackgroundTransparency = 1
	topBar.Size = UDim2.new(1, 0, 0, 0)
	bottomBar.Size = UDim2.new(1, 0, 0, 0)
	if hum and hum.Parent then hum.CameraOffset = Vector3.new(0, 0, 0) end

	running = false
	if ok and hum.Health > 0 then
		transformed = true
		formState = "ssb"
		powerBtn.Visible = true
		for _, b in pairs(kaiButtons) do b.Visible = true end
		chargeBtn.Visible = true
	else
		ssbBtn.Visible = ssbEquipped
	end
end

ssbBtn.Activated:Connect(startSSB)

local function powerDownFromPower()
	local char = player.Character
	if not char then return end

	poweringDown = true
	stopCharge()
	chargeBtn.Visible = false
	powerBtn.Visible = false
	if resetKaioken then resetKaioken() end
	dodgeBtn.Visible = false
	playSound("click", 1)
	local snd = playSound("powerDown", 1)
	if snd then
		tw(snd, 0.6, { Volume = 0, PlaybackSpeed = (snd.PlaybackSpeed or 1) * 0.22 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	end

	for _, d in ipairs(char:GetDescendants()) do
		if (d:IsA("ParticleEmitter") and d.Name == "Aura") or (d:IsA("PointLight") and (d.Name == "AuraLight" or d.Name == "EyeLight"))
			or (d:IsA("Highlight") and d.Name == "AuraGlow") or (d:IsA("BasePart") and d.Name == "PowerEye") then
			d:Destroy()
		end
	end
	if auraPulse then auraPulse:Cancel() auraPulse = nil end

	local hs = powerHairSaved
	hairColorTo(hs, Color3.fromRGB(150, 150, 155), 0.25, Vector3.new(0.6, 0.6, 0.62))
	task.wait(1.25)
	hairColorTo(hs, Color3.fromRGB(10, 10, 10), 0.4, Vector3.new(0.05, 0.05, 0.05))
	task.wait(0.4)

	table.clear(savedHair)
	for _, rec in ipairs(hs) do table.insert(savedHair, rec) end
	powerHairSaved = {}

	applyAura(char)
	formState = "ui"
	poweringDown = false
	dodgeBtn.Visible = true
	powerBtn.Visible = true
	chargeBtn.Visible = true
end

local function powerDownFromSSB()
	local char = player.Character
	if not char then return end

	poweringDown = true
	stopCharge()
	chargeBtn.Visible = false
	powerBtn.Visible = false
	if resetKaioken then resetKaioken() end
	playSound("click", 1)
	local snd = playSound("powerDown", 1)
	if snd then
		tw(snd, 0.6, { Volume = 0, PlaybackSpeed = (snd.PlaybackSpeed or 1) * 0.22 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	end

	for _, d in ipairs(char:GetDescendants()) do
		if (d:IsA("ParticleEmitter") and d.Name == "Aura") or (d:IsA("PointLight") and (d.Name == "AuraLight" or d.Name == "EyeLight"))
			or (d:IsA("Highlight") and d.Name == "AuraGlow") or (d:IsA("BasePart") and d.Name == "PowerEye") then
			d:Destroy()
		end
	end
	if auraPulse then auraPulse:Cancel() auraPulse = nil end

	local hs = savedHair
	hairColorTo(hs, Color3.fromRGB(150, 150, 155), 0.25, Vector3.new(0.6, 0.6, 0.62))
	task.wait(1.25)
	for _, rec in ipairs(hs) do
		if rec.handle and rec.handle.Parent then tw(rec.handle, 0.4, { Color = rec.color }) end
	end
	task.wait(0.4)
	hairEnd(hs)
	table.clear(savedHair)

	transformed = false
	formState = "none"
	poweringDown = false
	if toolEquipped then activateBtn.Visible = true end
	if ssbEquipped then ssbBtn.Visible = true end
end

local function powerDown()
	if poweringDown or running or not transformed then return end
	if formState == "ssb" then
		powerDownFromSSB()
		return
	end
	if formState == "power" then
		powerDownFromPower()
		return
	end
	local char = player.Character
	if not char then return end

	poweringDown = true
	stopCharge()
	chargeBtn.Visible = false
	powerBtn.Visible = false
	if resetKaioken then resetKaioken() end
	dodgeBtn.Visible = false
	playSound("click", 1)

	local FADE = 0.05
	local SND = 0.6
	local snd = playSound("powerDown", 1)
	if snd then
		tw(snd, SND, { Volume = 0, PlaybackSpeed = (snd.PlaybackSpeed or 1) * 0.22 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	end
	local low = playSound("powerDownLow", 1)
	if low then
		tw(low, SND, { Volume = 0, PlaybackSpeed = (low.PlaybackSpeed or 1) * 0.4 }, Enum.EasingStyle.Sine, Enum.EasingDirection.In)
	end
	local whoosh = playSound("powerDownWhoosh", 1)
	if whoosh then
		tw(whoosh, SND, { Volume = 0, PlaybackSpeed = (whoosh.PlaybackSpeed or 1) * 0.5 }, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
	end

	if auraPulse then auraPulse:Cancel() auraPulse = nil end
	for _, d in ipairs(char:GetDescendants()) do
		if d:IsA("ParticleEmitter") and d.Name == "Aura" then
			tw(d, FADE * 0.8, { Rate = 0 }, Enum.EasingStyle.Sine, Enum.EasingDirection.In)
		elseif d:IsA("Highlight") and d.Name == "AuraGlow" then
			tw(d, FADE, { FillTransparency = 1, OutlineTransparency = 1 }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
		elseif d:IsA("PointLight") and d.Name == "AuraLight" then
			tw(d, FADE, { Brightness = 0, Range = 4 }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
		elseif d:IsA("PointLight") and d.Name == "EyeLight" then
			tw(d, FADE, { Brightness = 0 })
		elseif d:IsA("BasePart") and d.Name == "PowerEye" then
			tw(d, FADE, { Transparency = 1 })
		end
	end

	for _, h in ipairs(savedHair) do
		if h.handle and h.handle.Parent then
			tw(h.handle, FADE, { Color = h.color }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
		end
	end

	task.wait(FADE)
	playSound("powerDownEnd", 1)

	for _, h in ipairs(savedHair) do
		if h.handle and h.handle.Parent then
			h.handle.Color = h.color
			if h.texture ~= nil and h.handle:IsA("MeshPart") then
				h.handle.TextureID = h.texture
			end
			for _, m in ipairs(h.meshes) do
				if m.mesh and m.mesh.Parent then
					m.mesh.TextureId = m.tex
					m.mesh.VertexColor = m.vc
				end
			end
		end
	end
	table.clear(savedHair)
	for _, d in ipairs(char:GetDescendants()) do
		if (d:IsA("ParticleEmitter") and d.Name == "Aura") or (d:IsA("PointLight") and (d.Name == "AuraLight" or d.Name == "EyeLight"))
			or (d:IsA("Highlight") and d.Name == "AuraGlow") or (d:IsA("BasePart") and d.Name == "PowerEye") then
			d:Destroy()
		end
	end

	transformed = false
	formState = "none"
	poweringDown = false
	if toolEquipped then
		activateBtn.Visible = true
	end
	if ssbEquipped then
		ssbBtn.Visible = true
	end
end

powerBtn.Activated:Connect(powerDown)

local function addTool(name, onEquipped, onUnequipped)
	local backpack = player:WaitForChild("Backpack")
	if backpack:FindFirstChild(name) or (player.Character and player.Character:FindFirstChild(name)) then return end

	local tool = Instance.new("Tool")
	tool.Name = name
	tool.ToolTip = name
	tool.RequiresHandle = false
	tool.CanBeDropped = false
	tool.Equipped:Connect(onEquipped)
	tool.Unequipped:Connect(onUnequipped)
	tool.Parent = backpack
end

local function giveTool()
	addTool(TOOL_NAME, function()
		toolEquipped = true
		if not transformed and not running and not poweringDown then
			activateBtn.Visible = true
		end
	end, function()
		toolEquipped = false
		if not running then
			activateBtn.Visible = false
		end
	end)

	addTool("Super Saiyan Blue", function()
		ssbEquipped = true
		if not transformed and not running and not poweringDown then
			ssbBtn.Visible = true
		end
	end, function()
		ssbEquipped = false
		if not running then
			ssbBtn.Visible = false
		end
	end)
end

local function onCharacter(char)
	transformed = false
	formState = "none"
	running = false
	poweringDown = false
	toolEquipped = false
	ssbEquipped = false
	dodgeCooldown = false
	table.clear(savedHair)
	powerHairSaved = {}
	if auraPulse then auraPulse:Cancel() auraPulse = nil end
	activateBtn.Visible = false
	ssbBtn.Visible = false
	stopCharge()
	dodgeBtn.Visible = false
	chargeBtn.Visible = false
	powerBtn.Visible = false
	if resetKaioken then resetKaioken() end
	char:WaitForChild("Humanoid")
	task.wait(0.5)
	giveTool()
end

tc(player.CharacterAdded:Connect(onCharacter))
if player.Character then
	task.spawn(onCharacter, player.Character)
end

pcall(function()
	StarterGui:SetCore("SendNotification", {
		Title = "Ultra Instinct loaded",
		Text = "Equip Ultra Instinct or Super Saiyan Blue from the toolbar.",
		Duration = 6,
	})
end)
