-- Path: Players.IIIllllllIIllllllllI.PlayerGui.SideeyeTestPanel.TestController
-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ReplicatedFirst = game:GetService("ReplicatedFirst")
local LocalPlayer = Players.LocalPlayer
local CurrentCamera = Workspace.CurrentCamera
local v1, v2, v3

local function updateChar(p1) -- line: 12
    -- upvalues: v1 (ref), v2 (ref), v3 (ref)
    v1 = p1
    v2 = v1:WaitForChild("Humanoid", 10)
    v3 = v1:WaitForChild("HumanoidRootPart", 10)
end

if LocalPlayer.Character then
    v1 = LocalPlayer.Character
    v2 = v1:WaitForChild("Humanoid", 10)
    v3 = v1:WaitForChild("HumanoidRootPart", 10)
end

LocalPlayer.CharacterAdded:Connect(updateChar)

local t1 = {
    Fly = false,
    SwimFly = false,
    NoClip = false,
    InfJump = false,
    Speed = 16,
    HitboxExpanded = false,
    SpinFling = false,
    VehicleFly = false,
    VehicleNoClip = false
}
local BodyVelocity, BodyGyro, BodyVelocity2
local Parent = script.Parent
local TextButton = Instance.new("TextButton")

TextButton.Name = "TogglePill"
TextButton.Size = UDim2.new(0, 150, 0, 36)
TextButton.Position = UDim2.new(0, 20, 0, 65)
TextButton.BackgroundColor3 = Color3.fromRGB(15, 17, 24)
TextButton.Text = "AC Tester [ON]"
TextButton.TextColor3 = Color3.fromRGB(56, 189, 248)
TextButton.Font = Enum.Font.GothamBold
TextButton.TextSize = 13
TextButton.BorderSizePixel = 0
TextButton.Parent = Parent

local UICorner = Instance.new("UICorner")

UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = TextButton

local UIStroke = Instance.new("UIStroke")

UIStroke.Color = Color3.fromRGB(56, 189, 248)
UIStroke.Thickness = 1.5
UIStroke.Parent = TextButton

local Frame = Instance.new("Frame")

Frame.Name = "MainFrame"
Frame.Size = UDim2.new(0, 330, 0, 520)
Frame.Position = UDim2.new(0, 20, 0, 110)
Frame.BackgroundColor3 = Color3.fromRGB(13, 14, 19)
Frame.BorderSizePixel = 0
Frame.ClipsDescendants = true
Frame.Parent = Parent

local UICorner2 = Instance.new("UICorner")

UICorner2.CornerRadius = UDim.new(0, 10)
UICorner2.Parent = Frame

local UIStroke2 = Instance.new("UIStroke")

UIStroke2.Color = Color3.fromRGB(38, 43, 58)
UIStroke2.Thickness = 1.5
UIStroke2.Parent = Frame

local Frame2 = Instance.new("Frame")

Frame2.Name = "TitleBar"
Frame2.Size = UDim2.new(1, 0, 0, 40)
Frame2.BackgroundColor3 = Color3.fromRGB(20, 23, 32)
Frame2.BorderSizePixel = 0
Frame2.Parent = Frame

local UICorner3 = Instance.new("UICorner")

UICorner3.CornerRadius = UDim.new(0, 10)
UICorner3.Parent = Frame2

local TextLabel = Instance.new("TextLabel")

TextLabel.Name = "TitleLabel"
TextLabel.Size = UDim2.new(1, -20, 1, 0)
TextLabel.Position = UDim2.new(0, 14, 0, 0)
TextLabel.BackgroundTransparency = 1
TextLabel.Text = "SIDEEYE AC TEST SUITE"
TextLabel.TextColor3 = Color3.fromRGB(245, 247, 250)
TextLabel.Font = Enum.Font.GothamBold
TextLabel.TextSize = 13
TextLabel.TextXAlignment = Enum.TextXAlignment.Left
TextLabel.Parent = Frame2

local TextLabel2 = Instance.new("TextLabel")

TextLabel2.Name = "StatusLabel"
TextLabel2.Size = UDim2.new(1, -20, 0, 24)
TextLabel2.Position = UDim2.new(0, 10, 1, -30)
TextLabel2.BackgroundColor3 = Color3.fromRGB(9, 10, 14)
TextLabel2.TextColor3 = Color3.fromRGB(56, 189, 248)
TextLabel2.Font = Enum.Font.Code
TextLabel2.TextSize = 11
TextLabel2.Text = "Hazır - Test seçin"
TextLabel2.Parent = Frame

