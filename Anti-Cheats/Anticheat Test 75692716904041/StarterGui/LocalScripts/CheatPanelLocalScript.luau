-- Path: StarterGui.CheatPanelGui.MainFrame.CheatPanelLocalScript
-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local v1 = Character
local Humanoid = Character:WaitForChild("Humanoid")
local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")

LocalPlayer.CharacterAdded:Connect(function(p1) -- line: 15
    -- upvalues: v1 (ref), Humanoid (ref), HumanoidRootPart (ref)
    v1 = p1
    Humanoid = p1:WaitForChild("Humanoid")
    HumanoidRootPart = p1:WaitForChild("HumanoidRootPart")
end)

local AntiCheatBypassEvent = ReplicatedStorage:WaitForChild("AntiCheatNetwork"):WaitForChild("AntiCheatBypassEvent")
local WeaponFireRemote = ReplicatedStorage:WaitForChild("WeaponFireRemote")
local Parent = script.Parent
local Content = Parent:WaitForChild("Content")
local NoclipToggle = Content:WaitForChild("NoclipToggle")
local FlyToggle = Content:WaitForChild("FlyToggle")
local FlySpeedInput = Content:WaitForChild("SpeedFrame"):WaitForChild("FlySpeedInput")
local InfJumpToggle = Content:WaitForChild("InfJumpToggle")
local RemoteSpamToggle = Content:WaitForChild("RemoteSpamToggle")
local GodmodeToggle = Content:WaitForChild("GodmodeToggle")
local InstakillButton = Content:WaitForChild("InstakillButton")
local RapidfireButton = Content:WaitForChild("RapidfireButton")
local ForceDamageButton = Content:WaitForChild("ForceDamageButton")
local ResetSuspicionButton = Content:WaitForChild("ResetSuspicionButton")
local v2 = false
local v3 = false
local v4 = false
local v5 = false
local v6 = false
local n1 = 50

FlySpeedInput.FocusLost:Connect(function() -- line: 50
    -- upvalues: FlySpeedInput (copy), n1 (ref)
    local v7 = tonumber(FlySpeedInput.Text)

    if v7 then
        n1 = v7
        print("[Cheat Panel]: Fly speed set to " .. tostring(v7))
    else
        FlySpeedInput.Text = tostring(n1)
    end
end)
NoclipToggle.MouseButton1Click:Connect(function() -- line: 62
    -- upvalues: NoclipToggle (copy), v2 (ref)
    v2 = not v2
    NoclipToggle.BackgroundColor3 = v2 and Color3.fromRGB(46, 204, 113) or Color3.fromRGB(192, 57, 43)
    NoclipToggle.Text = "Noclip: " .. (v2 and "ON" or "OFF")
    print("[Cheat Panel]: Noclip toggled " .. (v2 and "ON" or "OFF"))
end)
RunService.Stepped:Connect(function() -- line: 69
    -- upvalues: v1 (ref), v2 (ref)
    if v2 and v1 then
        for _, descendant in ipairs(v1:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.CanCollide = false
            end
        end
    end
end)
FlyToggle.MouseButton1Click:Connect(function() -- line: 80
    -- upvalues: Humanoid (ref), FlyToggle (copy), v3 (ref)
    v3 = not v3
    FlyToggle.BackgroundColor3 = v3 and Color3.fromRGB(46, 204, 113) or Color3.fromRGB(192, 57, 43)
    FlyToggle.Text = "Fly: " .. (v3 and "ON" or "OFF")
    print("[Cheat Panel]: Fly toggled " .. (v3 and "ON" or "OFF"))

    if v3 then
        Humanoid.PlatformStand = true
    else
        Humanoid.PlatformStand = false
    end
end)
RunService.RenderStepped:Connect(function(p2) -- line: 93
    -- upvalues: UserInputService (copy), Humanoid (ref), HumanoidRootPart (ref), v3 (ref), n1 (ref)
    if not (v3 and HumanoidRootPart and Humanoid.Health > 0) then
        return
    end

    local CurrentCamera = workspace.CurrentCamera
    local v11 = if UserInputService:IsKeyDown(Enum.KeyCode.W) then Vector3.new(0, 0, 0) + CurrentCamera.CFrame.LookVector else Vector3.new(0, 0, 0)

    if UserInputService:IsKeyDown(Enum.KeyCode.S) then
        v11 -= CurrentCamera.CFrame.LookVector
    end

    if UserInputService:IsKeyDown(Enum.KeyCode.A) then
        v11 -= CurrentCamera.CFrame.RightVector
    end

    if UserInputService:IsKeyDown(Enum.KeyCode.D) then
        v11 += CurrentCamera.CFrame.RightVector
    end

    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
        v11 += Vector3.new(0, 1, 0)
    end

    if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
        v11 -= Vector3.new(0, 1, 0)
    end

    HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)

    if not (v11.Magnitude > 0) then
        return
    end

    local Unit = v11.Unit

    HumanoidRootPart.CFrame = HumanoidRootPart.CFrame + Unit * n1 * p2
end)
InfJumpToggle.MouseButton1Click:Connect(function() -- line: 126
    -- upvalues: InfJumpToggle (copy), v4 (ref)
    v4 = not v4
    InfJumpToggle.BackgroundColor3 = v4 and Color3.fromRGB(46, 204, 113) or Color3.fromRGB(192, 57, 43)
    InfJumpToggle.Text = "Inf Jump: " .. (v4 and "ON" or "OFF")
    print("[Cheat Panel]: Infinite Jump toggled " .. (v4 and "ON" or "OFF"))
end)
UserInputService.JumpRequest:Connect(function() -- line: 133
    -- upvalues: Humanoid (ref), v4 (ref)
    if v4 and Humanoid and Humanoid.Health > 0 then
        Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)
