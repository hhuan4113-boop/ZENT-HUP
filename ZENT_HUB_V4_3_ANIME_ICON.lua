--[[
    ZENT HUB V4 MOBILE
    Compact mobile UI | Fly | Speed | Mobile Up/Down | Shaders | FPS | Halo | Spawn
    Wallpaper: upload your picture to Roblox, then set WALLPAPER_ID below.
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local Player = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- Replace these with Roblox asset IDs after uploading your images.
local WALLPAPER_ID = "rbxassetid://0"
local MINI_ICON_IMAGE = "rbxassetid://0" -- anime maid image for the reopen button

local old = (gethui and gethui():FindFirstChild("ZENT_HUB_V4")) or CoreGui:FindFirstChild("ZENT_HUB_V4")
if old then old:Destroy() end

local Gui = Instance.new("ScreenGui")
Gui.Name = "ZENT_HUB_V4"
Gui.ResetOnSpawn = false
Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local parentOK = pcall(function()
    Gui.Parent = (gethui and gethui()) or CoreGui
end)
if not parentOK or not Gui.Parent then
    Gui.Parent = Player:WaitForChild("PlayerGui")
end

local C = {
    bg = Color3.fromRGB(15, 17, 25),
    panel = Color3.fromRGB(25, 28, 40),
    purple = Color3.fromRGB(153, 102, 255),
    pink = Color3.fromRGB(255, 125, 190),
    white = Color3.fromRGB(245, 245, 255),
    muted = Color3.fromRGB(175, 179, 198),
    green = Color3.fromRGB(83, 220, 160),
    red = Color3.fromRGB(255, 105, 125)
}

local function make(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props or {}) do obj[k] = v end
    obj.Parent = parent
    return obj
end

local function corner(obj, radius)
    make("UICorner", {CornerRadius = UDim.new(0, radius or 10)}, obj)
end

local function stroke(obj, color, thickness, transparency)
    make("UIStroke", {
        Color = color or C.purple,
        Thickness = thickness or 1,
        Transparency = transparency or 0.15
    }, obj)
end

local Main = make("Frame", {
    Name = "Main",
    Size = UDim2.fromOffset(292, 390),
    Position = UDim2.new(0, 18, 0.5, -195),
    BackgroundColor3 = C.bg,
    BorderSizePixel = 0,
    ClipsDescendants = true
}, Gui)
corner(Main, 16)
stroke(Main, C.purple, 1.5, 0.08)

local Wallpaper = make("ImageLabel", {
    Name = "Wallpaper",
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundColor3 = C.bg,
    BackgroundTransparency = 1,
    Image = WALLPAPER_ID,
    ImageTransparency = 0.78,
    ScaleType = Enum.ScaleType.Crop,
    ZIndex = 1
}, Main)
corner(Wallpaper, 16)

local Tint = make("Frame", {
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = C.bg,
    BackgroundTransparency = 0.12,
    BorderSizePixel = 0,
    ZIndex = 2
}, Main)
corner(Tint, 16)

local Header = make("Frame", {
    Size = UDim2.new(1, 0, 0, 48),
    BackgroundColor3 = C.panel,
    BackgroundTransparency = 0.12,
    BorderSizePixel = 0,
    ZIndex = 3
}, Main)
corner(Header, 14)

make("TextLabel", {
    Size = UDim2.new(1, -88, 1, 0),
    Position = UDim2.fromOffset(13, 0),
    BackgroundTransparency = 1,
    Text = "ZENT HUB  V4",
    TextColor3 = C.white,
    TextSize = 17,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 4
}, Header)

local Min = make("TextButton", {
    Size = UDim2.fromOffset(32, 30),
    Position = UDim2.new(1, -72, 0, 9),
    BackgroundColor3 = C.purple,
    Text = "−",
    TextColor3 = C.white,
    TextSize = 22,
    Font = Enum.Font.GothamBold,
    ZIndex = 4
}, Header)
corner(Min, 8)

local Close = make("TextButton", {
    Size = UDim2.fromOffset(32, 30),
    Position = UDim2.new(1, -36, 0, 9),
    BackgroundColor3 = Color3.fromRGB(80, 48, 68),
    Text = "×",
    TextColor3 = C.white,
    TextSize = 20,
    Font = Enum.Font.GothamBold,
    ZIndex = 4
}, Header)
corner(Close, 8)

local Scroll = make("ScrollingFrame", {
    Name = "Controls",
    Position = UDim2.fromOffset(10, 56),
    Size = UDim2.new(1, -20, 1, -66),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = C.purple,
    CanvasSize = UDim2.new(),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ZIndex = 3
}, Main)

local Layout = make("UIListLayout", {
    Padding = UDim.new(0, 7),
    SortOrder = Enum.SortOrder.LayoutOrder
}, Scroll)
make("UIPadding", {
    PaddingBottom = UDim.new(0, 8),
    PaddingTop = UDim.new(0, 2)
}, Scroll)

local function section(text)
    return make("TextLabel", {
        Size = UDim2.new(1, -2, 0, 22),
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = C.pink,
        TextSize = 12,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 4
    }, Scroll)
end

local function button(text, callback, color)
    local b = make("TextButton", {
        Size = UDim2.new(1, -2, 0, 36),
        BackgroundColor3 = color or C.panel,
        BackgroundTransparency = 0.06,
        BorderSizePixel = 0,
        Text = text,
        TextColor3 = C.white,
        TextSize = 13,
        Font = Enum.Font.GothamSemibold,
        AutoButtonColor = true,
        ZIndex = 4
    }, Scroll)
    corner(b, 9)
    stroke(b, C.purple, 0.8, 0.65)
    b.Activated:Connect(callback)
    return b
end

local function setButton(b, title, enabled)
    b.Text = title .. (enabled and "  •  ON" or "  •  OFF")
    b.BackgroundColor3 = enabled and Color3.fromRGB(45, 75, 72) or C.panel
end

-- Dragging
local dragging, dragStart, startPos
Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

local Open = make("ImageButton", {
    Name = "AnimeReopenButton",
    Size = UDim2.fromOffset(58, 58),
    Position = UDim2.new(0, 18, 0.5, -29),
    BackgroundColor3 = C.purple,
    BackgroundTransparency = 0,
    Image = MINI_ICON_IMAGE,
    ImageTransparency = 0,
    ScaleType = Enum.ScaleType.Crop,
    AutoButtonColor = true,
    Visible = false,
    ZIndex = 10
}, Gui)
corner(Open, 29)
stroke(Open, C.pink, 1.8, 0.05)

Min.Activated:Connect(function()
    Main.Visible = false
    Open.Visible = true
end)
Open.Activated:Connect(function()
    Main.Visible = true
    Open.Visible = false
end)

-- Fly controller
local Flying, FlySpeed = false, 60
local FlyConn, BV, BG
local FlyHumanoid
local PreviousAutoRotate

local function stopFly()
    Flying = false

    if FlyConn then
        FlyConn:Disconnect()
        FlyConn = nil
    end
    if BV then BV:Destroy(); BV = nil end
    if BG then BG:Destroy(); BG = nil end

    if FlyHumanoid and FlyHumanoid.Parent then
        FlyHumanoid.AutoRotate = (PreviousAutoRotate ~= nil) and PreviousAutoRotate or true
        FlyHumanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
    end
    FlyHumanoid = nil
    PreviousAutoRotate = nil
end

local function startFly()
    stopFly()

    local char = Player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not hum or not root or hum.Health <= 0 then
        warn("ZENT: Character or HumanoidRootPart not ready")
        return false
    end

    FlyHumanoid = hum
    PreviousAutoRotate = hum.AutoRotate
    hum.AutoRotate = false
    hum.PlatformStand = false
    hum:ChangeState(Enum.HumanoidStateType.Freefall)

    BV = Instance.new("BodyVelocity")
    BV.Name = "ZENT_V4_Velocity"
    BV.MaxForce = Vector3.new(1e6, 1e6, 1e6)
    BV.P = 25000
    BV.Velocity = Vector3.zero
    BV.Parent = root

    BG = Instance.new("BodyGyro")
    BG.Name = "ZENT_V4_Gyro"
    BG.MaxTorque = Vector3.new(1e6, 1e6, 1e6)
    BG.P = 25000
    BG.D = 1000
    BG.CFrame = root.CFrame
    BG.Parent = root

    Flying = true
    FlyConn = RunService.Heartbeat:Connect(function()
        if not Flying then return end
        if not root.Parent or not hum.Parent or hum.Health <= 0
            or not BV or not BV.Parent or not BG or not BG.Parent then
            stopFly()
            return
        end

        -- One mobile joystick controls all directions.
        -- Point the camera upward/downward and push the joystick to climb/dive.
        local move = hum.MoveDirection
        local cam = workspace.CurrentCamera
        local velocity = Vector3.zero

        if cam and move.Magnitude > 0.01 then
            local camLook = cam.CFrame.LookVector
            local flatForward = Vector3.new(camLook.X, 0, camLook.Z)
            if flatForward.Magnitude < 0.001 then
                flatForward = Vector3.new(0, 0, -1)
            else
                flatForward = flatForward.Unit
            end
            local right = flatForward:Cross(Vector3.yAxis).Unit

            local forwardAmount = move:Dot(flatForward)
            local sideAmount = move:Dot(right)
            local forwardVector = camLook * forwardAmount
            local sideVector = right * sideAmount

            velocity = (forwardVector + sideVector) * FlySpeed
            if velocity.Magnitude > FlySpeed then
                velocity = velocity.Unit * FlySpeed
            end

            local flatLook = Vector3.new(camLook.X, 0, camLook.Z)
            if flatLook.Magnitude > 0.001 then
                BG.CFrame = CFrame.lookAt(root.Position, root.Position + flatLook.Unit)
            end
        end

        BV.Velocity = velocity
    end)

    return true
end

section("MOVEMENT")
local flyBtn = button("FLY  •  OFF", function()
    if Flying then stopFly(); setButton(flyBtn, "FLY", false)
    elseif startFly() then setButton(flyBtn, "FLY", true) end
end)

local speedBtn
speedBtn = button("FLY SPEED  •  60", function()
    FlySpeed = FlySpeed + 10
    if FlySpeed > 200 then FlySpeed = 20 end
    speedBtn.Text = "FLY SPEED  •  " .. FlySpeed
end)

local function holdButton(label, down, up)
    local b = make("TextButton", {
        Size = UDim2.new(1, -2, 0, 34),
        BackgroundColor3 = C.panel,
        BorderSizePixel = 0,
        Text = label,
        TextColor3 = C.white,
        TextSize = 13,
        Font = Enum.Font.GothamBold,
        ZIndex = 4
    }, Scroll)
    corner(b, 9)
    stroke(b, C.pink, 0.8, 0.65)
    b.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then down() end
    end)
    b.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then up() end
    end)
    return b