local UICorner4 = Instance.new("UICorner")

UICorner4.CornerRadius = UDim.new(0, 4)
UICorner4.Parent = TextLabel2

local ScrollingFrame = Instance.new("ScrollingFrame")

ScrollingFrame.Name = "Scroll"
ScrollingFrame.Size = UDim2.new(1, -16, 1, -80)
ScrollingFrame.Position = UDim2.new(0, 8, 0, 46)
ScrollingFrame.BackgroundTransparency = 1
ScrollingFrame.BorderSizePixel = 0
ScrollingFrame.ScrollBarThickness = 4
ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(70, 80, 110)
ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ScrollingFrame.Parent = Frame

local UIListLayout = Instance.new("UIListLayout")

UIListLayout.Padding = UDim.new(0, 6)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Parent = ScrollingFrame

local function setStatus(p2, p3) -- line: 135
    -- upvalues: TextLabel2 (copy)
    TextLabel2.Text = p2
    TextLabel2.TextColor3 = p3 and Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
end

local function createHeader(p4, p5) -- line: 140
    -- upvalues: ScrollingFrame (copy)
    local TextLabel = Instance.new("TextLabel")

    TextLabel.Size = UDim2.new(1, 0, 0, 24)
    TextLabel.BackgroundTransparency = 1
    TextLabel.Text = "  " .. p4
    TextLabel.TextColor3 = Color3.fromRGB(56, 189, 248)
    TextLabel.Font = Enum.Font.GothamBold
    TextLabel.TextSize = 11
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.LayoutOrder = p5
    TextLabel.Parent = ScrollingFrame

    return TextLabel
end

local function createButton(p6, p7, p8) -- line: 154
    -- upvalues: ScrollingFrame (copy)
    local TextButton = Instance.new("TextButton")

    TextButton.Size = UDim2.new(1, 0, 0, 32)
    TextButton.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
    TextButton.Text = p6
    TextButton.TextColor3 = Color3.fromRGB(220, 225, 235)
    TextButton.Font = Enum.Font.GothamMedium
    TextButton.TextSize = 12
    TextButton.BorderSizePixel = 0
    TextButton.LayoutOrder = p7
    TextButton.Parent = ScrollingFrame

    local UICorner = Instance.new("UICorner")

    UICorner.CornerRadius = UDim.new(0, 6)
    UICorner.Parent = TextButton

    local UIStroke = Instance.new("UIStroke")

    UIStroke.Color = Color3.fromRGB(42, 48, 64)
    UIStroke.Thickness = 1
    UIStroke.Parent = TextButton
    TextButton.MouseButton1Click:Connect(function() -- line: 175
        -- upvalues: p8 (copy), TextButton (copy)
        p8(TextButton)
    end)

    return TextButton
end

local v5, Position, Position2

Frame2.InputBegan:Connect(function(p9) -- line: 183
    -- upvalues: Frame (copy), v5 (ref), Position (ref), Position2 (ref)
    if p9.UserInputType ~= Enum.UserInputType.MouseButton1 and p9.UserInputType ~= Enum.UserInputType.Touch then
        return
    end

    v5 = true
    Position = p9.Position
    Position2 = Frame.Position
    p9.Changed:Connect(function() -- line: 188
        -- upvalues: p9 (copy), v5 (ref)
        if p9.UserInputState == Enum.UserInputState.End then
            v5 = false
        end
    end)
end)
UserInputService.InputChanged:Connect(function(p10) -- line: 196
    -- upvalues: Frame (copy), v5 (ref), Position (ref), Position2 (ref)
    if v5 and (p10.UserInputType == Enum.UserInputType.MouseMovement or p10.UserInputType == Enum.UserInputType.Touch) then
        local v6 = p10.Position - Position

        Frame.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v6.X, Position2.Y.Scale, Position2.Y.Offset + v6.Y)
    end
