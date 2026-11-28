--====================================================
-- ZENT HUB - MULTI SHADER PACK (STANDALONE)
-- Chay rieng, khong can ZENT HUB / UI Library
-- Cac hieu ung chi thay doi Lighting tren may nguoi choi
--====================================================

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- Don ban shader cu
for _, parent in ipairs({PlayerGui, game:GetService("CoreGui")}) do
    pcall(function()
        local old = parent:FindFirstChild("ZENT_SHADER_PACK")
        if old then old:Destroy() end
    end)
end

-- Luu lai Lighting goc de khoi phuc
local original = {
    Ambient = Lighting.Ambient,
    OutdoorAmbient = Lighting.OutdoorAmbient,
    Brightness = Lighting.Brightness,
    ExposureCompensation = Lighting.ExposureCompensation,
    ClockTime = Lighting.ClockTime,
    GlobalShadows = Lighting.GlobalShadows
}

-- Chi tao va quan ly cac effect cua script nay
local function getOrCreate(className, name)
    local effect = Lighting:FindFirstChild(name)
    if effect and effect.ClassName == className then
        return effect
    end

    effect = Instance.new(className)
    effect.Name = name
    effect.Parent = Lighting
    return effect
end

local Color = getOrCreate("ColorCorrectionEffect", "ZENT_Shader_Color")
local Bloom = getOrCreate("BloomEffect", "ZENT_Shader_Bloom")
local Rays = getOrCreate("SunRaysEffect", "ZENT_Shader_Rays")

local function setBase(ambient, outdoor, brightness, exposure, clock, shadows)
    Lighting.Ambient = ambient
    Lighting.OutdoorAmbient = outdoor
    Lighting.Brightness = brightness
    Lighting.ExposureCompensation = exposure
    Lighting.ClockTime = clock
    Lighting.GlobalShadows = shadows
end

local function setEffects(tint, saturation, contrast, bloomIntensity, bloomSize, raysIntensity)
    Color.Enabled = true
    Color.TintColor = tint
    Color.Saturation = saturation
    Color.Contrast = contrast

    Bloom.Enabled = bloomIntensity > 0
    Bloom.Intensity = bloomIntensity
    Bloom.Size = bloomSize
    Bloom.Threshold = 1.1

    Rays.Enabled = raysIntensity > 0
    Rays.Intensity = raysIntensity
    Rays.Spread = 0.75
end

local presets = {
    {
        name = "CINEMATIC",
        desc = "Mau phim am, tuong phan vua",
        apply = function()
            setBase(Color3.fromRGB(105, 105, 115), Color3.fromRGB(125, 125, 135), 2, 0.05, 14, true)
            setEffects(Color3.fromRGB(255, 239, 220), -0.08, 0.12, 0.12, 18, 0.025)
        end
    },
    {
        name = "VIBRANT",
        desc = "Mau tuoi va ro net hon",
        apply = function()
            setBase(Color3.fromRGB(125, 125, 135), Color3.fromRGB(150, 150, 160), 2.2, 0.1, 14, true)
            setEffects(Color3.fromRGB(255, 255, 245), 0.28, 0.08, 0.10, 16, 0.02)
        end
    },
    {
        name = "SUNSET",
        desc = "Tong vang cam nhu hoang hon",
        apply = function()
            setBase(Color3.fromRGB(125, 95, 85), Color3.fromRGB(170, 125, 100), 1.8, 0.0, 17.5, true)
            setEffects(Color3.fromRGB(255, 205, 165), 0.08, 0.16, 0.16, 22, 0.045)
        end
    },
    {
        name = "NIGHT",
        desc = "Tong lanh, toi va huyen ao",
        apply = function()
            setBase(Color3.fromRGB(45, 55, 90), Color3.fromRGB(65, 75, 115), 1.1, -0.15, 1, true)
            setEffects(Color3.fromRGB(175, 195, 255), -0.12, 0.18, 0.08, 14, 0)
        end
    },
    {
        name = "SOFT",
        desc = "Anh sang diu, it choi",
        apply = function()
            setBase(Color3.fromRGB(145, 145, 150), Color3.fromRGB(165, 165, 170), 1.8, 0.05, 14, false)
            setEffects(Color3.fromRGB(255, 250, 240), -0.03, -0.04, 0.06, 12, 0)
        end
    },
    {
        name = "REALISTIC",
        desc = "Mau gan tu nhien, hieu ung nhe",
        apply = function()
            setBase(Color3.fromRGB(115, 115, 120), Color3.fromRGB(140, 140, 145), 2, 0, 14, true)
            setEffects(Color3.fromRGB(255, 250, 240), 0.02, 0.06, 0.04, 10, 0.01)
        end
    }
}

