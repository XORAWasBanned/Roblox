-- Path: StarterPlayer.StarterPlayerScripts.Test Panel Script
-- https://lua.expert

task.wait(7.5)

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local CurrentCamera = workspace.CurrentCamera
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local v1 = Character
local Humanoid = Character:WaitForChild("Humanoid")
local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
local v2 = false
local v3 = false
local v4 = false
local v5 = false
local BodyPosition, BodyGyro, connection, connection2, connection3
local t1 = {
    W = false,
    A = false,
    S = false,
    D = false
}
local ScreenGui = Instance.new("ScreenGui")

ScreenGui.Name = "RedFoxTestPanel"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame")

Frame.Size = UDim2.fromOffset(380, 390)
Frame.Position = UDim2.fromScale(0.5, 0.5)
Frame.AnchorPoint = Vector2.new(0.5, 0.5)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Frame.BorderSizePixel = 0
Frame.Parent = ScreenGui
Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 12)

local UIStroke = Instance.new("UIStroke")

UIStroke.Color = Color3.fromRGB(255, 70, 70)
UIStroke.Thickness = 1.5
UIStroke.Parent = Frame

local Frame2 = Instance.new("Frame")

Frame2.Size = UDim2.new(1, 0, 0, 48)
Frame2.BackgroundColor3 = Color3.fromRGB(26, 26, 26)
Frame2.BorderSizePixel = 0
Frame2.Parent = Frame
Instance.new("UICorner", Frame2).CornerRadius = UDim.new(0, 12)

local TextLabel = Instance.new("TextLabel")

TextLabel.Size = UDim2.new(1, -20, 1, 0)
TextLabel.Position = UDim2.fromOffset(10, 0)
TextLabel.BackgroundTransparency = 1
TextLabel.Text = "RedFox Test Panel"
TextLabel.TextColor3 = Color3.fromRGB(255, 90, 90)
TextLabel.Font = Enum.Font.GothamBold
TextLabel.TextSize = 19
TextLabel.TextXAlignment = Enum.TextXAlignment.Left
TextLabel.Parent = Frame2

local function createToggle(p1, p2, p3, p4) -- line: 69
    -- upvalues: Frame (copy)
    local TextButton = Instance.new("TextButton")

    TextButton.Size = UDim2.new(1, -40, 0, 44)
    TextButton.Position = UDim2.fromOffset(20, p2)
    TextButton.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    TextButton.Text = p1 .. " : OFF"
    TextButton.TextColor3 = Color3.fromRGB(200, 200, 200)
    TextButton.Font = Enum.Font.GothamSemibold
    TextButton.TextSize = 15
    TextButton.AutoButtonColor = false
    TextButton.Parent = Frame
    Instance.new("UICorner", TextButton).CornerRadius = UDim.new(0, 8)

    local v6 = false

    TextButton.MouseButton1Click:Connect(function() -- line: 84
        -- upvalues: p1 (copy), p3 (copy), p4 (copy), TextButton (copy), v6 (ref)
        v6 = not v6

        if v6 then
            TextButton.Text = p1 .. " : ON"
            TextButton.BackgroundColor3 = Color3.fromRGB(60, 160, 90)
            TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
            p3()
        else
            TextButton.Text = p1 .. " : OFF"
            TextButton.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
            TextButton.TextColor3 = Color3.fromRGB(200, 200, 200)
            p4()
        end
    end)

    return TextButton
end