end

-- Vertical movement is camera-controlled with the same mobile joystick.
button("STOP FLY", function()
    stopFly()
    setButton(flyBtn, "FLY", false)
end, Color3.fromRGB(75, 42, 55))

button("TELEPORT TO SPAWN", function()
    local char = Player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local spawn = workspace:FindFirstChildWhichIsA("SpawnLocation", true)
    if root and spawn then root.CFrame = spawn.CFrame + Vector3.new(0, 4, 0) end
end)

-- Visual effects
section("VISUAL")
local effectNames = {"ZENT_Color", "ZENT_Bloom", "ZENT_Sun"}
local function clearShader()
    for _, name in ipairs(effectNames) do
        local obj = Lighting:FindFirstChild(name)
        if obj then obj:Destroy() end
    end
end

local presets = {
    CINEMATIC = {brightness = -0.03, contrast = 0.18, saturation = -0.08, bloom = 0.25, sun = 0.12},
    VIBRANT = {brightness = 0.03, contrast = 0.12, saturation = 0.35, bloom = 0.35, sun = 0.18},
    SUNSET = {brightness = 0.02, contrast = 0.16, saturation = 0.2, bloom = 0.4, sun = 0.3},
    NIGHT = {brightness = -0.12, contrast = 0.22, saturation = -0.2, bloom = 0.12, sun = 0},
    REALISTIC = {brightness = 0, contrast = 0.08, saturation = 0.05, bloom = 0.12, sun = 0.08}
}
local function applyPreset(name)
    clearShader()
    local p = presets[name]
    if not p then return end
    local cc = Instance.new("ColorCorrectionEffect")
    cc.Name = effectNames[1]
    cc.Brightness, cc.Contrast, cc.Saturation = p.brightness, p.contrast, p.saturation
    cc.Parent = Lighting
    local bloom = Instance.new("BloomEffect")
    bloom.Name = effectNames[2]
    bloom.Intensity, bloom.Size, bloom.Threshold = p.bloom, 24, 1
    bloom.Parent = Lighting
    local sun = Instance.new("SunRaysEffect")
    sun.Name = effectNames[3]
    sun.Intensity, sun.Spread = p.sun, 0.7
    sun.Parent = Lighting
