--====================================
-- 🚀 FULL SPACESHIP ATTRIBUTE SLIDER UI
-- Rayfield UI (All Attributes)
--====================================

local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

local Window = Rayfield:CreateWindow({
    Name = "🚀 Spaceship Full Booster",
    LoadingTitle = "Spaceship Attributes UI",
    LoadingSubtitle = "ครบทุกค่าในรูป",
    ConfigurationSaving = {
        Enabled = false
    }
})

-- Services
local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- หา Spaceship ใกล้ตัวสุด
local function getClosestShip()
    local char = player.Character
    if not char then return nil end

    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end

    local closest, dist = nil, math.huge

    for _,m in pairs(workspace:GetChildren()) do
        if m:IsA("Model") and m.Name:find("Spaceship") then
            local part = m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart")
            if part then
                local d = (part.Position - hrp.Position).Magnitude
                if d < dist then
                    dist = d
                    closest = m
                end
            end
        end
    end

    return closest
end

-- Tab
local Tab = Window:CreateTab("⚙️ Attributes", 4483362458)

-- ฟังก์ชันสร้าง Slider Attribute
local function MakeSlider(title, attr, min, max, default)
    Tab:CreateSlider({
        Name = title,
        Range = {min, max},
        Increment = 1,
        Suffix = attr,
        CurrentValue = default,
        Callback = function(val)
            local ship = getClosestShip()
            if ship then
                ship:SetAttribute(attr, val)
            end
        end
    })
end

--===============================
-- ✅ ALL ATTRIBUTES FROM IMAGE
--===============================

MakeSlider("⛽ Fuel", "fuel", 0, 1000, 100)
MakeSlider("🛢 Max Fuel", "maxFuel", 0, 5000, 9999) 

MakeSlider("🚀 Max Speed", "maxSpeed", 1, 500, 99999) 
MakeSlider("🏎 Ride Power", "ridePower", 1, 500, 99999) 

MakeSlider("🐎 Horse Power", "horsePower", 0, 10000, 9999) 
MakeSlider("🛸 Hover Power", "hoverPower", 0, 20000, 9999) 

MakeSlider("⛏ Mine Power", "minePower", 0, 10000, 9999) 

MakeSlider("📦 Storage", "storage", 0, 500000, 999)

--===============================
-- Refresh Button
--===============================

Tab:CreateButton({
    Name = "🔄 Refresh Spaceship Target",
    Callback = function()
        local ship = getClosestShip()
        if ship then
            Rayfield:Notify({
                Title = "🚀 Found Ship!",
                Content = ship.Name,
                Duration = 2
            })
        else
            Rayfield:Notify({
                Title = "❌ Not Found",
                Content = "No Spaceship near you",
                Duration = 2
            })
        end
    end
})

-- Info
Tab:CreateParagraph({
    Title = "✅ วิธีใช้",
    Content = "นั่งยานก่อน แล้วลาก Slider เพื่อปรับค่าทั้งหมดในรูปได้ทันที"
})

--===============================
-- 🔥 HBOX SIZE SLIDER (Basic Miner)
--===============================

Tab:CreateSlider({
    Name = "📦 HBOX Size (Basic Miner)",
    Range = {1, 1000},
    Increment = 1,
    CurrentValue = 20,
    Callback = function(val)
        local ship = getClosestShip()
        if ship and ship:FindFirstChild("Basic Miner") then
            local miner = ship["Basic Miner"]

            if miner:FindFirstChild("HBOX") then
                local hbox = miner.HBOX
                hbox.Size = Vector3.new(val, val, val)
                hbox.Transparency = 0.5
                hbox.CanCollide = false
            end
        end
    end
})