local function enableFly() -- line: 103
    -- upvalues: RunService (copy), CurrentCamera (copy), Humanoid (ref), HumanoidRootPart (ref), v2 (ref), BodyPosition (ref), BodyGyro (ref), connection (ref), t1 (copy)
    if not (HumanoidRootPart and Humanoid) then
        return
    end

    if BodyPosition then
        BodyPosition:Destroy()
    end

    if BodyGyro then
        BodyGyro:Destroy()
    end

    BodyPosition = Instance.new("BodyPosition")
    BodyPosition.MaxForce = Vector3.new(1e999, 1e999, 1e999)

    local BodyPosition2 = BodyPosition

    BodyPosition2.Position = HumanoidRootPart.Position
    BodyPosition.Parent = HumanoidRootPart
    BodyGyro = Instance.new("BodyGyro")
    BodyGyro.MaxTorque = Vector3.new(9E+09, 9E+09, 9E+09)

    local BodyGyro2 = BodyGyro

    BodyGyro2.CFrame = HumanoidRootPart.CFrame
    BodyGyro.Parent = HumanoidRootPart
    Humanoid.PlatformStand = true
    v2 = true
    connection = RunService.Heartbeat:Connect(function(p5) -- line: 122
        -- upvalues: CurrentCamera (copy), v2 (ref), BodyPosition (ref), BodyGyro (ref), t1 (copy)
        if not (v2 and BodyPosition and BodyGyro) then
            return
        end

        local v7 = if t1.W then Vector3.new(0, 0, 0) + CurrentCamera.CFrame.LookVector else Vector3.new(0, 0, 0)

        if t1.S then
            v7 -= CurrentCamera.CFrame.LookVector
        end

        if t1.A then
            v7 -= CurrentCamera.CFrame.RightVector
        end

        if t1.D then
            v7 += CurrentCamera.CFrame.RightVector
        end

        if v7.Magnitude > 0 then
            BodyPosition.Position += v7.Unit * 50 * p5
        end

        BodyGyro.CFrame = CurrentCamera.CFrame
    end)
end

local function disableFly() -- line: 140
    -- upvalues: Humanoid (ref), v2 (ref), BodyPosition (ref), BodyGyro (ref), connection (ref)
    v2 = false

    if connection then
        connection:Disconnect()
        connection = nil
    end

    if BodyPosition then
        BodyPosition:Destroy()
        BodyPosition = nil
    end

    if BodyGyro then
        BodyGyro:Destroy()
        BodyGyro = nil
    end

    if Humanoid then
        Humanoid.PlatformStand = false
    end
end

local function enableSpeed() -- line: 148
    -- upvalues: Humanoid (ref), v3 (ref)
    if Humanoid then
        Humanoid.WalkSpeed = 120
    end

    v3 = true
end

local function disableSpeed() -- line: 153
    -- upvalues: Humanoid (ref), v3 (ref)
    if Humanoid then
        Humanoid.WalkSpeed = 16
    end

    v3 = false
end

local Mouse = LocalPlayer:GetMouse()

local function enableClickTP() -- line: 160
    -- upvalues: v4 (ref)
    v4 = true
end

local function disableClickTP() -- line: 164
    -- upvalues: v4 (ref)
    v4 = false
end

Mouse.Button1Down:Connect(function() -- line: 168
    -- upvalues: HumanoidRootPart (ref), v4 (ref), Mouse (copy)
    if not (v4 and HumanoidRootPart) then
        return
    end

    local HitPosition = Mouse.Hit.Position

    HumanoidRootPart.CFrame = CFrame.new(HitPosition + Vector3.new(0, 5, 0))
end)