end

button("SHADER: CINEMATIC", function() applyPreset("CINEMATIC") end)
button("SHADER: VIBRANT", function() applyPreset("VIBRANT") end)
button("SHADER: SUNSET", function() applyPreset("SUNSET") end)
button("SHADER: NIGHT", function() applyPreset("NIGHT") end)
button("SHADER: REALISTIC", function() applyPreset("REALISTIC") end)
button("SHADER: OFF", clearShader)

local fpsOn = false
local oldShadows = Lighting.GlobalShadows
local fpsBtn
fpsBtn = button("FPS MODE  •  OFF", function()
    fpsOn = not fpsOn
    if fpsOn then
        oldShadows = Lighting.GlobalShadows
        Lighting.GlobalShadows = false
    else
        Lighting.GlobalShadows = oldShadows
    end
    setButton(fpsBtn, "FPS MODE", fpsOn)
end)

local haloOn, halo
local haloBtn
local function setHalo(on)
    haloOn = on
    if halo then halo:Destroy(); halo = nil end
    local char = Player.Character
    if on and char then
        halo = Instance.new("Highlight")
        halo.Name = "ZENT_Halo"
        halo.FillColor = C.purple
        halo.OutlineColor = C.pink
        halo.FillTransparency = 0.55
        halo.OutlineTransparency = 0.05
        halo.Parent = char
    end