end)
TextButton.MouseButton1Click:Connect(function() -- line: 203
    -- upvalues: TextButton (copy), Frame (copy)
    Frame.Visible = not Frame.Visible
    TextButton.Text = Frame.Visible and "AC Tester [ON]" or "AC Tester [OFF]"
    TextButton.TextColor3 = Frame.Visible and Color3.fromRGB(56, 189, 248) or Color3.fromRGB(140, 145, 155)
end)
createHeader("HAREKET VE HIZ (SPEED TESTS)", 1)
createButton("Hız: Normal (16 WalkSpeed)", 2, function() -- line: 211
    -- upvalues: v2 (ref), t1 (copy), TextLabel2 (copy)
    t1.Speed = 16

    if v2 then
        v2.WalkSpeed = 16
    end

    TextLabel2.Text = "WalkSpeed: 16 (Varsayılan)"
    TextLabel2.TextColor3 = Color3.fromRGB(56, 189, 248)
end)
createButton("Hız: Hızlı (45 WalkSpeed - Eşik)", 3, function() -- line: 217
    -- upvalues: v2 (ref), t1 (copy), TextLabel2 (copy)
    t1.Speed = 45

    if v2 then
        v2.WalkSpeed = 45
    end

    TextLabel2.Text = "WalkSpeed: 45 (Bypass Eşiği)"
    TextLabel2.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
end)
createButton("Hız: Aşırı Hızlı (100 WalkSpeed)", 4, function() -- line: 223
    -- upvalues: v2 (ref), t1 (copy), TextLabel2 (copy)
    t1.Speed = 100

    if v2 then
        v2.WalkSpeed = 100
    end

    TextLabel2.Text = "WalkSpeed: 100 (AC Yakalamalı!)"
    TextLabel2.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
end)
createButton("Velocity Fırlatma: 200 Stud/s İvme", 5, function() -- line: 229
    -- upvalues: v3 (ref), TextLabel2 (copy)
    if not v3 then
        return
    end

    local v8 = v3

    v8.AssemblyLinearVelocity = v3.CFrame.LookVector * 200
    TextLabel2.Text = "Karakter 200 stud/s hızla fırlatıldı"
    TextLabel2.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
end)
createHeader("UÇMA VE SÜZÜLME (FLY TESTS)", 10)

local function stopFly() -- line: 238
    -- upvalues: v2 (ref), t1 (copy), BodyVelocity (ref), BodyGyro (ref)
    t1.Fly = false

    if BodyVelocity then
        BodyVelocity:Destroy()
        BodyVelocity = nil
    end

    if BodyGyro then
        BodyGyro:Destroy()
        BodyGyro = nil
    end

    if v2 then
        v2.PlatformStand = false
    end
end

local v10 = createButton("Uçma (Standart BodyVelocity): KAPALI", 11, function(p11) -- line: 246
    -- upvalues: v2 (ref), v3 (ref), t1 (copy), BodyVelocity (ref), BodyGyro (ref), TextLabel2 (copy)
    t1.Fly = not t1.Fly

    if t1.Fly then
        if v3 then
            t1.Fly = false

            if BodyVelocity then
                BodyVelocity:Destroy()
                BodyVelocity = nil
            end

            if BodyGyro then
                BodyGyro:Destroy()
                BodyGyro = nil
            end

            if v2 then
                v2.PlatformStand = false
            end

            t1.Fly = true
            BodyVelocity = Instance.new("BodyVelocity")
            BodyVelocity.Name = "SideeyeTestFlyBV"
            BodyVelocity.Velocity = Vector3.new(0, 0, 0)
            BodyVelocity.MaxForce = Vector3.new(1E+05, 1E+05, 1E+05)
            BodyVelocity.Parent = v3
            BodyGyro = Instance.new("BodyGyro")
            BodyGyro.Name = "SideeyeTestFlyBG"
            BodyGyro.MaxTorque = Vector3.new(1E+05, 1E+05, 1E+05)

            local BodyGyro2 = BodyGyro

            BodyGyro2.CFrame = v3.CFrame
            BodyGyro.Parent = v3

            if v2 then
                v2.PlatformStand = true
            end

            p11.Text = "Uçma (Standart Fly): [AÇIK]"
            p11.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
            TextLabel2.Text = "Fly Aktif (WASD + Space/Shift)"
            TextLabel2.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
        end
    else
        t1.Fly = false

        if BodyVelocity then
            BodyVelocity:Destroy()
            BodyVelocity = nil
        end

        if BodyGyro then
            BodyGyro:Destroy()
            BodyGyro = nil
        end

        if v2 then
            v2.PlatformStand = false
        end

        p11.Text = "Uçma (Standart Fly): KAPALI"
        p11.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
        TextLabel2.Text = "Uçma Kapatıldı"
        TextLabel2.TextColor3 = Color3.fromRGB(56, 189, 248)
    end
end)
local v11 = createButton("Swim Fly (Havada Yüzme): KAPALI", 12, function(p12) -- line: 278
    -- upvalues: v2 (ref), t1 (copy), TextLabel2 (copy)
    t1.SwimFly = not t1.SwimFly

    if t1.SwimFly then
        p12.Text = "Swim Fly: [AÇIK]"
        p12.BackgroundColor3 = Color3.fromRGB(180, 90, 20)
        TextLabel2.Text = "Swim Fly Devrede (Air-Swim)"
        TextLabel2.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
    else
        p12.Text = "Swim Fly (Havada Yüzme): KAPALI"
        p12.BackgroundColor3 = Color3.fromRGB(22, 26, 36)

        if v2 then
            local v12 = v2

            v12:ChangeState(Enum.HumanoidStateType.GettingUp)
        end

        TextLabel2.Text = "Swim Fly Kapatıldı"
        TextLabel2.TextColor3 = Color3.fromRGB(56, 189, 248)
    end
end)