GodmodeToggle.MouseButton1Click:Connect(function() -- line: 140
    -- upvalues: GodmodeToggle (copy), v6 (ref)
    v6 = not v6
    GodmodeToggle.BackgroundColor3 = v6 and Color3.fromRGB(46, 204, 113) or Color3.fromRGB(192, 57, 43)
    GodmodeToggle.Text = "Godmode: " .. (v6 and "ON" or "OFF")
    print("[Cheat Panel]: Godmode toggled " .. (v6 and "ON" or "OFF"))
end)
RunService.Heartbeat:Connect(function() -- line: 147
    -- upvalues: Humanoid (ref), v6 (ref)
    if v6 and Humanoid and Humanoid.Health > 0 then
        Humanoid.Health = Humanoid.MaxHealth
    end
end)
RemoteSpamToggle.MouseButton1Click:Connect(function() -- line: 154
    -- upvalues: RemoteSpamToggle (copy), v5 (ref)
    v5 = not v5
    RemoteSpamToggle.BackgroundColor3 = v5 and Color3.fromRGB(46, 204, 113) or Color3.fromRGB(192, 57, 43)
    RemoteSpamToggle.Text = "Spam Remotes: " .. (v5 and "ON" or "OFF")
    print("[Cheat Panel]: Remote Spam toggled " .. (v5 and "ON" or "OFF"))
end)
task.spawn(function() -- line: 161
    -- upvalues: WeaponFireRemote (copy), v5 (ref)
    while true do
        task.wait(0.005)

        if v5 then
            WeaponFireRemote:FireServer(1, 0.5)
        end
    end
end)
InstakillButton.MouseButton1Click:Connect(function() -- line: 171
    -- upvalues: WeaponFireRemote (copy)
    print("[Cheat Panel]: Triggering Insta-kill attack...")
    WeaponFireRemote:FireServer(999, 0.5)
end)
RapidfireButton.MouseButton1Click:Connect(function() -- line: 176
    -- upvalues: WeaponFireRemote (copy)
    print("[Cheat Panel]: Triggering Rapid-fire burst...")
    task.spawn(function() -- line: 178
        -- upvalues: WeaponFireRemote (copy)
        for _ = 1, 5 do
            WeaponFireRemote:FireServer(10, 0.01)
            task.wait(0.01)
        end
    end)
end)
ForceDamageButton.MouseButton1Click:Connect(function() -- line: 187
    -- upvalues: AntiCheatBypassEvent (copy)
    print("[Cheat Panel]: Requesting server to damage us...")
    AntiCheatBypassEvent:FireServer("ForceDamage", 25)
end)
ResetSuspicionButton.MouseButton1Click:Connect(function() -- line: 192
    -- upvalues: AntiCheatBypassEvent (copy)
    print("[Cheat Panel]: Requesting server to reset our suspicion...")
    AntiCheatBypassEvent:FireServer("ResetSuspicion")
end)

local TogglePanelButton = Parent:WaitForChild("TogglePanelButton")
local v15 = true

TogglePanelButton.MouseButton1Click:Connect(function() -- line: 201
    -- upvalues: Parent (copy), TogglePanelButton (copy), v15 (ref)
    v15 = not v15

    if v15 then
        Parent:TweenPosition(UDim2.new(1, -280, 0.5, -210), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.3, true)
        TogglePanelButton.Text = ">"
    else
        Parent:TweenPosition(UDim2.new(1, -30, 0.5, -210), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.3, true)
        TogglePanelButton.Text = "<"
    end
end)
