-- Neon Harbor: procedural starter map
-- Place this Script in ServerScriptService. It builds the map automatically when the server starts.
-- No plugins or external assets are required.

local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")

local old = Workspace:FindFirstChild("NeonHarbor")
if old then old:Destroy() end

local map = Instance.new("Folder")
map.Name = "NeonHarbor"
map.Parent = Workspace

local function part(name, size, position, color, material, parent)
    local p = Instance.new("Part")
    p.Name = name
    p.Size = size
    p.Position = position
    p.Anchored = true
    p.Color = color
    p.Material = material or Enum.Material.SmoothPlastic
    p.TopSurface = Enum.SurfaceType.Smooth
    p.BottomSurface = Enum.SurfaceType.Smooth
    p.Parent = parent or map
    return p
end

local function model(name)
    local m = Instance.new("Model")
    m.Name = name
    m.Parent = map
    return m
end

local grass = Color3.fromRGB(66, 130, 83)
asphalt = Color3.fromRGB(42, 47, 58)
local concrete = Color3.fromRGB(166, 174, 183)
local white = Color3.fromRGB(238, 242, 247)
local cyan = Color3.fromRGB(45, 220, 235)
local gold = Color3.fromRGB(255, 190, 75)

-- Environment and base
Lighting.ClockTime = 18.4
Lighting.Brightness = 2
Lighting.EnvironmentDiffuseScale = 0.45
Lighting.EnvironmentSpecularScale = 0.7
Lighting.Ambient = Color3.fromRGB(105, 118, 145)
Lighting.OutdoorAmbient = Color3.fromRGB(130, 140, 160)

part("IslandBase", Vector3.new(520, 8, 520), Vector3.new(0, -5, 0), grass, Enum.Material.Grass)
part("CentralRoad", Vector3.new(44, 0.3, 460), Vector3.new(0, -0.7, 0), asphalt, Enum.Material.Asphalt)
part("CrossRoad", Vector3.new(460, 0.3, 44), Vector3.new(0, -0.68, 0), asphalt, Enum.Material.Asphalt)

-- Road markings
for z = -210, 210, 30 do
    part("RoadDash", Vector3.new(2, 0.12, 13), Vector3.new(0, -0.48, z), white, Enum.Material.Neon)
end
for x = -210, 210, 30 do
    part("RoadDash", Vector3.new(13, 0.12, 2), Vector3.new(x, -0.46, 0), white, Enum.Material.Neon)
end

-- Sidewalks and a central waterfront-style plaza
part("NorthSidewalk", Vector3.new(58, 0.7, 460), Vector3.new(0, -0.25, -52), concrete)
part("SouthSidewalk", Vector3.new(58, 0.7, 460), Vector3.new(0, -0.25, 52), concrete)
part("EastSidewalk", Vector3.new(460, 0.7, 58), Vector3.new(52, -0.25, 0), concrete)
part("WestSidewalk", Vector3.new(460, 0.7, 58), Vector3.new(-52, -0.25, 0), concrete)
part("HarborPlaza", Vector3.new(120, 1, 120), Vector3.new(105, 0, 105), Color3.fromRGB(91, 111, 137), Enum.Material.Slate)

-- Plaza fountain
local fountain = model("Fountain")
part("FountainBase", Vector3.new(34, 2, 34), Vector3.new(105, 1.5, 105), white, Enum.Material.Marble, fountain)
local water = part("FountainWater", Vector3.new(27, 0.5, 27), Vector3.new(105, 2.8, 105), cyan, Enum.Material.Glass, fountain)
water.Transparency = 0.25
part("FountainCenter", Vector3.new(5, 8, 5), Vector3.new(105, 6, 105), white, Enum.Material.Marble, fountain)

-- Building generator
local palette = {
    Color3.fromRGB(64, 83, 112),
    Color3.fromRGB(91, 78, 119),
    Color3.fromRGB(105, 113, 128),
    Color3.fromRGB(50, 91, 103),
    Color3.fromRGB(130, 91, 74),
}
local function building(name, x, z, width, depth, height, color)
    local b = model(name)
    part("Structure", Vector3.new(width, height, depth), Vector3.new(x, height / 2, z), color, Enum.Material.Concrete, b)
    part("Roof", Vector3.new(width + 2, 2, depth + 2), Vector3.new(x, height + 1, z), Color3.fromRGB(35, 42, 56), Enum.Material.Metal, b)
    -- Repeating glowing windows on the street-facing side
    local rows = math.max(2, math.floor(height / 12))
    local cols = math.max(2, math.floor(width / 10))
    for row = 1, rows do
        for col = 1, cols do
            local wx = x - width/2 + col * width/(cols+1)
            local wy = 4 + row * (height-8)/(rows+1)
            part("Window", Vector3.new(2.5, 3.5, 0.25), Vector3.new(wx, wy, z - depth/2 - 0.2), (row+col)%3 == 0 and gold or cyan, Enum.Material.Neon, b)
        end
    end
    return b
end

building("HarborHotel", -105, -105, 54, 48, 78, palette[1])
building("ArcadeTower", -175, -95, 42, 52, 58, palette[2])
building("Market", -105, -175, 62, 42, 32, palette[3])
building("SkylineA", 105, -105, 48, 54, 92, palette[4])
building("SkylineB", 175, -105, 46, 48, 66, palette[1])
building("Workshop", 105, 175, 62, 48, 36, palette[5])
building("Apartments", 175, 175, 50, 54, 72, palette[2])
building("Cafe", -175, 175, 44, 46, 28, palette[3])

-- Trees, benches, and street lamps
for x = -210, 210, 70 do
    for _, z in ipairs({-75, 75}) do
        local tree = model("Tree")
        part("Trunk", Vector3.new(3, 12, 3), Vector3.new(x, 6, z), Color3.fromRGB(103, 69, 43), Enum.Material.Wood, tree)
        local crown = part("Leaves", Vector3.new(15, 15, 15), Vector3.new(x, 15, z), Color3.fromRGB(43, 145, 91), Enum.Material.Grass, tree)
        crown.Shape = Enum.PartType.Ball
    end
end

for x = -190, 190, 95 do
    for _, z in ipairs({-34, 34}) do
        local lamp = model("StreetLamp")
        part("Pole", Vector3.new(1, 17, 1), Vector3.new(x, 8.5, z), Color3.fromRGB(45, 52, 65), Enum.Material.Metal, lamp)
        local bulb = part("Light", Vector3.new(4, 1, 4), Vector3.new(x, 17, z), gold, Enum.Material.Neon, lamp)
        local light = Instance.new("PointLight")
        light.Color = gold
        light.Range = 24
        light.Brightness = 1.5
        light.Parent = bulb
    end
end

-- Player spawn at the plaza entrance
local spawn = Instance.new("SpawnLocation")
spawn.Name = "HarborSpawn"
spawn.Size = Vector3.new(12, 1, 12)
spawn.Position = Vector3.new(70, 1, 150)
spawn.Anchored = true
spawn.Neutral = true
spawn.Duration = 0
spawn.Color = cyan
spawn.Material = Enum.Material.Neon
spawn.Parent = map

print("Neon Harbor map generated.")