createButton("Havada Sabit Kal (Float / Hover)", 13, function() -- line: 292
    -- upvalues: v3 (ref), TextLabel2 (copy)
    if not v3 then
        return
    end

    v3.AssemblyLinearVelocity = Vector3.new(0, 1.5, 0)
    TextLabel2.Text = "Düşey hız 1.5 stud/s ile askıya alındı"
    TextLabel2.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
end)
createHeader("NOCLIP VE TELEPORT TESTS", 20)

local v14 = createButton("NoClip (Duvarlardan Geçme): KAPALI", 21, function(p13) -- line: 302
    -- upvalues: t1 (copy), TextLabel2 (copy)
    t1.NoClip = not t1.NoClip

    if t1.NoClip then
        p13.Text = "NoClip: [AÇIK]"
        p13.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
        TextLabel2.Text = "NoClip Açık - Duvarlardan geçin"
        TextLabel2.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
    else
        p13.Text = "NoClip (Duvarlardan Geçme): KAPALI"
        p13.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
        TextLabel2.Text = "NoClip Kapatıldı"
        TextLabel2.TextColor3 = Color3.fromRGB(56, 189, 248)
    end
end)

createButton("Mikro Teleport: +25 Stud İleri", 22, function() -- line: 315
    -- upvalues: v3 (ref), TextLabel2 (copy)
    if not v3 then
        return
    end

    local v15 = v3

    v15.CFrame = v3.CFrame * CFrame.new(0, 0, -25)
    TextLabel2.Text = "25 stud ileri ışınlandı"
    TextLabel2.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
end)
createButton("Makro Teleport: +120 Stud İleri", 23, function() -- line: 322
    -- upvalues: v3 (ref), TextLabel2 (copy)
    if not v3 then
        return
    end

    local v17 = v3

    v17.CFrame = v3.CFrame * CFrame.new(0, 0, -120)
    TextLabel2.Text = "120 stud ileri ışınlandı (AC Yakalamalı!)"
    TextLabel2.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
end)
createButton("Yukarı Sıçra: +60 Stud Dikey", 24, function() -- line: 329
    -- upvalues: v3 (ref), TextLabel2 (copy)
    if not v3 then
        return
    end

    local v19 = v3

    v19.CFrame = v3.CFrame * CFrame.new(0, 60, 0)
    TextLabel2.Text = "60 stud yukarı sıçratıldı"
    TextLabel2.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
end)
createButton("Velocity Spoof Teleport: 500 Vel + TP", 25, function() -- line: 336
    -- upvalues: v3 (ref), TextLabel2 (copy)
    if not v3 then
        return
    end

    v3.AssemblyLinearVelocity = Vector3.new(500, 0, 500)
    task.wait(0.05)

    local v21 = v3

    v21.CFrame = v3.CFrame * CFrame.new(0, 0, -45)
    TextLabel2.Text = "Velocity spoof ile teleport denendi"
    TextLabel2.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
end)
createHeader("SAVAŞ VE FİZİK MANİPÜLASYONU", 30)

