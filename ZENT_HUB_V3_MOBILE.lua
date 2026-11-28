--========================================================
-- ZENT HUB V3 MOBILE - STANDALONE
-- Fly / Shader presets / FPS mode / Halo / Mobile UI
-- Client-side utility. No server-side invincibility.
--========================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local CoreGui = game:GetService("CoreGui")
local Player = Players.LocalPlayer

-- Cleanup previous copy
pcall(function()
    local old = CoreGui:FindFirstChild("ZENT_HUB")
    if old then old:Destroy() end
end)
pcall(function()
    local old = Player:WaitForChild("PlayerGui"):FindFirstChild("ZENT_HUB")
    if old then old:Destroy() end
end)

local Gui = Instance.new("ScreenGui")
Gui.Name = "ZENT_HUB"
Gui.ResetOnSpawn = false
Gui.IgnoreGuiInset = true
local ok = pcall(function() Gui.Parent = CoreGui end)
if not ok then Gui.Parent = Player:WaitForChild("PlayerGui") end

local function Create(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local purple = Color3.fromRGB(145, 85, 255)
local panel = Color3.fromRGB(20, 19, 31)
local buttonOff = Color3.fromRGB(43, 43, 61)
local buttonOn = Color3.fromRGB(42, 145, 102)
local textColor = Color3.fromRGB(245, 242, 255)

local Main = Create("Frame", {
    Name = "Main",
    Size = UDim2.fromOffset(300, 405),
    Position = UDim2.new(0.5, -150, 0.5, -202),
    BackgroundColor3 = panel,
    BorderSizePixel = 0,
    Active = true
}, Gui)
Create("UICorner", {CornerRadius = UDim.new(0, 14)}, Main)
Create("UIStroke", {Color = purple, Thickness = 2}, Main)

local Header = Create("Frame", {
    Size = UDim2.new(1, 0, 0, 46),
    BackgroundColor3 = Color3.fromRGB(54, 34, 91),
    BorderSizePixel = 0
}, Main)
Create("UICorner", {CornerRadius = UDim.new(0, 14)}, Header)

Create("TextLabel", {
    Size = UDim2.new(1, -90, 1, 0),
    Position = UDim2.fromOffset(12, 0),
    BackgroundTransparency = 1,
    Text = "ZENT HUB  V3",
    TextColor3 = textColor,
    TextSize = 19,
    Font = Enum.Font.GothamBlack,
    TextXAlignment = Enum.TextXAlignment.Left
}, Header)

local Minimize = Create("TextButton", {
    Size = UDim2.fromOffset(34, 30),
    Position = UDim2.new(1, -76, 0, 8),
    BackgroundColor3 = Color3.fromRGB(82, 65, 120),
    Text = "-",
    TextColor3 = textColor,
    TextSize = 22,
    Font = Enum.Font.GothamBold
}, Header)
Create("UICorner", {CornerRadius = UDim.new(0, 8)}, Minimize)

local Close = Create("TextButton", {
    Size = UDim2.fromOffset(34, 30),
    Position = UDim2.new(1, -38, 0, 8),
    BackgroundColor3 = Color3.fromRGB(170, 55, 70),
    Text = "X",
    TextColor3 = textColor,
    TextSize = 15,
    Font = Enum.Font.GothamBold
}, Header)
Create("UICorner", {CornerRadius = UDim.new(0, 8)}, Close)

local OpenButton = Create("TextButton", {
    Size = UDim2.fromOffset(56, 56),
    Position = UDim2.new(0, 14, 0.5, -28),
    BackgroundColor3 = Color3.fromRGB(83, 49, 145),
    Text = "Z",
    TextColor3 = textColor,
    TextSize = 27,
    Font = Enum.Font.GothamBlack,
    Visible = false
}, Gui)
Create("UICorner", {CornerRadius = UDim.new(1, 0)}, OpenButton)
Create("UIStroke", {Color = purple, Thickness = 2}, OpenButton)

local Content = Create("ScrollingFrame", {
    Position = UDim2.fromOffset(10, 54),
    Size = UDim2.new(1, -20, 1, -64),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 4,
    ScrollBarImageColor3 = purple,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y
}, Main)
Create("UIListLayout", {
    Padding = UDim.new(0, 7),
    SortOrder = Enum.SortOrder.LayoutOrder
}, Content)

local function Section(name)
    Create("TextLabel", {
        Size = UDim2.new(1, -2, 0, 25),
        BackgroundTransparency = 1,
        Text = "  " .. name,
        TextColor3 = Color3.fromRGB(190, 160, 255),
        TextSize = 13,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left
    }, Content)
end

local function MakeButton(label, callback)
    local b = Create("TextButton", {
        Size = UDim2.new(1, -2, 0, 38),
        BackgroundColor3 = buttonOff,
        BorderSizePixel = 0,
        Text = label,
        TextColor3 = textColor,
        TextSize = 14,
        Font = Enum.Font.GothamBold,
        AutoButtonColor = true
    }, Content)
    Create("UICorner", {CornerRadius = UDim.new(0, 9)}, b)
    b.Activated:Connect(callback)
    return b
end

local function SetToggle(button, label, state)
    button.Text = label .. (state and ": ON" or ": OFF")
    button.BackgroundColor3 = state and buttonOn or buttonOff
end

-- Drag header (touch + mouse)
do
    local dragging, dragInput, dragStart, startPos
    Header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = Main.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

Minimize.Activated:Connect(function()
    Main.Visible = false
    OpenButton.Visible = true
end)
Close.Activated:Connect(function()
    Gui:Destroy()
end)
OpenButton.Activated:Connect(function()
    Main.Visible = true
    OpenButton.Visible = false
end)

-- FLY
Section("MOVEMENT")
local Flying = false
local FlySpeed = 60
local FlyConnection, Velocity, Gyro
local FlyButton
local function StopFly()
    Flying = false
    if FlyConnection then FlyConnection:Disconnect(); FlyConnection = nil end
    if Velocity then Velocity:Destroy(); Velocity = nil end
    if Gyro then Gyro:Destroy(); Gyro = nil end
end

local function StartFly()
    StopFly()
    local character = Player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not humanoid or not root then return false end

    Flying = true
    Velocity = Instance.new("BodyVelocity")
    Velocity.MaxForce = Vector3.new(1e6, 1e6, 1e6)
    Velocity.P = 25000
    Velocity.Velocity = Vector3.zero
    Velocity.Parent = root

    Gyro = Instance.new("BodyGyro")
    Gyro.MaxTorque = Vector3.new(1e6, 1e6, 1e6)
    Gyro.P = 25000
    Gyro.CFrame = workspace.CurrentCamera.CFrame
    Gyro.Parent = root

    FlyConnection = RunService.RenderStepped:Connect(function()
        if not Flying or not root.Parent or not humanoid.Parent then
            StopFly()
            if FlyButton then SetToggle(FlyButton, "FLY", false) end
            return
        end
        local camera = workspace.CurrentCamera
        local move = humanoid.MoveDirection
        local vertical = 0
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then vertical += 1 end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then vertical -= 1 end
        Velocity.Velocity = move * FlySpeed + Vector3.new(0, vertical * FlySpeed, 0)
        if camera then Gyro.CFrame = camera.CFrame end
    end)
    return true
end

FlyButton = MakeButton("FLY: OFF", function()
    if Flying then
        StopFly()
        SetToggle(FlyButton, "FLY", false)
    elseif StartFly() then
        SetToggle(FlyButton, "FLY", true)
    end
end)

local SpeedButton = MakeButton("FLY SPEED: 60  (+10)", function()
    FlySpeed += 10
    if FlySpeed > 200 then FlySpeed = 20 end
    SpeedButton.Text = "FLY SPEED: " .. FlySpeed .. "  (+10)"
end)
MakeButton("STOP FLY", function()
    StopFly()
    SetToggle(FlyButton, "FLY", false)
end)

MakeButton("TELEPORT TO SPAWN", function()
    local character = Player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    local spawn = workspace:FindFirstChildWhichIsA("SpawnLocation", true)
    if root and spawn then root.CFrame = spawn.CFrame + Vector3.new(0, 5, 0) end
end)

-- LOCAL VISUAL HALO
Section("VISUAL")
local HaloEnabled = false
local HaloEffect
local HaloButton
local function ApplyHalo()
    if HaloEffect then HaloEffect:Destroy(); HaloEffect = nil end
    if not HaloEnabled then return end
    local character = Player.Character
    if not character then return end
    HaloEffect = Instance.new("Highlight")
    HaloEffect.Name = "ZENT_LocalHalo"
    HaloEffect.FillColor = Color3.fromRGB(150, 80, 255)
    HaloEffect.OutlineColor = Color3.fromRGB(225, 205, 255)
    HaloEffect.FillTransparency = 0.72
    HaloEffect.OutlineTransparency = 0.05
    HaloEffect.Parent = character
end
HaloButton = MakeButton("PURPLE HALO: OFF", function()
    HaloEnabled = not HaloEnabled
    SetToggle(HaloButton, "PURPLE HALO", HaloEnabled)
    ApplyHalo()
end)

-- SHADER PRESETS
Section("SHADER PRESETS")
local effectNames = {"ZENT_Color", "ZENT_Bloom", "ZENT_SunRays", "ZENT_Atmosphere"}
local function RemoveZentEffects()
    for _, name in ipairs(effectNames) do
        local effect = Lighting:FindFirstChild(name)
        if effect then effect:Destroy() end
    end
end

local function ApplyPreset(preset)
    RemoveZentEffects()
    if preset == "OFF" then return end

    local cc = Instance.new("ColorCorrectionEffect")
    cc.Name = "ZENT_Color"
    local bloom = Instance.new("BloomEffect")
    bloom.Name = "ZENT_Bloom"
    local rays = Instance.new("SunRaysEffect")
    rays.Name = "ZENT_SunRays"

    if preset == "CINEMATIC" then
        cc.Brightness, cc.Contrast, cc.Saturation, cc.TintColor = 0.02, 0.18, -0.08, Color3.fromRGB(220, 225, 255)
        bloom.Intensity, bloom.Size, bloom.Threshold = 0.25, 18, 1.1
        rays.Intensity, rays.Spread = 0.06, 0.7
    elseif preset == "VIBRANT" then
        cc.Brightness, cc.Contrast, cc.Saturation = 0.03, 0.12, 0.28
        bloom.Intensity, bloom.Size, bloom.Threshold = 0.18, 14, 1.2
        rays.Intensity, rays.Spread = 0.025, 0.6
    elseif preset == "SUNSET" then
        cc.Brightness, cc.Contrast, cc.Saturation, cc.TintColor = 0.02, 0.12, 0.12, Color3.fromRGB(255, 195, 155)
        bloom.Intensity, bloom.Size, bloom.Threshold = 0.22, 20, 1.15
        rays.Intensity, rays.Spread = 0.08, 0.8
    elseif preset == "NIGHT" then
        cc.Brightness, cc.Contrast, cc.Saturation, cc.TintColor = -0.08, 0.2, -0.15, Color3.fromRGB(175, 190, 255)
        bloom.Intensity, bloom.Size, bloom.Threshold = 0.12, 12, 1.3
        rays.Intensity, rays.Spread = 0, 0
    elseif preset == "REALISTIC" then
        cc.Brightness, cc.Contrast, cc.Saturation = 0.01, 0.1, 0.05
        bloom.Intensity, bloom.Size, bloom.Threshold = 0.12, 16, 1.25
        rays.Intensity, rays.Spread = 0.035, 0.7
    end

    cc.Parent = Lighting
    bloom.Parent = Lighting
    rays.Parent = Lighting
end

for _, preset in ipairs({"CINEMATIC", "VIBRANT", "SUNSET", "NIGHT", "REALISTIC"}) do
    MakeButton(preset, function() ApplyPreset(preset) end)
end
MakeButton("SHADERS: OFF / RESTORE ZENT EFFECTS", function()
    ApplyPreset("OFF")
end)

-- FPS MODE
Section("PERFORMANCE")
local FpsEnabled = false
local oldShadows = Lighting.GlobalShadows
local FpsButton
FpsButton = MakeButton("FPS MODE: OFF", function()
    FpsEnabled = not FpsEnabled
    if FpsEnabled then
        oldShadows = Lighting.GlobalShadows
        Lighting.GlobalShadows = false
    else
        Lighting.GlobalShadows = oldShadows
    end
    SetToggle(FpsButton, "FPS MODE", FpsEnabled)
end)

MakeButton("RESTORE ALL ZENT EFFECTS", function()
    StopFly()
    SetToggle(FlyButton, "FLY", false)
    HaloEnabled = false
    ApplyHalo()
    ApplyPreset("OFF")
    if FpsEnabled then
        FpsEnabled = false
        Lighting.GlobalShadows = oldShadows
        SetToggle(FpsButton, "FPS MODE", false)
    end
    SetToggle(HaloButton, "PURPLE HALO", false)
end)

-- Respawn handling
Player.CharacterAdded:Connect(function()
    StopFly()
    if FlyButton then SetToggle(FlyButton, "FLY", false) end
    task.wait(1)
    ApplyHalo()
end)

-- Cleanup when UI is removed
Gui.Destroying:Connect(function()
    StopFly()
    HaloEnabled = false
    ApplyHalo()
    ApplyPreset("OFF")
    if FpsEnabled then Lighting.GlobalShadows = oldShadows end
end)

print("ZENT HUB V3 MOBILE loaded")
