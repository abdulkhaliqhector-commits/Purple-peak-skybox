--[[
	Purple Peaks Skybox
	A dusk skybox: misty mountain ranges, pink valley glow, low sun and soft clouds.

	HOW TO USE
	1. Upload the six images in /faces to Roblox (Creator Hub > Creations > Images,
	   or Studio's Asset Manager > Import). Upload each file AS-IS: the up and down
	   faces are already rotated the way Roblox wants them.
	2. Paste each image's asset ID into SKYBOX_IDS below (numbers only).
	3. Put this script in ServerScriptService (everyone sees it) or in
	   StarterPlayerScripts as a LocalScript (only that player sees it).
]]

local Lighting = game:GetService("Lighting")

---------------------------------------------------------------------
-- CONFIG
---------------------------------------------------------------------
local SKYBOX_IDS = {
	Bk = 0, -- faces/SkyboxBk.png
	Dn = 0, -- faces/SkyboxDn.png
	Ft = 0, -- faces/SkyboxFt.png
	Lf = 0, -- faces/SkyboxLf.png
	Rt = 0, -- faces/SkyboxRt.png
	Up = 0, -- faces/SkyboxUp.png
}

local SETTINGS = {
	ReplaceExistingSkies = true, -- remove any other Sky in Lighting
	ShowSunAndMoon = false,      -- the images already have a sun painted in
	StarCount = 0,
	SpinSpeed = 0,               -- degrees per second; try 0.5 for a slow drift (0 = off)
	ApplyMoodLighting = true,    -- purple ambient light + pink haze to match the sky
}

---------------------------------------------------------------------
-- SKY
---------------------------------------------------------------------
local function assetId(id)
	return "rbxassetid://" .. tostring(id)
end

for face, id in pairs(SKYBOX_IDS) do
	if id == 0 then
		warn(("[PurplePeaksSkybox] Skybox%s has no asset ID yet; paste it into SKYBOX_IDS."):format(face))
	end
end

if SETTINGS.ReplaceExistingSkies then
	for _, child in ipairs(Lighting:GetChildren()) do
		if child:IsA("Sky") then
			child:Destroy()
		end
	end
end

local sky = Instance.new("Sky")
sky.Name = "PurplePeaksSky"
sky.SkyboxBk = assetId(SKYBOX_IDS.Bk)
sky.SkyboxDn = assetId(SKYBOX_IDS.Dn)
sky.SkyboxFt = assetId(SKYBOX_IDS.Ft)
sky.SkyboxLf = assetId(SKYBOX_IDS.Lf)
sky.SkyboxRt = assetId(SKYBOX_IDS.Rt)
sky.SkyboxUp = assetId(SKYBOX_IDS.Up)
sky.CelestialBodiesShown = SETTINGS.ShowSunAndMoon
sky.StarCount = SETTINGS.StarCount
sky.Parent = Lighting

---------------------------------------------------------------------
-- MOOD LIGHTING (optional)
---------------------------------------------------------------------
if SETTINGS.ApplyMoodLighting then
	Lighting.ClockTime = 18.3
	Lighting.Brightness = 1.6
	Lighting.Ambient = Color3.fromRGB(70, 55, 100)
	Lighting.OutdoorAmbient = Color3.fromRGB(120, 95, 150)
	Lighting.ColorShift_Top = Color3.fromRGB(255, 170, 190)
	Lighting.ColorShift_Bottom = Color3.fromRGB(90, 60, 130)
	Lighting.EnvironmentDiffuseScale = 0.6
	Lighting.EnvironmentSpecularScale = 0.6

	local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere") or Instance.new("Atmosphere")
	atmosphere.Density = 0.32
	atmosphere.Offset = 0.15
	atmosphere.Color = Color3.fromRGB(200, 120, 170)
	atmosphere.Decay = Color3.fromRGB(80, 60, 130)
	atmosphere.Glare = 0.4
	atmosphere.Haze = 1.8
	atmosphere.Parent = Lighting

	local grade = Lighting:FindFirstChild("PurplePeaksGrade") or Instance.new("ColorCorrectionEffect")
	grade.Name = "PurplePeaksGrade"
	grade.Saturation = 0.12
	grade.Contrast = 0.06
	grade.TintColor = Color3.fromRGB(255, 240, 255)
	grade.Parent = Lighting
end

---------------------------------------------------------------------
-- SLOW SPIN (optional)
---------------------------------------------------------------------
if SETTINGS.SpinSpeed ~= 0 then
	game:GetService("RunService").Heartbeat:Connect(function(dt)
		if not sky.Parent then return end
		local o = sky.SkyboxOrientation
		sky.SkyboxOrientation = Vector3.new(o.X, (o.Y + SETTINGS.SpinSpeed * dt) % 360, o.Z)
	end)
end