local v23 = createButton("Infinite Jump (Sonsuz Zıplama): KAPALI", 31, function(p14) -- line: 348
    -- upvalues: t1 (copy), TextLabel2 (copy)
    t1.InfJump = not t1.InfJump
    p14.Text = t1.InfJump and "Infinite Jump: [AÇIK]" or "Infinite Jump (Sonsuz Zıplama): KAPALI"
    p14.BackgroundColor3 = t1.InfJump and Color3.fromRGB(180, 40, 40) or Color3.fromRGB(22, 26, 36)

    local v24 = if t1.InfJump then "Infinite Jump devrede (Space)" else "Infinite Jump kapatıldı"
    local InfJump = t1.InfJump

    TextLabel2.Text = v24
    TextLabel2.TextColor3 = InfJump and Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
end)
local v26 = createButton("Hitbox Genişlet (12x12x12): KAPALI", 32, function(p15) -- line: 356
    -- upvalues: v3 (ref), t1 (copy), TextLabel2 (copy)
    t1.HitboxExpanded = not t1.HitboxExpanded

    if t1.HitboxExpanded then
        if v3 then
            v3.Size = Vector3.new(12, 12, 12)
            v3.Transparency = 0.5
        end

        p15.Text = "Hitbox: [GENİŞLETİLDİ (12x12)]"
        p15.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
        TextLabel2.Text = "Hitbox 12 stud yapıldı (AC Yakalamalı!)"
        TextLabel2.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
    else
        if v3 then
            v3.Size = Vector3.new(2, 2, 1)
            v3.Transparency = 1
        end

        p15.Text = "Hitbox Genişlet (12x12x12): KAPALI"
        p15.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
        TextLabel2.Text = "Hitbox normale döndü (2x2x1)"
        TextLabel2.TextColor3 = Color3.fromRGB(56, 189, 248)
    end
end)
local v27 = createButton("Spin-Fling (500 rad/s Döndürme): KAPALI", 33, function(p16) -- line: 378
    -- upvalues: v3 (ref), t1 (copy), TextLabel2 (copy)
    t1.SpinFling = not t1.SpinFling

    if t1.SpinFling then
        p16.Text = "Spin-Fling: [AÇIK]"
        p16.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
        TextLabel2.Text = "Spin-Fling aktif (Açısal hız tavan)"
        TextLabel2.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
    else
        p16.Text = "Spin-Fling (500 rad/s Döndürme): KAPALI"
        p16.BackgroundColor3 = Color3.fromRGB(22, 26, 36)

        if v3 then
            v3.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
        end

        TextLabel2.Text = "Spin-Fling kapatıldı"
        TextLabel2.TextColor3 = Color3.fromRGB(56, 189, 248)
    end
end)

createButton("Parça Sil (Godmode / Reanimate Simülasyonu)", 34, function() -- line: 392
    -- upvalues: v1 (ref), TextLabel2 (copy)
    if not v1 then
        return
    end

    local Head = v1:FindFirstChild("Head")

    if not Head then
        TextLabel2.Text = "Karakterde Head bulunamadı"
        TextLabel2.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)

        return
    end

    Head:Destroy()
    TextLabel2.Text = "Head parçası canlıyken silindi (AC Yakalamalı!)"
    TextLabel2.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
end)
createButton("Multi-Tool Kuşanma (Birden Fazla Eşya)", 35, function() -- line: 404
    -- upvalues: LocalPlayer (copy), v1 (ref), TextLabel2 (copy)
    if v1 and LocalPlayer.Backpack then
        local Children = LocalPlayer.Backpack:GetChildren()
        local n1 = 0

        for _, v29 in ipairs(Children) do
            if v29:IsA("Tool") then
                v29.Parent = v1
                n1 += 1
            end
        end

        if n1 > 1 then
            TextLabel2.Text = ("%d adet eşya aynı anda kuşandı (AC Yakalamalı!)"):format(n1)
        else
            local Tool = Instance.new("Tool")

            Tool.Name = "TestTool1"
            Tool.Parent = v1

            local Tool2 = Instance.new("Tool")

            Tool2.Name = "TestTool2"
            Tool2.Parent = v1
            TextLabel2.Text = "2 adet sahte Tool oluşturulup kuşandı (AC Yakalamalı!)"
        end

        TextLabel2.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
    end
end)
createHeader("ARAÇ (A-CHASSIS / VEHICLE) TESTS", 40)
createButton("Araç Hız Hilesi: 250 Stud/s Fırlat", 41, function() -- line: 430
    -- upvalues: v2 (ref), TextLabel2 (copy)
    local v32 = v2 and v2.SeatPart

    if not v32 or not v32.AssemblyRootPart then
        TextLabel2.Text = "Bir araç koltuğuna (Seat) oturmalısınız!"
        TextLabel2.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)

        return
    end

    v32.AssemblyRootPart.AssemblyLinearVelocity = v32.AssemblyRootPart.CFrame.LookVector * 250
    TextLabel2.Text = "Araç 250 stud/s hızla fırlatıldı (AC Yakalamalı!)"
    TextLabel2.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