local function enableNoclip() -- line: 175
    -- upvalues: RunService (copy), v1 (ref), v5 (ref), connection2 (ref), connection3 (ref)
    if not v1 then
        return
    end

    v5 = true
    connection2 = RunService.Stepped:Connect(function() -- line: 180
        -- upvalues: v1 (ref), v5 (ref)
        if v5 and v1 then
            for _, descendant in ipairs(v1:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.CanCollide = false
                end
            end
        end
    end)

    local v8 = v1:FindFirstChild("UpperTorso") or v1:FindFirstChild("Torso")

    if v8 then
        connection3 = v8.Touched:Connect(function(p6) -- line: 193
            -- upvalues: v5 (ref)
            local Transparency, v9

            if not v5 or not p6 or not p6:IsA("BasePart") or not p6.CanCollide or p6.Parent:FindFirstChildWhichIsA("Humanoid") then
                return
            else
                Transparency = p6.Transparency
                v9 = if Transparency <= 0.5 then 0.6 else Transparency
            end

            p6.Transparency = v9
            task.delay(2, function() -- line: 199
                -- upvalues: p6 (copy), Transparency (ref)
                if p6 and p6.Parent then
                    p6.Transparency = Transparency
                end
            end)
        end)
    end
end

local function disableNoclip() -- line: 210
    -- upvalues: v5 (ref), connection2 (ref), connection3 (ref)
    v5 = false

    if connection2 then
        connection2:Disconnect()
        connection2 = nil
    end

    if connection3 then
        connection3:Disconnect()
        connection3 = nil
    end
end

local function fireTargetClickDetector() -- line: 216
    -- upvalues: LocalPlayer (copy)
    game.ReplicatedStorage.Remotes.RedFox_Control:FireServer("FireClickDetector", "fired all clickdetectors", {
        detected = "FireClickDetector",
        exploitMethod = "fireclickdetector()",
        player = LocalPlayer.Name,
        userId = LocalPlayer.UserId,
        reason = LocalPlayer.Name .. "Fire ClickDetector"
    })
end

createToggle("Real Fly", 64, enableFly, disableFly)
createToggle("Speed Hack", 114, enableSpeed, disableSpeed)
createToggle("Click Teleport", 164, enableClickTP, disableClickTP)
createToggle("Noclip", 214, enableNoclip, disableNoclip)

local TextButton = Instance.new("TextButton")

TextButton.Size = UDim2.new(1, -40, 0, 44)
TextButton.Position = UDim2.fromOffset(20, 264)
TextButton.BackgroundColor3 = Color3.fromRGB(120, 45, 45)
TextButton.Text = "Fire ClickDetector"
TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
TextButton.Font = Enum.Font.GothamSemibold
TextButton.TextSize = 15
TextButton.AutoButtonColor = false
TextButton.Parent = Frame
Instance.new("UICorner", TextButton).CornerRadius = UDim.new(0, 8)
TextButton.MouseButton1Click:Connect(fireTargetClickDetector)
UserInputService.InputBegan:Connect(function(p7, p8) -- line: 249
    -- upvalues: t1 (copy)
    if not p8 then
        local KeyCode = p7.KeyCode

        if KeyCode == Enum.KeyCode.W then
            t1.W = true
        elseif KeyCode == Enum.KeyCode.A then
            t1.A = true
        elseif KeyCode == Enum.KeyCode.S then
            t1.S = true
        elseif KeyCode == Enum.KeyCode.D then
            t1.D = true
        end
    end
end)
UserInputService.InputEnded:Connect(function(p9) -- line: 265
    -- upvalues: t1 (copy)
    local KeyCode = p9.KeyCode

    if KeyCode == Enum.KeyCode.W then
        t1.W = false
    elseif KeyCode == Enum.KeyCode.A then
        t1.A = false
    elseif KeyCode == Enum.KeyCode.S then
        t1.S = false
    elseif KeyCode == Enum.KeyCode.D then
        t1.D = false
    end
end)
LocalPlayer.CharacterAdded:Connect(function(p10) -- line: 279
    -- upvalues: v1 (ref), Humanoid (ref), HumanoidRootPart (ref), v2 (ref), v3 (ref), v5 (ref), enableFly (copy), enableNoclip (copy)
    v1 = p10
    Humanoid = p10:WaitForChild("Humanoid")
    HumanoidRootPart = p10:WaitForChild("HumanoidRootPart")

    if v3 then
        if Humanoid then
            Humanoid.WalkSpeed = 120
        end

        v3 = true
    end

    if v2 then
        enableFly()
    end

    if v5 then
        enableNoclip()
    end
end)

local v11 = false
local Position, Position2

Frame2.InputBegan:Connect(function(p11) -- line: 293
    -- upvalues: Frame (copy), v11 (ref), Position (ref), Position2 (ref)
    if p11.UserInputType ~= Enum.UserInputType.MouseButton1 then
        return
    end

    v11 = true
    Position = p11.Position
    Position2 = Frame.Position
end)
Frame2.InputChanged:Connect(function(p12) -- line: 301
    -- upvalues: Frame (copy), v11 (ref), Position (ref), Position2 (ref)
    if v11 and p12.UserInputType == Enum.UserInputType.MouseMovement then
        local v12 = p12.Position - Position

        Frame.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v12.X, Position2.Y.Scale, Position2.Y.Offset + v12.Y)
    end
end)
UserInputService.InputEnded:Connect(function(p13) -- line: 314
    -- upvalues: v11 (ref)
    if p13.UserInputType == Enum.UserInputType.MouseButton1 then
        v11 = false
    end
end)
print("[RedFox Test Panel] Fly, Speed, ClickTP, Noclip, FireClickDetector are ready.")
