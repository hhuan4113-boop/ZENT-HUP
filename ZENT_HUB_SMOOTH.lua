--========================================
-- ZENT HUB MOBILE - STANDALONE
-- Không cần tbl3 / CreateMain / UI Library
--========================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local Player = Players.LocalPlayer

-- Xóa giao diện cũ
pcall(function()
    local old = CoreGui:FindFirstChild("ZENT_HUB")
    if old then old:Destroy() end
end)

pcall(function()
    local old = Player.PlayerGui:FindFirstChild("ZENT_HUB")
    if old then old:Destroy() end
end)

-- Tạo GUI
local Gui = Instance.new("ScreenGui")
Gui.Name = "ZENT_HUB"
Gui.ResetOnSpawn = false
Gui.IgnoreGuiInset = true

local success = pcall(function()
    Gui.Parent = CoreGui
end)

if not success then
    Gui.Parent = Player:WaitForChild("PlayerGui")
end

local function Create(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local Main = Create("Frame", {
    Name = "Main",
    Size = UDim2.fromOffset(290, 390),
    Position = UDim2.new(0.5, -145, 0.5, -195),
    BackgroundColor3 = Color3.fromRGB(25, 25, 32),
    BorderSizePixel = 0
}, Gui)

Create("UICorner", {
    CornerRadius = UDim.new(0, 12)
}, Main)

Create("UIStroke", {
    Color = Color3.fromRGB(55, 145, 255),
    Thickness = 2
}, Main)

local Header = Create("TextLabel", {
    Size = UDim2.new(1, -45, 0, 45),
    BackgroundTransparency = 1,
    Text = "ZENT HUB",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextSize = 22,
    Font = Enum.Font.GothamBold
}, Main)

local Close = Create("TextButton", {
    Size = UDim2.fromOffset(40, 40),
    Position = UDim2.new(1, -42, 0, 2),
    BackgroundColor3 = Color3.fromRGB(190, 45, 45),
    Text = "X",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 20,
    Font = Enum.Font.GothamBold
}, Main)

Create("UICorner", {
    CornerRadius = UDim.new(0, 8)
}, Close)

local Content = Create("Frame", {
    Position = UDim2.fromOffset(10, 52),
    Size = UDim2.new(1, -20, 1, -62),
    BackgroundTransparency = 1
}, Main)

Create("UIListLayout", {
    Padding = UDim.new(0, 8),
    SortOrder = Enum.SortOrder.LayoutOrder
}, Content)

local function MakeButton(title, callback)
    local button = Create("TextButton", {
        Size = UDim2.new(1, 0, 0, 42),
        BackgroundColor3 = Color3.fromRGB(43, 48, 60),
        Text = title,
        TextColor3 = Color3.new(1, 1, 1),
        TextSize = 15,
        Font = Enum.Font.GothamBold,
        AutoButtonColor = true
    }, Content)

    Create("UICorner", {
        CornerRadius = UDim.new(0, 8)
    }, button)

    button.Activated:Connect(callback)
    return button
end

-- Nút nổi mở lại UI
local OpenButton = Create("TextButton", {
    Size = UDim2.fromOffset(58, 58),
    Position = UDim2.new(0, 15, 0.5, -29),
    BackgroundColor3 = Color3.fromRGB(35, 110, 220),
    Text = "Z",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 28,
    Font = Enum.Font.GothamBlack,
    Visible = false
}, Gui)

Create("UICorner", {
    CornerRadius = UDim.new(1, 0)
}, OpenButton)

Close.Activated:Connect(function()
    Main.Visible = false
    OpenButton.Visible = true
end)

OpenButton.Activated:Connect(function()
    Main.Visible = true
    OpenButton.Visible = false
end)

-- Kéo giao diện
local dragging = false
local dragStart
local startPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

--========================================
-- FLY: DI CHUYEN BANG JOYSTICK + NUT NHAY
--========================================

local Flying = false
local FlySpeed = 60
local FlyConnection
local Velocity
local Gyro

local function StopFly()
    Flying = false

    if FlyConnection then
        FlyConnection:Disconnect()
        FlyConnection = nil
    end

    if Velocity then
        Velocity:Destroy()
        Velocity = nil
    end

    if Gyro then
        Gyro:Destroy()
        Gyro = nil
    end
end

local function StartFly()
    StopFly()

    local Character = Player.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local Root = Character and Character:FindFirstChild("HumanoidRootPart")

    if not Humanoid or not Root then
        return
    end

    Flying = true

    Velocity = Instance.new("BodyVelocity")
    Velocity.MaxForce = Vector3.new(1000000, 1000000, 1000000)
    Velocity.P = 25000
    Velocity.Parent = Root

    Gyro = Instance.new("BodyGyro")
    Gyro.MaxTorque = Vector3.new(1000000, 1000000, 1000000)
    Gyro.P = 25000
    Gyro.Parent = Root

    FlyConnection = RunService.RenderStepped:Connect(function()
        if not Flying or not Root.Parent or not Humanoid.Parent then
            StopFly()
            return
        end

        local Camera = workspace.CurrentCamera
        local Move = Humanoid.MoveDirection
        local Horizontal = Vector3.new(Move.X, 0, Move.Z)

        -- Joystick dieu khien di chuyen.
        -- Bam nut Jump de bay len.
        -- De ha xuong: nhin camera xuong va day joystick tien.
        local Vertical = 0
        if Humanoid.Jump then
            Vertical = 1
        elseif Camera and Horizontal.Magnitude > 0.05 then
            local Look = Camera.CFrame.LookVector
            local Forward = Vector3.new(Look.X, 0, Look.Z)
            if Forward.Magnitude > 0 then
                Forward = Forward.Unit
                local MovingForward = Horizontal:Dot(Forward)
                if MovingForward > 0.15 then
                    Vertical = math.clamp(Look.Y, -1, 1)
                end
            end
        end

        Velocity.Velocity = Horizontal * FlySpeed
            + Vector3.new(0, Vertical * FlySpeed, 0)

        if Camera then
            Gyro.CFrame = CFrame.lookAt(Root.Position, Root.Position + Camera.CFrame.LookVector)
        end
    end)
end

local FlyButton

FlyButton = MakeButton("FLY: OFF", function()
    if Flying then
        StopFly()
        FlyButton.Text = "FLY: OFF"
        FlyButton.BackgroundColor3 = Color3.fromRGB(43, 48, 60)
    else
        StartFly()
        if Flying then
            FlyButton.Text = "FLY: ON"
            FlyButton.BackgroundColor3 = Color3.fromRGB(30, 145, 75)
        end
    end
end)

local SpeedButton

SpeedButton = MakeButton("FLY SPEED: 60 (+10)", function()
    FlySpeed = FlySpeed + 10
    if FlySpeed > 200 then
        FlySpeed = 10
    end
    SpeedButton.Text = "FLY SPEED: " .. FlySpeed .. " (+10)"
end)

MakeButton("STOP FLY", function()
    StopFly()
    FlyButton.Text = "FLY: OFF"
    FlyButton.BackgroundColor3 = Color3.fromRGB(43, 48, 60)
end)

--========================================
-- AURA: HIEN THI FORCEFIELD (KHONG PHAI BAT TU THAT)
--========================================

local AuraEnabled = false
local AuraForceField

local function RemoveAura()
    AuraEnabled = false
    if AuraForceField then
        AuraForceField:Destroy()
        AuraForceField = nil
    end
end

local AuraButton

AuraButton = MakeButton("AURA: OFF", function()
    AuraEnabled = not AuraEnabled

    local Character = Player.Character
    if AuraEnabled and Character then
        if AuraForceField then
            AuraForceField:Destroy()
        end

        AuraForceField = Instance.new("ForceField")
        AuraForceField.Visible = true
        AuraForceField.Parent = Character

        AuraButton.Text = "AURA: ON"
        AuraButton.BackgroundColor3 = Color3.fromRGB(30, 145, 75)
    else
        RemoveAura()
        AuraButton.Text = "AURA: OFF"
        AuraButton.BackgroundColor3 = Color3.fromRGB(43, 48, 60)
    end
end)


--========================================
-- CINEMATIC SHADER (CLIENT-SIDE LIGHTING)
--========================================

local Lighting = game:GetService("Lighting")
local CinematicEnabled = false
local CinematicEffects = {}

local function RemoveCinematic()
    for _, effect in ipairs(CinematicEffects) do
        if effect and effect.Parent then
            effect:Destroy()
        end
    end
    table.clear(CinematicEffects)
end

local function ApplyCinematic()
    RemoveCinematic()

    local Color = Instance.new("ColorCorrectionEffect")
    Color.Name = "ZENT_Cinematic_Color"
    Color.Brightness = -0.03
    Color.Contrast = 0.12
    Color.Saturation = -0.04
    Color.TintColor = Color3.fromRGB(255, 238, 220)
    Color.Parent = Lighting
    table.insert(CinematicEffects, Color)

    local Bloom = Instance.new("BloomEffect")
    Bloom.Name = "ZENT_Cinematic_Bloom"
    Bloom.Intensity = 0.12
    Bloom.Size = 18
    Bloom.Threshold = 1.1
    Bloom.Parent = Lighting
    table.insert(CinematicEffects, Bloom)

    local SunRays = Instance.new("SunRaysEffect")
    SunRays.Name = "ZENT_Cinematic_SunRays"
    SunRays.Intensity = 0.025
    SunRays.Spread = 0.7
    SunRays.Parent = Lighting
    table.insert(CinematicEffects, SunRays)

    local Atmosphere = Instance.new("Atmosphere")
    Atmosphere.Name = "ZENT_Cinematic_Atmosphere"
    Atmosphere.Density = 0.12
    Atmosphere.Offset = 0.1
    Atmosphere.Color = Color3.fromRGB(210, 220, 235)
    Atmosphere.Decay = Color3.fromRGB(105, 115, 140)
    Atmosphere.Glare = 0.12
    Atmosphere.Haze = 0.5
    Atmosphere.Parent = Lighting
    table.insert(CinematicEffects, Atmosphere)
end

local CinematicButton

CinematicButton = MakeButton("CINEMATIC: OFF", function()
    CinematicEnabled = not CinematicEnabled

    if CinematicEnabled and not PerformanceEnabled then
        ApplyCinematic()
        CinematicButton.Text = "CINEMATIC: ON"
        CinematicButton.BackgroundColor3 = Color3.fromRGB(30, 145, 75)
    elseif CinematicEnabled and PerformanceEnabled then
        CinematicEnabled = false
        RemoveCinematic()
        CinematicButton.Text = "CINEMATIC: OFF (FPS)"
        CinematicButton.BackgroundColor3 = Color3.fromRGB(43, 48, 60)
    else
        RemoveCinematic()
        CinematicButton.Text = "CINEMATIC: OFF"
        CinematicButton.BackgroundColor3 = Color3.fromRGB(43, 48, 60)
    end
end)


--========================================
-- PERFORMANCE MODE (CLIENT-SIDE)
--========================================

local PerformanceEnabled = false
local OriginalGlobalShadows = Lighting.GlobalShadows

local PerformanceButton

PerformanceButton = MakeButton("FPS MODE: OFF", function()
    PerformanceEnabled = not PerformanceEnabled

    if PerformanceEnabled then
        -- Disable global shadows locally; avoids changing unrelated game objects.
        OriginalGlobalShadows = Lighting.GlobalShadows
        Lighting.GlobalShadows = false

        -- Turn off the heavier cinematic post-processing while FPS mode is active.
        if CinematicEnabled then
            RemoveCinematic()
            CinematicButton.Text = "CINEMATIC: OFF (FPS)"
            CinematicButton.BackgroundColor3 = Color3.fromRGB(43, 48, 60)
        end

        PerformanceButton.Text = "FPS MODE: ON"
        PerformanceButton.BackgroundColor3 = Color3.fromRGB(30, 145, 75)
    else
        Lighting.GlobalShadows = OriginalGlobalShadows

        PerformanceButton.Text = "FPS MODE: OFF"
        PerformanceButton.BackgroundColor3 = Color3.fromRGB(43, 48, 60)
    end
end)

--========================================
-- TELEPORT
--========================================

MakeButton("TELEPORT TO SPAWN", function()
    local Character = Player.Character
    local Root = Character and Character:FindFirstChild("HumanoidRootPart")
    local Spawn = workspace:FindFirstChildWhichIsA("SpawnLocation", true)

    if Root and Spawn then
        Root.CFrame = Spawn.CFrame + Vector3.new(0, 5, 0)
    end
end)

-- Khôi phục trạng thái sau khi hồi sinh
Player.CharacterAdded:Connect(function(Character)
    StopFly()
    FlyButton.Text = "FLY: OFF"
    FlyButton.BackgroundColor3 = Color3.fromRGB(43, 48, 60)

    if AuraEnabled then
        task.wait(0.5)
        if Character and Character.Parent then
            AuraForceField = Instance.new("ForceField")
            AuraForceField.Visible = true
            AuraForceField.Parent = Character
        end
    end
end)

print("ZENT HUB loaded successfully")