end)
createButton("Araç Fling / Spin: 400 rad/s Döndür", 42, function() -- line: 440
    -- upvalues: v2 (ref), TextLabel2 (copy)
    local v34 = v2 and v2.SeatPart

    if not v34 or not v34.AssemblyRootPart then
        TextLabel2.Text = "Bir araç koltuğuna (Seat) oturmalısınız!"
        TextLabel2.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)

        return
    end

    v34.AssemblyRootPart.AssemblyAngularVelocity = Vector3.new(0, 400, 0)
    TextLabel2.Text = "Araç 400 rad/s açısal hızla döndürüldü (AC Yakalamalı!)"
    TextLabel2.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
end)

local v36 = createButton("Araç Uçurma (Vehicle Fly): KAPALI", 43, function(p17) -- line: 451
    -- upvalues: v2 (ref), t1 (copy), BodyVelocity2 (ref), TextLabel2 (copy)
    t1.VehicleFly = not t1.VehicleFly

    local v37 = v2 and v2.SeatPart
    local v38 = v37 and v37.AssemblyRootPart

    if t1.VehicleFly then
        if v38 then
            if BodyVelocity2 then
                BodyVelocity2:Destroy()
            end

            BodyVelocity2 = Instance.new("BodyVelocity")
            BodyVelocity2.Name = "SideeyeVehicleFlyBV"
            BodyVelocity2.Velocity = Vector3.new(0, 45, 0)
            BodyVelocity2.MaxForce = Vector3.new(1E+07, 1E+07, 1E+07)
            BodyVelocity2.Parent = v38
            p17.Text = "Araç Uçurma: [AÇIK (45 stud/s)]"
            p17.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
            TextLabel2.Text = "Araç yukarı doğru uçuruluyor (AC Yakalamalı!)"
        else
            t1.VehicleFly = false
            TextLabel2.Text = "Önce bir araca oturmalısınız!"
        end

        TextLabel2.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
    else
        if BodyVelocity2 then
            BodyVelocity2:Destroy()
            BodyVelocity2 = nil
        end

        p17.Text = "Araç Uçurma (Vehicle Fly): KAPALI"
        p17.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
        TextLabel2.Text = "Araç uçuşu kapatıldı"
        TextLabel2.TextColor3 = Color3.fromRGB(56, 189, 248)
    end
end)