local function restoreLighting()
    Lighting.Ambient = original.Ambient
    Lighting.OutdoorAmbient = original.OutdoorAmbient
    Lighting.Brightness = original.Brightness
    Lighting.ExposureCompensation = original.ExposureCompensation
    Lighting.ClockTime = original.ClockTime
    Lighting.GlobalShadows = original.GlobalShadows

    Color.Enabled = false
    Bloom.Enabled = false
    Rays.Enabled = false
end

-- Tao giao dien
local Gui = Instance.new("ScreenGui")
Gui.Name = "ZENT_SHADER_PACK"
Gui.ResetOnSpawn = false
Gui.IgnoreGuiInset = true

local ok = pcall(function()
    Gui.Parent = game:GetService("CoreGui")
end)
if not ok then
    Gui.Parent = PlayerGui
end

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(285, 390)
Main.Position = UDim2.new(0.5, -142, 0.5, -195)
Main.BackgroundColor3 = Color3.fromRGB(24, 27, 35)
Main.BorderSizePixel = 0
Main.Parent = Gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = Main

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(65, 145, 235)
stroke.Thickness = 1.5
stroke.Parent = Main

local Header = Instance.new("TextLabel")
Header.Size = UDim2.new(1, -48, 0, 44)
Header.Position = UDim2.fromOffset(12, 0)
Header.BackgroundTransparency = 1
Header.Text = "ZENT MULTI SHADER"
Header.TextColor3 = Color3.new(1, 1, 1)
Header.TextSize = 18
Header.Font = Enum.Font.GothamBold
Header.TextXAlignment = Enum.TextXAlignment.Left
Header.Parent = Main

local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(36, 36)
Close.Position = UDim2.new(1, -40, 0, 4)
Close.BackgroundColor3 = Color3.fromRGB(170, 55, 55)
Close.Text = "X"
Close.TextColor3 = Color3.new(1, 1, 1)
Close.TextSize = 18
Close.Font = Enum.Font.GothamBold
Close.Parent = Main
Instance.new("UICorner", Close).CornerRadius = UDim.new(0, 8)

local Info = Instance.new("TextLabel")
Info.Size = UDim2.new(1, -20, 0, 28)
Info.Position = UDim2.fromOffset(10, 43)
Info.BackgroundTransparency = 1
Info.Text = "Chon mot phong cach hinh anh"
Info.TextColor3 = Color3.fromRGB(185, 195, 210)
Info.TextSize = 12
Info.Font = Enum.Font.Gotham
Info.Parent = Main

local Scroll = Instance.new("ScrollingFrame")
Scroll.Position = UDim2.fromOffset(10, 76)
Scroll.Size = UDim2.new(1, -20, 1, -86)
Scroll.BackgroundTransparency = 1
Scroll.BorderSizePixel = 0
Scroll.ScrollBarThickness = 4
Scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
Scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
Scroll.Parent = Main

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0, 7)
Layout.SortOrder = Enum.SortOrder.LayoutOrder
Layout.Parent = Scroll

local function makeButton(text, callback, color)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -4, 0, 42)
    button.BackgroundColor3 = color or Color3.fromRGB(43, 50, 65)
    button.Text = text
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.AutoButtonColor = true
    button.Parent = Scroll
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)
    button.Activated:Connect(callback)
    return button
end

for _, preset in ipairs(presets) do
    makeButton(preset.name .. "  |  " .. preset.desc, function()
        local success, err = pcall(preset.apply)
        if success then
            Info.Text = "Dang bat: " .. preset.name
        else
            Info.Text = "Loi shader: " .. tostring(err)
            warn("[ZENT SHADER] " .. tostring(err))
        end
    end)
end

makeButton("RESTORE DEFAULT", function()
    restoreLighting()
    Info.Text = "Da khoi phuc Lighting ban dau"
end, Color3.fromRGB(125, 75, 45))

local Open = Instance.new("TextButton")
Open.Size = UDim2.fromOffset(52, 52)
Open.Position = UDim2.new(0, 14, 0.5, -26)
Open.BackgroundColor3 = Color3.fromRGB(35, 110, 220)
Open.Text = "ZS"
Open.TextColor3 = Color3.new(1, 1, 1)
Open.TextSize = 18
Open.Font = Enum.Font.GothamBlack
Open.Visible = false
Open.Parent = Gui
Instance.new("UICorner", Open).CornerRadius = UDim.new(1, 0)

Close.Activated:Connect(function()
    Main.Visible = false
    Open.Visible = true
end)

Open.Activated:Connect(function()
    Main.Visible = true
    Open.Visible = false
end)

-- Keo giao dien tren dien thoai va may tinh
local dragging = false
local dragInput, dragStart, startPos

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
        dragInput = input
    end
end)

Header.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

print("ZENT MULTI SHADER loaded")