end
haloBtn = button("PURPLE HALO  •  OFF", function()
    setHalo(not haloOn)
    setButton(haloBtn, "PURPLE HALO", haloOn)
end)

button("RESTORE ZENT EFFECTS", function()
    clearShader()
    setHalo(false)
    if fpsOn then
        fpsOn = false
        Lighting.GlobalShadows = oldShadows
        setButton(fpsBtn, "FPS MODE", false)
    end
    setButton(haloBtn, "PURPLE HALO", false)
end)

section("INFO")
make("TextLabel", {
    Size = UDim2.new(1, -2, 0, 38),
    BackgroundTransparency = 1,
    Text = "Fly uses only the mobile joystick. Tilt camera up/down to climb or dive. Halo is visual only.",
    TextColor3 = C.muted,
    TextSize = 10,
    TextWrapped = true,
    Font = Enum.Font.Gotham,
    ZIndex = 4
}, Scroll)

Player.CharacterAdded:Connect(function()
    stopFly()
    if haloOn then task.wait(0.8); setHalo(true) end
    setButton(flyBtn, "FLY", false)
end)

Close.Activated:Connect(function()
    stopFly()
    clearShader()
    if halo then halo:Destroy() end
    if fpsOn then Lighting.GlobalShadows = oldShadows end
    Gui:Destroy()
end)

print("ZENT HUB V4 MOBILE loaded")