createHeader("AĞ VE EXPLOIT SİMÜLASYONU", 50)
createButton("Remote Flood (Saniyede 150 Çağrı)", 51, function() -- line: 480
    -- upvalues: ReplicatedStorage (copy), TextLabel2 (copy)
    local v39 = ReplicatedStorage:FindFirstChildWhichIsA("RemoteEvent", true)

    if v39 then
        for _ = 1, 150 do
            task.spawn(function() -- line: 484
                -- upvalues: v39 (copy)
                v39:FireServer("_sdyFloodTest", os.clock())
            end)
        end

        TextLabel2.Text = "150 adet RemoteEvent çağrısı spamlandı (RateLimit)"
    else
        TextLabel2.Text = "Haritada RemoteEvent bulunamadı"
    end

    TextLabel2.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
end)
createButton("Honeypot Ağ Tuzağını Tetikle", 52, function() -- line: 494
    -- upvalues: ReplicatedStorage (copy), TextLabel2 (copy)
    local AC6_FE_Sounds = ReplicatedStorage:FindFirstChild("AC6_FE_Sounds")

    if AC6_FE_Sounds and AC6_FE_Sounds:IsA("RemoteEvent") then
        AC6_FE_Sounds:FireServer("HoneypotTriggerTest")
        TextLabel2.Text = "Honeypot RemoteEvent tetiklendi (AC Crash/Kick atmalı!)"
    else
        local RemoteEvent = Instance.new("RemoteEvent")

        RemoteEvent.Name = "AC6_FE_Sounds"
        RemoteEvent.Parent = ReplicatedStorage
        RemoteEvent:FireServer("HoneypotTriggerTest")
        TextLabel2.Text = "Honeypot sahte olarak tetiklendi (AC Yakalamalı!)"
    end

    TextLabel2.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
end)
createButton("Dex Explorer Arayüzü Simülasyonu", 53, function() -- line: 508
    -- upvalues: LocalPlayer (copy), TextLabel2 (copy)
    local ScreenGui = Instance.new("ScreenGui")

    ScreenGui.Name = "Dex"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

    local TextLabel = Instance.new("TextLabel")

    TextLabel.Name = "Title"
    TextLabel.Text = "Dex Explorer V4"
    TextLabel.Parent = ScreenGui
    TextLabel2.Text = "Dex Explorer arayüzü simüle edildi (AC Yakalamalı!)"
    TextLabel2.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
end)
createButton("Infinite Yield Arayüzü Simülasyonu", 54, function() -- line: 520
    -- upvalues: LocalPlayer (copy), TextLabel2 (copy)
    local ScreenGui = Instance.new("ScreenGui")

    ScreenGui.Name = "Holder"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

    local TextLabel = Instance.new("TextLabel")

    TextLabel.Name = "Title"
    TextLabel.Text = "Infinite Yield FE"
    TextLabel.Parent = ScreenGui

    local TextBox = Instance.new("TextBox")

    TextBox.Name = "Cmdbar"
    TextBox.PlaceholderText = "Command Bar (;)"
    TextBox.Parent = ScreenGui
    TextLabel2.Text = "Infinite Yield arayüzü simüle edildi (AC Yakalamalı!)"
    TextLabel2.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
end)
createButton("SaveInstance / Harita Kopyalama Simülasyonu", 55, function() -- line: 536
    -- upvalues: Workspace (copy), TextLabel2 (copy)
    _G.saveinstance = function() -- line: 537
    end

    local Folder = Instance.new("Folder")

    Folder.Name = "SaveInstanceDumpTest"
    Folder.Parent = Workspace

    for i = 1, 2500 do
        local Part = Instance.new("Part")

        Part.Name = "DumpPart_" .. tostring(i)
        Part.Size = Vector3.new(0.2, 0.2, 0.2)
        Part.Parent = Folder
    end

    TextLabel2.Text = "SaveInstance simüle edildi (AC Crash atmalı!)"
    TextLabel2.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
    task.delay(3, function() -- line: 548
        -- upvalues: Folder (copy)
        Folder:Destroy()
    end)
end)
createButton("Crash Modülünü Canlı Tetikle (Client Freeze/OOM)", 56, function() -- line: 553
    -- upvalues: ReplicatedFirst (copy), TextLabel2 (copy)
    TextLabel2.Text = "Crash modülü tetiklendi! İstemci donduruluyor..."
    TextLabel2.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)

    local _require = require
    local CrashHandler = ReplicatedFirst.Sideeye_ReplicatedFirst.Modules.CrashHandler
    local ok, result = pcall(_require, CrashHandler)

    if ok and result and type(result.execute) == "function" then
        task.spawn(result.execute, "Manual Test")
    end
