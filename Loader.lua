local REPO = "https://raw.githubusercontent.com/abdulkhaliqhector-commits/Purple-peak-skybox/main/"
local Lighting = game:GetService("Lighting")
local FOLDER = "PurplePeaksSkybox"
if isfolder and not isfolder(FOLDER) then makefolder(FOLDER) end

local function face(n)
    local path = FOLDER .. "/Skybox" .. n .. ".png"
    if not isfile(path) then
        local ok, data = pcall(function() return game:HttpGet(REPO .. "Skybox" .. n .. ".png") end)
        if ok and data and #data > 1000 then writefile(path, data) else warn("couldn't download Skybox" .. n) end
    end
    local ok, asset = pcall(getcustomasset, path)
    return ok and asset or ""
end

for _, c in ipairs(Lighting:GetChildren()) do
    if c:IsA("Sky") then c:Destroy() end
end

local sky = Instance.new("Sky")
for _, n in ipairs({ "Bk", "Dn", "Ft", "Lf", "Rt", "Up" }) do
    sky["Skybox" .. n] = face(n)
end
sky.CelestialBodiesShown = false
sky.StarCount = 0
sky.Parent = Lighting

Lighting.ClockTime = 18.3
Lighting.Ambient = Color3.fromRGB(70, 55, 100)
Lighting.OutdoorAmbient = Color3.fromRGB(120, 95, 150)
local atm = Lighting:FindFirstChildOfClass("Atmosphere") or Instance.new("Atmosphere")
atm.Density = 0.3
atm.Color = Color3.fromRGB(200, 120, 170)
atm.Decay = Color3.fromRGB(80, 60, 130)
atm.Haze = 1.8
atm.Parent = Lighting

Lighting.ChildAdded:Connect(function(c)
    if c:IsA("Sky") and c ~= sky then task.defer(function() c:Destroy() end) end
end)
print("Purple Peaks skybox loaded")