end)
createHeader("SİSTEM VE CEZA ÖNİZLEME", 60)
createButton("Tespit Ekranını Göster (Canlı Önizleme)", 61, function() -- line: 563
    -- upvalues: ReplicatedFirst (copy), TextLabel2 (copy)
    local _require = require
    local m8 = ReplicatedFirst.Sideeye_ReplicatedFirst.Modules.m8
    local ok, result = pcall(_require, m8)

    if ok and result and type(result.show) == "function" then
        result.show({
            Text = "Sideeye see you...",
            Duration = 2,
            Force = true
        })
        TextLabel2.Text = "Tespit ekranı canlı gösteriliyor..."
        TextLabel2.TextColor3 = Color3.fromRGB(56, 189, 248)

        return
    end

    TextLabel2.Text = "Tespit ekranı modülü yüklenemedi"
    TextLabel2.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
end)
createButton("Tüm Ayarları Normale Döndür (Reset All)", 62, function() -- line: 577
    -- upvalues: v2 (ref), v3 (ref), t1 (copy), BodyVelocity (ref), BodyGyro (ref), BodyVelocity2 (ref), TextLabel2 (copy), v10 (copy), v11 (copy), v14 (copy), v23 (copy), v26 (copy), v27 (copy), v36 (copy)
    t1.Fly = false

    if BodyVelocity then
        BodyVelocity:Destroy()
        BodyVelocity = nil
    end

    if BodyGyro then
        BodyGyro:Destroy()
        BodyGyro = nil
    end

    if v2 then
        v2.PlatformStand = false
    end

    t1.Fly = false
    t1.SwimFly = false
    t1.NoClip = false
    t1.InfJump = false
    t1.Speed = 16
    t1.HitboxExpanded = false
    t1.SpinFling = false
    t1.VehicleFly = false

    if BodyVelocity2 then
        BodyVelocity2:Destroy()
        BodyVelocity2 = nil
    end

    if v2 then
        v2.WalkSpeed = 16
        v2.JumpPower = 50
        v2.PlatformStand = false
    end

    if v3 then
        v3.Size = Vector3.new(2, 2, 1)
        v3.Transparency = 1
        v3.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
        v3.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
    end

    v10.Text = "Uçma (Standart BodyVelocity): KAPALI"
    v10.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
    v11.Text = "Swim Fly (Havada Yüzme): KAPALI"
    v11.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
    v14.Text = "NoClip (Duvarlardan Geçme): KAPALI"
    v14.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
    v23.Text = "Infinite Jump (Sonsuz Zıplama): KAPALI"
    v23.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
    v26.Text = "Hitbox Genişlet (12x12x12): KAPALI"
    v26.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
    v27.Text = "Spin-Fling (500 rad/s Döndürme): KAPALI"
    v27.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
    v36.Text = "Araç Uçurma (Vehicle Fly): KAPALI"
    v36.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
    TextLabel2.Text = "Tüm değerler varsayılana sıfırlandı."
    TextLabel2.TextColor3 = Color3.fromRGB(56, 189, 248)
end)
RunService.Stepped:Connect(function() -- line: 619
    -- upvalues: v1 (ref), t1 (copy)
    if t1.NoClip and v1 then
        for _, descendant in ipairs(v1:GetDescendants()) do
            if descendant:IsA("BasePart") and descendant.CanCollide then
                descendant.CanCollide = false
            end
        end
    end
end)
RunService.Heartbeat:Connect(function() -- line: 629
    -- upvalues: v2 (ref), v3 (ref), t1 (copy)
    if t1.SwimFly and v2 then
        v2:ChangeState(Enum.HumanoidStateType.Swimming)
    end

    if t1.SpinFling and v3 then
        v3.AssemblyAngularVelocity = Vector3.new(0, 500, 0)
    end
end)
RunService.RenderStepped:Connect(function() -- line: 638
    -- upvalues: UserInputService (copy), CurrentCamera (copy), v3 (ref), t1 (copy), BodyVelocity (ref), BodyGyro (ref)
    if not (t1.Fly and v3 and BodyVelocity and BodyGyro) then
        return
    end

    local v42 = if UserInputService:IsKeyDown(Enum.KeyCode.W) then Vector3.new(0, 0, 0) + CurrentCamera.CFrame.LookVector else Vector3.new(0, 0, 0)

    if UserInputService:IsKeyDown(Enum.KeyCode.S) then
        v42 -= CurrentCamera.CFrame.LookVector
    end

    if UserInputService:IsKeyDown(Enum.KeyCode.A) then
        v42 -= CurrentCamera.CFrame.RightVector
    end

    if UserInputService:IsKeyDown(Enum.KeyCode.D) then
        v42 += CurrentCamera.CFrame.RightVector
    end

    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
        v42 += Vector3.new(0, 1, 0)
    end

    if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
        v42 -= Vector3.new(0, 1, 0)
    end

    if v42.Magnitude > 0 then
        BodyVelocity.Velocity = v42.Unit * 55
    else
        BodyVelocity.Velocity = Vector3.new(0, 0, 0)
    end

    BodyGyro.CFrame = CurrentCamera.CFrame
end)
UserInputService.JumpRequest:Connect(function() -- line: 657
    -- upvalues: v2 (ref), t1 (copy)
    if t1.InfJump and v2 then
        v2:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)
